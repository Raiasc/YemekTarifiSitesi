using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Hakkimizda : System.Web.UI.Page
    {
        SqlBaglanti bgl = new SqlBaglanti();
        protected void Page_Load(object sender, EventArgs e)
        {
            SqlConnection conn = bgl.baglanti();
            SqlCommand cmd = new SqlCommand("Select * From Tbl_Hakkimizda", conn);
            SqlDataReader dr = cmd.ExecuteReader();
        }
    }
}