using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Tarifler : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null) Response.Redirect("~/Anasayfa.aspx"); 

            // Sadece Onaylanmamış (False/0) tarifleri getir
            SqlCommand komut = new SqlCommand("Select * From Tbl_Tarifler where tarifOnay=0", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            Repeater1.DataSource = dr;
            Repeater1.DataBind();
            bgl.baglanti().Close();
        }
    }
}