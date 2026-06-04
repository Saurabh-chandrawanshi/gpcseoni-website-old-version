Imports System
Imports System.Data
Imports System.Configuration
Imports System.Collections
Imports System.Web
Imports System.Web.Security
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports System.Web.UI.WebControls.WebParts
Imports System.Web.UI.HtmlControls

Imports System.Drawing
Imports System.Drawing.Drawing2D
Imports System.Drawing.Text
Imports system.Drawing.Imaging
Partial Class CaptchaImage
    Inherits System.Web.UI.Page
    Private Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs)
        'Dim objBMP As Bitmap = New System.Drawing.Bitmap(60, 20)
        'Dim objGraphics As Graphics = System.Drawing.Graphics.FromImage(objBMP)
        'objGraphics.Clear(Color.Green)
        'objGraphics.TextRenderingHint = TextRenderingHint.AntiAlias
        ' '' Configure font to use for text
        'Dim objFont As New Font("Arial", 8, FontStyle.Bold)
        'Dim randomStr As String = ""
        'Dim myIntArray As Integer() = New Integer(4) {}
        'Dim x As Integer
        ''That is to create the random # and add it to our string 
        'Dim autoRand As New Random()
        'For x = 0 To 4
        '    myIntArray(x) = System.Convert.ToInt32(autoRand.[Next](0, 9))
        '    randomStr += (myIntArray(x).ToString())
        'Next
        ''This is to add the string to session cookie, to be compared later
        'Session.Add("randomStr", randomStr)
        ' '' Write out the text
        'objGraphics.DrawString(randomStr, objFont, Brushes.White, 3, 3)
        ' '' Set the content type and return the image
        'Response.ContentType = "image/GIF"
        'objBMP.Save(Response.OutputStream, System.Drawing.Imaging.ImageFormat.Gif)
        'objFont.Dispose()
        'objGraphics.Dispose()
        'objBMP.Dispose()

        Dim ImageWidth As Integer = 103
        ' 150 with source text
        Dim ImageHeight As Integer = 33
        Dim Words As String() = {"mJyUb5", "KiR6yJ", "z9dTY9", "hjUtY6", "HTnJy4", "hyK9bh", _
         "u975hK", "45MhuF", "uytdH6", "p9R7g3", "utFKu8", "8f456K", _
         "hJgYu5", "jIgRA5t", "rA78Je", "58yU4K", "HuLL3Y"}
        Dim MyRand As New Random()
        Dim RandomMunber As Integer = MyRand.[Next](0, Words.Length - 1)
        Session("cIaptTchaS") = Words(RandomMunber).ToString()
        Dim TextToCreate As String = Session("cIaptTchaS").ToString()


        Dim ObjBrush As Brush = Brushes.Black
        Dim myBrush As New HatchBrush(HatchStyle.Percent05, Color.DarkGreen, Color.White)
        Dim myPen As New Pen(myBrush, 3)
        Dim ObjFont As New Font("Century", 18, FontStyle.Regular)
        'Font ObjFontCopyright = new Font("Tahoma", 8, FontStyle.Regular);

        Dim ObjBitmap As New Bitmap(ImageWidth, ImageHeight)
        Dim ObjGraphics As Graphics = Graphics.FromImage(ObjBitmap)

        'ObjGraphics.Clear(Color.White);

        ObjGraphics.FillRectangle(myBrush, 0, 0, ImageWidth, ImageHeight)
        'ObjGraphics.DrawLine(myPen, 1, ImageHeight - 20, ImageWidth - 5, ImageHeight - 12);
        'ObjGraphics.DrawLine(myPen, 1, ImageHeight - 10, ImageWidth - 5, ImageHeight - 2);

        ObjGraphics.DrawString(TextToCreate, ObjFont, ObjBrush, 1, 1)
        'ObjGraphics.DrawString("source : mywebsitename.com", ObjFontCopyright, ObjBrush, 1, 29);
        ObjGraphics.SmoothingMode = SmoothingMode.AntiAlias
        ObjGraphics.TextRenderingHint = System.Drawing.Text.TextRenderingHint.AntiAliasGridFit
        'SizeF mySize = ObjGraphics.MeasureString(TextToCreate, ObjFont);

        Response.ContentType = "image/jpeg"
        ObjBitmap.Save(Response.OutputStream, System.Drawing.Imaging.ImageFormat.Jpeg)
        ObjGraphics.Dispose()
        ObjBitmap.Dispose()
        myPen.Dispose()
        ObjFont.Dispose()

    End Sub
End Class
