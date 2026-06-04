
Partial Class chpass
    Inherits System.Web.UI.Page
    Dim cpass As String
    Dim obj As New clsmain
    Dim oldp, newp, rtp As String
    Dim done
    Protected Sub Page_Init(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Init
        ViewStateUserKey = Session.SessionID
    End Sub
    Private Sub passshift()

        cpass = obj.getOnecolumn("Select pass2 from user1 where userid='" & Trim(Session("user")) & "'")
        Dim query As String = "update user1 set pass3='" & cpass & "' where userid='" & Trim(Session("user")) & "'"
        obj.FireIns_upd_delete_qry(query)

        cpass = obj.getOnecolumn("Select pass1 from user1 where userid='" & Trim(Session("user")) & "'")
        query = "update user1 set pass2='" & cpass & "' where userid='" & Trim(Session("user")) & "'"
        obj.FireIns_upd_delete_qry(query)

        cpass = obj.getOnecolumn("Select pass from user1 where userid='" & Trim(Session("user")) & "'")
        query = "update user1 set pass1='" & cpass & "' where userid='" & Trim(Session("user")) & "'"
        obj.FireIns_upd_delete_qry(query)

    End Sub
    Private Sub ChangePassword()

        If Trim(oldp) <> "" And Trim(newp) <> "" And Trim(newp) = Trim(rtp) Then

            Dim query As String = "update user1 set pass='" & Trim(newp) & "' where userid='" & Trim(Session("user")) & "'"
            If obj.FireIns_upd_delete_qry(query) = True Then
                Label1.Text = "Your Password Change..."
            End If
        End If

    End Sub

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
        'btnchange.Attributes.Add("onclick", "javascript:chkpass();")
    End Sub

    Protected Sub Submit1_ServerClick(ByVal sender As Object, ByVal e As System.EventArgs) Handles Submit1.ServerClick
        'MsgBox(newpass.Text)
        'MsgBox(rtpass.Text)
        Dim pass1, pass2, pass3 As String

        oldp = Trim(Me.Request.Form("oldpass"))
        newp = Trim(Me.Request.Form("newpass"))
        rtp = Trim(Me.Request.Form("rtpass"))

        Dim pattern As Regex = New Regex("[^a-zA-Z0-9]")
        'MsgBox(pattern.IsMatch(newpass.Value))
        If done <> 1 Then
            If oldp <> "" And Trim(newp) = Trim(rtp) And Trim(newp) <> "" And Trim(newp) <> Trim(oldp) Then
                cpass = obj.getOnecolumn("Select pass from user1 where userid='" & Trim(Session("user")) & "'")
                If Trim(cpass) = Trim(oldp) Then
                    pass1 = obj.getOnecolumn("Select pass1 from user1 where userid='" & Trim(Session("user")) & "'")
                    pass2 = obj.getOnecolumn("Select pass2 from user1 where userid='" & Trim(Session("user")) & "'")
                    pass3 = obj.getOnecolumn("Select pass3 from user1 where userid='" & Trim(Session("user")) & "'")
                    If (Trim(newp) = pass1 Or Trim(newp) = pass2 Or Trim(newp) = pass3) Then
                        Label1.Text = "Your Password Match with your recent password. Please Try Again!!!"
                    Else
                        Call passshift()
                        Call ChangePassword()
                        Label1.Text = "Password changed."
                        done = 1
                    End If
                Else
                    Label1.Text = "Old Password not Match."
                End If
            End If
        End If
    End Sub
End Class
