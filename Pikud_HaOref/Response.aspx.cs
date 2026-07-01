using System;
using System.Web.UI;

namespace Pikud_HaOref
{
    public partial class ResponsePage : System.Web.UI.Page
    {
        // Page_Load רץ בכל פעם שהדף נטען — גם בכניסה ראשונה וגם ב-PostBack (לאחר לחיצה)
        protected void Page_Load(object sender, EventArgs e)
        {
            // מבטל מצב אימות מסוג Unobtrusive (JavaScript) ומשתמש בבדיקות ASP.NET רגילות
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        // מופעל אוטומטית לאחר שה-DetailsView שלח INSERT מוצלח למסד הנתונים
        protected void DetailsViewResponse_ItemInserted(object sender, System.Web.UI.WebControls.DetailsViewInsertedEventArgs e)
        {
            // מרענן את הטבלה (GridView) כדי שתראה את הדיווח החדש שנוסף
            GridViewResponse.DataBind();
        }
    }
}