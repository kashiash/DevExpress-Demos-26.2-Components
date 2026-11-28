Imports System
Imports System.Linq
Imports DevExpress.DevAV
Imports DevExpress.Web
Imports DevExpress.Web.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class UserControls_ViewControls_ContactsImageSlider
        Inherits DetailUserControl

        Protected ReadOnly Property SelectedCustomer() As Customer
            Get
                Return DataProvider.Customers.FirstOrDefault(Function(c) c.Id = OwnerPage.SelectedItemID)
            End Get
        End Property

        Public Overrides Sub Update()
            Dim customer = SelectedCustomer
            If customer IsNot Nothing Then
                ImageSlider.DataSource = customer.Employees
            End If
            ImageSlider.DataBind()
        End Sub

        Protected Function GetThumbnailImageUrl(ByVal container As ImageSliderItemTemplateContainer) As String
            Dim customerEmployee = CType(container.Item.DataItem, CustomerEmployee)
            Return ResolveClientUrl(DemoUtils.ImageLoader.CustomerEmployeeImageVirtPath(customerEmployee.Id))
        End Function
    End Class
End Namespace
