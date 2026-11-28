using DevExpress.Web.Demos;
using System;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExcelDataAware : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);

            if(!IsPostBack)
                Grid.ExpandRow(0);
            Grid.SettingsExport.ExportSelectedRowsOnly = Convert.ToBoolean(ExportRowTypeComboBox.SelectedIndex);
            ExportRowTypeComboBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
