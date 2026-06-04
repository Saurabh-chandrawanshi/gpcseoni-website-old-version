using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;

public partial class captch : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        int ImageWidth = 125;
        int ImageHeight = 28;
        //string[] Words = { "mJyUB5", "KiR6yJ", "z9dTY9", "hjUtY6", "HTnJy4", "hyK9bh", "u975hK", "45MhuF", "uytdH6", "p9R7g3", "utFKu8", "8f456K", "hJgYu5", "jIgRA5t", "rA78Je", "58yU4K", "HuLL3Y" };
        string[] Words = { "JyU", "KiR", "dTY", "jUt", "HTn", "K9b", "u97", "5Mh", "dH6", "p9R", "utF", "8f4", "hJg", "jIg", "A78", "yU4", "HuL" };
        Random MyRand = new Random();
        Random rnd = new Random();
        int Random1 = rnd.Next(0, 9);
        int Random2 = rnd.Next(1, 9);
        int RandomMunber = MyRand.Next(0, Words.Length - 1);
        int RandomMunber2 = MyRand.Next(0, Words.Length - 1);
        //Session["Captcha"] = Words[RandomMunber].ToString() + rnd.ToString;
        Session["Captcha"] = Words[RandomMunber2].ToString() + Words[RandomMunber].ToString() + Random1.ToString();
        string TextToCreate = Session["Captcha"].ToString();


        Brush ObjBrush = Brushes.White;
        HatchBrush myBrush = new HatchBrush(HatchStyle.DarkDownwardDiagonal, Color.Wheat);
        Pen myPen = new Pen(myBrush, 3);
        Font ObjFont = new Font("Imprint MT Shadow", 18, FontStyle.Italic);


        Bitmap ObjBitmap = new Bitmap(ImageWidth, ImageHeight);
        Graphics ObjGraphics = Graphics.FromImage(ObjBitmap);

        //ObjGraphics.FillRectangle(myBrush,0,0,ImageWidth,ImageHeight);
        ObjGraphics.DrawLine(myPen, 1, ImageHeight - 20, ImageWidth - 5, ImageHeight - 12);
        ObjGraphics.DrawLine(myPen, 1, ImageHeight - 10, ImageWidth - 5, ImageHeight - 2);

        ObjGraphics.DrawString(TextToCreate, ObjFont, ObjBrush, 1, 1);
        ObjGraphics.SmoothingMode = SmoothingMode.AntiAlias;
        ObjGraphics.TextRenderingHint = System.Drawing.Text.TextRenderingHint.AntiAliasGridFit;
        //SizeF mySize = ObjGraphics.MeasureString(txtLabel.Text, ObjFont);


        Response.ContentType = "image/jpeg";
        ObjBitmap.Save(Response.OutputStream, System.Drawing.Imaging.ImageFormat.Jpeg);
        ObjGraphics.Dispose();
        ObjBitmap.Dispose();
        myPen.Dispose();
        ObjFont.Dispose();

    }
}
