using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class AddResource : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // Sends the form values to the server, which inserts them into the Resources table
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                Resource resource = new Resource
                {
                    Type = txtType.Text,
                    StorageLocation = txtStorageLocation.Text,
                    Amount = Convert.ToInt32(txtAmount.Text),
                    Availability = chkAvailability.Checked,
                    Eta = Convert.ToInt32(txtEta.Text),
                    Maintenance = txtMaintenance.Text,
                    AssignedTeams = Convert.ToInt32(txtAssignedTeams.Text),
                    AssignedMission = Convert.ToInt32(txtAssignedMission.Text)
                };

                using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
                {
                    client.AddResource(resource);
                }

                Response.Redirect("Resources.aspx");
            }
            catch (Exception ex)
            {
                // Show the error instead of crashing the page
                lblMessage.Text = "שגיאה בשמירת המשאב: " + ex.Message;
            }
        }
    }
}
