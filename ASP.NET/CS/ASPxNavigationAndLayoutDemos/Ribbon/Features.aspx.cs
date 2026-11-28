using System;
using System.Web.UI;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Ribbon_Features : Page {
        protected void Page_Load(object sender, EventArgs e) {
            PrepareDemoLayout();
            if(IsPostBack) {
                Ribbon.AllowMinimize = AllowMinimizeCheckBox.Checked;
                Ribbon.ShowFileTab = ShowFileTabCheckBox.Checked;
                Ribbon.ShowTabs = ShowTabsCheckBox.Checked;
                Ribbon.ShowGroupLabels = ShowGroupNamesCheckBox.Checked;
            }
            else {
                ShowFileTabCheckBox.Checked = Ribbon.ShowFileTab;
                ShowTabsCheckBox.Checked = Ribbon.ShowTabs;
                AllowMinimizeCheckBox.Checked = Ribbon.AllowMinimize;
                ShowGroupNamesCheckBox.Checked = Ribbon.ShowGroupLabels;
            }
        }

        protected void PrepareDemoLayout() {
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 280,
                RightBlockWidth = 300,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });
        }
    }
}
