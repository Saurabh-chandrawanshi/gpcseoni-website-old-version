
Partial Class alumlist
    Inherits System.Web.UI.Page
    Protected Sub Page_Init(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Init
        ViewStateUserKey = Session.SessionID
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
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
        Dim obj As New clsmain
        Dim csrf2 = Request.QueryString.Item("csrf")
        Dim pid = Request.QueryString.Item("pid2")
        If pid <> "" Then
            'MsgBox(csrf2 & " - " & Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) & " - " & Session("list_ccsrf"))
            If csrf2 = Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) And csrf2 = Session("list_ccsrf") Then
                'Dim qry1 As String = "DELETE FROM products where depart='" & Session("dprt") & "' and master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & pid & "'"
                Dim qry1 As String = "DELETE FROM alum where master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & pid & "'"
                If obj.FireIns_upd_delete_qry(qry1) = True Then
                    Response.Redirect("alumlist.aspx")
                End If

            End If
        End If

        Dim qry As String = "SELECT master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id))) as id, name 'Name', email 'Email', phone 'Phone', jobtitle 'JobTitle',pyear 'Passing_Year',city 'City',addr 'Address',Status  FROM alum order by status"
        obj.FillGrid(qry, GridView2)
        Try
            Dim i
            GridView2.HeaderRow.Cells(2).Visible = False
            For i = 0 To GridView2.Rows.Count
                GridView2.Rows(i).Cells(2).Visible = False
                GridView2.Rows(i).Cells(2).Visible = False
            Next
        Catch ex As Exception

        End Try
    End Sub
End Class
