Imports System.Data
Imports System.Configuration
Imports System.Collections
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.UI.WebControls.WebParts
Imports System.Web.UI.HtmlControls
Partial Class edit_janb
    Inherits System.Web.UI.Page
    Dim obj As New clsmain
    Protected Sub Button1_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles Button1.Click
        Dim all_csrf = Me.Request.Form("all_csrf")
        Try
            Dim s_all_csrf = Session("all_ccsrf")
            'Dim c_all_csrf = Server.HtmlEncode(Request.Cookies("all_ccsrf").Value)
            If all_csrf = s_all_csrf Then
                Dim qry
                Dim mat As String
                mat = Trim(FCKeditor1.Value)
                qry = "update pagemat set matter='" & mat & "' where pageid='janbhagidari'"
                If obj.FireIns_upd_delete_qry(qry) = True Then
                    Output.InnerHtml = "Sucessfully Updated..."
                Else
                    Output.InnerHtml = "Error Not Updated..."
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
    Protected Sub Page_Load1(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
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
        Dim qry
        If Not IsPostBack() Then
            qry = "Select matter from pagemat where pageid='janbhagidari'"
            FCKeditor1.Value = obj.getOnecolumn(qry)
            '' Set the startup editor value.
            'FCKeditor1.Value = "asdfasdf"
            'FCKeditor1.Value = "<p>This is some <strong>sample text</strong>. You are using <a href=>FCKeditor</a>.</p>"
        End If
    End Sub
End Class
