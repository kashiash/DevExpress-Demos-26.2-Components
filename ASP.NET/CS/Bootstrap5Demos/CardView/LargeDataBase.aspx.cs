using System;
using System.Linq;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class CardView_LargeDataBase : System.Web.UI.Page {
        public bool IsDatabaseCreated { get; set; }

        static CardView_LargeDataBase() {
            EmailDataGenerator.Register();
        }

        protected void Page_Init(object sender, EventArgs e) {
            IsDatabaseCreated = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
        }
        protected void Page_Load(object sender, EventArgs e) {
            ExamplePlaceHolder.Visible = IsDatabaseCreated;
            CreateDatabaseControl.Visible = !IsDatabaseCreated;
        }

        protected void GridViewServerMode_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e) {
            if(e.Column.FieldName == "Size")
                e.DisplayText = FormatByteSize(e.Value);
        }

        protected void GridViewServerMode_SummaryDisplayText(object sender, ASPxGridViewSummaryDisplayTextEventArgs e) {
            if(e.Item.FieldName == "Size")
                e.Text = string.Format("Sum = {0}", FormatByteSize(e.Value));
        }

        protected string FormatByteSize(object value) {
            string[] sizes = { "B", "KB", "MB", "GB" };
            double len = Convert.ToDouble(value);
            int order = 0;
            while(len >= 1024 && ++order < sizes.Length)
                len = len / 1024;
            return String.Format("{0:0.##} {1}", len, sizes[order]);
        }
    }
}
