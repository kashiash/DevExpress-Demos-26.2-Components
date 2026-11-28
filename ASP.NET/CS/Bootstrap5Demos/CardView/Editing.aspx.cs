using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class CardView_Editing : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                CardViewEditingEditForm.StartEdit(0);
                CardViewDataValidation.StartEdit(0);
            }
        }
    }
}
