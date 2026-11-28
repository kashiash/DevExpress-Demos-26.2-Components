using System;
using System.Web.UI;
using MenuItem = DevExpress.Web.MenuItem;

namespace DevExpress.Web.Demos {
    public partial class HeaderMenu : UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            mainMenu.DataBind();
            if(mainMenu.SelectedItem != null && !mainMenu.RootItem.Equals(mainMenu.SelectedItem.Parent))
                mainMenu.SelectedItem.Parent.Text = string.Format("{0}: {1}", mainMenu.SelectedItem.Parent, mainMenu.SelectedItem.Text);

            MenuItem helpMenuItem = mainMenu.Items.Add("?", "helpMenuItem");
            helpMenuItem.ItemStyle.CssClass = "helpMenuItem";
        }
    }
}
