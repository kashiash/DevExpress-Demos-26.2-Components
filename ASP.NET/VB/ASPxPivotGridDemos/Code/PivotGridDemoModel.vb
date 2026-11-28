Imports System
Imports System.Collections.Generic
Imports System.Data.Entity
Imports System.Data.Entity.ModelConfiguration
Imports DevExpress.Web.Demos

Namespace PivotGridDemoModel
    Partial Public Class PivotGridDemoContext
        Inherits ContextBase

        Shared Sub New()
            Database.SetInitializer(Of PivotGridDemoContext)(Nothing)
        End Sub
        Public Sub New()
            MyBase.New("PivotGridServerModeDemoConnectionString")
        End Sub

        Public Property Categories() As DbSet(Of Category)
        Public Property Customers() As DbSet(Of Customer)
        Public Property Orders() As DbSet(Of Order)
        Public Property Products() As DbSet(Of Product)
        Public Property Sales() As DbSet(Of Sale)
        Public Property SalesPeople() As DbSet(Of SalesPerson)

        Protected Overrides Sub OnModelCreating(ByVal modelBuilder As DbModelBuilder)
            modelBuilder.Configurations.Add(New CategoryMap())
            modelBuilder.Configurations.Add(New CustomerMap())
            modelBuilder.Configurations.Add(New OrderMap())
            modelBuilder.Configurations.Add(New ProductMap())
            modelBuilder.Configurations.Add(New SaleMap())
            modelBuilder.Configurations.Add(New SalesPersonMap())
        End Sub
    End Class

    Public Class Category
        Public Sub New()
            Products = New List(Of Product)()
        End Sub

        Public Property CategoryID() As Integer
        Public Property CategoryName() As String
        Public Overridable Property Products() As ICollection(Of Product)
    End Class
    Public Class CategoryMap
        Inherits EntityTypeConfiguration(Of Category)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.CategoryID)

            ' Properties
            Me.Property(Function(t) t.CategoryName).HasMaxLength(100)

            ' Table & Column Mappings
            Me.ToTable("Categories")
            Me.Property(Function(t) t.CategoryID).HasColumnName("OID")
        End Sub
    End Class

    Public Class Customer
        Public Sub New()
            Orders = New List(Of Order)()
        End Sub

        Public Property CustomerID() As Integer
        Public Property CustomerName() As String
        Public Overridable Property Orders() As ICollection(Of Order)
    End Class
    Public Class CustomerMap
        Inherits EntityTypeConfiguration(Of Customer)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.CustomerID)

            ' Properties
            Me.Property(Function(t) t.CustomerName).HasMaxLength(100)

            ' Table & Column Mappings
            Me.ToTable("Customers")
            Me.Property(Function(t) t.CustomerID).HasColumnName("OID")
        End Sub
    End Class

    Public Class Order
        Public Sub New()
            Sales = New List(Of Sale)()
        End Sub

        Public Property OrderID() As Integer
        Public Property SalesPersonID() As Integer?
        Public Property CustomerID() As Integer?
        Public Property OrderDate() As Date?
        Public Overridable Property Customer() As Customer
        Public Overridable Property SalesPerson() As SalesPerson
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Public Class OrderMap
        Inherits EntityTypeConfiguration(Of Order)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.OrderID)

            ' Table & Column Mappings
            Me.ToTable("Orders")
            Me.Property(Function(t) t.OrderID).HasColumnName("OID")
            Me.Property(Function(t) t.CustomerID).HasColumnName("Customer")
            Me.Property(Function(t) t.SalesPersonID).HasColumnName("SalesPerson")

            ' Relationships
            Me.HasOptional(Function(t) t.SalesPerson).WithMany(Function(t) t.Orders).HasForeignKey(Function(d) d.SalesPersonID)
            Me.HasOptional(Function(t) t.Customer).WithMany(Function(t) t.Orders).HasForeignKey(Function(d) d.CustomerID)
        End Sub
    End Class

    Public Class Product
        Public Sub New()
            Sales = New List(Of Sale)()
        End Sub

        Public Property ProductID() As Integer
        Public Property ProductName() As String
        Public Property CategoryID() As Integer?
        Public Overridable Property Category() As Category
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Public Class ProductMap
        Inherits EntityTypeConfiguration(Of Product)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.ProductID)

            ' Properties
            Me.Property(Function(t) t.ProductName).HasMaxLength(100)

            ' Table & Column Mappings
            Me.ToTable("Products")
            Me.Property(Function(t) t.ProductID).HasColumnName("OID")
            Me.Property(Function(t) t.ProductName).HasColumnName("ProductName")
            Me.Property(Function(t) t.CategoryID).HasColumnName("Category")

            ' Relationships
            Me.HasOptional(Function(t) t.Category).WithMany(Function(t) t.Products).HasForeignKey(Function(d) d.CategoryID)
        End Sub
    End Class

    Public Class Sale
        Public Property SaleID() As Integer
        Public Property OrderID() As Integer?
        Public Property ProductID() As Integer?
        Public Property Quantity() As Integer?
        Public Property UnitPrice() As Decimal?
        Public Overridable Property Order() As Order
        Public Overridable Property Product() As Product
    End Class
    Public Class SaleMap
        Inherits EntityTypeConfiguration(Of Sale)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.SaleID)

            ' Properties
            Me.Property(Function(t) t.UnitPrice).HasColumnType("money")

            ' Table & Column Mappings
            Me.ToTable("Sales")
            Me.Property(Function(t) t.SaleID).HasColumnName("OID")
            Me.Property(Function(t) t.ProductID).HasColumnName("Product")
            Me.Property(Function(t) t.OrderID).HasColumnName("Order")

            ' Relationships
            Me.HasOptional(Function(t) t.Order).WithMany(Function(t) t.Sales).HasForeignKey(Function(d) d.OrderID)
            Me.HasOptional(Function(t) t.Product).WithMany(Function(t) t.Sales).HasForeignKey(Function(d) d.ProductID)
        End Sub
    End Class

    Public Class SalesPerson
        Public Sub New()
            Orders = New List(Of Order)()
        End Sub

        Public Property SalesPersonID() As Integer
        Public Property SalesPersonName() As String
        Public Overridable Property Orders() As ICollection(Of Order)
    End Class
    Public Class SalesPersonMap
        Inherits EntityTypeConfiguration(Of SalesPerson)

        Public Sub New()
            ' Primary Key
            Me.HasKey(Function(t) t.SalesPersonID)

            ' Properties
            Me.Property(Function(t) t.SalesPersonName).HasMaxLength(100)

            ' Table & Column Mappings
            Me.ToTable("SalesPeople")
            Me.Property(Function(t) t.SalesPersonID).HasColumnName("OID")
        End Sub
    End Class
End Namespace

