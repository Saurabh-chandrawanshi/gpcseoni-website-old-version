<%@ Page Language="VB" EnableViewState="False" %>
<%@ Import Namespace = "System.Data" %>
<%@ Import Namespace = "System.Data.SQLClient" %>
<script  runat="server">
Dim obj As New clsmain
    Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
       dim qry,content
	    qry = "Select matter from pagemat where pageid='notice'"
        content = obj.getOnecolumn(qry)
        'MyMessage.InnerHtml = contents
        Response.Write("<marquee scrollamount=3 direction=up  onMouseOver='stop();' onMouseOut='start();' height='110px'>")
        Response.Write(content)
        Response.Write("</marquee>")
    End Sub
</script>

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title>Untitled Page</title>
</head>
<body>
<form id="form1" runat="server">
      
      </form>
</body>
</html>
