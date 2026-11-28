Imports System
Imports System.Linq
Imports System.Collections.Generic
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class MapsIntegration
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If IsPostBack AndAlso (Not IsCallback) Then
                pivotGrid.DataBind()
            End If
        End Sub
        Protected Sub pivotGrid_CustomJsProperties(ByVal sender As Object, ByVal e As DevExpress.Web.CustomJSPropertiesEventArgs)
            e.Properties.Add("cpCountrySales", GetCountrySales())
        End Sub
        Private Function GetCountrySales() As List(Of Object)
            Dim res As New List(Of Object)()
            Dim isColumn As Boolean = fieldCountry.IsColumn
            For Each country As String In fieldCountry.GetVisibleValues()
                Dim quantity As Decimal = 0
                If fieldCountry.IsColumn Then
                    quantity = Convert.ToDecimal(pivotGrid.GetCellValue(New Object() { country }, New Object(){}, fieldQuantity))
                Else
                    quantity = Convert.ToDecimal(pivotGrid.GetCellValue(New Object(){}, New Object() { country }, fieldQuantity))
                End If
                res.Add(New With {Key .Country = country, Key .Quantity = quantity})
            Next country
            Return res
        End Function
    End Class
End Namespace
