using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace WebApplication1
{
    public partial class LoginPage : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // --- YÖNETİCİ (ADMİN) GİRİŞ BUTONU ---
        protected void BtnAdminGiris_Click(object sender, EventArgs e)
        {
            SqlCommand komut = new SqlCommand("Select * From Tbl_Yonetici where yoneticiAd=@p1 and yoneticiSifre=@p2", bgl.baglanti());
            komut.Parameters.AddWithValue("@p1", TxtAdminAd.Text);
            komut.Parameters.AddWithValue("@p2", TxtAdminSifre.Text);
            SqlDataReader dr = komut.ExecuteReader();

            if (dr.Read())
            {
                Session["Yonetici"] = dr["yoneticiAd"].ToString();
                // Veritabanında YoneticiYetki sütununun olduğundan emin ol
                if (dr["YoneticiYetki"] != DBNull.Value)
                    Session["YoneticiYetki"] = dr["YoneticiYetki"].ToString();

                Response.Redirect("KullanicilariDuzenle.aspx");
            }
            else
            {
                Response.Write("<script>alert('Hatalı Yönetici Bilgileri!');</script>");
            }
            bgl.baglanti().Close();
        }

        // --- MİSAFİR GİRİŞİ ---
        protected void lnkMisafir_Click(object sender, EventArgs e)
        {
            Session["KullaniciId"] = null;
            Session["IsGuest"] = true;
            Session["KullaniciAdSoyad"] = "Ziyaretçi";
            Response.Redirect("Anasayfa.aspx");
        }

        // --- STANDART KULLANICI GİRİŞ BUTONU ---
        protected void BtnUserGiris_Click(object sender, EventArgs e)
        {
            // Tasarımdaki ID'ler: TxtUserMail ve TxtUserSifre
            SqlCommand komut = new SqlCommand("Select * From Tbl_Kullanici Where KullaniciEposta=@p1 and KullaniciSifre=@p2 and KullaniciOnay=1", bgl.baglanti());

            komut.Parameters.AddWithValue("@p1", TxtUserMail.Text);
            komut.Parameters.AddWithValue("@p2", TxtUserSifre.Text);

            SqlDataReader dr = komut.ExecuteReader();

            if (dr.Read())
            {
                // Session atamaları
                Session["KullaniciId"] = dr["KullaniciId"].ToString();
                Session["KullaniciMail"] = dr["KullaniciEposta"].ToString();
                Session["KullaniciAdSoyad"] = dr["KullaniciAdSoyad"].ToString();
                Session["IsGuest"] = false;

                Response.Redirect("Anasayfa.aspx");
            }
            else
            {
                // Hata mesajı
                Response.Write("<script>alert('Hatalı E-posta, Şifre veya Onaylanmamış Hesap!');</script>");
            }

            bgl.baglanti().Close();
        }
    }
}