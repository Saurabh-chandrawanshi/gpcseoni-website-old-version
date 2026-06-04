Partial Class MasterPage
    Inherits System.Web.UI.MasterPage
    Dim obj1 As New clsmain
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        Label1.Text = Session("user")

        If Session("user") <> "" And Session("dprt") <> "" Then
            Panel1.Visible = True
            If Session("user") = "office" Then
                Panel3.Visible = True
            End If
            Panel2.Visible = False

            If Session("user") = "tpouser" Then
                pnltpo.Visible = True
                Panel1.Visible = False
                Panel3.Visible = False

            End If

        Else
            Panel1.Visible = False
            Panel3.Visible = False
            Panel2.Visible = True
        End If
    End Sub
    Public Function csrfcode()
        ' store_log(Request.ServerVariables("REMOTE_ADDR"),Dns.GetHostByAddres(ipAddress__1).HostName,Server.MapPath("visitors.log"),Request.Url.ToString())
        Dim ccsr
        ccsr = obj1.RandomString(10)
        Try
            Response.Cookies("ccsr").Value = ccsr
            Session("ccsr") = ccsr
            'MsgBox(ccsr)
        Catch ex As Exception
        End Try
        Return ccsr
    End Function
    Public Function dcsrfcode()
        ' store_log(Request.ServerVariables("REMOTE_ADDR"),Dns.GetHostByAddres(ipAddress__1).HostName,Server.MapPath("visitors.log"),Request.Url.ToString())
        Dim ccsrf
        ccsrf = obj1.RandomString(10)

        Try
            Response.Cookies("list_ccsrf").Value = ccsrf
            Session("list_ccsrf") = ccsrf
        Catch ex As Exception
        End Try
        'MsgBox(ccsr)
        Return ccsrf
    End Function
End Class

