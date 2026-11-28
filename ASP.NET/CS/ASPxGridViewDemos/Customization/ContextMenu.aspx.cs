using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.XtraPrinting;

namespace DevExpress.Web.Demos {
    public partial class Customization_ContextMenu : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs args) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
            if(!IsPostBack) {
                Grid.DataBind();
                Grid.ExpandRow(1);
            }
        }
        protected void Grid_ContextMenuInitialize(object sender, ASPxGridViewContextMenuInitializeEventArgs e) {
            if(e.MenuType == GridViewContextMenuType.Rows) {
                var exportMenuItem = e.ContextMenu.Items.FindByCommand(GridViewContextMenuCommand.ExportMenu);
                exportMenuItem.Items.Add("Custom export to XLS(WYSIWYG)", "CustomExportToXLS").Image.IconID = "export_exporttoxls_16x16";
            }
        }
        protected void Grid_ContextMenuItemClick(object sender, ASPxGridViewContextMenuItemClickEventArgs e) {
            if(e.Item.Name == "CustomExportToXLS")
                Grid.ExportXlsToResponse(new XlsExportOptions());
        }
    }
}
