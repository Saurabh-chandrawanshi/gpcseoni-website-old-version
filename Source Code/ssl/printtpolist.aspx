<%@ Page Language="VB" AutoEventWireup="false" CodeFile="printtpolist.aspx.vb" ValidateRequest="false"  enableViewState="false" Inherits="printtpolist" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Untitled Page</title>
</head>
<body onload="window.print()" >
    <form id="form1" runat="server">
    <div>
        <asp:GridView ID="GridView2" runat="server" CellPadding="4" CssClass="partext" ForeColor="Black"
            GridLines="Horizontal" Width="100%" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px">
            <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
            <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
            <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
        </asp:GridView>
        <asp:AccessDataSource ID="accdata" runat="server"></asp:AccessDataSource>
    
    </div>
    </form>
</body>
</html>
