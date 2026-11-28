Imports System
Imports System.Data
Imports System.Collections.Generic
Imports System.Web.UI
Imports System.Linq
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Mvc

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_CascadingComboBoxesBatch
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
        End Sub

        Protected Sub grid_CellEditorInitialize(ByVal sender As Object, ByVal e As ASPxGridViewEditorEventArgs)
            Dim gridView As ASPxGridView = TryCast(sender, ASPxGridView)
            If e.Column.FieldName = "CityId" Then
                Dim cmbCity As ASPxComboBox = (TryCast(e.Editor, ASPxComboBox))
                AddHandler cmbCity.Callback, AddressOf cmbCity_OnCallback
            End If
        End Sub
        Protected Sub FillCityCombo(ByVal cmb As ASPxComboBox, ByVal country As String)
            cmb.DataSourceID = Nothing
            cmb.Items.Clear()

            If Not String.IsNullOrEmpty(country) Then
                cmb.DataSource = WorldCitiesDataProvider.GetCities(Convert.ToInt32(country))
                cmb.DataBindItems()
            End If
        End Sub
        Private Sub cmbCity_OnCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            FillCityCombo(TryCast(source, ASPxComboBox), e.Parameter)
        End Sub
    End Class
End Namespace
