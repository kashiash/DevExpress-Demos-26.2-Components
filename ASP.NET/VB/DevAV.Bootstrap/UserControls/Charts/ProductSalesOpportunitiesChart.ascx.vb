Imports System
Imports System.Collections.Generic
Imports System.Drawing.Imaging
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.DevAV

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_Charts_ProductSalesOpportunitiesChart
        Inherits UserControl


        Private selectedItemID_Renamed As Long = DataProvider.emptyEntryID

        Public Property SelectedItemID() As Long
            Get
                Return selectedItemID_Renamed
            End Get
            Set(ByVal value As Long)
                selectedItemID_Renamed = value
                LoadChartData()
            End Set
        End Property
        Public ReadOnly Property SelectedProduct() As Product
            Get
                Return DataProvider.Products.FirstOrDefault(Function(p) p.Id = SelectedItemID)
            End Get
        End Property

        Protected Sub LoadChartData()
            Dim product = SelectedProduct
            If product IsNot Nothing Then
                SalesOpportunitiesChart.DataSource = DataProvider.GetProductChartData(product)
            End If
        End Sub
    End Class
End Namespace
