using System;
using System.Collections.Generic;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class TreeView_ClientSide : System.Web.UI.Page {

        protected void Page_Load(object sender, EventArgs e) {

            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(360);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 350,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            treeView.DataBind();
            treeView.ExpandAll();

            ASPxTreeView tvNodes = ddNodes.FindControl("tvNodes") as ASPxTreeView;
            tvNodes.DataBind();
            tvNodes.ExpandAll();
            tvNodes.SelectedNode = tvNodes.Nodes[0];
            ddNodes.Text = tvNodes.SelectedNode.Text;
            ddNodes.KeyValue = tvNodes.SelectedNode.Name;
        }
    }
}
