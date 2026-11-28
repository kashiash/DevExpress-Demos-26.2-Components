Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class FilterPopup
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ASPxPivotGrid1.OptionsCustomization.FilterPopupWindowMinWidth = 400
            ASPxPivotGrid1.OptionsCustomization.FilterPopupWindowMinHeight = 300

            If Not IsPostBack Then
                fieldCategory.FilterValues.SetValues(New Object() { "Beverages" }, DevExpress.XtraPivotGrid.PivotFilterType.Included, False)
            End If
            ASPxPivotGrid1.ReloadData()
            cbShowListBoxSearchUI.Theme = DemoHelper.Instance.Theme
            cbShowOnlyAvailableItems.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub cbShowListBoxSearchUI_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            ASPxPivotGrid1.OptionsFilter.ShowListBoxSearchUI = cbShowListBoxSearchUI.Checked
        End Sub
        Protected Sub cbShowOnlyAvailableItems_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs)
            ASPxPivotGrid1.OptionsFilter.ShowOnlyAvailableItems = cbShowOnlyAvailableItems.Checked
        End Sub

    End Class
End Namespace
