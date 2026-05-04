using System;
using System.Collections.Generic;
using System.Data.SqlClient; 
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class YemeklerDuzenle : System.Web.UI.Page
    {
       
        SqlBaglanti bgl = new SqlBaglanti();

       
        string id = "";
        string islem = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (Session["Yonetici"] == null)
            {
                Response.Redirect("~/Anasayfa.aspx");
            }

            if (Page.IsPostBack == false)
            {
               
                id = Request.QueryString["Yemekid"];
                islem = Request.QueryString["islem"];

                if (islem == "sil")
                {
                    
                    SqlCommand komutSil = new SqlCommand("Delete From Tlb_Yemekler where yemekID=@p1", bgl.baglanti());
                    komutSil.Parameters.AddWithValue("@p1", id);
                    komutSil.ExecuteNonQuery(); 
                    bgl.baglanti().Close();

                   
                    Response.Redirect("YemeklerDuzenle.aspx");
                }

                // 3. LİSTELEME İŞLEMİ (Verileri Repeater'a doldur)
                
                SqlCommand komut = new SqlCommand("Select * From Tlb_Yemekler", bgl.baglanti());
                SqlDataReader dr = komut.ExecuteReader();

                Repeater1.DataSource = dr;
                Repeater1.DataBind(); // Verileri HTML'deki <%# Eval %> kısımlarına yapıştırır

                bgl.baglanti().Close();
            }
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