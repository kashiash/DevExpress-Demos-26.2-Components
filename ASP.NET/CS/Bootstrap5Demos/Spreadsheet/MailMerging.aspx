<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_MailMerging" Codebehind="MailMerging.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MailMerging">
        <script runat="server">
            protected void SpreadsheetMailMerging_Load(object sender, EventArgs e) {
                if(!Page.IsPostBack) {
                    var resultingWorkbook = GenerateMailMergeDocument();
                    if(resultingWorkbook != null)
                        OpenResultingDocument(resultingWorkbook);
                }
            }
            DevExpress.Spreadsheet.IWorkbook GenerateMailMergeDocument() {
                var workbook = SpreadsheetMailMerging.Document;
                LoadMailMergeTemplate(workbook);
                workbook.MailMergeDataSource = GetMailMergeDataSource();
                return workbook.GenerateMailMergeDocuments()[0];
            }
            void LoadMailMergeTemplate(DevExpress.Spreadsheet.IWorkbook workbook) {
                workbook.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, @"Spreadsheet\\EmployeesHorizontalTemplate.xlsx"));
            }
            List<Employee> GetMailMergeDataSource() {
                var context = new NorthwindContextSL();
                return context.Employees.ToList();
            }
            void OpenResultingDocument(DevExpress.Spreadsheet.IWorkbook resultingWorkbook) {
                using(MemoryStream result = new MemoryStream()) {
                    for(int i = 0; i < resultingWorkbook.Worksheets.Count; i++) {
                        var worksheet = resultingWorkbook.Worksheets[i];
                        worksheet.Shapes[0].Left = (float)(worksheet.Columns[0].Width + (worksheet.Columns[1].Width - worksheet.Shapes[0].Width) / 2);
                    }
                    resultingWorkbook.SaveDocument(result, DevExpress.Spreadsheet.DocumentFormat.OpenXml);
                    result.Seek(0, SeekOrigin.Begin);
                    SpreadsheetMailMerging.Open(Guid.NewGuid().ToString(), DevExpress.Spreadsheet.DocumentFormat.OpenXml, () => { return result; });
                }
            }
        </script>
        <dx:BootstrapSpreadsheet ID="SpreadsheetMailMerging" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false"
            OnLoad="SpreadsheetMailMerging_Load">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>
