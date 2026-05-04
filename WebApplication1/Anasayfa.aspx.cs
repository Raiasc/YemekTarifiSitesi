using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Anasayfa : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                TipiDoldur();
                VeriGetir("Select * From Tlb_Yemekler"); // Başlangıçta tüm yemekler
            }
        }

        private void TipiDoldur()
        {
            // Veritabanındaki tipleri çek
            SqlCommand cmd = new SqlCommand("Select * From Tbl_YemekTipleri", bgl.baglanti());
            SqlDataReader dr = cmd.ExecuteReader();

            drpFiltre.DataTextField = "YemekTipAd";
            drpFiltre.DataValueField = "YemekTipId";
            drpFiltre.DataSource = dr;
            drpFiltre.DataBind();

            // En başa "Tüm Yemekler" seçeneğini ekle
            drpFiltre.Items.Insert(0, new ListItem("Tüm Yemekler", "0"));
            bgl.baglanti().Close();
        }

        protected void drpFiltre_SelectedIndexChanged(object sender, EventArgs e)
        {
            string seciliId = drpFiltre.SelectedValue;
            string sorgu = "";

            if (seciliId == "0") // Tüm Yemekler seçildiyse
            {
                sorgu = "Select * From Tlb_Yemekler";
            }
            else // Belirli bir tip seçildiyse (ID'ye göre filtrele)
            {
                sorgu = "Select * From Tlb_Yemekler where YemekTipId = " + seciliId;
            }

            VeriGetir(sorgu);
        }

        private void VeriGetir(string sorgu)
        {
            SqlCommand cmd = new SqlCommand(sorgu, bgl.baglanti());
            SqlDataReader dr = cmd.ExecuteReader();
            DataList2.DataSource = dr;
            DataList2.DataBind();
            bgl.baglanti().Close();
        }
    }
}