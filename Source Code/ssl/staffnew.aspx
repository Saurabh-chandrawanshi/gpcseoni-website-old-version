<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" enableViewState="false" ValidateRequest="false" CodeFile="staffnew.aspx.vb" Inherits="staffnew" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style="width: 100%">
        <tr>
            <td class="head1" colspan="1" style="width: 232px">
                New Staff -</td>
            <td>
            </td>
            <td>
            </td>
            <td>
            </td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px">
                Staff Name :</td>
            <td class="partext" colspan="3">
                <asp:TextBox ID="name" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
                Designation :</td>
            <td class="partext" style="height: 21px">
                <asp:TextBox ID="desig" runat="server" Width="519px"></asp:TextBox></td>
            <td class="partext" style="height: 21px">
            </td>
            <td style="height: 21px">
            </td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
                Qualifications :</td>
            <td class="partext" style="height: 21px">
                <asp:TextBox ID="quali" runat="server" Width="518px"></asp:TextBox></td>
            <td class="partext" style="height: 21px">
            </td>
            <td style="height: 21px">
            </td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
                Contact No. :</td>
            <td class="partext" colspan="3" style="height: 21px">
                <asp:TextBox ID="contact" runat="server" Width="429px"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
                Email ID :</td>
            <td class="partext" colspan="3" style="height: 21px">
                <asp:TextBox ID="email" runat="server" Width="429px"></asp:TextBox></td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
            </td>
            <td class="partext" colspan="3" style="height: 21px">
                <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label></td>
        </tr>
        <tr>
            <td class="partext" style="width: 232px; height: 21px">
                <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
            <td class="partext" colspan="3" style="height: 21px">
                <asp:Button ID="btnsave" runat="server" Text="Save" Width="102px" /></td>
        </tr>
    </table>
</asp:Content>

