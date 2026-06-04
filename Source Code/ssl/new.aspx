<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" enableViewState="false" ValidateRequest="false" CodeFile="new.aspx.vb" Inherits="new1" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <table style="width: 100%">
        <tr>
            <td style="width: 232px" class="head1" colspan="">
                New Item Entry -</td>
            <td>
            </td>
            <td>
               </td>
            <td>
            </td>
        </tr>
    
        <tr>
            <td style="width: 232px" class="partext">
                Page No. :</td>
            <td class="partext">
                <asp:TextBox ID="pno" runat="server"></asp:TextBox></td>
            <td class="partext">
                Sr. No.:</td>
            <td class="partext">
                <asp:TextBox ID="sno" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px" class="partext">
                Firm Name :</td>
            <td class="partext" colspan="3">
                <asp:TextBox ID="firm" runat="server" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Item Name &amp; Description :</td>
            <td style="height: 21px" class="partext" colspan="3">
                <asp:TextBox ID="item" runat="server" TextMode="MultiLine" Width="522px"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Quanity :</td>
            <td style="height: 21px" class="partext">
                <asp:TextBox ID="qty" runat="server"></asp:TextBox></td>
            <td style="height: 21px" class="partext">
                Purchase Year :</td>
            <td style="height: 21px">
                <asp:TextBox ID="pyear" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Price :</td>
            <td style="height: 21px" class="partext">
                <asp:TextBox ID="cost" runat="server"></asp:TextBox></td>
            <td style="height: 21px" class="partext">
                Type :</td>
            <td style="height: 21px">
                <asp:TextBox ID="stype" runat="server"></asp:TextBox></td>
        </tr>
        <tr>
            <td style="width: 232px; height: 21px" class="partext">
                Usable/Unusable :</td>
            <td style="height: 21px" class="partext" >
                <asp:TextBox ID="use1" runat="server"></asp:TextBox></td>
             <td style="height: 21px" class="partext">
                Lab Name :</td>
            <td style="height: 21px">
                <asp:TextBox ID="lbname" runat="server"></asp:TextBox></td>    
        </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
                Remark :</td>
           <td class="partext" colspan="3" style="height: 21px">
                <asp:TextBox ID="remark" runat="server" Width="606px"></asp:TextBox></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
           <input TYPE="hidden" NAME="all_csrf" VALUE="<%=dcsrfcode()%>">
           </td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label></td>
       </tr>
       <tr>
           <td class="partext" style="width: 232px; height: 21px">
           </td>
           <td class="partext" colspan="3" style="height: 21px">
               <asp:Button ID="btnsave" runat="server" Text="Save" Width="102px" /></td>
       </tr>
    </table>
</asp:Content>

