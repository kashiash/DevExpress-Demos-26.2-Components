using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Editors_DateEdit_ScrollPicker : System.Web.UI.UserControl {
        protected void Page_Load(object sender, EventArgs e) {
            DateEditScrollPicker.Date = DateTime.Today;
        }
    }
}
