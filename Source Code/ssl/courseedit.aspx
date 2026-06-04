<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" ValidateRequest="false" CodeFile="courseedit.aspx.vb" Inherits="staffedit" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 175px" class="head1" colspan="1">
                Edit Course -</td>
            <td>
            </td>
            <td>
               </td>
            <td>
            </td>
        </tr>
        <tr>
            <td style="width: 175px" class="partext">
                Programme &nbsp;:</td>
            <td class="partext" colspan="3">
                <asp:TextBox ID="name" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 175px; height: 21px" class="partext">
                Intake Capacity :</td>
            <td style="height: 21px" class="partext">
                <asp:TextBox ID="desig" runat="server" Width="519px"></asp:TextBox></td>
            <td style="height: 21px" class="partext">
                </td>
            <td style="height: 21px">
                </td>
        </tr>
        <tr>
            <td style="width: 175px; height: 21px" class="partext">
                Duration :</td>
            <td style="height: 21px" class="partext">
                <asp:TextBox ID="quali" runat="server" Width="518px"></asp:TextBox></td>
            <td style="height: 21px" class="partext">
                </td>
            <td style="height: 21px">
                </td>
        </tr>
        <tr>
            <td style="width: 175px; height: 21px" class="partext">
                Qualifications :</td>
            <td style="height: 21px" class="partext" colspan="3">
                <asp:TextBox ID="contact" runat="server" Width="429px"></asp:TextBox></td>
        </tr>
       <tr>
           <td class="partext" style="width: 175px; height: 21px">
               Admission Scheme :</td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:TextBox ID="email" runat="server" Width="429px"></asp:TextBox></td>
       </tr>
       <tr>
           <td class="partext" style="width: 175px; height: 21px">
               <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:Button ID="btupdate" runat="server" Text="Update" Width="102px" /></td>
       </tr>
    </table>
</asp:Content>

