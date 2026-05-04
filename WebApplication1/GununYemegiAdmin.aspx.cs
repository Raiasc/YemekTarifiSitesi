using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class GununYemegiAdmin : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";
        string islem = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null) Response.Redirect("~/LoginPage.aspx");

            // (Listeden Çıkarma)
            if (Page.IsPostBack == false)
            {
                id = Request.QueryString["id"];
                islem = Request.QueryString["islem"];

                if (islem == "sil")
                {
                    //  Sadece GununYemegi tablosundan siler, ana yemek tablosu duruyor.
                    SqlCommand komutSil = new SqlCommand("Delete From Tbl_GununYemekleri where gununYemegiID=@p1", bgl.baglanti());
                    komutSil.Parameters.AddWithValue("@p1", id);
                    komutSil.ExecuteNonQuery();
                    bgl.baglanti().Close();
                    Response.Redirect("GununYemegiAdmin.aspx");
                }

                
                SqlCommand komut = new SqlCommand("Select * From Tbl_GununYemekleri", bgl.baglanti());
                SqlDataReader dr = komut.ExecuteReader();
                Repeater1.DataSource = dr;
                Repeater1.DataBind();
                bgl.baglanti().Close();
            }
        }
    }
}