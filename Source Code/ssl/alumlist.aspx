<%@ Page Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false"  EnableViewState="false" ValidateRequest="false" CodeFile="alumlist.aspx.vb" Inherits="alumlist" title="Untitled Page" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<a href="printalum.aspx" target="_blank"><b>Print Alumni</b></a>
    &nbsp;<asp:GridView ID="GridView2" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" Width="100%" CssClass="partext">
        <Columns>
            <asp:TemplateField HeaderText="Edit">
            <ItemTemplate>
                  <a href="editaalum.aspx?pid=<%#Eval("id")%>"><asp:Image ID="Image1" runat="server" ImageUrl="edit.gif" /></a>
            </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Delete">
            <ItemTemplate>
                <%--<a href="alumlist.aspx?pid=<%#Eval("id")%>"  OnClick="return confirm('Are you sure you want to delete this distribution?');"><asp:Image ID="Image1" runat="server" ImageUrl="drop.jpg" /></a>--%>
                <a onClick="DelLink('alumlist.aspx?pid=<%#Eval("id")%>','del_form','GET','<%#Eval("id")%>','');" href="#"><asp:Image ID="Image2" runat="server" ImageUrl="drop.jpg" /></a>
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

