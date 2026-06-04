
Partial Class list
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
Response.CacheControl = "private"

        'Response.CacheControl = "no-store"
        Response.AddHeader("Pragma", "no-cache")
        'Response.CacheControl = "must-revalidate"
        Response.CacheControl = "no-cache"
        Dim csrf2 = Request.QueryString.Item("csrf")
        Dim pid = Request.QueryString.Item("pid2")
        Try
            If pid <> "" Then
                'MsgBox(csrf2 & " - " & Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) & " - " & Session("list_ccsrf"))
                If csrf2 = Server.HtmlEncode(Request.Cookies("list_ccsrf").Value) And csrf2 = Session("list_ccsrf") Then
                    Dim qry1 As String = "DELETE FROM products where depart='" & Session("dprt") & "' and master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & pid & "'"
                    If obj.FireIns_upd_delete_qry(qry1) = True Then
                        Response.Redirect("list.aspx")
                    End If
                End If
            End If
        Catch ex As Exception

        End Try

        Dim qry As String = "SELECT master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id))) as id1, pno 'PageNo', sno 'SrNo.', firmname 'Name of Firm', items 'Item and Details', qty 'Qty', lbname 'Lab_Name', cost 'Cost', qty*cost 'Total Cost', pyear 'Purch_Year', shtype 'Type', useunuse 'Status', remark 'Remark' FROM products where depart='" & Session("dprt") & "'"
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
