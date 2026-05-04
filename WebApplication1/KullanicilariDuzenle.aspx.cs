using System;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace WebApplication1
{
    public partial class KullanicilariDuzenle : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Yetki kontrolü: Session "True" veya "1" değilse admin ekleme panelini gizle
                if (!IsSuperAdmin())
                {
                    pnlAdminEkleme.Visible = false;
                }

                KullaniciGetir();
                AdminGetir();
            }
        }

        // Tasarımdaki (ASPX) butonların görünürlüğü buna bağlı
        public bool IsSuperAdmin()
        {
            // Session'daki veriyi kontrol et (Esnek kontrol: True veya 1)
            if (Session["YoneticiYetki"] == null) return false;
            string yetki = Session["YoneticiYetki"].ToString();
            return yetki == "True" || yetki == "1";
        }

        void KullaniciGetir()
        {
            SqlCommand komut = new SqlCommand("Select * From Tbl_Kullanici", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            RepeaterKullanicilar.DataSource = dr;
            RepeaterKullanicilar.DataBind();
            bgl.baglanti().Close();
        }

        void AdminGetir()
        {
            SqlCommand komut = new SqlCommand("Select * From Tbl_Yonetici", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            RepeaterAdminler.DataSource = dr;
            RepeaterAdminler.DataBind();
            bgl.baglanti().Close();
        }

        protected void btnTabKullanici_Click(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 0;
            btnTabKullanici.CssClass = "tab-btn tab-btn-active";
            btnTabAdmin.CssClass = "tab-btn";
        }

        protected void btnTabAdmin_Click(object sender, EventArgs e)
        {
            MultiView1.ActiveViewIndex = 1;
            btnTabAdmin.CssClass = "tab-btn tab-btn-active";
            btnTabKullanici.CssClass = "tab-btn";
        }

        protected void btnGuncelle_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            RepeaterItem item = (RepeaterItem)btn.NamingContainer;
            TextBox txtAd = (TextBox)item.FindControl("txtKullaniciAd");
            TextBox txtMail = (TextBox)item.FindControl("txtKullaniciMail");
            string id = btn.CommandArgument;

            SqlCommand komut = new SqlCommand("Update Tbl_Kullanici set KullaniciEposta=@p1, KullaniciSifre=@p2 where KullaniciId=@p3", bgl.baglanti());
            komut.Parameters.AddWithValue("@p1", txtMail.Text);
            komut.Parameters.AddWithValue("@p2", txtAd.Text);
            komut.Parameters.AddWithValue("@p3", id);
            komut.ExecuteNonQuery();
            bgl.baglanti().Close();
            KullaniciGetir();
        }

        protected void btnSil_Click(object sender, EventArgs e)
        {
            string id = (sender as Button).CommandArgument;
            SqlCommand komut = new SqlCommand("Delete From Tbl_Kullanici where Kullanicild=@p1", bgl.baglanti());
            komut.Parameters.AddWithValue("@p1", id);
            komut.ExecuteNonQuery();
            bgl.baglanti().Close();
            KullaniciGetir();
        }

        protected void btnAdminEkle_Click(object sender, EventArgs e)
        {
            if (IsSuperAdmin())
            {
                SqlCommand komut = new SqlCommand("Insert into Tbl_Yonetici (yoneticiAd, yoneticiSifre, YoneticiYetki) values (@p1, @p2, 0)", bgl.baglanti());
                komut.Parameters.AddWithValue("@p1", txtAdminAd.Text);
                komut.Parameters.AddWithValue("@p2", txtAdminSifre.Text);
                komut.ExecuteNonQuery();
                bgl.baglanti().Close();
                AdminGetir();
                txtAdminAd.Text = "";
                txtAdminSifre.Text = "";
            }
        }

        protected void btnAdminSil_Click(object sender, EventArgs e)
        {
            if (IsSuperAdmin())
            {
                string id = (sender as Button).CommandArgument;
                SqlCommand komut = new SqlCommand("Delete From Tbl_Yonetici where yoneticiId=@p1", bgl.baglanti());
                komut.Parameters.AddWithValue("@p1", id);
                komut.ExecuteNonQuery();
                bgl.baglanti().Close();
                AdminGetir();
            }
        }
    }
}