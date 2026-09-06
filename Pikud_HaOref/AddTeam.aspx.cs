using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class AddTeam : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // Sends the form values to the server, which inserts them into the Team table
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                PikudHaOrefServiceReference.Team team = new PikudHaOrefServiceReference.Team
                {
                    Department = txtDepartment.Text,
                    Availability = chkAvailability.Checked,
                    Eta = Convert.ToInt32(txtEta.Text),
                    Maintenance = txtMaintenance.Text,
                    Location = txtLocation.Text,
                    Mission = Convert.ToInt32(txtMission.Text),
                    ResourcesAssigned = Convert.ToInt32(txtResourcesAssigned.Text)
                };

                using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
                {
                    client.AddTeam(team);
                }

                Response.Redirect("Team.aspx");
            }
            catch (Exception ex)
            {
                // Show the error instead of crashing the page
                lblMessage.Text = "שגיאה בשמירת הצוות: " + ex.Message;
            }
        }
    }
}
