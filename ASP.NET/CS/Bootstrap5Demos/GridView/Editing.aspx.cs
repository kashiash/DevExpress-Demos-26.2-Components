using System;
namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_Editing : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack) {
                GridViewEditingEditForm.StartEdit(1);
                GridViewInlineEditing.StartEdit(1);
                GridViewCascadingComboBoxes.StartEdit(3);
                GridViewDataValidation.StartEdit(0);
                GridViewEditFormLayout.StartEdit(2);
            }
        }

        public void GridViewDataValidation_CommandButtonInitialize(object sender, DevExpress.Web.Bootstrap.BootstrapGridViewCommandButtonEventArgs e) {
            if (e.ButtonType == DevExpress.Web.ColumnCommandButtonType.Update || e.ButtonType == DevExpress.Web.ColumnCommandButtonType.Cancel)
                e.Visible = false;
        }
    }
}
