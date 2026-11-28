Imports System
Imports System.Collections.Generic
Imports System.Configuration
Imports System.Data.Entity
Imports System.Data.Linq
Imports System.Linq
Imports System.Threading.Tasks
Imports System.Web
Imports DevExpress.Internal

Namespace DataContext
    Partial Public Class SalesContext

        Public Shared Function IsDatabasePopulated() As Boolean
            Using dataContext = New SalesContext()
                Return dataContext.IsDatabaseTablesPopulated()
            End Using
        End Function
        Public Shared Sub PopulateDatabaseIfNecessary()
            If Not IsDatabasePopulated() Then
                Dim dataGenerator As New DataGenerator(Sub(percentage) DatabasePopulatingProgressPercentValue = percentage)
                dataGenerator.MapTableToSeedMethod(Function(c) c.Regions, Function(d) d.CreateRegions()).MapTableToSeedMethod(Function(c) c.Cities, Function(d) d.CreateCities()).MapTableToSeedMethod(Function(c) c.Channels, Function(d) d.CreateChannels()).MapTableToSeedMethod(Function(c) c.Sectors, Function(d) d.CreateSectors()).MapTableToSeedMethod(Function(c) c.Contacts, Function(d) d.CreateContacts()).MapTableToSeedMethod(Function(c) c.Customers, Function(d) d.CreateCustomers()).MapTableToSeedMethod(Function(c) c.Plants, Function(d) d.CreatePlants()).MapTableToSeedMethod(Function(c) c.Products, Function(d) d.CreateProducts()).MapTableToSeedMethod(Function(c) c.Sales, Function(d) d.CreateSales()).Generate()
            End If
        End Sub
        Private Shared privateDatabasePopulatingProgressPercentValue As Integer
        Public Shared Property DatabasePopulatingProgressPercentValue() As Integer
            Get
                Return privateDatabasePopulatingProgressPercentValue
            End Get
            Private Set(ByVal value As Integer)
                privateDatabasePopulatingProgressPercentValue = value
            End Set
        End Property

        Private Function IsDatabaseTablesPopulated() As Boolean
            Dim hasAnyData As Boolean = Regions.Any() AndAlso Cities.Any() AndAlso Channels.Any() AndAlso Sectors.Any() AndAlso Contacts.Any() AndAlso Customers.Any() AndAlso Plants.Any() AndAlso Products.Any() AndAlso Sales.Any()
            Return hasAnyData AndAlso Sales.Any(Function(s) s.SaleDate.Year = Date.Today.Year)
        End Function
    End Class
End Namespace
