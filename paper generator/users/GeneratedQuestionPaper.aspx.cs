using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace paper_generator.users
{
    public partial class GeneratedQuestionPaper : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["aqpgDB"].ConnectionString;
        private int QuestionPaperId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
                Response.Redirect("login.aspx");

            // Load navigation and sidebar
            phNavigation.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Navigation.ascx"));
            phSidebar.Controls.Add(LoadControl("~/DynamicData/FieldTemplates/Sidebar.ascx"));

            if (!IsPostBack)
            {
                // Get parameters from query string
                if (!int.TryParse(Request.QueryString["id"], out QuestionPaperId))
                {
                    Response.Redirect("QuestionPaperList.aspx");
                    return;
                }

                int singleCount = int.TryParse(Request.QueryString["single"], out int s) ? s : 0;
                int multipleCount = int.TryParse(Request.QueryString["multiple"], out int m) ? m : 0;
                int textCount = int.TryParse(Request.QueryString["text"], out int t) ? t : 0;

                // Load question paper details
                LoadQuestionPaperDetails();

                // Load questions by type
                LoadQuestions("Single Line", singleCount, rptSingleChoiceQuestions);
                LoadQuestions("Multiple Line", multipleCount, rptMultipleChoiceQuestions);
                LoadQuestions("Text Question", textCount, rptTextQuestions);

                // Calculate total marks
                CalculateTotalMarks();
            }
        }

        private void LoadQuestionPaperDetails()
        {
            int userId = Convert.ToInt32(Session["UserID"]);
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                conn.Open();
                string query = @"
                    SELECT 
                        qp.title AS Title,
                        qp.description AS Description,
                        cl.name AS ClassName,
                        c.name AS CourseName
                    FROM question_paper_list qp
                    INNER JOIN class_list cl ON qp.class_id = cl.Id
                    INNER JOIN course_list c ON cl.course_id = c.Id
                    WHERE qp.Id = @qpId AND qp.user_id = @userId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@qpId", QuestionPaperId);
                    cmd.Parameters.AddWithValue("@userId", userId);
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        litTitle.Text = reader["Title"].ToString();
                        litClassAndCourse.Text = $"Class: {reader["ClassName"]} | Course: {reader["CourseName"]}";
                        litDuration.Text = "60 minutes"; // You can make this dynamic if needed
                    }
                    else
                    {
                        Response.Redirect("QuestionPaperList.aspx");
                    }
                }
            }
        }

        private void LoadQuestions(string questionType, int count, Repeater repeater)
        {
            if (count <= 0)
            {
                repeater.Visible = false;
                return;
            }

            string query = @"
                SELECT TOP (@count) q.Id, q.question AS Question, q.mark AS Mark
                FROM question_list q
                WHERE q.question_paper_id = @qpId AND q.type = @type
                ORDER BY NEWID()"; // Random selection
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@qpId", QuestionPaperId);
                    cmd.Parameters.AddWithValue("@type", questionType);
                    cmd.Parameters.AddWithValue("@count", count);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        repeater.DataSource = dt;
                        repeater.DataBind();
                    }
                }
            }
        }

        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                // Get the current data item
                DataRowView rowView = (DataRowView)e.Item.DataItem;
                int questionId = Convert.ToInt32(rowView["Id"]);

                // Find the nested repeater for choices
                Repeater rptChoices = (Repeater)e.Item.FindControl("rptChoices");
                if (rptChoices != null)
                {
                    // Load choices for this question
                    LoadChoicesForQuestion(questionId, rptChoices);
                }
            }
        }

        private void LoadChoicesForQuestion(int questionId, Repeater rptChoices)
        {
            string query = "SELECT choice AS Choice FROM choice_list WHERE question_id = @questionId";
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@questionId", questionId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rptChoices.DataSource = dt;
                        rptChoices.DataBind();
                    }
                }
            }
        }

        private void CalculateTotalMarks()
        {
            decimal totalMarks = 0;

            // Calculate total from Single Choice Questions
            foreach (RepeaterItem item in rptSingleChoiceQuestions.Items)
            {
                totalMarks += Convert.ToDecimal(DataBinder.Eval(item.DataItem, "Mark"));
            }

            // Calculate total from Multiple Choice Questions
            foreach (RepeaterItem item in rptMultipleChoiceQuestions.Items)
            {
                totalMarks += Convert.ToDecimal(DataBinder.Eval(item.DataItem, "Mark"));
            }

            // Calculate total from Text Questions
            foreach (RepeaterItem item in rptTextQuestions.Items)
            {
                totalMarks += Convert.ToDecimal(DataBinder.Eval(item.DataItem, "Mark"));
            }

            litTotalMarks.Text = totalMarks.ToString();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("QuestionPaperList.aspx");
        }
    }
}