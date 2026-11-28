using DevExpress.Web;
using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class DateTime_MonthYearPicker: System.Web.UI.Page {
        protected void Page_Load(object sender, EventArgs e) {
            dateEdit1.Date = DateTime.Today;
            dateEdit2.Date = DateTime.Today;
            dateEdit3.Date = DateTime.Today;
        }
    }
}
