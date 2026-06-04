<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" ValidateRequest="false" enableViewState="false" CodeFile="tpoedit.aspx.vb" Inherits="tpoedit" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 232px; height: 21px;" class="head1" colspan="1">
                Manage TPO. -</td>
            <td style="height: 21px">
            </td>
            <td style="height: 21px">
               </td>
            <td style="height: 21px">
            </td>
        </tr>
    
        <tr>
            <td style="width: 232px" class="partext">
                Roll No. :</td>
            <td class="partext">
                <asp:TextBox ID="rno" runat="server"></asp:TextBox></td>
            <td class="partext">
                Date of Birth :</td>
            <td class="partext">
                <asp:TextBox ID="dob" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 26px;" class="partext">
                Students Name :</td>
            <td class="partext" colspan="3" style="height: 26px">
                <asp:TextBox ID="sname" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Fathers Name :</td>
            <td style="height: 21px" class="partext" colspan="3">
                <asp:TextBox ID="fname" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Branch :</td>
            <td style="height: 21px" class="partext"><asp:DropDownList ID="branch" runat="server">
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
            <td style="height: 21px" class="partext">
                Semester :</td>
            <td style="height: 21px">
                <asp:TextBox ID="sem" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                10th Class Per. :</td>
            <td style="height: 21px" class="partext">
                <asp:TextBox ID="p10" runat="server"></asp:TextBox></td>
            <td style="height: 21px" class="partext">
                Mobile No. :</td>
            <td style="height: 21px">
                <asp:TextBox ID="mobile" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                12th Class Per. :</td>
            <td style="height: 21px" class="partext" >
                <asp:TextBox ID="p12" runat="server"></asp:TextBox></td>
             <td style="height: 21px" class="partext">
                 Phone No. :</td>
            <td style="height: 21px">
                <asp:TextBox ID="phone" runat="server"></asp:TextBox></td>    
        </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
               Diploma Per. :</td>
           <td class="partext" style="height: 21px">  
               <asp:TextBox ID="dip" runat="server"></asp:TextBox></td>
           <td style="height: 21px" class="partext">
               Email ID :</td>
            <td style="height: 21px">
                <asp:TextBox ID="email" runat="server"></asp:TextBox></td>    
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
                Remark :</td>
           <td class="partext" colspan="3" style="height: 21px">
                <asp:TextBox ID="remark" runat="server" Width="606px"></asp:TextBox></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
               <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:Button ID="btupdate" runat="server" Text="Update" Width="102px" /></td>
       </tr>
    </table>
</asp:Content>

