
Partial Class staffnew
    Inherits System.Web.UI.Page
    Dim obj As New clsmain
    Dim qurey As String
    Protected Sub btsave_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnsave.Click
        Dim all_csrf = Me.Request.Form("all_csrf")
        Try
            Dim s_all_csrf = Session("all_ccsrf")
            'Dim c_all_csrf = Server.HtmlEncode(Request.Cookies("all_ccsrf").Value)
            If all_csrf = s_all_csrf Then
                If name.Text = "" Or desig.Text = "" Or quali.Text = "" Or contact.Text = "" Or email.Text = "" Then
                    Label1.Text = "All Fields are Require"
                Else
                    Dim query As String = "Insert into staff(name, desig, qual, contact, email, depart) values('" & Trim(name.Text) & "','" & Trim(desig.Text) & "','" & Trim(quali.Text) & "','" & _
                                                 Trim(contact.Text) & "','" & Trim(email.Text) & "','" & Session("dprt") & "')"
                    'MsgBox(query)
                    If obj.FireIns_upd_delete_qry(query) = True Then
                        Response.Redirect("stafflist.aspx")
                    End If
                End If
            End If
        Catch ex As Exception
        End Try

    End Sub
    Public Function dcsrfcode()
        ' store_log(Request.ServerVariables("REMOTE_ADDR"),Dns.GetHostByAddres(ipAddress__1).HostName,Server.MapPath("visitors.log"),Request.Url.ToString())
        Dim ccsrf
        ccsrf = obj.RandomString(10)

        Try
            'Response.Cookies("all_ccsrf").Value = ccsrf
            Session("all_ccsrf") = ccsrf
        Catch ex As Exception
        End Try
        'MsgBox(ccsr)
        Return ccsrf
    End Function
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
    End Sub
End Class
