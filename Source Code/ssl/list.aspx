<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" ValidateRequest="false" CodeFile="list.aspx.vb" Inherits="list" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<a href="new.aspx"><b>Add New</b></a>  | <a href="printlist.aspx" target="_blank"><b>Print Stock List</b></a> 
    &nbsp;<asp:GridView ID="GridView2" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" CssClass="partext">
        <Columns>
            <asp:TemplateField HeaderText="Edit">
            <ItemTemplate>
                                <a href="edit.aspx?pid=<%#Eval("id1")%>"><asp:Image ID="Image1" runat="server" ImageUrl="edit.gif" /></a>
                            </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Delete">
            <ItemTemplate>
            <%--<a href="list.aspx?pid=<%#Eval("id1")%>"  OnClick="return confirm('Are you sure you want to delete this distribution?');"><asp:Image ID="Image1" runat="server" ImageUrl="drop.jpg" /></a>--%>
            <a onClick="DelLink('list.aspx?pid=<%#Eval("id1")%>','del_form','GET','<%#Eval("id1")%>','');" href="#"><asp:Image ID="Image2" runat="server" ImageUrl="drop.jpg" /></a>
            
                            </ItemTemplate>
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <RowStyle BackColor="#E3EAEB" />
        <EditRowStyle BackColor="#7C6F57" />
        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <AlternatingRowStyle BackColor="White" />
    </asp:GridView>
    <asp:AccessDataSource ID="accdata" runat="server"></asp:AccessDataSource>
</asp:Content>

