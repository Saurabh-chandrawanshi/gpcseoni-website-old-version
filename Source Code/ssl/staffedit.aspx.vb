
Partial Class staffedit
    Inherits System.Web.UI.Page
    Dim obj As New clsmain
    Dim qurey As String
    Dim pid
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
        pid = Request.QueryString.Item("pid")
        If Not IsPostBack() Then
            If pid <> "" Then
                fillvalue()
            End If

        End If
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
    Protected Sub btupdate_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btupdate.Click
        Dim all_csrf = Me.Request.Form("all_csrf")
        Try
            Dim s_all_csrf = Session("all_ccsrf")
            'Dim c_all_csrf = Server.HtmlEncode(Request.Cookies("all_ccsrf").Value)
            If all_csrf = s_all_csrf Then
                Dim query As String = "update staff set name= '" & Trim(name.Text) & "',desig='" & Trim(desig.Text) & "', qual = '" & Trim(quali.Text) & "'," & _
                " contact= '" & Trim(contact.Text) & "', email= '" & Trim(email.Text) & "' where master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & Trim(pid) & "' and depart='" & Session("dprt") & "'"
                'MsgBox(query)
                If obj.FireIns_upd_delete_qry(query) = True Then
                    Response.Redirect("stafflist.aspx")
                End If
            End If
        Catch ex As Exception
        End Try
    End Sub
    Sub fillvalue()
        qurey = "Select * from staff where master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,id)))='" & Trim(pid) & "'"
        Dim colvalues As Collection = obj.getMulticolumns(qurey)
        ''msgbox(qurey)
        If colvalues.Contains("id") = True Then
            'txtcity.Text = colvalues("city")
            desig.Text = colvalues("desig")
            quali.Text = colvalues("qual")
            email.Text = colvalues("email")
            name.Text = colvalues("name")
            contact.Text = colvalues("contact")
            btupdate.Text = "Edit"
        Else
            'Response.Redirect("")
        End If
    End Sub
End Class
