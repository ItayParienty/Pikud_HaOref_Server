using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class Resources : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;

            if (!IsPostBack)
            {
                LoadResources();
            }
        }

        // Asks the server for the list of resources and shows them in the GridView
        private void LoadResources()
        {
            using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
            {
                GridViewResources.DataSource = client.GetResources();
                GridViewResources.DataBind();
            }
        }
    }
}
