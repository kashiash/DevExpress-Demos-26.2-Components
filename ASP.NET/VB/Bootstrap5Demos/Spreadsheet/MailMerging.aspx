<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_MailMerging" Codebehind="MailMerging.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="MailMerging">
        <script runat="server">
            Protected Sub SpreadsheetMailMerging_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not Page.IsPostBack Then
                    Dim resultingWorkbook = GenerateMailMergeDocument()
                    If resultingWorkbook IsNot Nothing Then
                        OpenResultingDocument(resultingWorkbook)
                    End If
                End If
            End Sub
            Function GenerateMailMergeDocument() As DevExpress.Spreadsheet.IWorkbook
                Dim workbook = SpreadsheetMailMerging.Document
                LoadMailMergeTemplate(workbook)
                workbook.MailMergeDataSource = GetMailMergeDataSource()
                Return workbook.GenerateMailMergeDocuments()(0)
            End Function
            Sub LoadMailMergeTemplate(ByVal workbook As DevExpress.Spreadsheet.IWorkbook)
                workbook.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\EmployeesHorizontalTemplate.xlsx"))
            End Sub
            Function GetMailMergeDataSource() As List(Of Employee)

                Dim context_Renamed = New NorthwindContextSL()
                Return context_Renamed.Employees.ToList()
            End Function
            Sub OpenResultingDocument(ByVal resultingWorkbook As DevExpress.Spreadsheet.IWorkbook)
                Using result As New MemoryStream()
                    For i As Integer = 0 To resultingWorkbook.Worksheets.Count - 1

                        Dim worksheet_Renamed = resultingWorkbook.Worksheets(i)
                        worksheet_Renamed.Shapes(0).Left = CSng(worksheet_Renamed.Columns(0).Width + (worksheet_Renamed.Columns(1).Width - worksheet_Renamed.Shapes(0).Width) \ 2)
                    Next i
                    resultingWorkbook.SaveDocument(result, DevExpress.Spreadsheet.DocumentFormat.OpenXml)
                    result.Seek(0, SeekOrigin.Begin)
                    SpreadsheetMailMerging.Open(Guid.NewGuid().ToString(), DevExpress.Spreadsheet.DocumentFormat.OpenXml, Function() result)
                End Using
            End Sub
        </script>
        <dx:BootstrapSpreadsheet ID="SpreadsheetMailMerging" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false"
            OnLoad="SpreadsheetMailMerging_Load">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>