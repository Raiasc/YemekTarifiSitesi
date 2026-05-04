using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class YorumDetay : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            id = Request.QueryString["id"];

            
            if (string.IsNullOrEmpty(id))
            {
                Response.Redirect("Yorumlar.aspx");
                return;
            }

            if (Page.IsPostBack == false)
            {
                // Yorum bilgilerini ve hangi yemeğe yapıldığını getirelim
                // Inner Join kullanarak Yemeğin adını da çekiyoruz
                SqlCommand komut = new SqlCommand(
                    "Select yorumAdSoyad, yorumMail, yorumIcerik, yemekAd " +
                    "From Tbl_Yorumlar inner join Tlb_Yemekler on Tbl_Yorumlar.yemekID = Tlb_Yemekler.yemekID " +
                    "where yorumID=@p1", bgl.baglanti());

                komut.Parameters.AddWithValue("@p1", id);
                SqlDataReader dr = komut.ExecuteReader();
                while (dr.Read())
                {
                    txtAd.Text = dr["yorumAdSoyad"].ToString();
                    txtMail.Text = dr["yorumMail"].ToString();
                    txtIcerik.Text = dr["yorumIcerik"].ToString();
                    txtYemek.Text = dr["yemekAd"].ToString(); // Hangi yemeğe yorum yapılmış
                }
                bgl.baglanti().Close();
            }
        }

        protected void btnOnayla_Click(object sender, EventArgs e)
        {
            

            SqlCommand komut = new SqlCommand(
                "Update Tbl_Yorumlar Set yorumİcerik=@p1, yorumOnay=1 where yorumID=@p2", bgl.baglanti());

            komut.Parameters.AddWithValue("@p1", txtIcerik.Text);
            komut.Parameters.AddWithValue("@p2", id);

            komut.ExecuteNonQuery();
            bgl.baglanti().Close();

            
            Response.Write("<script>alert('Yorum Onaylandı!');</script>");
            Response.Redirect("Yorumlar.aspx");
        }
    }
}