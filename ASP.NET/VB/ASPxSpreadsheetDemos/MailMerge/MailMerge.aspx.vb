Imports System
Imports System.Collections
Imports System.Configuration
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports System.Linq
Imports System.Web.UI.WebControls
Imports DevExpress.Internal
Imports DevExpress.Spreadsheet
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class MailMerge_MailMerge
        Inherits OfficeDemoPage

        Protected ReadOnly Property ConnectionString() As String
            Get
                Dim sqlExpressString As String = ConfigurationManager.ConnectionStrings("NorthwindConnectionString").ConnectionString
                Return If(Utils.PatchConnectionStrings, DbEngineDetector.PatchConnectionString(sqlExpressString), sqlExpressString)
            End Get
        End Property


        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            rblMailMergeMode.Theme = DemoHelper.Instance.Theme
            lblChosen.Theme = DemoHelper.Instance.Theme

            If Not IsCallback Then
                Dim resultingWorkbook As IWorkbook = GenerateMailMergeDocument()
                If resultingWorkbook IsNot Nothing Then
                    OpenResultingDocument(resultingWorkbook)
                End If
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
            End If
        End Sub

        Private Function GenerateMailMergeDocument() As IWorkbook
            Dim workbook As IWorkbook = Spreadsheet.Document
            LoadMailMergeTemplate(workbook)
            workbook.MailMergeDataSource = GetMailMergeDataSource()
            SetMailMergeMode(workbook)
            Return workbook.GenerateMailMergeDocuments()(0)
        End Function

        Private Function GetMailMergeDataSource() As IList
            Using context = New NorthwindContext()
                Return context.Employees.ToList()
            End Using
        End Function

        Private Sub LoadMailMergeTemplate(ByVal workbook As IWorkbook)
            workbook.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "EmployeesHorizontalTemplate.xlsx"))
        End Sub
        Private Sub SetMailMergeMode(ByVal workbook As IWorkbook)
            Dim mode As String = rblMailMergeMode.Value.ToString()
            workbook.DefinedNames.GetDefinedName("MAILMERGEMODE").RefersTo = String.Format("""{0}""", mode)
            If mode = "Worksheets" Then
                workbook.Worksheets(0).Columns(2).Width = 2440
            End If
        End Sub
        Private Sub OpenResultingDocument(ByVal resultingWorkbook As IWorkbook)
            Using result As New MemoryStream()
                For Each worksheet As Worksheet In resultingWorkbook.Worksheets
                    worksheet.Shapes(0).Left = CSng(worksheet.Columns(0).Width + (worksheet.Columns(1).Width - worksheet.Shapes(0).Width) \ 2)
                Next worksheet
                resultingWorkbook.SaveDocument(result, DocumentFormat.OpenXml)
                result.Seek(0, SeekOrigin.Begin)
                Spreadsheet.Open(Guid.NewGuid().ToString(), DocumentFormat.OpenXml, Function() result)
            End Using
        End Sub
    End Class
End Namespace
