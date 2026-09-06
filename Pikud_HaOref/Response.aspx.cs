using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class ResponsePage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                LoadResponses();
            }
        }

        // Asks the server for the list of responses and shows them in the GridView
        private void LoadResponses()
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                GridViewResponse.DataSource = client.GetResponses();
                GridViewResponse.DataBind();
            }
        }
    }
}
