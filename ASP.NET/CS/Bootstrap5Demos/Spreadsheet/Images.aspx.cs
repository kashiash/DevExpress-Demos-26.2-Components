using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using DevExpress.Internal;
using DevExpress.Spreadsheet;
using DevExpress.Web.Demos;
using DevExpress.XtraSpreadsheet.API.Native.Implementation;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class Spreadsheet_Images : OfficeDemoPage {
        protected void Page_Load(object sender, EventArgs e) {
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetImages);
            if(!Page.IsPostBack) {
                SpreadsheetImages.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\AddressBook.xlsx"));
                AddEmployesToSpreadsheet(GetEmployees());
                SpreadsheetImages.Document.History.Clear();
            }
        }
        List<Employee> GetEmployees() {
            var context = new NorthwindContextSL();
            return context.Employees.ToList();
        }
        void AddEmployesToSpreadsheet(List<Employee> employees) {
            Worksheet worksheet = SpreadsheetImages.Document.Worksheets.ActiveWorksheet;
            if(worksheet.Shapes.Count > 0)
                return;

            const int StartAddressRowOffset = 4;
            int employeesCount = employees.Count;
            CreateRequiredRows(worksheet, employeesCount, StartAddressRowOffset);
            for(var i = 0; i < employeesCount; i++) {
                var rowOffset = StartAddressRowOffset + i;
                Employee employee = employees[i];
                worksheet["C" + rowOffset].Value = string.Format("{0} {1}", employee.FirstName, employee.LastName);
                worksheet["D" + rowOffset].Value = employee.BirthDate.ToString();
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
