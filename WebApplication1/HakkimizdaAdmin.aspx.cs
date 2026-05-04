using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace WebApplication1
{
    public partial class HakkimizAdmin : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Admin girişi yapılmamışsa login sayfasına at
            if (Session["Yonetici"] == null)
            {
                Response.Redirect("LoginPage.aspx");
            }

            if (!Page.IsPostBack)
            {
                // Mevcut metni veritabanından getirip TextBox'a doldur
                SqlCommand komut = new SqlCommand("Select Metin From Tbl_Hakkimizda", bgl.baglanti());
                SqlDataReader dr = komut.ExecuteReader();
                while (dr.Read())
                {
                    TxtHakkimizda.Text = dr[0].ToString();
                }
                bgl.baglanti().Close();
            }
        }

        protected void BtnGuncelle_Click(object sender, EventArgs e)
        {
            // Metni güncelle (Tabloda tek satır olduğu varsayılmıştır)
            SqlCommand komut = new SqlCommand("Update Tbl_Hakkimizda set Metin=@p1", bgl.baglanti());
            komut.Parameters.AddWithValue("@p1", TxtHakkimizda.Text);
            komut.ExecuteNonQuery();
            bgl.baglanti().Close();

            // Kullanıcıya bilgi ver
            Response.Write("<script>alert('Hakkımızda metni başarıyla güncellendi!');</script>");
        }
    }
}