Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.IO
Imports System.Linq
Imports DevExpress.Internal
Imports DevExpress.Spreadsheet
Imports DevExpress.Web.Demos
Imports DevExpress.XtraSpreadsheet.API.Native.Implementation

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_Images
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetImages)
            If Not Page.IsPostBack Then
                SpreadsheetImages.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\AddressBook.xlsx"))
                AddEmployesToSpreadsheet(GetEmployees())
                SpreadsheetImages.Document.History.Clear()
            End If
        End Sub
        Private Function GetEmployees() As List(Of Employee)

            Dim context_Renamed = New NorthwindContextSL()
            Return context_Renamed.Employees.ToList()
        End Function
        Private Sub AddEmployesToSpreadsheet(ByVal employees As List(Of Employee))
            Dim worksheet As Worksheet = SpreadsheetImages.Document.Worksheets.ActiveWorksheet
            If worksheet.Shapes.Count > 0 Then
                Return
            End If

            Const StartAddressRowOffset As Integer = 4
            Dim employeesCount As Integer = employees.Count
            CreateRequiredRows(worksheet, employeesCount, StartAddressRowOffset)
            For i = 0 To employeesCount - 1
                Dim rowOffset = StartAddressRowOffset + i
                Dim employee As Employee = employees(i)
                worksheet("C" & rowOffset).Value = String.Format("{0} {1}", employee.FirstName, employee.LastName)
                worksheet("D" & rowOffset).Value = employee.BirthDate.ToString()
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
