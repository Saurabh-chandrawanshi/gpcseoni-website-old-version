
Partial Class stafflist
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
        'Dim pid = Request.QueryString.Item("pid")
        Dim csrf2 = Request.QueryString.Item("csrf")
        Dim pid = Request.QueryString.Item("pid2")
        Try
            If pid <> "" Then
                'MsgBox(csrf2 & " - " & Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) & " - " & Session("list_ccsrf"))
                If csrf2 = Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) And csrf2 = Session("list_ccsrf") Then
                    Dim qry1 As String = "DELETE FROM staff where depart='" & Session("dprt") & "' and master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & pid & "'"
                    If obj.FireIns_upd_delete_qry(qry1) = True Then
                        Response.Redirect("stafflist.aspx")
                    End If
                End If
            End If
        Catch ex As Exception

        End Try
        Dim qry As String = "SELECT master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id))) as id, name 'NAME', desig 'DESIGNATION', qual 'QULIFACATION', contact 'CONTACT NO.', email 'Email ID' FROM staff where depart='" & Session("dprt") & "'"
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
