using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.users
{
    public partial class dashboard : System.Web.UI.Page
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
                phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Navigation.ascx"));
                phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Sidebar.ascx"));

                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
            string userId = Session["UserID"].ToString(); // Get logged-in user ID

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                lblTotalClasses.Text = GetCountFromDatabase("SELECT COUNT(*) FROM class_list WHERE user_id = @UserID", conn, userId);
                lblTotalCourses.Text = GetCountFromDatabase("SELECT COUNT(*) FROM course_list WHERE user_id = @UserID", conn, userId);
                lblTotalPapers.Text = GetCountFromDatabase("SELECT COUNT(*) FROM question_paper_list WHERE user_id = @UserID", conn, userId);
            }
        }

        private string GetCountFromDatabase(string query, SqlConnection conn, string userId)
        {
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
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
