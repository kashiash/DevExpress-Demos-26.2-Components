using System;
using System.Web.UI;
using DevExpress.Web;
using DevExpress.Web.Demos;
using System.Linq;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class ASPxComboBox_LargeDataSource : Page {
        static ASPxComboBox_LargeDataSource() {
            PersonDataGenerator.Register();        
        }
        protected void Page_Init(object sender, EventArgs e) {
            var isReady = DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey);
            CreateDatabaseControl.Visible = !isReady;
            Demo.Visible = isReady;
        }

        protected void Page_Load(object sender, EventArgs e) {
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(300);
            if (DatabaseGenerator.IsReady(CreateDatabaseControl.TableKey) && !IsPostBack)
                ASPxComboBox1.Focus();
        }

        protected void ASPxComboBox_OnItemsRequestedByFilterCondition_SQL(object source, ListEditItemsRequestedByFilterConditionEventArgs e) {
            LargeDatabaseContext context = new LargeDatabaseContext();
            ASPxComboBox1.DataSource = context.Persons
                .OrderBy(p => p.FirstName + p.LastName)
                .Where(p => (p.LastName + p.FirstName).Contains(e.Filter))
                .Skip(e.BeginIndex).Take(e.EndIndex - e.BeginIndex + 1)
                .ToList();
            ASPxComboBox1.DataBind();
        }

        protected void ASPxComboBox_OnItemRequestedByValue_SQL(object source, ListEditItemRequestedByValueEventArgs e) {
            long value = 0;
            if(e.Value == null || !Int64.TryParse(e.Value.ToString(), out value))
                return;
            var context = new LargeDatabaseContext();
            ASPxComboBox1.DataSource = context.Persons.Where(p => p.ID == value).ToList();
            ASPxComboBox1.DataBind();
        }

      	protected void FilterMinLengthSpinEdit_ValueChanged(object sender, EventArgs e) {
            ASPxComboBox1.FilterMinLength = (int)((ASPxSpinEdit)sender).Number ;
        }
    }
}
