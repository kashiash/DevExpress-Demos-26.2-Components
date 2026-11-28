using System.Collections;
using System.Web.UI;
using DevExpress.Web.ASPxTreeList;
using System;
using DevExpress.Web.Demos;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxDropDownEdit_DropDownEdit: Page {
        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(250);        
        }
        protected void TreeList_CustomJSProperties(object sender, TreeListCustomJSPropertiesEventArgs e) {
            var treeList = sender as ASPxTreeList.ASPxTreeList;
            Hashtable nameTable = new Hashtable();
            foreach(TreeListNode node in treeList.GetVisibleNodes())
                nameTable.Add(node.Key, string.Format("{0} {1}", node["FirstName"], node["LastName"]));
            e.Properties["cpEmployeeNames"] = nameTable;
        }
    }
}
