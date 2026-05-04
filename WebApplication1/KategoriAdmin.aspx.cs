using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class KategoriAdmin : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";
        string islem = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Eğer oturum açılmamışsa (Giriş yapılmamışsa)
            if (Session["Yonetici"] == null)
            {
                // Kullanıcıyı giriş yapmaya zorla veya ana sayfaya at
                Response.Redirect("~/Anasayfa.aspx");
            }

            if (Page.IsPostBack == false) // Sayfa ilk defa yükleniyorsa
            {
                id = Request.QueryString["kategoriID"];
                islem = Request.QueryString["islem"];

                
                KategorileriListele();

                
                Panel2.Visible = false; // Liste kapalı başlasın
                Panel4.Visible = false; // Ekleme kapalı başlasın
            }

            
            
            if (islem == "sil")
            {
                SqlCommand komutSil = new SqlCommand("delete from Tlb_Kategoriler where kategoriID=@p1", bgl.baglanti());
                komutSil.Parameters.AddWithValue("@p1", id);
                komutSil.ExecuteNonQuery();
                bgl.baglanti().Close();

                // Silme bitince URL'deki 'sil' komutundan kurtulmak için sayfayı yenile
                Response.Redirect("KategoriAdmin.aspx");
            }
        }

        
        void KategorileriListele()
        {
            SqlCommand komut = new SqlCommand("select * from Tlb_Kategoriler", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            Repeater1.DataSource = dr; // DataList yerine Repeater bağladık
            Repeater1.DataBind();
            bgl.baglanti().Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Panel2.Visible = true; // Listeyi göster
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Panel2.Visible = false; // Listeyi gizle
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Panel4.Visible = true; // Ekleme panelini göster
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            Panel4.Visible = false; // Ekleme panelini gizle
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            
            SqlCommand komutEkle = new SqlCommand("insert into Tlb_Kategoriler (kategoriAd) values (@p1)", bgl.baglanti());
            komutEkle.Parameters.AddWithValue("@p1", TextBox1.Text);

            

            komutEkle.ExecuteNonQuery();
            bgl.baglanti().Close();

            
            Response.Redirect("KategoriAdmin.aspx");
        }
    }
}