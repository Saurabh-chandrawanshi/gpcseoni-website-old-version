
Partial Class login
    Inherits System.Web.UI.Page
    Dim obj As New clsmain
    Dim qurey, acc, acc1, rno, csrf, csrf2 As String

    Protected Sub Page_Init(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Init
        'ViewStateUserKey = Session.SessionID
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Dim randomclass As New Random
        '=== new concept ===
        If Not IsPostBack Then
            Session.Add("rno", 0)
            Session("rno") = randomclass.Next()
        End If
        If Session("rno") <= 0 Then
            Session("rno") = randomclass.Next()
        End If
        rno = Session("rno")
        'MsgBox(rno)
        btnlogin.Attributes.Add("onclick", "javascript:md5auth(" & rno & ");")
        '===================
        Response.Buffer = True
        Response.Cache.SetCacheability(HttpCacheability.NoCache)
        Response.ExpiresAbsolute = DateTime.Now().AddDays(-1)
        Response.Expires = -1500
        Response.CacheControl = "private"

        'Response.CacheControl = "no-store"
        'Response.CacheControl = "must-revalidate"       
        Response.CacheControl = "no-cache"


        ' Session("dprt") = "Computer"
        ' Response.Redirect("list.aspx")
        'Response.Write(Me.Request.Form("username"))
        acc = Me.Request.Form("acc")
        csrf = Request.QueryString.Item("csrf")
        csrf2 = Request.QueryString.Item("csrf2")
        acc1 = Request.QueryString.Item("acc2")
        'MsgBox(acc1)
        If Not IsPostBack() Then
            Try
                If csrf2 = Server.HtmlEncode(Request.Cookies("FIXATION").Value) Then
                    'MsgBox(csrf & " - " & Server.HtmlEncode(Request.Cookies("ccsr").Value) & " - " & Session("ccsr"))
                    If csrf = Server.HtmlEncode(Request.Cookies("ccsr").Value) And csrf = Session("ccsr") Then
                        If acc1 = "logout" Then
                            If Session("user") <> "" Then
                                'obj.store_log(Request.ServerVariables("REMOTE_ADDR"), Server.MapPath("users.log"), Request.Url.ToString(), "Logout by " & Session("user"))
                                Dim logqry As String = "Insert into log(REMOTE_ADDR, dt, status, url) values('" & Trim(Request.ServerVariables("REMOTE_ADDR")) & "','" & Trim(DateTime.Now.ToString()) & "','" & Trim("Logout by " & Session("user")) & "','" & Request.Url.ToString() & "')"
                                obj.FireIns_upd_delete_qry(logqry)
                                Session.RemoveAll()
                                Session("user") = ""
                                Response.Cookies.Remove("FIXATION")
                                Response.Redirect("login.aspx")
                                Label1.Text = "Logout Successfuly..."
                            End If
                        End If
                    End If
                End If
                If acc = "login" Then
                    Dim user2 = Trim(Me.Request.Form("username"))
                    Dim pass2 = Trim(Request.QueryString.Item("password"))
                    login(user2, obj.encp_code(pass2))
                End If
            Catch ex As Exception
            End Try

        End If
    End Sub
    Protected Sub btnlogin_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnlogin.Click
        If captchatxt.Text <> "" Then
            If captchatxt.Text <> Session("Captcha") Then
                Label1.Text = "Invalid Captch Code.."
            Else
                Dim strHash, hash As String
                rno = Session("rno")
                Dim str As String = rno.ToString
                strHash = System.Web.Security.FormsAuthentication.HashPasswordForStoringInConfigFile(str, "MD5")
                'strHash = obj.encp_code(str)
                hash = Request.Form("hash")
                'If Trim(hash) = Trim(LCase(strHash)) Then
                Dim user2 = Trim(TextBox1.Text)
                Dim pass2 = Trim(Trim(Password1.Value))
                'Dim pass2 = obj.encp_code(Trim(Password1.Value))
                'MsgBox(pass2)
                login(user2, pass2)
                'End If
            End If
        End If
    End Sub
    Protected Sub login(ByVal user1, ByVal pass1)
        user1 = user1.ToString.Replace("'or'1'='1", "")
        Dim obj As New clsmain
        Dim fixses, qp As String
        'Dim query As String = "select userid,pass,depart from user1 where userid='" & Trim(user1) & "' and master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,pass)))='" & pass1 & "'"
        Dim query As String = "select userid,pass,depart from user1 where userid='" & Trim(user1) & "'"
        'MsgBox(user1.ToString.IndexOf("'or'1'='1"))
        Try
            Dim colvalues As Collection = obj.getMulticolumns(query)
            'Label2.Text = pass1 & "-" & LCase(qp) & "-" & Session("rno") & Session("user")
            If colvalues.Contains("userid") = True Then
                qp = System.Web.Security.FormsAuthentication.HashPasswordForStoringInConfigFile(Session("rno") & Trim(colvalues("pass")), "MD5")
                'MsgBox(qp)
                'Label2.Text = pass1 & "-" & LCase(qp) & "-" & Session("rno") & Session("user")
                If Trim(LCase(qp)) = pass1 And Trim(colvalues("userid")) = Trim(user1) Then
                    If user1.ToString.IndexOf("'or'1'='1") < 0 Or user1.ToString.IndexOf("' or '1'='1") < 0 Then
                        Session("user") = Trim(colvalues("userid"))
                        Session("dprt") = Trim(colvalues("depart"))
                        Session("mddprt") = obj.encp_code(Session("dprt"))
                        fixses = obj.RandomString(10)
                        Response.Cookies("FIXATION").Value = fixses
                        Session("FIXATION") = fixses

                        'MsgBox(Server.HtmlEncode(Request.Cookies("FIXATION").Value) & "=" & Session("FIXATION"))
                        'obj.store_log(Request.ServerVariables("REMOTE_ADDR"), Server.MapPath("users.log"), Request.Url.ToString(), "login by " & Session("user"))
                        Dim logqry As String = "Insert into log(REMOTE_ADDR, dt, status, url) values('" & Trim(Request.ServerVariables("REMOTE_ADDR")) & "','" & Trim(DateTime.Now.ToString()) & "','" & Trim("login by " & Session("user")) & "','" & Request.Url.ToString() & "')"
                        obj.FireIns_upd_delete_qry(logqry)
                        'If Session("FIXATION") = Server.HtmlEncode(Request.Cookies("FIXATION").Value) Then
                        If Session("user") = "tpouser" Then
                            Response.Redirect("tpolist.aspx")
                        Else
                            Response.Redirect("list.aspx")
                            'End If
                        End If
                    End If
                Else
                    'obj.store_log(Request.ServerVariables("REMOTE_ADDR"), Server.MapPath("users.log"), Request.Url.ToString(), "login fail by " & user1)
                    Dim logqry As String = "Insert into log(REMOTE_ADDR, dt, status, url) values('" & Trim(Request.ServerVariables("REMOTE_ADDR")) & "','" & Trim(DateTime.Now.ToString()) & "','" & Trim("login fail by " & user1) & "','" & Request.Url.ToString() & "')"
                    obj.FireIns_upd_delete_qry(logqry)
                    Label1.Text = "Invalid User Or Password!"
                End If
            Else
                'obj.store_log(Request.ServerVariables("REMOTE_ADDR"), Server.MapPath("users.log"), Request.Url.ToString(), "login fail by " & user1)
                Dim logqry As String = "Insert into log(REMOTE_ADDR, dt, status, url) values('" & Trim(Request.ServerVariables("REMOTE_ADDR")) & "','" & Trim(DateTime.Now.ToString()) & "','" & Trim("login fail by " & user1) & "','" & Request.Url.ToString() & "')"
                obj.FireIns_upd_delete_qry(logqry)
                Label1.Text = "Invalid User Or Password!"
            End If
        Catch ex As Exception
        End Try
    End Sub
End Class