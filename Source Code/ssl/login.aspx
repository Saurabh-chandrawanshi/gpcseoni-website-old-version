<%@ Page Language="VB" AutoEventWireup="false" CodeFile="login.aspx.vb" Inherits="login" EnableViewState="false" ValidateRequest="false" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Login Page</title>
    <LINK href="../style.css" type="text/css" rel="stylesheet"/> 
    <meta http-equiv="Cache-Control" content="max-age=0"/>
    <META HTTP-EQUIV="CACHE-CONTROL" CONTENT="NO-CACHE">
    <META HTTP-EQUIV="PRAGMA" CONTENT="NO-CACHE">
    <META HTTP-EQUIV="CACHE-CONTROL" CONTENT="no-store">
    <META HTTP-EQUIV="CACHE-CONTROL" CONTENT="must-revalidate" />
    <script language="Javascript" src="md5.js"> </script>
<SCRIPT language="Javascript">
history.go(1); // disable the browser's back button

function md5auth(seed)
{
//alert(seed);
var username = document.forms[0].TextBox1.value;
var password = document.forms[0].Password1.value;
var rexp = /^\w+$/;

if ( username == "" && username.search(rexp) == -1)
{
alert("Please enter valid username"); 
document.forms[0].TextBox1.focus();
return -1;
}
else if(password == "")
{
alert("Please enter valid password"); document.forms[0].Password1.focus();
return -1;
}
else 
{
var hash = MD5(seed); 
var tp = MD5(seed+MD5(password)); 
//alert(MD5(password));
//alert(tp);
document.forms[0].Password1.value=tp; 
document.forms[0].hash.value=hash; 
return true;
}
}
</SCRIPT> 
</head>
<body>
 <div>
        <table width="100%">
            <tr>
                <td style="height: 45px; background-color: cornflowerblue; text-align: center;" >
                    <span style="font-size: 16pt; color: #ffffff; font-family: Arial; ">Government Polytechnic
                        College, Seoni (MP)</span></td>
            </tr>
            <tr>
                <td style="height: 32px" align="right" >
                    &nbsp; &nbsp;
                    
                </td>
            </tr>
            <tr>
                <td>
       <form id="Form1" method="post" runat="server" autocomplete="off">
    <div>
    <table align="center" style="width: 43%">
        <tr>
            <td class="head1" style="width: 183px; height: 21px">
                Login -</td>
            <td class="partext" style="height: 21px">
            </td>
        </tr>
        <tr>
            <td align="right" class="partext" style="width: 183px; height: 26px">
                User Name :</td>
            <td class="partext" style="height: 26px">
                <asp:textbox id="TextBox1" autocomplete="off"  runat="server"/>

                </td>
        </tr>
        <tr>
            <td align="right" class="partext" style="width: 183px">
                Password :</td>
            <td class="partext">
             <%--<asp:textbox id="Password1" name="Password1" TextMode="Password" autocomplete="off"  runat="server"/>--%>
               <input id="Password1" tabIndex="2"  autocomplete="off" type="password" name="Password1" runat="server" style="width: 149px"/>
               <input type="hidden" size="18" name="hash" />
                </td>
        </tr>
        <tr>
            <td class="partext" style="width: 183px" align="right"><asp:Image ID="ImgCaptchaImage" ImageUrl="captch.aspx"  runat="server"/>
            </td>
            <td class="partext">
                <asp:TextBox ID="captchatxt" runat="server" autocomplete="off"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="partext" style="width: 183px">
                <asp:Label ID="Label2" runat="server" Font-Names="Verdana" Font-Size="9pt" ForeColor="Red"></asp:Label></td>
            <td class="partext">
                <asp:Label ID="Label1" runat="server" Font-Names="Verdana" Font-Size="9pt" ForeColor="Red"></asp:Label>
                <br />
                <asp:Button ID="btnlogin" runat="server" Text="Login" Width="86px" />
                             
                </td>
        </tr>
        <tr>
            <td class="partext" align="center" colspan="2">
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="index.html">Goto Home Page of Website...</asp:HyperLink></td>
        </tr>
    </table>
    </div>
    </form>
                </td>
            </tr>
            <tr>
                <td >
                </td>
            </tr>
        </table>
        &nbsp;
    </div>
    
</body>
</html>
