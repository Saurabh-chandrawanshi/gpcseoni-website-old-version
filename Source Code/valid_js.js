// JavaScript Document
function regformvalidation()
	{
	
	if(logform.username.value=="" || logform.password.value=="")
	{	alert("Please enter Login ID and Password")
	return false
	} else
    { 
	//logform.password.value=MD5(logform.password.value);
	return true
	  	 }
	logform.submit()
  }
