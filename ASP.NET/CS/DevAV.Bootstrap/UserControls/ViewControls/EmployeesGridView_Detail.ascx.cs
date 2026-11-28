using System.Web;
using System.Linq;
using DevExpress.DevAV;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class UserControls_ViewControls_EmployeesGridView_Detail : DetailUserControl {
        public Employee SelectedEmployee {
            get { return DataProvider.Employees.FirstOrDefault(e => e.Id == SelectedItemID); }
        }
        public string SelectedEmployeeOnClick {
            get {
                if(SelectedEmployee != null)
                    return string.Format("DevAV.Page.EmployeeEditButton_Click(\"{0}\")", SelectedEmployee.Id);
                return "";
            }
        }

        public override void Update() {
            var employee = SelectedEmployee;
            if(employee != null) {
                DetailsPageControl.Visible = true;

                EmployeeImage.ImageUrl = DemoUtils.ImageLoader.EmployeeImageVirtPath(employee.Id);

                EmployeeName.InnerHtml = HttpUtility.HtmlEncode(string.Format("{0} {1}", employee.FirstName, employee.LastName));
                EmployeeTitle.InnerHtml = HttpUtility.HtmlEncode(employee.Title);

                var address = employee.Address;
                DetailsAddressText.InnerHtml =
                    HttpUtility.HtmlEncode(address.Line)
                    + "<br />"
                    + HttpUtility.HtmlEncode(address.City)
                    + ", "
                    + HttpUtility.HtmlEncode(address.State)
                    + ", "
                    + HttpUtility.HtmlEncode(address.ZipCode);
                DetailsPhoneText.InnerHtml = HttpUtility.HtmlEncode(employee.HomePhone);
                DetailsEmailText.InnerHtml = HttpUtility.HtmlEncode(employee.Email);
            }
            else {
                DetailsPageControl.Visible = false;
                EmployeeImage.ImageUrl = string.Empty;

                EmployeeName.InnerHtml = "None";
                EmployeeTitle.InnerHtml = "None";

                DetailsAddressText.InnerHtml = "None";
                DetailsPhoneText.InnerHtml = "None";
                DetailsEmailText.InnerHtml = "None";
            }
            BindEvaluationGrid(employee);
            BindTaskGridView(employee);
        }

        protected void BindTaskGridView(Employee employee) {
            TasksGrid.DataSource = employee != null ? employee.AssignedTasks : null;
            TasksGrid.DataBind();
            DemoUtils.EnsureGridFocusedRowIndex(TasksGrid);
        }
        protected void BindEvaluationGrid(Employee employee) {
            EvaluationGrid.DataSource = employee != null ? employee.Evaluations : null;
            EvaluationGrid.DataBind();
            DemoUtils.EnsureGridFocusedRowIndex(EvaluationGrid);
        }
    }
}
