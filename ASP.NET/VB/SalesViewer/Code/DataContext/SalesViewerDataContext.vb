Imports System
Imports System.Linq
Imports System.Data.Entity
Imports System.Collections.Generic
Imports System.Data.Entity.ModelConfiguration
Imports System.Data.Entity.ModelConfiguration.Configuration
Imports System.ComponentModel.DataAnnotations.Schema
Imports DevExpress.Web.Demos

Namespace DataContext
    Partial Public Class SalesContext
        Inherits ContextBase

        Public Sub New()
            MyBase.New("SalesViewerConnectionString")
            Configuration.AutoDetectChangesEnabled = False
        End Sub

        Public Overridable Property Channels() As DbSet(Of Channel)
        Public Overridable Property Cities() As DbSet(Of City)
        Public Overridable Property Contacts() As DbSet(Of Contact)
        Public Overridable Property Customers() As DbSet(Of Customer)
        Public Overridable Property Plants() As DbSet(Of Plant)
        Public Overridable Property Products() As DbSet(Of Product)
        Public Overridable Property Regions() As DbSet(Of Region)
        Public Overridable Property Sales() As DbSet(Of Sale)
        Public Overridable Property Sectors() As DbSet(Of Sector)

        Protected Overrides Sub OnModelCreating(ByVal modelBuilder As DbModelBuilder)
            modelBuilder.Configurations.Add(New ChannelsMap())
            modelBuilder.Configurations.Add(New CitiesMap())
            modelBuilder.Configurations.Add(New ContactsMap())
            modelBuilder.Configurations.Add(New CustomersMap())
            modelBuilder.Configurations.Add(New PlantsMap())
            modelBuilder.Configurations.Add(New ProductsMap())
            modelBuilder.Configurations.Add(New RegionsMap())
            modelBuilder.Configurations.Add(New SectorsMap())
        End Sub
    End Class

    Partial Public Class Channel
        Public Sub New()
            Sales = New HashSet(Of Sale)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Partial Public Class City
        Public Sub New()
            Contacts = New HashSet(Of Contact)()
            Customers = New HashSet(Of Customer)()
            Plants = New HashSet(Of Plant)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Property Latitude() As Double
        Public Property Longitude() As Double
        Public Property Map() As String
        Public Property Country() As String
        Public Property State() As String

        Public Overridable Property Contacts() As ICollection(Of Contact)
        Public Overridable Property Customers() As ICollection(Of Customer)
        Public Overridable Property Plants() As ICollection(Of Plant)
    End Class
    Partial Public Class Contact
        Public Sub New()
            Products = New HashSet(Of Product)()
        End Sub

        Public Property Id() As Integer

        Public Property FullName() As String
        Public Property Phone() As String
        Public Property Email() As String
        Public Property Address() As String
        Public Property Zip() As String
        Public Property CityId() As Integer?
        Public Overridable Property City() As City
        Public Overridable Property Products() As ICollection(Of Product)
    End Class
    Partial Public Class Customer
        Public Sub New()
            Sales = New HashSet(Of Sale)()
        End Sub

        Public Property Id() As Integer

        Public Property FullName() As String
        Public Property Phone() As String
        Public Property Fax() As String
        Public Property Address() As String
        Public Property Zip() As String
        Public Property CityId() As Integer
        Public Overridable Property City() As City
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Partial Public Class Plant
        Public Sub New()
            Products = New HashSet(Of Product)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Property Address() As String
        Public Property Zip() As String
        Public Property CityId() As Integer
        Public Overridable Property City() As City
        Public Overridable Property Products() As ICollection(Of Product)
    End Class
    Partial Public Class Product
        Public Sub New()
            Sales = New HashSet(Of Sale)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Property Description() As String
        Public Property BaseCost() As Double
        Public Property ListPrice() As Double
        Public Property UnitsInInventory() As Integer
        Public Property PlantId() As Integer
        Public Property ProjectManagerId() As Integer
        Public Property SupportManagerId() As Integer
        Public Property UnitsInManufacturing() As Integer
        Public Overridable Property ProjectManager() As Contact
        Public Overridable Property SupportManager() As Contact
        Public Overridable Property Plant() As Plant
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Partial Public Class Region
        Public Sub New()
            Sales = New HashSet(Of Sale)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class
    Partial Public Class Sale
        Public Property Id() As Integer
        Public Property Units() As Integer
        Public Property CostPerUnit() As Double
        Public Property Discount() As Double
        Public Property TotalCost() As Double
        Public Property SaleDate() As Date
        Public Property ProductId() As Integer
        Public Property RegionId() As Integer
        Public Property ChannelId() As Integer
        Public Property SectorId() As Integer
        Public Property CustomerId() As Integer
        Public Overridable Property Channel() As Channel
        Public Overridable Property Customer() As Customer
        Public Overridable Property Product() As Product
        Public Overridable Property Region() As Region
        Public Overridable Property Sector() As Sector
    End Class
    Partial Public Class Sector
        Public Sub New()
            Sales = New HashSet(Of Sale)()
        End Sub

        Public Property Id() As Integer
        Public Property Name() As String
        Public Overridable Property Sales() As ICollection(Of Sale)
    End Class

    Partial Public Class ChannelsMap
        Inherits EntityTypeConfiguration(Of Channel)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Sales).WithRequired(Function(e) e.Channel).HasForeignKey(Function(e) e.ChannelId).WillCascadeOnDelete(True)
        End Sub
    End Class
    Partial Public Class CitiesMap
        Inherits EntityTypeConfiguration(Of City)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Map).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Country).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.State).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Contacts).WithOptional(Function(e) e.City).HasForeignKey(Function(e) e.CityId).WillCascadeOnDelete(False)

            Me.HasMany(Function(e) e.Customers).WithRequired(Function(e) e.City).HasForeignKey(Function(e) e.CityId).WillCascadeOnDelete(True)

            Me.HasMany(Function(e) e.Plants).WithRequired(Function(e) e.City).HasForeignKey(Function(e) e.CityId).WillCascadeOnDelete(True)
        End Sub
    End Class
    Partial Public Class ContactsMap
        Inherits EntityTypeConfiguration(Of Contact)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.FullName).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Phone).HasMaxLength(4000)
            Me.Property(Function(t) t.Email).HasMaxLength(4000)
            Me.Property(Function(t) t.Address).HasMaxLength(4000)
            Me.Property(Function(t) t.Zip).HasMaxLength(4000)

            Me.HasMany(Function(e) e.Products).WithRequired(Function(e) e.ProjectManager).HasForeignKey(Function(e) e.ProjectManagerId).WillCascadeOnDelete(False)

            Me.HasMany(Function(e) e.Products).WithRequired(Function(e) e.SupportManager).HasForeignKey(Function(e) e.SupportManagerId).WillCascadeOnDelete(False)
        End Sub
    End Class
    Partial Public Class CustomersMap
        Inherits EntityTypeConfiguration(Of Customer)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.FullName).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Phone).HasMaxLength(4000)
            Me.Property(Function(t) t.Fax).HasMaxLength(4000)
            Me.Property(Function(t) t.Address).HasMaxLength(4000)
            Me.Property(Function(t) t.Zip).HasMaxLength(4000)

            Me.HasMany(Function(e) e.Sales).WithRequired(Function(e) e.Customer).HasForeignKey(Function(e) e.CustomerId).WillCascadeOnDelete(True)
        End Sub
    End Class
    Partial Public Class PlantsMap
        Inherits EntityTypeConfiguration(Of Plant)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Address).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Zip).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Products).WithRequired(Function(e) e.Plant).HasForeignKey(Function(e) e.PlantId).WillCascadeOnDelete(True)
        End Sub
    End Class
    Partial Public Class ProductsMap
        Inherits EntityTypeConfiguration(Of Product)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)
            Me.Property(Function(t) t.Description).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Sales).WithRequired(Function(e) e.Product).HasForeignKey(Function(e) e.ProductId).WillCascadeOnDelete(False)
        End Sub
    End Class
    Partial Public Class RegionsMap
        Inherits EntityTypeConfiguration(Of Region)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Sales).WithRequired(Function(e) e.Region).HasForeignKey(Function(e) e.RegionId).WillCascadeOnDelete(True)
        End Sub
    End Class
    Partial Public Class SalesMap
        Inherits EntityTypeConfiguration(Of Sale)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)
            Me.Property(Function(t) t.Id).IsIdentity()
        End Sub
    End Class
    Partial Public Class SectorsMap
        Inherits EntityTypeConfiguration(Of Sector)

        Public Sub New()
            Me.HasKey(Function(t) t.Id)

            Me.Property(Function(t) t.Id).IsIdentity()
            Me.Property(Function(t) t.Name).IsRequired().HasMaxLength(4000)

            Me.HasMany(Function(e) e.Sales).WithRequired(Function(e) e.Sector).HasForeignKey(Function(e) e.SectorId).WillCascadeOnDelete(True)
        End Sub
    End Class

    Public Module SalesContextExtensions

        <System.Runtime.CompilerServices.Extension> _
        Public Function IsIdentity(ByVal instance As PrimitivePropertyConfiguration) As PrimitivePropertyConfiguration
            Return instance.HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity)
        End Function
    End Module
End Namespace
