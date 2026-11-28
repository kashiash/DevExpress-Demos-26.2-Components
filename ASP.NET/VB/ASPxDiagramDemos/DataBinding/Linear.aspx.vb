Imports DevExpress.Web.Demos
Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_Linear
        Inherits System.Web.UI.Page

        Private lastInsertedId As Object = Nothing

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub

        Protected Sub DepartmentDataSource_Inserted(ByVal sender As Object, ByVal e As Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs)
            If TypeOf e.Entity Is Department Then
                lastInsertedId = CType(e.Entity, Department).ID
            End If
        End Sub

        Protected Sub Diagram_NodeInserted(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs)
            e.KeyValue = lastInsertedId
        End Sub
    End Class
End Namespace
