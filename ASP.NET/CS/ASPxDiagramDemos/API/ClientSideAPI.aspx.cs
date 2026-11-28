using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class API_ClientSideAPI : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            DemoHelper.Instance.PrepareControlOptions(FormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 200,
                RightBlockWidth = 250,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
        }
        protected void Page_Load(object sender, EventArgs e) {
            if(!IsPostBack)
                Diagram.Import(File.ReadAllText(MapPath("~/App_Data/diagram-tree-structure.json")));
        }
    }
}
