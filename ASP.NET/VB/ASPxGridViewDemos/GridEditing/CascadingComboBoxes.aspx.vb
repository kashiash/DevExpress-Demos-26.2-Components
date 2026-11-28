Imports System
Imports System.Data
Imports System.Collections.Generic
Imports System.Web.UI
Imports System.Linq
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Demos.Mvc

Namespace DevExpress.Web.Demos
    Partial Public Class GridEditing_CascadingComboBoxes
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            If Not IsPostBack Then
                grid.StartEdit(3)
            End If
        End Sub

        Protected Sub grid_CellEditorInitialize(ByVal sender As Object, ByVal e As ASPxGridViewEditorEventArgs)
            Dim gridView As ASPxGridView = TryCast(sender, ASPxGridView)
            If gridView.IsEditing AndAlso e.Column.FieldName = "CityId" Then
                Dim comboboxCity As ASPxComboBox = TryCast(e.Editor, ASPxComboBox)
                AddHandler comboboxCity.Callback, AddressOf cmbCity_OnCallback
                Dim currentCountry = gridView.GetRowValues(e.VisibleIndex, "CountryId")
                If hasValidationErrors Then
                    FillCityCombo(comboboxCity, lastValidCountry)
                Else
                    If e.KeyValue IsNot DBNull.Value AndAlso e.KeyValue IsNot Nothing AndAlso currentCountry IsNot Nothing AndAlso currentCountry IsNot DBNull.Value Then
                        FillCityCombo(comboboxCity, currentCountry.ToString())
                    Else
                        comboboxCity.DataSourceID = Nothing
                        comboboxCity.Items.Clear()
                    End If
                End If
            End If
        End Sub
        Protected Sub FillCityCombo(ByVal cmb As ASPxComboBox, ByVal country As String)
            If String.IsNullOrEmpty(country) Then
                Return
            End If

            cmb.DataSourceID = Nothing
            cmb.DataSource = WorldCitiesDataProvider.GetCities(Convert.ToInt32(country))
            cmb.DataBindItems()
        End Sub
        Private Sub cmbCity_OnCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
            FillCityCombo(TryCast(source, ASPxComboBox), e.Parameter)
        End Sub

        Private lastValidCountry As String = Nothing
        Private hasValidationErrors As Boolean = False
        Protected Sub grid_RowValidating(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxDataValidationEventArgs)
            Dim newCustomerName As String = e.NewValues("CustomerName").ToString()
            If newCustomerName.Split(New String() { " " }, StringSplitOptions.RemoveEmptyEntries).Length <> 2 Then
                e.Errors((TryCast(sender, ASPxGridView)).Columns("CustomerName")) = "The customer name should be in the following format: <First Name> <Last Name>"
                hasValidationErrors = True
                lastValidCountry = e.NewValues("CountryId").ToString()
            End If
        End Sub
    End Class
End Namespace
