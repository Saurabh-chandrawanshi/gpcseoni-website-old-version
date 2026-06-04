<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" ValidateRequest="false" CodeFile="edit_events.aspx.vb" Inherits="edit_events" title="Untitled Page" %>
<%@ Register Assembly="FredCK.FCKeditorV2" Namespace="FredCK.FCKeditorV2" TagPrefix="FCKeditorV2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table style="width: 100%">
        <tr>
            <td>
            <span id="Output"  runat="server"  visible="true"></span>
<FCKeditorV2:FCKeditor ID="FCKeditor1" runat="server" BasePath=""  FullPage="true" Height="300px" ToolbarSet="" >
			</FCKeditorV2:FCKeditor>
            </td>
        </tr>
        <tr>
            <td style="width: 100px">
                <asp:Button ID="Button1" runat="server" Text="Update" Width="77px" />
                <input name="all_csrf" type="hidden" value="<%=dcsrfcode()%>" /></td>
        </tr>
    </table>
</asp:Content>

