using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Internal;
using DevExpress.Spreadsheet;
using DevExpress.Web.Demos;
using DevExpress.XtraSpreadsheet.API.Native.Implementation;

namespace DevExpress.Web.Demos {
    public partial class Features_Images: OfficeDemoPage {
        protected string ConnectionString {
            get {
                string sqlExpressString = ConfigurationManager.ConnectionStrings["NorthwindConnectionString"].ConnectionString;
                return Utils.PatchConnectionStrings ? DbEngineDetector.PatchConnectionString(sqlExpressString) : sqlExpressString;                    
            }
        }

        protected void Page_Load(object sender, EventArgs e) {
    		DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100);

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet);

            if(Page.IsPostBack)
                return;

            string filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "AddressBook.xlsx");
            Spreadsheet.Open(filePath);

            var employees = GetEmployees();
            AddEmployesToSpreadsheet(employees);

            Spreadsheet.Document.History.Clear();
        }

        IList<Employee> GetEmployees() {
            using(var context = new NorthwindContext()) {
                return context.Employees.ToList();
            }
        }


        void AddEmployesToSpreadsheet(IList<Employee> employees) {
            Worksheet worksheet = Spreadsheet.Document.Worksheets.ActiveWorksheet;
            if(worksheet.Shapes.Count > 0)
                return;

            const int StartAddressRowOffset = 4;
            CreateRequiredRows(worksheet, employees.Count, StartAddressRowOffset);
            for(var i = 0; i < employees.Count; i++) {
                var rowOffset = StartAddressRowOffset + i;
                var employee = employees[i];
                worksheet["C" + rowOffset].Value = string.Format("{0} {1}", employee.FirstName, employee.LastName);
                worksheet["D" + rowOffset].Value = employee.BirthDate.Value;
                worksheet["E" + rowOffset].Value = employee.Country;
                worksheet["F" + rowOffset].Value = employee.City;
                worksheet["G" + rowOffset].Value = employee.Address;
                worksheet["H" + rowOffset].Value = employee.HomePhone;
                MemoryStream photoMemoryStream = new MemoryStream(employee.Photo);
                worksheet.Pictures.AddPicture(new StreamDocumentImageSource(photoMemoryStream), worksheet["B" + rowOffset]);
            }
        }
        void CreateRequiredRows(Worksheet worksheet, int rowsCount, int startAddressRowOffset) {
            var sourceStyleRow = worksheet.Rows[startAddressRowOffset - 1];
            for(var i = 0; i < rowsCount; i++) {
                var rowOffset = startAddressRowOffset + i;
                if(rowOffset > startAddressRowOffset)
                    worksheet.Rows[rowOffset - 1].CopyFrom(sourceStyleRow);
            }
        }
    }
}
