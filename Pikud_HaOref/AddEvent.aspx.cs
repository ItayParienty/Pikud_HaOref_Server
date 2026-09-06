using System;
using System.Web.UI;
using Pikud_HaOref.PikudHaOrefServiceReference;

namespace Pikud_HaOref
{
    public partial class AddEvent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // Sends the form values to the server, which inserts them into the Emergency_Event table
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                EmergencyEvent emergencyEvent = new EmergencyEvent
                {
                    EventName = txtEventName.Text,
                    StartDate = Convert.ToDateTime(txtStartDate.Text),
                    EndDate = Convert.ToDateTime(txtEndDate.Text),
                    Location = txtLocation.Text,
                    InProgress = chkInProgress.Checked,
                    Description = txtDescription.Text
                };

                using (PikudHaOrefServiceClient client = new PikudHaOrefServiceClient("BasicHttpsBinding_IPikudHaOrefService"))
                {
                    client.AddEvent(emergencyEvent);
                }

                Response.Redirect("Event.aspx");
            }
            catch (Exception ex)
            {
                // Show the error instead of crashing the page
                lblMessage.Text = "שגיאה בשמירת האירוע: " + ex.Message;
            }
        }
    }
}
