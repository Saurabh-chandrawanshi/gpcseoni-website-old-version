Imports Microsoft.VisualBasic
Imports System
Imports System.Data.SqlClient
Imports System.Exception
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports system.net
Imports System.Net.Dns
Imports System.Security.Cryptography
Imports System.Net.Mail
Imports System.Configuration

Public Class clsmain
    Public con As New SqlConnection
    Public Sub store_log(ByVal strIpAddress As String, ByVal path As String, ByVal url As String, ByVal msg As String)
        ' store_log(Request.ServerVariables("REMOTE_ADDR"),Dns.GetHostByAddres(ipAddress__1).HostName,Server.MapPath("visitors.log"),Request.Url.ToString())
        Dim ipAddress__1 As String = strIpAddress
        Dim wrtr As New StreamWriter(path, True)
        Dim othermsg As String = msg
        wrtr.WriteLine(DateTime.Now.ToString() & " | " & ipAddress__1 & " | " & othermsg & " | " & url)
        wrtr.Close()
    End Sub
    
    Public Function encp_code(ByVal strChange As String) As String
        'Dim pass As Byte() = Encoding.UTF8.GetBytes(strChange)
        'Dim md5 As MD5 = New MD5CryptoServiceProvider()
        ''Dim strPassword As String = Encoding.UTF8.GetString(md5.ComputeHash(pass))
        'Dim strPassword As String = Encoding.UTF8.GetString(md5.ComputeHash(pass))
        'Return strPassword
        Dim s = getOnecolumn("SELECT master.dbo.fn_varbintohexstr(HashBytes('MD5',CONVERT(varchar,'" & strChange & "'))) as t")
        Return s
        'Return getOnecolumn("SELECT master.dbo.fn_varbintohexstr(hashbytes('MD5','computer'))")
    End Function
    Public Sub smail(ByVal tomail As String, ByVal frommail As String, ByVal subj As String, ByVal msg As String)
        Dim mail As MailMessage = New MailMessage()
        mail.To.Add(tomail)
        'mail.To.Add("amit_jain_online@yahoo.com")
        mail.From = New MailAddress(frommail)
        mail.Subject = subj
        Dim Body As String = msg
        mail.Body = Body
        mail.IsBodyHtml = True
        Dim smtp As SmtpClient = New SmtpClient()
        smtp.Host = "smtp.gmail.com" 'Or Your SMTP Server Address
        smtp.Credentials = New System.Net.NetworkCredential("noreply@apsurewa.ac.in", "noreply")
        smtp.EnableSsl = True
        smtp.Send(mail)
    End Sub

    Public Sub SVTD(ByVal ddl As DropDownList, ByVal value As String, ByVal srchby As String)

        Dim i As Long = 0

        For i = 0 To ddl.Items.Count - 1
            If srchby = "text" Then
                If Trim(ddl.Items(i).Text) = value Then
                    ddl.Items(i).Selected = True
                Else
                    ddl.Items(i).Selected = False
                End If
            ElseIf srchby = "value" Then
                If ddl.Items(i).Value = value Then
                    ddl.Items(i).Selected = True
                Else
                    ddl.Items(i).Selected = False
                End If
            End If
        Next
    End Sub
    Public Function getOnecolumn(ByVal query) As String
        Call OpenConnection()

        Dim value As String = ""

        Dim cmd As New SqlCommand(query, con)

        Try
            value = cmd.ExecuteScalar
        Catch ex As Exception
        Finally
            cmd.Dispose()
        End Try
        Return value
    End Function
    Public Sub FillGrid(ByVal query As String, ByVal control As Object)
        Call OpenConnection()

        Dim cmd As New SqlCommand(query, con)

        Dim adp As New SqlDataAdapter(cmd)

        Dim ds As New Data.DataSet
        Try
            adp.Fill(ds, "temp")
        Catch ex As Exception

        End Try

        Try
            control.datasource = ds.Tables("temp")

            Dim dv As New Data.DataView(ds.Tables("temp"))


            control.datasource = dv
            control.DataBind()
        Catch ex As Exception

        End Try
    End Sub


    Public Function ReturnTable(ByVal query As String) As Data.DataTable

        Call OpenConnection()

        Dim cmd As New SqlCommand(query, con)

        Dim adp As New SqlDataAdapter(cmd)

        Dim ds As New Data.DataSet
        Try
            adp.Fill(ds, "temp")
        Catch ex As Exception

        End Try

        Try
            Return ds.Tables("temp")

        Catch ex As Exception

        End Try
    End Function

    Public Function getcolumns(ByVal query As String) As String()
        Dim value As String()
        OpenConnection()

        Dim cmd As New SqlCommand(query, con)
        Dim rst As SqlDataReader
        Dim i As Integer = 0
        Try
            rst = cmd.ExecuteReader
        Catch ex As Exception
        End Try


        Try
            ReDim Preserve value(rst.FieldCount)
            If rst.Read = True Then

                For i = 0 To rst.FieldCount - 1
                    value(i) = rst.Item(i).ToString()
                Next
            End If

        Catch ex As Exception
        Finally
            rst.Close()
            cmd.Dispose()
            con.Close()
        End Try
        Return value
    End Function
    Public Sub fillCombo(ByVal query As String, ByVal columnname As String, ByVal control As Object)
        Call OpenConnection()

        Dim cmd As New SqlCommand(query, con)

        Dim adp As New SqlDataAdapter(cmd)
        Try
            Dim ds As New Data.DataSet
            adp.Fill(ds, "temp")


            Dim dv As New Data.DataView(ds.Tables("temp"))
            control.items.clear()


            Try
                control.datasource = dv
                control.DataTextField = columnname
                control.DataBind()
                control.Items.Insert(0, "SELECT")
                'control.items(0).text = ("SELECT")


            Catch ex As Exception

            Finally
                con.Close()
                cmd.Dispose()
                adp.Dispose()
                ds.Dispose()
                dv.Dispose()
            End Try
        Catch ex As Exception
        End Try
    End Sub
    Public Function ReturnNewId(ByVal query As String) As Double
        Try
            Call OpenConnection()
            Dim cmd As New SqlCommand(query, con)
            Dim finddr As SqlDataReader
            Dim id As Long = 0
            finddr = cmd.ExecuteReader()
            Try
                If finddr.Read = True Then
                    If IsDBNull(finddr(0)) = True Then
                        id = 1
                    Else
                        id = Val(finddr(0)) + 1
                    End If
                Else
                    id = 1
                End If
            Catch ex As Exception

            Finally
                cmd.Dispose()
                finddr.Close()
            End Try
            Return id
        Catch ex As Exception
        End Try

    End Function
    Public Sub OpenConnection()
        If con.ConnectionString <> "" And con.State = System.Data.ConnectionState.Open Then
        Else
            'con.ConnectionString = "Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\datasql.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True;"
            con.ConnectionString = "server=localhost;database=datasql;uid=kuser;password=82yE6P2;"
            'con.ConnectionString = "server=localhost;database=datasql;uid=kuser;password=82yE6P2;"
            'con.ConnectionString = "server=localhost;database=datasql;uid=kuser;password=kaushal123;"
            Try
                con.Open()
            Catch ex As Exception

            End Try
        End If
    End Sub

    Public Function getMultiRows(ByVal query As String) As Collection
        Dim colarry As New Collection

        OpenConnection()

        Dim cmd As New SqlCommand(query, con)
        Dim rst As SqlDataReader
        Dim i As Integer = 0
        Dim j As Integer
        Try
            rst = cmd.ExecuteReader

            Try
                While rst.Read = True
                    Dim coll As New Collection

                    For j = 0 To rst.FieldCount - 1
                        coll.Add(rst.Item(j).ToString, rst.GetName(j).ToString)
                    Next
                    colarry.Add(coll)
                    i += 1
                End While

            Catch ex As Exception
            Finally
                rst.Close()
                cmd.Dispose()
                con.Close()
            End Try
        Catch ex As Exception
        End Try

        Return colarry
    End Function

    Public Function addrecord(ByVal query As String) As Long
        Dim id As Long = 0
        OpenConnection()
        Dim cmd As New SqlCommand(query, con)
        Try
            id = cmd.ExecuteScalar
        Catch ex As Exception
        Finally
            cmd.Dispose()
            con.Close()
        End Try
        Return id
    End Function

    Public Function getMulticolumns(ByVal cmd As SqlCommand) As Collection

        Dim coll As New Collection

        Dim value As String()
        OpenConnection()

        Dim rst As SqlDataReader
        Dim i As Integer = 0
        Try
            cmd.Connection = con
            rst = cmd.ExecuteReader
        Catch ex As Exception
        End Try

        Try
            ReDim Preserve value(rst.FieldCount)
            If rst.Read = True Then

                For i = 0 To rst.FieldCount - 1
                    coll.Add(rst.Item(i).ToString, rst.GetName(i).ToString)
                Next
            End If
        Catch ex As Exception
        Finally
            rst.Close()
            cmd.Dispose()
            con.Close()
        End Try
        Return coll
    End Function

    Public Function getMulticolumns(ByVal query As String) As Collection

        Dim coll As New Collection

        Dim value As String()
        OpenConnection()

        Dim cmd As New SqlCommand(query, con)
        Dim rst As SqlDataReader
        Dim i As Integer = 0
        Try
            rst = cmd.ExecuteReader

            Try
                ReDim Preserve value(rst.FieldCount)
                If rst.Read = True Then

                    For i = 0 To rst.FieldCount - 1

                        coll.Add(rst.Item(i).ToString, rst.GetName(i).ToString)

                        'value(i) = rst.Item(i).ToString()
                    Next
                End If
            Catch ex As Exception
            Finally
                rst.Close()
                cmd.Dispose()
                con.Close()
            End Try
        Catch ex As Exception
        End Try

        Return coll
    End Function
    Public Function FireIns_upd_delete_qry(ByVal cmd As SqlCommand) As Boolean
        Dim flg As Boolean = False
        OpenConnection()
        cmd.Connection = con

        Try
            cmd.ExecuteNonQuery()
            flg = True
        Catch ex As Exception
            HttpContext.Current.Response.Write(ex.Message)
        Finally
            cmd.Dispose()
            con.Close()
        End Try
        Return flg
    End Function
    Public Function FireIns_upd_delete_qry(ByVal query As String) As Boolean
        Dim flg As Boolean = False
        OpenConnection()
        Dim cmd As New SqlCommand(query, con)
        Try
            cmd.ExecuteNonQuery()
            flg = True
        Catch ex As Exception
        Finally
            cmd.Dispose()
            con.Close()
        End Try
        Return flg
    End Function

    Public Sub AddRecInSigTbl(ByVal query As String)
        OpenConnection()
        Dim cmd As New SqlCommand(query, con)
        Try
            cmd.ExecuteNonQuery()
        Catch ex As Exception
        Finally
            cmd.Dispose()
            con.Close()
        End Try
    End Sub
    Public Sub FillCombo(ByVal t As Object, ByVal query As String)
        Try
            Call OpenConnection()
            Dim cmd As New SqlCommand(query, con)
            Dim finddr As SqlDataReader
            finddr = cmd.ExecuteReader


            Try
                t.items.clear()
                t.Items.Insert(0, "SELECT")
                While finddr.Read = True
                    Try
                        t.Items.Add(finddr(1))
                        Dim i As Integer
                        i = t.Items.Count - 1
                        t.Items.Item(i).Value = finddr(0)
                    Catch ex As Exception
                    End Try
                End While

            Catch ex As Exception

            Finally
                finddr.Close()
                cmd.Dispose()
                con.Close()
            End Try
        Catch ex As Exception
        End Try

    End Sub


    Public Sub fillDDL(ByVal ddlBoard As DropDownList, ByVal datavalue As String, ByVal datatext As String, ByVal qry As String)
        Dim obj As New clsmain
        obj.OpenConnection()
        Try
            '        Dim qry As String = "select distinct boardalias,boardname from board_master"
            Dim cmd As New SqlCommand(qry, obj.con)
            Dim fnd As SqlDataReader
            fnd = cmd.ExecuteReader()

            ddlBoard.DataTextField = datatext '"boardname"
            ddlBoard.DataValueField = datavalue '"boardalias"
            ddlBoard.DataSource = fnd
            ddlBoard.DataBind()

            ddlBoard.Items.Insert(0, "-Select One-")
        Catch ex As Exception
        End Try
    End Sub

    Public Sub sendSms(ByVal mobileno As String, ByVal msg As String)

        Try

            If mobileno.Substring(0, 1) <> "0" Then
                mobileno = "0" & mobileno
            End If

            Dim client As WebClient = New WebClient
            Dim baseurl As String = "http://bulksms.starsmsindia.com/sendurl.asp?user=20011392&pwd=5aj2cx&mobileno=" & Trim(mobileno) & "&msgtext=" & Trim(msg) & " " ''msgtext=JaiShriRam&quot;"
            Dim data As Stream = client.OpenRead(baseurl)
            Dim reader As StreamReader = New StreamReader(data)
            Dim s As String = reader.ReadToEnd()
            data.Close()
            reader.Close()
        Catch ex As Exception
        End Try

    End Sub
    Public Function RandomString(ByVal l)
        Dim value, i, r
        Randomize()
        For i = 0 To l
            r = Int(Rnd * 62)
            If r < 10 Then
                r = r + 48
            ElseIf r < 36 Then
                r = (r - 10) + 65
            Else
                r = (r - 10 - 26) + 97
            End If
            value = value & Chr(r)
        Next
        Return value
    End Function

End Class
