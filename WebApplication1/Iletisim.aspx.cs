using System;
using System.Collections.Generic;
using System.Data.SqlClient; 
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Iletisim : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KullaniciId"] == null)
            {
                Response.Redirect("LoginPage.aspx");
                return;
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            // Sorguya KullaniciId eklendi
            SqlCommand komut = new SqlCommand("insert into Tbl_Mesajlar (MesajGonderen, MesajBaslik, MesajMail, MesajIcerik, KullaniciId) values (@p1,@p2,@p3,@p4,@p5)", bgl.baglanti());

            komut.Parameters.AddWithValue("@p1", txtAdSoyad.Text);
            komut.Parameters.AddWithValue("@p2", txtKonu.Text);
            komut.Parameters.AddWithValue("@p3", txtMail.Text);
            komut.Parameters.AddWithValue("@p4", txtMesaj.Text);
            // Kullanıcı ID'sini ekliyoruz
            komut.Parameters.AddWithValue("@p5", Session["KullaniciId"]);

            komut.ExecuteNonQuery();
            bgl.baglanti().Close();

            Response.Write("<script>alert('Mesajınız başarıyla iletildi.');</script>");
            // Temizleme işlemleri...
        }
    }
}