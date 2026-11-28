using DevExpress.Web.Demos;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_ServerMode : System.Web.UI.Page {
        static ASPxComboBox_ServerMode() {
            PersonDataGenerator.Register();
        }
        protected void Page_Init(object sender, EventArgs e) {
            bool ready = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !ready;
            Demo.Visible = ready;
        }
    }
}
