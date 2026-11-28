Imports System.Collections
Imports System.Web.UI
Imports DevExpress.Web.ASPxTreeList
Imports System
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxDropDownEdit_DropDownEdit
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(250)
        End Sub
        Protected Sub TreeList_CustomJSProperties(ByVal sender As Object, ByVal e As TreeListCustomJSPropertiesEventArgs)
            Dim treeList = TryCast(sender, ASPxTreeList.ASPxTreeList)
            Dim nameTable As New Hashtable()
            For Each node As TreeListNode In treeList.GetVisibleNodes()
                nameTable.Add(node.Key, String.Format("{0} {1}", node("FirstName"), node("LastName")))
            Next node
            e.Properties("cpEmployeeNames") = nameTable
        End Sub
    End Class
End Namespace
