using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Mesajlar : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null)
            {
                Response.Redirect("~/Anasayfa.aspx");
            }

            
            SqlCommand komut = new SqlCommand("Select * From Tbl_Mesajlar", bgl.baglanti());
            SqlDataReader dr = komut.ExecuteReader();
            Repeater1.DataSource = dr;
            Repeater1.DataBind();
            bgl.baglanti().Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Panel2.Visible = true;
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Panel2.Visible = false;
        }
    }
}