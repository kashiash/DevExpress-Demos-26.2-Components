using System;
using System.Linq;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_LargeDataBase : System.Web.UI.Page {
        public bool IsDatabaseCreated { get; set; }

        static GridView_LargeDataBase() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            IsDatabaseCreated = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
        }
        protected void Page_Load(object sender, EventArgs e) {
            ExamplePlaceHolder.Visible = IsDatabaseCreated;
            CreateDatabaseControl.Visible = !IsDatabaseCreated;
        }
    }
}
