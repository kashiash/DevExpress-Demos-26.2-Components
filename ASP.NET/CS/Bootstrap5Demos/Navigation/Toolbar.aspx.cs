using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Navigation_Toolbar : System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            string clientToolbar = ToolbarClientSideAPI.ClientInstanceName;
            CodeSampleEditor.SetCodeSamples(new[] {
                new { Scenario = "Enable/disable a toolbar item", CodeSnippet = string.Format("{0}.GetItem(0).SetEnabled(!{0}.GetItem(0).GetEnabled())", clientToolbar) },
                new { Scenario = "Toggle a toolbar item's visibility", CodeSnippet = string.Format("{0}.GetItem(3).SetVisible(!{0}.GetItem(3).GetVisible())", clientToolbar) },
                new { Scenario = "Select an item", CodeSnippet = string.Format("{0}.SetSelectedItem({0}.GetItem(1))", clientToolbar) },
                new { Scenario = "Change an item's icon", CodeSnippet = string.Format("{0}.GetItem(2).SetIconCssClass('fa fa-cog')", clientToolbar) },
                new { Scenario = "Change an item's text", CodeSnippet = string.Format("{0}.GetItem(4).SetText('item text')", clientToolbar) }
            });
        }
    }
}
