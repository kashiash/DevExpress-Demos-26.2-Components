using System;
using System.Threading;
using DevExpress.Web;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Editors_ComboBox : System.Web.UI.Page {
    	protected void Page_Load(object sender, EventArgs e) {
    		if(ComboBoxCallbacks.IsCallback || ComboBoxCustomFiltering.IsCallback)
    			Thread.Sleep(500);
    	}
    }
}
