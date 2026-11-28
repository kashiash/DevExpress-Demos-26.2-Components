using System;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Exporting_ExportDetails : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if(!IsPostBack) {
                ddlExportMode.Items.AddRange(Enum.GetNames(typeof(GridViewDetailExportMode)));
                ddlExportMode.Text = GridViewDetailExportMode.Expanded.ToString();
                grid.DataBind();
                grid.DetailRows.ExpandRow(0);
            }
            grid.SettingsDetail.ExportMode = (GridViewDetailExportMode)Enum.Parse(typeof(GridViewDetailExportMode), ddlExportMode.Text);
            ddlExportMode.Theme = DemoHelper.Instance.Theme;
        }
        protected void detailGrid_BeforePerformDataSelect(object sender, EventArgs e) {
            Session["CategoryID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
        }
    }
}
