using System;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Menu : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            string clientMenu = MenuClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Enable/disable an item", CodeSnippet = string.Format("{0}.GetItem(0).SetEnabled(!{0}.GetItem(0).GetEnabled())", clientMenu) },
                new { Scenario = "Toggle an item's visibility", CodeSnippet = string.Format("{0}.GetItem(4).SetVisible(!{0}.GetItem(4).GetVisible())", clientMenu) },
                new { Scenario = "Select an item", CodeSnippet = string.Format("{0}.SetSelectedItem({0}.GetItem(1))", clientMenu) },
                new { Scenario = "Change an item’s icon", CodeSnippet = string.Format("{0}.GetItem(2).SetIconCssClass('fa fa-cog')", clientMenu) },
                new { Scenario = "Change an item's text", CodeSnippet = string.Format("{0}.GetItem(3).SetText('item text')", clientMenu) }
            });
        }
    }
}
