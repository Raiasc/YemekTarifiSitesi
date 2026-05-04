using System;
using System.Data.SqlClient;

namespace WebApplication1
{
    public partial class EmailDogrulama : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void BtnOnayla_Click(object sender, EventArgs e)
        {
            string mail = Session["OnayMail"].ToString();

            SqlCommand komut = new SqlCommand("Select * From Tbl_Kullanici Where KullaniciEposta=@p1 and KullaniciKod=@p2", bgl.baglanti());
            komut.Parameters.AddWithValue("@p1", mail);
            komut.Parameters.AddWithValue("@p2", TxtKod.Text);
            SqlDataReader dr = komut.ExecuteReader();

            if (dr.Read())
            {
                // Kod doğruysa KullaniciOnay'ı 1 (True) yap
                dr.Close(); // Güncelleme yapmadan önce reader'ı kapatmalısın
                SqlCommand onayla = new SqlCommand("Update Tbl_Kullanici set KullaniciOnay=1 Where KullaniciEposta=@p1", bgl.baglanti());
                onayla.Parameters.AddWithValue("@p1", mail);
                onayla.ExecuteNonQuery();

                Response.Write("<script>alert('Hesabınız onaylandı! Giriş yapabilirsiniz.'); window.location='LoginPage.aspx';</script>");
            }
            else
            {
                Response.Write("<script>alert('Hatalı onay kodu!');</script>");
            }
            bgl.baglanti().Close();
        }
    }
}