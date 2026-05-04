using System;
using System.Collections.Generic;
using System.Data.SqlClient; 
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Yorumlar : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (Request.QueryString["silid"] != null && Request.QueryString["islem"] == "sil")
            {
                string silinecekId = Request.QueryString["silid"];
                SqlCommand komutSil = new SqlCommand("Delete From Tbl_Yorumlar where yorumID=@p1", bgl.baglanti());
                komutSil.Parameters.AddWithValue("@p1", silinecekId);
                komutSil.ExecuteNonQuery();
                bgl.baglanti().Close();
                Response.Redirect("Yorumlar.aspx"); 
            }

            // Listeleme (Onaysızlar üstte görünsün diye Order By yorumOnay ASC 
            // False (0) olanlar önce gelir.
            SqlCommand komut = new SqlCommand("Select * From Tbl_Yorumlar Order By yorumOnay ASC", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            Repeater1.DataSource = dr;
            Repeater1.DataBind();
            bgl.baglanti().Close();
        }
    }
}