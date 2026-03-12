using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.DynamicData.FieldTemplates
{
    public partial class NavigationAdmin : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // Prevents redundant execution on postbacks
            {
                if (Session["UserID"] != null)
                {
                    lblUser.Text = "Welcome ADMIN , " + Session["UserID"].ToString();
                }
                else
                {
                    lblUser.Text = "Welcome, Guest"; // Default if session is not set
                }
            }
        }
    }
}