Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls
Imports System.Linq

Namespace DevExpress.Web.Demos
    Partial Public Class DataBinding_NodesAndEdges
        Inherits System.Web.UI.Page

        Private lastInsertedId As Object = Nothing
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub

        Protected Sub FlowNodeDataSource_Inserted(ByVal sender As Object, ByVal e As Microsoft.AspNet.EntityDataSource.EntityDataSourceChangedEventArgs)
            If TypeOf e.Entity Is FlowEntity Then
                lastInsertedId = CType(e.Entity, FlowEntity).ID
            End If
        End Sub

        Protected Sub ASPxDiagram1_ItemInserted(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxDiagram.DiagramItemInsertedEventArgs)
            e.KeyValue = lastInsertedId
        End Sub
    End Class
End Namespace
