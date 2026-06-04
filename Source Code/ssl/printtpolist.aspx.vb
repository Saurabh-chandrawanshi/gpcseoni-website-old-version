
Partial Class printtpolist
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
        Dim qry As String = "SELECT id, rno 'RNo', sname 'Name', fname 'F_Name', dob 'DOB', branch 'Branch', sem 'Semester', per10 '10_Per', per12 '12_Per', perdip 'Dip_Per',mobile 'Mobile',phone 'Phone', email 'Email ID' FROM tpo"
        obj.FillGrid(qry, GridView2)
    End Sub
End Class
