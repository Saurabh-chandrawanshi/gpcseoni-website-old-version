<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" ValidateRequest="false" CodeFile="editaalum.aspx.vb" Inherits="editaalum" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 232px; height: 21px;" class="head1" colspan="1">
                Manage Alumni -</td>
            <td style="height: 21px">
            </td>
            <td style="height: 21px">
               </td>
            <td style="height: 21px">
            </td>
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
               Address :</td>
           <td class="partext" colspan="3" style="height: 21px">
                <asp:TextBox ID="addr" runat="server" Width="606px"></asp:TextBox></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
               City :</td>
           <td class="partext" style="height: 21px">
               <asp:TextBox ID="txtcity" runat="server"></asp:TextBox></td>
               <td class="partext" style="width: 232px; height: 21px">
                   Passing Year/Session :</td>
           <td class="partext" style="height: 21px">
               <asp:TextBox ID="pyear" runat="server"></asp:TextBox></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
           </td>
           <td class="partext" style="height: 21px">
               </td>
               <td class="partext" style="width: 232px; height: 21px">
                   Status :</td>
           <td class="partext" style="height: 21px">
               <asp:DropDownList ID="status" runat="server">
                   <asp:ListItem Value="1">Confirm</asp:ListItem>
                   <asp:ListItem Value="0">Pending</asp:ListItem>
               </asp:DropDownList></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
               <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
           <td class="partext" style="height: 21px">
               <asp:Button ID="btupdate" runat="server" Text="Update" Width="102px" /></td>
           <td class="partext" style="width: 232px; height: 21px">
           </td>
           <td class="partext" style="height: 21px">
           </td>
       </tr>
    </table>
</asp:Content>

