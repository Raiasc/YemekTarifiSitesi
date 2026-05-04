using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class TarifOnerDetay : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["id"];
            if (!IsPostBack)
            {
                // 1. Önerilen Tarif Bilgilerini Getir
                SqlCommand komut = new SqlCommand("Select * From Tbl_Tarifler where tarifID=@p1", bgl.baglanti());
                komut.Parameters.AddWithValue("@p1", id);
                SqlDataReader dr = komut.ExecuteReader();
                string gelenTipId = "";

                while (dr.Read())
                {
                    txtTarifAd.Text = dr["tarifAd"].ToString();
                    txtMalzemeler.Text = dr["tarifMalzeme"].ToString();
                    txtYapilis.Text = dr["tarifYapilis"].ToString();
                    txtOneren.Text = dr["tarifSahip"].ToString();
                    txtMail.Text = dr["tarifSahipMail"].ToString();
                    txtResim.Text = dr["tarifResim"].ToString();
                    Image1.ImageUrl = dr["tarifResim"].ToString();
                    gelenTipId = dr["YemekTipId"].ToString(); // Veritabanındaki Tip ID'si
                }
                bgl.baglanti().Close();

                // 2. Kategorileri Doldur (Çorba, Et yemeği vb.)
                SqlCommand komutKategori = new SqlCommand("Select * From Tlb_Kategoriler", bgl.baglanti());
                SqlDataReader drKategori = komutKategori.ExecuteReader();
                DropDownList1.DataTextField = "kategoriAd";
                DropDownList1.DataValueField = "kategoriID";
                DropDownList1.DataSource = drKategori;
                DropDownList1.DataBind();
                bgl.baglanti().Close();

                // 3. Yemek Tiplerini Doldur (Sporcu, Diyet vb. - Senin yeni tablon)
                SqlCommand komutTip = new SqlCommand("Select * From Tbl_YemekTipleri", bgl.baglanti());
                SqlDataReader drTip = komutTip.ExecuteReader();
                drpYemekTipi.DataTextField = "YemekTipAd";
                drpYemekTipi.DataValueField = "YemekTipId";
                drpYemekTipi.DataSource = drTip;
                drpYemekTipi.DataBind();
                bgl.baglanti().Close();

                // Kullanıcının seçtiği tipi listede otomatik işaretle
                if (!string.IsNullOrEmpty(gelenTipId) && drpYemekTipi.Items.FindByValue(gelenTipId) != null)
                {
                    drpYemekTipi.SelectedValue = gelenTipId;
                }
            }
        }

        protected void btnOnayla_Click(object sender, EventArgs e)
        {
            // Gonderen Kullanıcı ID'sini bul
            string gonderenId = "";
            SqlCommand komutIdBul = new SqlCommand("Select KullaniciId From Tbl_Tarifler where tarifID=@p1", bgl.baglanti());
            komutIdBul.Parameters.AddWithValue("@p1", id);
            SqlDataReader drId = komutIdBul.ExecuteReader();
            if (drId.Read()) { gonderenId = drId["KullaniciId"].ToString(); }
            bgl.baglanti().Close();

            // 1. Onayla ve Yemekler Tablosuna Aktar
            SqlCommand komutEkle = new SqlCommand("insert into Tlb_Yemekler (yemekAd, yemekMalzeme, yemekTarif, kategoriID, yemekResmi, KullaniciId, YemekTipId) values (@p1, @p2, @p3, @p4, @p5, @p6, @p7)", bgl.baglanti());
            komutEkle.Parameters.AddWithValue("@p1", txtTarifAd.Text);
            komutEkle.Parameters.AddWithValue("@p2", txtMalzemeler.Text);
            komutEkle.Parameters.AddWithValue("@p3", txtYapilis.Text);
            komutEkle.Parameters.AddWithValue("@p4", DropDownList1.SelectedValue);
            komutEkle.Parameters.AddWithValue("@p5", txtResim.Text);
            // Eğer gonderenId boşsa veritabanındaki KullaniciId alanına SQL'in boş değeri olan DBNull gönderilir; 
            // Eğer gonderenId doluysa (bir kullanıcıya aitse) o ID veritabanına kaydedilir.
            komutEkle.Parameters.AddWithValue("@p6", string.IsNullOrEmpty(gonderenId) ? (object)DBNull.Value : gonderenId);
            komutEkle.Parameters.AddWithValue("@p7", drpYemekTipi.SelectedValue); // Dinamik ID gönderiliyor
            komutEkle.ExecuteNonQuery();

            // 2. Tarifin durumunu Onaylandı (1) yap
            SqlCommand komutGuncelle = new SqlCommand("Update Tbl_Tarifler Set tarifOnay=1 where tarifID=@p1", bgl.baglanti());
            komutGuncelle.Parameters.AddWithValue("@p1", id);
            komutGuncelle.ExecuteNonQuery();

            // 3. Kategori adet sayısını artır
            SqlCommand komutAdet = new SqlCommand("Update Tlb_Kategoriler Set kategoriAdet=kategoriAdet+1 where kategoriID=@p1", bgl.baglanti());
            komutAdet.Parameters.AddWithValue("@p1", DropDownList1.SelectedValue);
            komutAdet.ExecuteNonQuery();

            bgl.baglanti().Close();
            Response.Redirect("Tarifler.aspx");
        }

        protected void btnReddet_Click(object sender, EventArgs e)
        {
            SqlCommand sil = new SqlCommand("Delete From Tbl_Tarifler where tarifID=@p1", bgl.baglanti());
            sil.Parameters.AddWithValue("@p1", id);
            sil.ExecuteNonQuery();
            bgl.baglanti().Close();
            Response.Write("<script>alert('Tarif reddedildi ve silindi!'); window.location='Tarifler.aspx';</script>");
        }
    }
}