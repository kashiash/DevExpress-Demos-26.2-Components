using System;
using System.Linq;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.ASPxTreeList;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Editing_BatchEditing : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);

            treeList.SettingsEditing.BatchEditSettings.EditMode = (GridViewBatchEditMode)Enum.Parse(typeof(GridViewBatchEditMode), EditModeCombo.Text, true);
            treeList.SettingsEditing.BatchEditSettings.StartEditAction = (GridViewBatchStartEditAction)Enum.Parse(typeof(GridViewBatchStartEditAction), StartEditActionCombo.Text, true);

            if (!IsPostBack) {
                NewsGroupDataProvider.Restore();
                treeList.DataBind();
                treeList.ExpandToLevel(3);
            }

            StartEditActionCombo.Theme = DemoHelper.Instance.Theme;
            EditModeCombo.Theme = DemoHelper.Instance.Theme;
        }

        protected void treeList_NodeInserted(object sender, DevExpress.Web.Data.ASPxDataInsertedEventArgs e) {
            var treeList = sender as ASPxTreeList.ASPxTreeList;
            int threadID = NewsGroupDataProvider.Select().OfType<Threads>().Select(t => t.ID).Max();
            treeList.SetBatchEditInsertedNodeKeyValue(threadID);
        }
    }
}
