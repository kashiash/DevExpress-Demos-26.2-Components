Imports DevExpress.Web.ASPxDiagram
Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class CustomShapes_ShapesWithBaseType
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Diagram.Import(File.ReadAllText(MapPath("~/App_Data/diagram-employees.json")))
                Diagram.CustomShapes.AddRange(GetEmployeesShapes())
            End If
        End Sub
        Private Shared Function GetEmployeesShapes() As IEnumerable(Of DiagramCustomShape)
            Dim provider = New CompanyEmployeesDataProviderSL()
            Return provider.GetCompanyEmployees().Select(Function(e) New DiagramCustomShape With {.Type = "emp" & e.EmployeeID, .BaseType = DiagramShapeType.Rectangle, .DefaultText = e.FirstName & " " & e.LastName, .CategoryName = "CategoryEmployees"})
        End Function
    End Class
End Namespace
