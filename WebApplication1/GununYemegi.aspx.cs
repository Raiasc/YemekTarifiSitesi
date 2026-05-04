using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class GununYemegi : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SqlCommand komut = new SqlCommand("Select * From Tbl_GununYemekleri", bgl.baglanti());

                SqlDataReader oku = komut.ExecuteReader();

                DataList2.DataSource = oku;
                DataList2.DataBind();

                bgl.baglanti().Close();
            }
        }
    }
}