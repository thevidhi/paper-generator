using System;
using System.Web.UI;

namespace paper_generator.users.inc
{
    public partial class Navigation : UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                lblUser.Text = "Welcome, " + Session["UserID"].ToString();
            }
            else
            {
                Response.Redirect("login.aspx"); // Redirect to login
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("~/login.aspx");
        }
    }
}
