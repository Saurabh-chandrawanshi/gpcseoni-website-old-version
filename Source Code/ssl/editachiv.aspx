<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="editachiv.aspx.vb" EnableViewState="false" ValidateRequest="false"  Inherits="editachiv" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 232px; height: 21px;" class="head1" colspan="1">
                Manage Achivers. -</td>
            <td style="height: 21px">
            </td>
            <td style="height: 21px">
               </td>
            <td style="height: 21px">
            </td>
        </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 26px">
               Achivers Type :</td>
           <td class="partext" colspan="3" style="height: 26px">
               <asp:DropDownList ID="achtype" runat="server">
                   <asp:ListItem>Staffs</asp:ListItem>
                   <asp:ListItem>Students</asp:ListItem>
               </asp:DropDownList></td>
       </tr>
        <tr>
            <td style="width: 232px; height: 26px;" class="partext">
                Name :</td>
            <td class="partext" colspan="3" style="height: 26px">
                <asp:TextBox ID="sname" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Job Title :</td>
            <td style="height: 21px" class="partext" >
                <asp:TextBox ID="jobt" runat="server"></asp:TextBox></td>
             <td style="height: 21px" class="partext">
                 Phone No. :</td>
            <td style="height: 21px">
                <asp:TextBox ID="phone" runat="server"></asp:TextBox></td>    
        </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
               Current Location :</td>
           <td class="partext" style="height: 21px">  
               <asp:TextBox ID="location" runat="server"></asp:TextBox></td>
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

