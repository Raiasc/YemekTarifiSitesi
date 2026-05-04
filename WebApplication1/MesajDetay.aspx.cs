using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class MesajDetay : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        string id = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Yonetici"] == null)
            {
                Response.Redirect("~/Anasayfa.aspx");
            }

            id = Request.QueryString["id"];

            if (Page.IsPostBack == false)
            {
                SqlCommand komut = new SqlCommand("Select * From Tbl_Mesajlar where MesajID=@p1", bgl.baglanti());
                komut.Parameters.AddWithValue("@p1", id);
                SqlDataReader dr = komut.ExecuteReader();
                while (dr.Read())
                {
                    TextBoxAdSoyad.Text = dr[1].ToString();
                    TextBoxKonu.Text = dr[2].ToString();
                    TextBoxMail.Text = dr[3].ToString();
                    TextBoxMesaj.Text = dr[4].ToString();
                }
                bgl.baglanti().Close();
            }
        }
    }
}