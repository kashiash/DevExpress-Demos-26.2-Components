Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Xml.Serialization

Namespace DevExpress.Web.Demos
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
End Namespace
