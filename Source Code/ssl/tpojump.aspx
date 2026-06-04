<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" enableViewState="false" ValidateRequest="false" CodeFile="tpojump.aspx.vb" Inherits="tpojump" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 176px; height: 21px;" class="head1" colspan="1">
                Jump TPO
                Students -</td>
            <td style="height: 21px; width: 210px;">
            </td>
            <td style="height: 21px; width: 102px;">
               </td>
            <td style="height: 21px">
            </td>
        </tr>
        <tr>
            <td style="width: 176px; height: 21px" class="partext">
                Branch :</td>
            <td style="height: 21px; width: 210px;" class="partext"><asp:DropDownList ID="branch" runat="server">
                <asp:ListItem Value="-">-Select Branch-</asp:ListItem>
                <asp:ListItem>CS and Engineering</asp:ListItem>
                <asp:ListItem>Electrical</asp:ListItem>
                <asp:ListItem>Civil</asp:ListItem>
                <asp:ListItem>Mechanical</asp:ListItem>
                <asp:ListItem>Chemistry Department</asp:ListItem>
                <asp:ListItem>Physics Department</asp:ListItem>
            </asp:DropDownList>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="branch"
                    ErrorMessage="*" InitialValue="-"></asp:RequiredFieldValidator></td>
            <td style="height: 21px; width: 102px;" class="partext">
                Semester :</td>
            <td style="height: 21px">
                <asp:TextBox ID="sem" runat="server"></asp:TextBox></td>
        </tr>
       <tr>
           <td class="partext" style="width: 176px; height: 21px">
               <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:Label ID="lblsub" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label><br />
               <asp:Button ID="btnsave" runat="server" Text="Jump to Next Sem (All Students)" Width="234px" /><br />
               <br />
               <span style="color: #ff6666"><strong>Note - Start Jumping From Last Semster.</strong></span></td>
       </tr>
    </table>
</asp:Content>

