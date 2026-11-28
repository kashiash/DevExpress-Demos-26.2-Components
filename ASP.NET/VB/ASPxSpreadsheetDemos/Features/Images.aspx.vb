Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Internal
Imports DevExpress.Spreadsheet
Imports DevExpress.Web.Demos
Imports DevExpress.XtraSpreadsheet.API.Native.Implementation

Namespace DevExpress.Web.Demos
    Partial Public Class Features_Images
        Inherits OfficeDemoPage

        Protected ReadOnly Property ConnectionString() As String
            Get
                Dim sqlExpressString As String = ConfigurationManager.ConnectionStrings("NorthwindConnectionString").ConnectionString
                Return If(Utils.PatchConnectionStrings, DbEngineDetector.PatchConnectionString(sqlExpressString), sqlExpressString)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet)

            If Page.IsPostBack Then
                Return
            End If

            Dim filePath As String = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "AddressBook.xlsx")
            Spreadsheet.Open(filePath)

            Dim employees = GetEmployees()
            AddEmployesToSpreadsheet(employees)

            Spreadsheet.Document.History.Clear()
        End Sub

        Private Function GetEmployees() As IList(Of Employee)
            Using context = New NorthwindContext()
                Return context.Employees.ToList()
            End Using
        End Function


        Private Sub AddEmployesToSpreadsheet(ByVal employees As IList(Of Employee))
            Dim worksheet As Worksheet = Spreadsheet.Document.Worksheets.ActiveWorksheet
            If worksheet.Shapes.Count > 0 Then
                Return
            End If

            Const StartAddressRowOffset As Integer = 4
            CreateRequiredRows(worksheet, employees.Count, StartAddressRowOffset)
            For i = 0 To employees.Count - 1
                Dim rowOffset = StartAddressRowOffset + i
                Dim employee = employees(i)
                worksheet("C" & rowOffset).Value = String.Format("{0} {1}", employee.FirstName, employee.LastName)
                worksheet("D" & rowOffset).Value = employee.BirthDate.Value
                worksheet("E" & rowOffset).Value = employee.Country
                worksheet("F" & rowOffset).Value = employee.City
                worksheet("G" & rowOffset).Value = employee.Address
                worksheet("H" & rowOffset).Value = employee.HomePhone
                Dim photoMemoryStream As New MemoryStream(employee.Photo)
                worksheet.Pictures.AddPicture(New StreamDocumentImageSource(photoMemoryStream), worksheet("B" & rowOffset))
            Next i
        End Sub
        Private Sub CreateRequiredRows(ByVal worksheet As Worksheet, ByVal rowsCount As Integer, ByVal startAddressRowOffset As Integer)
            Dim sourceStyleRow = worksheet.Rows(startAddressRowOffset - 1)
            For i = 0 To rowsCount - 1
                Dim rowOffset = startAddressRowOffset + i
                If rowOffset > startAddressRowOffset Then
                    worksheet.Rows(rowOffset - 1).CopyFrom(sourceStyleRow)
                End If
            Next i
        End Sub
    End Class
End Namespace
