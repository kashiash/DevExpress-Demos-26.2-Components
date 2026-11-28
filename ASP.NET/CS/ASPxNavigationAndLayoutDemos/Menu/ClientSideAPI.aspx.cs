using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Menu_ClientSideAPI : Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(600);
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, new ControlOptionsSettings {
                ColumnMinWidth = 300,
                RightBlockWidth = 332,
                ColumnCountMode = RecalculateColumnCountMode.ChildGroups
            });

            cbItems.Items.Clear();
            FillComboBox(cbItems, menu.Items);
            cbItems.SelectedIndex = 0;
        }
        void FillComboBox(ASPxComboBox comboBox, MenuItemCollection items) {
            for(int i = 0; i < items.Count; i++)
                comboBox.Items.Add(items[i].Text, items[i].Name);
        }
    }
}
