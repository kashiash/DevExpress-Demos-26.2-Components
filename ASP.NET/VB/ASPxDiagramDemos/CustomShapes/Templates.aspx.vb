Imports DevExpress.Web.ASPxDiagram
Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Document_Templates
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not IsPostBack Then
                Diagram.CustomShapes.AddRange(GetDepartmentShapes())
            End If
        End Sub
        Private Shared Function GetDepartmentShapes() As IEnumerable(Of DiagramCustomShape)
            Return DepartmentDataProvider.GetDepartments().Select(Function(d) New DiagramCustomShape With {.Type = "dep" & d.ID, .BaseType = DiagramShapeType.Rectangle, .DefaultWidth = 2D, .DefaultHeight = 0.75D, .AllowEditText = False, .AllowResize = False})
        End Function

        Protected Sub Diagram_CustomJSProperties(ByVal sender As Object, ByVal e As DevExpress.Web.CustomJSPropertiesEventArgs)
            e.Properties("cpDepartmentInfo") = DepartmentDataProvider.GetDepartments()
        End Sub

        Protected Sub Diagram_NodeDataBound(ByVal sender As Object, ByVal e As DiagramNodeEventArgs)
            e.Node.Type = "dep" & e.Node.Key
        End Sub
    End Class
End Namespace
