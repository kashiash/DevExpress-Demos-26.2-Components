Imports System
Imports DevExpress.Web
Imports System.Web.UI
Imports System.Xml

Namespace DevExpress.Web.Demos
    Partial Public Class NavBar_Templates
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
        End Sub
        Protected Function GetText(ByVal group As Object) As String
            Dim xmlElement As XmlElement = TryCast((TryCast((TryCast(group, NavBarGroup)).DataItem, IHierarchyData)).Item, XmlElement)
            Return xmlElement.InnerXml
        End Function
    End Class
End Namespace
