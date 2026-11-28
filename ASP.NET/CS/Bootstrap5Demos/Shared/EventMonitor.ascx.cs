using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text.RegularExpressions;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Shared_EventMonitor : UserControl {
        public string EventNames { get; set; }
        public bool ShowEventList { get; set; }
        public string ControlID { get; set; }

        public Shared_EventMonitor() {
            ShowEventList = true;
        }

        protected IEnumerable<string> GetEventNameList() {
            return Regex.Split(EventNames, "[^A-Za-z_]+");
        }

        protected void Page_Load(object sender, EventArgs e) {
            EventRepeater.DataSource = GetEventNameList();
            EventRepeater.DataBind();
            DataBind();
        }
    }
}
