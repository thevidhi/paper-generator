using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.admin
{
    public partial class questionPaperListAdmin : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("login.aspx");
            }

            if (!IsPostBack)
            {
                LoadQuestionPapers();
                LoadHeaderAndSidebar();
            }
        }

        private void LoadQuestionPapers()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = "SELECT Id, title, description, class_id, user_id FROM question_paper_list";
                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvQuestionPapers.DataSource = dt;
                gvQuestionPapers.DataBind();
            }
        }
        private void LoadHeaderAndSidebar()
        {
            // Clear existing controls (if any)
            phNavigation.Controls.Clear();
            phSidebar.Controls.Clear();

            // Load the header and sidebar controls
            phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/NavigationAdmin.ascx"));
            phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/SidebarAdmin.ascx"));
        }

        protected void gvQuestionPapers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRecord")
            {
                int questionPaperId = Convert.ToInt32(e.CommandArgument);
                DeleteQuestionPaper(questionPaperId);
            }
        }

        private void DeleteQuestionPaper(int questionPaperId)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();

                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        // Step 1: Delete choices related to questions
                        string deleteChoicesQuery = @"
                            DELETE FROM choice_list WHERE question_id IN 
                            (SELECT Id FROM question_list WHERE question_paper_id = @QuestionPaperId)";
                        using (SqlCommand cmd = new SqlCommand(deleteChoicesQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@QuestionPaperId", questionPaperId);
                            cmd.ExecuteNonQuery();
                        }

                        // Step 2: Delete questions related to the question paper
                        string deleteQuestionsQuery = "DELETE FROM question_list WHERE question_paper_id = @QuestionPaperId";
                        using (SqlCommand cmd = new SqlCommand(deleteQuestionsQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@QuestionPaperId", questionPaperId);
                            cmd.ExecuteNonQuery();
                        }

                        // Step 3: Delete the question paper itself
                        string deleteQuestionPaperQuery = "DELETE FROM question_paper_list WHERE Id = @QuestionPaperId";
                        using (SqlCommand cmd = new SqlCommand(deleteQuestionPaperQuery, conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@QuestionPaperId", questionPaperId);
                            cmd.ExecuteNonQuery();
                        }

                        transaction.Commit();
                        LoadQuestionPapers(); // Refresh GridView
                        LoadHeaderAndSidebar();
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        Response.Write("<script>alert('Error deleting record: " + ex.Message + "');</script>");
                    }
                }
            }
        }
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Write("<script>alert('Logging out...');</script>");
            Response.Redirect("login.aspx", true);
            if (Session["UserID"] == null)
            {
                Response.Write("<script>alert('Session cleared');</script>");
            }
        }
    }
}