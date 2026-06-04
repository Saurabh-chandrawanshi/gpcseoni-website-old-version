<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" CodeFile="chpass.aspx.vb" Inherits="chpass" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br />
    <script language="Javascript" src="md5.js"> </script>
<script language="Javascript">
function chkpass()
{ 
var op =  document.getElementById("oldpass").value;
var np =  document.getElementById("newpass").value;
var rp =  document.getElementById("rtpass").value;
//var re = /^[A-Za-z]\w{6,}[A-Za-z]$/;
//var re = /^\w*(?=\w*\d)(?=\w*[a-z])(?=\w*[A-Z])\w*$/;
var re= /[a-z]/;
var re1= /[0-9]/;
var re2 = /[!,@,#,$,%,^,&,*,?,_,~,-,(,)]/;

//alert(op.length);

if(np=="" || op=="" || rp=="" )
{ alert("Enter Requird data");
  return false;
 } 
else if(np==op)
{ alert("New Password and Old Password is same");
   document.getElementById("oldpass").value = "";
   document.getElementById("newpass").value = "";
   document.getElementById("rtpass").value = "";
  return false;
 } 
else if (np.length<6) 
  { alert("Password must be at least 8 characters long!");
  document.getElementById("oldpass").value = "";
   document.getElementById("newpass").value = "";
   document.getElementById("rtpass").value = ""; 
    return false;
  } 
else if(np!=rp)
{ alert("New Password and Retype Password not Match");
document.getElementById("oldpass").value = "";
   document.getElementById("newpass").value = "";
   document.getElementById("rtpass").value = "";
  return false;
 } 
else if (!re.test(np) || !re1.test(np)) 
  { alert("Must contain at least 1 number, at least 1 lower case letter and at least 1 upper case letter!");
  document.getElementById("oldpass").value = "";
   document.getElementById("newpass").value = "";
   document.getElementById("rtpass").value = ""; 
    return false;
  }
else if (!re2.test(np)) 
  { alert("Please enter at least 1 special character!"); 
    document.getElementById("oldpass").value = "";
   document.getElementById("newpass").value = "";
   document.getElementById("rtpass").value = "";
    return false;
  }  
else {   
   document.getElementById("oldpass").value = MD5(op);
   document.getElementById("newpass").value = MD5(np);
   document.getElementById("rtpass").value = MD5(rp);
   return true;
   }
}
</script> 
 
    <table style="width: 56%" align="center">
        <tr>
            <td class="head1" style="width: 202px; height: 21px">
                Change Password -</td>
            <td class="partext" style="height: 21px">
                </td>
        </tr>
        <tr>
            <td style="height: 26px;" align="right" class="partext">
                Old Password :</td>
            <td style="height: 26px;" class="partext">
            <input type="password" name="oldpass" id="oldpass"  autocomplete="off" />
                <%--<asp:TextBox ID="oldpass" runat="server" TextMode="Password"></asp:TextBox>--%></td>
        </tr>
        <tr>
            <td align="right" class="partext">
                New Password :</td>
            <td class="partext">
                <input type="password" name="newpass" id="newpass"  autocomplete="off" />
                <%--<asp:TextBox ID="newpass" runat="server" TextMode="Password"></asp:TextBox>--%>&nbsp;
                </td>
        </tr>
        <tr>
        </tr>
        <tr>
            <td align="right" class="partext">
                Retype Password :</td>
            <td class="partext">
            <input type="password" name="rtpass" id="rtpass"  autocomplete="off" />
                <%--<asp:TextBox ID="rtpass" runat="server" TextMode="Password"></asp:TextBox>--%></td>
        </tr>
        <tr>
            <td class="partext" align="center" colspan="2">
                <asp:Label ID="Label1" runat="server" Font-Names="Verdana" Font-Size="9pt" ForeColor="Red"></asp:Label></td>
        </tr>
        <tr>
            <td class="partext" style="width: 202px">
            </td>
            <td class="partext">
                <%--<asp:Button ID="btnchange" runat="server" Text="Change"  Width="86px" />--%>
                <input name="Submit" type="submit" class="but" value="Submit" id="Submit1" onclick="return chkpass();" onserverclick="Submit1_ServerClick" runat="server"> 
                </td>
        </tr>
    </table>

</asp:Content>