Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class SiteMap_FlowLayout
        Inherits Page

        Protected Sub MaximumDisplayItemsComboBox_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            SiteMapControl.FlowLayoutMaximumDisplayItems = Integer.Parse(MaximumDisplayItemsComboBox.SelectedItem.Value.ToString())
            MaximumDisplayItemsComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
