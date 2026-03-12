using paper_generator.users.inc;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.admin
{
    public partial class dashboardAdmin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("login.aspx"); // Redirect if not logged in
            }

            if (!IsPostBack)
            {
                // Load navigation and sidebar dynamically
                phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/NavigationAdmin.ascx"));
                phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/SidebarAdmin.ascx"));

                LoadDashboardStats();
            }
        }
        private void LoadDashboardStats()
        {
            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                lblTotalClasses.Text = GetCountFromDatabase("SELECT COUNT(*) FROM class_list", conn);
                lblTotalCourses.Text = GetCountFromDatabase("SELECT COUNT(*) FROM course_list", conn);
                lblTotalPapers.Text = GetCountFromDatabase("SELECT COUNT(*) FROM question_paper_list", conn);
                lblTotalRUsers.Text = GetCountFromDatabase("SELECT COUNT(*) FROM registered_user_list", conn);
            }
        }

        private string GetCountFromDatabase(string query, SqlConnection conn)
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                return cmd.ExecuteScalar().ToString();
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear(); // Clear all session data
            Response.Redirect("login.aspx"); // Redirect to login page
        }
    }
}