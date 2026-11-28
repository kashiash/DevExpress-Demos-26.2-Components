using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Data_Hierarchical : Page {
    	protected void Page_Load(object sender, EventArgs e) {
    		if(!IsPostBack) {
    			DataBind();
    			treeList.ExpandToLevel(1);
    		}
    	}
    }
}
