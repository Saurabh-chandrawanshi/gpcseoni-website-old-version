
Partial Class printlist
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Response.Buffer = True
        Response.Cache.SetCacheability(HttpCacheability.NoCache)
        Response.ExpiresAbsolute = DateTime.Now().AddDays(-1)
Response.Expires = -1500        
Response.CacheControl = "private"' Response.CacheControl = "no-store"
     '   Response.CacheControl = "must-revalidate"
Response.AddHeader("Pragma", "no-cache")
        Response.CacheControl = "no-cache"
        If (Session("user") = "") Or (Server.HtmlEncode(Request.Cookies("FIXATION").Value) <> Session("FIXATION")) Then
            Response.Redirect("login.aspx")
        End If
        Dim obj As New clsmain
        Dim qry As String = "SELECT     id, pno 'PageNo', sno 'SrNo.', firmname 'Name of Firm', items 'Item and Details', qty 'Qty', lbname 'Lab_Name', cost 'Cost', qty*cost 'Total Cost', pyear 'Purch_Year', shtype 'Type', useunuse 'Status', remark 'Remark' FROM products where depart='" & Session("dprt") & "'"
        obj.FillGrid(qry, GridView2)
        
    End Sub
End Class
