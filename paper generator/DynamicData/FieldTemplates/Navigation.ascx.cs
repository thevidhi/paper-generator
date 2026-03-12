using System;
using System.Collections;
using System.Collections.Specialized;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.DynamicData;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

namespace paper_generator.DynamicData.FieldTemplates
{
    public partial class Navigation1 : System.Web.DynamicData.FieldTemplateUserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) // Prevents redundant execution on postbacks
            {
                if (Session["UserID"] != null)
                {
                    lblUser.Text = "Welcome user into User Panel, " + Session["UserID"].ToString();
                }
                else
                {
                    lblUser.Text = "Welcome, Guest"; // Default if session is not set
                }
            }
        }
    }
}
