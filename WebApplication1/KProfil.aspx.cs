using System;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class KProfil : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciId"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }

            if (!IsPostBack)
            {
                string kid = Session["KullaniciId"].ToString();
                lblKullanici.Text = Session["KullaniciAdSoyad"].ToString();
                lblMail.Text = Session["KullaniciMail"].ToString();
                VerileriDoldur(kid);
            }
        }

        void VerileriDoldur(string id)
        {
            // 1. Yemekler (tlb_yemekler tablosunda sadece işlemi yapan kullanıcıya ait kayıtları getirir.)
            SqlCommand cmdYemek = new SqlCommand("Select yemekAd, yemekTarih From Tlb_Yemekler where KullaniciId=@p1", bgl.baglanti());
            cmdYemek.Parameters.AddWithValue("@p1", id);
            rptYemekler.DataSource = cmdYemek.ExecuteReader();
            rptYemekler.DataBind();
            bgl.baglanti().Close();

            // 2. Yorumlar (kullanicinin hangi yemeğe yorum yaptığını görmek icin 2 tablo yemekIdlerine göre birleştirip yemek ad ve yorum icerik degerlerini çekiyor.)
            SqlCommand cmdYorum = new SqlCommand("SELECT Tlb_Yemekler.yemekAd, Tbl_Yorumlar.yorumIcerik FROM Tbl_Yorumlar INNER JOIN Tlb_Yemekler ON Tbl_Yorumlar.yemekID = Tlb_Yemekler.yemekID WHERE Tbl_Yorumlar.KullaniciId=@p1", bgl.baglanti());
            cmdYorum.Parameters.AddWithValue("@p1", id);
            rptYorumlar.DataSource = cmdYorum.ExecuteReader();
            rptYorumlar.DataBind();
            bgl.baglanti().Close();

            // 3. Tarif Önerileri (kullanicinin hangi tarife önerisi yaptığını görmek icin 2 tablo tarifIdlerine göre birleştirip tarif ad ve onay durum degerlerini çekiyor.)
            SqlCommand cmdOneri = new SqlCommand("Select tarifAd, tarifOnay From Tbl_Tarifler where KullaniciId=@p1", bgl.baglanti());
            cmdOneri.Parameters.AddWithValue("@p1", id);
            rptOneriler.DataSource = cmdOneri.ExecuteReader();
            rptOneriler.DataBind();
            bgl.baglanti().Close();

            // 4. Mesaj Durumları (kullanicinin hangi mesajlara sahip olduğunu görmek icin 2 tablo mesajIdlerine göre birleştirip mesaj baslik ve mesaj durum degerlerini çekiyor.)
            SqlCommand cmdMesaj = new SqlCommand("Select MesajBaslik, MesajDurum From Tbl_Mesajlar where KullaniciId=@p1", bgl.baglanti());
            cmdMesaj.Parameters.AddWithValue("@p1", id);
            rptMesajlar.DataSource = cmdMesaj.ExecuteReader();
            rptMesajlar.DataBind();
            bgl.baglanti().Close();
        }

        // --- Panel Kontrolleri ---

        protected void btnYemekAc_Click(object sender, EventArgs e) { pnlYemekler.Visible = true; }
        protected void btnYemekKapat_Click(object sender, EventArgs e) { pnlYemekler.Visible = false; }

        protected void btnYorumAc_Click(object sender, EventArgs e) { pnlYorumlar.Visible = true; }
        protected void btnYorumKapat_Click(object sender, EventArgs e) { pnlYorumlar.Visible = false; }

        protected void btnOneriAc_Click(object sender, EventArgs e) { pnlOneriler.Visible = true; }
        protected void btnOneriKapat_Click(object sender, EventArgs e) { pnlOneriler.Visible = false; }

        protected void btnMesajAc_Click(object sender, EventArgs e) { pnlMesajlar.Visible = true; }
        protected void btnMesajKapat_Click(object sender, EventArgs e) { pnlMesajlar.Visible = false; }
    }
}