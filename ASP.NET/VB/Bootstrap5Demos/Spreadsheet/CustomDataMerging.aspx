<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Spreadsheet_CustomDataMerging" Codebehind="CustomDataMerging.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="CustomDataMerging">
        <script runat="server">
            Dim StartRowIndex As Integer = 10, MaxReportRowsCount As Integer = 15
            Protected ReadOnly Property Worksheet() As Worksheet
                Get
                    Return SpreadsheetCustomDataMerging.Document.Worksheets.ActiveWorksheet
                End Get
            End Property
            Protected Sub SpreadsheetCustomDataMerging_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not Page.IsPostBack Then
                    SpreadsheetCustomDataMerging.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\ExpenseReport.xlsx"))
                    Dim expenses = LoadExpensesReportData()
                    FillGeneralReportInfo(expenses.Info)
                    FillReport(expenses.Expenses)
                    SpreadsheetCustomDataMerging.Document.Worksheets.ActiveWorksheet.ActiveView.ShowGridlines = False
                    SpreadsheetCustomDataMerging.Document.History.Clear()
                End If
            End Sub
            Function LoadExpensesReportData() As ExpensesReport
                Using stream As Stream = File.OpenRead(HttpContext.Current.Server.MapPath("~/App_Data/Expenses.xml"))
                    Dim serializer = New System.Xml.Serialization.XmlSerializer(GetType(ExpensesReport))
                    Return DirectCast(serializer.Deserialize(stream), ExpensesReport)
                End Using
            End Function
            Sub FillGeneralReportInfo(ByVal info As ExpensesInfo)
                Worksheet("D2").Value = info.Purpose
                Worksheet("D3").Value = info.StatementNumber
                Worksheet("C7").Value = info.EmployeeName
                Worksheet("C8").Value = info.EmployeeDepartment
                Worksheet("G7").Value = info.EmployeePosition
                Worksheet("G8").Value = info.Manager
                Worksheet("K7").Value = info.SSN
                Worksheet("K8").Value = info.EmployeeID
            End Sub
            Sub FillReport(ByVal report As List(Of Expense))
                Dim reportCount As Integer = Math.Min(report.Count, MaxReportRowsCount)
                For i As Integer = 0 To reportCount - 1
                    Dim expense As Expense = report(i)
                    Dim rowOffset As Integer = StartRowIndex + i + 1
                    Worksheet("B" & rowOffset).Value = expense.CreationDate
                    Worksheet("C" & rowOffset).Value = expense.Account
                    Worksheet("D" & rowOffset).Value = expense.Description
                    Worksheet("F" & rowOffset).Value = expense.Hotel
                    Worksheet("H" & rowOffset).Value = expense.Transport
                    Worksheet("I" & rowOffset).Value = expense.Fuel
                    Worksheet("J" & rowOffset).Value = expense.Meals
                    Worksheet("L" & rowOffset).Value = expense.Phone
                    Worksheet("M" & rowOffset).Value = expense.Entertainment
                    Worksheet("N" & rowOffset).Value = expense.Misc
                Next i
            End Sub
            <XmlRoot("Expenses")>
            Public Class ExpensesReport
                Public Sub New()
                    Info = New ExpensesInfo()
                    Expenses = New List(Of Expense)()
                End Sub
                <XmlElement>
                Public Property Info() As ExpensesInfo
                <XmlElement("Expense")>
                Public Property Expenses() As List(Of Expense)
            End Class
            Public Class ExpensesInfo
                <XmlAttribute>
                Public Property Purpose() As String
                <XmlAttribute>
                Public Property StatementNumber() As Integer
                <XmlAttribute>
                Public Property EmployeeID() As Integer
                <XmlAttribute>
                Public Property EmployeeName() As String
                <XmlAttribute>
                Public Property EmployeePosition() As String
                <XmlAttribute>
                Public Property SSN() As String
                <XmlAttribute>
                Public Property EmployeeDepartment() As String
                <XmlAttribute>
                Public Property Manager() As String
            End Class
            Public Class Expense
                <XmlAttribute(AttributeName := "Date")>
                Public Property CreationDate() As Date
                <XmlAttribute>
                Public Property Account() As Integer
                <XmlAttribute>
                Public Property Description() As String
                <XmlAttribute>
                Public Property Hotel() As Double
                <XmlAttribute>
                Public Property Transport() As Double
                <XmlAttribute>
                Public Property Fuel() As Double
                <XmlAttribute>
                Public Property Meals() As Double
                <XmlAttribute>
                Public Property Phone() As Double
                <XmlAttribute>
                Public Property Misc() As Double
                <XmlAttribute>
                Public Property Entertainment() As Double
            End Class
        </script>
        <dx:BootstrapSpreadsheet ID="SpreadsheetCustomDataMerging" runat="server" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false"
            OnLoad="SpreadsheetCustomDataMerging_Load">
        </dx:BootstrapSpreadsheet>
    </demo:BootstrapDemoItem>
</asp:Content>