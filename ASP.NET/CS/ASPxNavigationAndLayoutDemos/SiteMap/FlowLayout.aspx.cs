using DevExpress.Web.Demos;
using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class SiteMap_FlowLayout : Page {
        protected void MaximumDisplayItemsComboBox_SelectedIndexChanged(object sender, EventArgs e) {
            SiteMapControl.FlowLayoutMaximumDisplayItems =
                int.Parse(MaximumDisplayItemsComboBox.SelectedItem.Value.ToString());
            MaximumDisplayItemsComboBox.Theme = DemoHelper.Instance.Theme;
        }
    }
}
