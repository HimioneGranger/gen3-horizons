"""Insert Horizons calls into four matching host modules supplied at build time."""

SCENE = 'lab/overrides/src/core/game4/Scene.lua'
EYES = 'lab/eyes.lua'
FIELDS = ('lab/forest.lua', 'lab/overrides/src/core/game4/field/Shading.lua')
hooks = (SCENE, EYES, *FIELDS)


def once(source, anchor, replacement):
    if source.count(anchor) != 1:
        raise ValueError('Unexpected hook count for ' + repr(anchor))
    return source.replace(anchor, replacement)


def port(files):
    """Keep the host code and its own uniforms intact outside each insertion."""
    anchor = b'cy=cy+require("lab.route").height(self.world,cx/16,cz/16) end'
    draw = (b'\n  if self.vr and self.vr.sky then self.vr.landscape='
            b'require("lab.landscape").draw(require("lab.horizon_frames")[map],'
            b'self.vr,cx,cy,cz) end')
    result = {SCENE: once(files[SCENE], anchor, anchor + draw)}

    eye = once(files[EYES], b'return {width=w,height=h,lens=',
               b'local current; current={width=w,height=h,lens=')
    eye = once(eye, b'if s:hasUniform("lwsMul") then', b'''if s:hasUniform("hasLandscape") then
   s:send("hasLandscape",current.landscape~=nil)
   if current.landscape then s:send("landscapeMap",current.landscape) end
  end
  if s:hasUniform("lwsMul") then''')
    eye = once(eye, b'end}\nend\nlocal fmt=', b'end}\n return current\nend\nlocal fmt=')
    # Some weather shaders only declare the lighting uniforms.
    for name, value in ((b'fogFar', b'E.fogRange'), (b'fogHorizon', b'E.lws.palette.horizon'),
                        (b'fogZenith', b'E.lws.palette.zenith')):
        call = b's:send("' + name + b'",' + value + b')'
        eye = once(eye, call, b'if s:hasUniform("' + name + b'") then ' + call + b' end')
    result[EYES] = eye

    for path in FIELDS:
        shader = once(files[path], b'vec3 haze(vec3 rgb)',
                      b'uniform bool hasLandscape; uniform Image landscapeMap; vec3 haze(vec3 rgb)')
        result[path] = once(shader, b'return mix(rgb,mix(fogHorizon,fogZenith,sky),amount);', b"""
    vec3 air=mix(fogHorizon,fogZenith,sky);
    #ifdef PIXEL
    if(hasLandscape && t>.71){
      vec4 layer=Texel(landscapeMap,love_PixelCoord.xy/love_ScreenSize.xy);
      air=mix(air,layer.rgb+(1.-layer.a)*air,smoothstep(.71,1.,t));
    }
    #endif
    return mix(rgb,air,amount);""")
    return result
