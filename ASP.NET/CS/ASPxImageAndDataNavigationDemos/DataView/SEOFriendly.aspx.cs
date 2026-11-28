using System;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class DataViewControl_SEOFriendly : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(IsPostBack) {
                // Rebind is called, since BinaryImage doesn't store its content in 
                // View State by default. To change this behavior, 
                // toggle the StoreContentBytesInViewState option.
                ASPxDataView1.DataBind();
            }
        }
    }
}
