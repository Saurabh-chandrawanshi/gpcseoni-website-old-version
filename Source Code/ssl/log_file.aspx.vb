
Partial Class log_file
    Inherits System.Web.UI.Page
    Dim obj As New clsmain
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        'MsgBox(Server.HtmlEncode(Request.Cookies("FIXATION").Value) & "=" & Session("FIXATION"))
        If (Session("user") = "") Or (Server.HtmlEncode(Request.Cookies("FIXATION").Value) <> Session("FIXATION")) Then
            Response.Redirect("login.aspx")
        End If
        Response.Buffer = True
        Response.Cache.SetCacheability(HttpCacheability.NoCache)
        Response.ExpiresAbsolute = DateTime.Now().AddDays(-1)
Response.Expires = -1500        
Response.CacheControl = "private"' Response.CacheControl = "no-store"
     '   Response.CacheControl = "must-revalidate"
Response.AddHeader("Pragma", "no-cache")
        Response.CacheControl = "no-cache"
        

        Dim qry As String = "SELECT id 'Log_ID', REMOTE_ADDR, dt 'Date_Time', status 'Status', url 'URL'  FROM log order by id desc"
        obj.FillGrid(qry, GridView2)
        Try
            Dim i
            GridView2.HeaderRow.Cells(2).Visible = True
            For i = 0 To GridView2.Rows.Count
                GridView2.Rows(i).Cells(2).Visible = True
                GridView2.Rows(i).Cells(2).Visible = True
            Next
        Catch ex As Exception

        End Try


    End Sub

End Class
