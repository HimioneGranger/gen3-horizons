 local key=id:sub(4)
 view.channelContact=key=='ROUTE110' or key=='ROUTE122'
 view.bankContact=view.channelContact or key=='ROUTE104' or key=='ROUTE121'
    or key=='LILYCOVE_CITY' or key=='ROUTE134'
