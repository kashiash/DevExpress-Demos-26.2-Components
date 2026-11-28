Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Filtering_FilterBuilder
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            TreeList.SettingsFilterControl.ViewMode = If(cbEnableTextTab.Checked, FilterControlViewMode.VisualAndText, FilterControlViewMode.Visual)
            If Not IsPostBack Then
                TreeList.FilterExpression = "Contains([DepartmentName], 'ea')"
            End If
            cbEnableTextTab.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
