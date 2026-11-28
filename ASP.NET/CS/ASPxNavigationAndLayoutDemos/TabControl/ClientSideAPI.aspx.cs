using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class TabControl_ClientSideAPI : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(600);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 200,
                RightBlockWidth = 500,
                ColumnCountMode = RecalculateColumnCountMode.RootGroup
            });
            cbTabs.Items.Clear();
            foreach(TabPage tabPage in PageControl.TabPages)
                cbTabs.Items.Add(new ListEditItem(tabPage.Text, tabPage.Name));
            btnApply.Theme = DemoHelper.Instance.Theme;
        }
    }
}
