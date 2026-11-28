Imports System
Imports System.Data.Entity
Imports System.Collections.Generic
Imports System.Data.Entity.ModelConfiguration

Namespace DevExpress.Web.Demos
    Partial Public Class HotelBookingDataContext
        Inherits ContextBase

        Public Sub New()
            Me.New("HotelBookingConnectionString")
        End Sub
        Public Sub New(ByVal connectionString As String)
            MyBase.New(connectionString)
        End Sub

        Protected Overrides Sub OnModelCreating(ByVal modelBuilder As DbModelBuilder)
            modelBuilder.Configurations.Add(New CityMap())
            modelBuilder.Configurations.Add(New HotelMap())
            modelBuilder.Configurations.Add(New PictureMap())
            modelBuilder.Configurations.Add(New ReservationsMap())
            modelBuilder.Configurations.Add(New ReviewsMap())
            modelBuilder.Configurations.Add(New RoomMap())
            modelBuilder.Configurations.Add(New Room_FeatureMap())
            modelBuilder.Configurations.Add(New Hotel_FeaturesMap())
            modelBuilder.Configurations.Add(New Metro_AreasMap())
        End Sub

        Public Overridable Property Cities() As DbSet(Of City)
        Public Overridable Property Features_List() As DbSet(Of Features_List)
        Public Overridable Property Guests() As DbSet(Of Guests)
        Public Overridable Property Hotel_Features() As DbSet(Of Hotel_Features)
        Public Overridable Property Hotel_Images() As DbSet(Of Hotel_Images)
        Public Overridable Property Hotels() As DbSet(Of Hotel)
        Public Overridable Property Metro_Areas() As DbSet(Of Metro_Areas)
        Public Overridable Property Pictures() As DbSet(Of Picture)
        Public Overridable Property Reservations() As DbSet(Of Reservations)
        Public Overridable Property Reviews() As DbSet(Of Reviews)
        Public Overridable Property Room_Features() As DbSet(Of Room_Feature)
        Public Overridable Property Room_Types() As DbSet(Of Room_Types)
        Public Overridable Property Rooms() As DbSet(Of Room)
    End Class

    Partial Public Class City
        Public Sub New()
            Hotels = New HashSet(Of Hotel)()
        End Sub

        Public Property ID() As Integer
        Public Property City_Name() As String
        Public Property State_Province() As String
        Public Property Country() As String
        Public Property Offer() As String
        Public Property City_Image() As String
        Public Property Metro_Area_ID() As Integer?

        Public Overridable Property Metro_Areas() As Metro_Areas
        Public Overridable Property Hotels() As ICollection(Of Hotel)
    End Class
    Partial Public Class CityMap
        Inherits EntityTypeConfiguration(Of City)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Cities")

            Me.Property(Function(t) t.Metro_Area_ID).HasColumnName("Metro_Area_ID")

            Me.HasRequired(Function(t) t.Metro_Areas).WithMany(Function(t) t.Cities).HasForeignKey(Function(d) d.Metro_Area_ID)
        End Sub
    End Class

    Partial Public Class Features_List
        Public Property ID() As Integer
        Public Property Feature_Name() As String
    End Class

    Partial Public Class Guests
        Public Property ID() As Integer
        Public Property First_Name() As String
        Public Property Last_Name() As String
        Public Property Title() As String
        Public Property Address() As String
        Public Property City() As String
        Public Property State() As String
        Public Property Postal_Code() As String
        Public Property Country() As String
        Public Property Phone_Number() As String
        Public Property Email() As String
        Public Property Password() As String
    End Class

    Partial Public Class Hotel_Features
        Public Property ID() As Integer
        Public Property Hotel_ID() As Integer?
        Public Property Description() As String

        Public Overridable Property Hotels() As Hotel
    End Class
    Partial Public Class Hotel_FeaturesMap
        Inherits EntityTypeConfiguration(Of Hotel_Features)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Hotel_Features")

            Me.HasRequired(Function(t) t.Hotels).WithMany(Function(t) t.Hotel_Features).HasForeignKey(Function(d) d.Hotel_ID)
        End Sub
    End Class

    Partial Public Class Hotel_Images
        Public Property ID() As Integer
        Public Property Hotel_ID() As Integer?
        Public Property Image_Id() As String

        Public Overridable Property Hotels() As Hotel
    End Class
    Partial Public Class Hotel_ImagesMap
        Inherits EntityTypeConfiguration(Of Hotel_Images)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Hotel_Images")

            Me.HasRequired(Function(t) t.Hotels).WithMany(Function(t) t.Hotel_Images).HasForeignKey(Function(d) d.Hotel_ID)
        End Sub
    End Class

    Partial Public Class Hotel
        Public Sub New()
            Hotel_Features = New HashSet(Of Hotel_Features)()
            Rooms = New List(Of Room)()
            Pictures = New List(Of Picture)()
            Hotel_Images = New HashSet(Of Hotel_Images)()
            Reviews = New HashSet(Of Reviews)()
        End Sub

        Public Property ID() As Integer
        Public Property Hotel_Name() As String
        Public Property Description() As String
        Public Property Hotel_Class() As String
        Public Property Room_Count() As Integer?
        Public Property Location_Rating() As String
        Public Property Avg_Customer_Rating() As Double?
        Public Property Our_Rating() As Double?
        Public Property Address() As String
        Public Property City_ID() As Integer?
        Public Property Postal_Code() As String
        Public Property Phone() As String
        Public Property Website() As String
        Public Property Metro_Area() As String

        Public Overridable Property Cities() As City
        Public Overridable Property Hotel_Features() As ICollection(Of Hotel_Features)
        Public Overridable Property Rooms() As List(Of Room)
        Public Overridable Property Pictures() As List(Of Picture)
        Public Overridable Property Hotel_Images() As ICollection(Of Hotel_Images)
        Public Overridable Property Reviews() As ICollection(Of Reviews)
    End Class
    Partial Public Class HotelMap
        Inherits EntityTypeConfiguration(Of Hotel)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Hotels")

            Me.HasRequired(Function(t) t.Cities).WithMany(Function(t) t.Hotels).HasForeignKey(Function(d) d.City_ID)
        End Sub
    End Class

    Partial Public Class Metro_Areas
        Public Sub New()
            Cities = New HashSet(Of City)()
        End Sub

        Public Property ID() As Integer
        Public Property Area_Name() As String
        Public Property Map_Image() As String
        Public Property Country() As String
        Public Property City() As String

        Public Overridable Property Cities() As ICollection(Of City)
    End Class
    Partial Public Class Metro_AreasMap
        Inherits EntityTypeConfiguration(Of Metro_Areas)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Metro_Areas")
            Me.Property(Function(t) t.Area_Name).HasColumnName("Area_Name")
        End Sub
    End Class

    Partial Public Class Picture
        Public Property ID() As Integer
        Public Property Picture_Id() As String
        Public Property Hotel_ID() As Integer?
        Public Property Room_ID() As Integer?

        Public Overridable Property Rooms() As Room
        Public Overridable Property Hotels() As Hotel
    End Class
    Partial Public Class PictureMap
        Inherits EntityTypeConfiguration(Of Picture)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Pictures")

            Me.HasRequired(Function(t) t.Hotels).WithMany(Function(t) t.Pictures).HasForeignKey(Function(t) t.Hotel_ID)

            Me.HasOptional(Function(t) t.Rooms).WithMany(Function(t) t.Pictures).HasForeignKey(Function(t) t.Room_ID)
        End Sub
    End Class

    Partial Public Class Reservations
        Public Property ID() As Integer
        Public Property Room_ID() As Integer?
        Public Property Check_In() As Date?
        Public Property Check_Out() As Date?
        Public Property Amount_Due() As Decimal?
        Public Property Amount_Paid() As Decimal?
        Public Property Reservation_Satus() As Integer?
        Public Property Number_Of_Adults() As Integer?
        Public Property Number_Of_Children() As Integer?
        Public Property Special_Requests() As String

        Public Overridable Property Rooms() As Room
    End Class
    Partial Public Class ReservationsMap
        Inherits EntityTypeConfiguration(Of Reservations)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Reservations")

            Me.HasRequired(Function(t) t.Rooms).WithMany(Function(t) t.Reservations).HasForeignKey(Function(d) d.Room_ID)
        End Sub
    End Class

    Partial Public Class Reviews
        Public Property ID() As Integer
        Public Property Hotel_ID() As Integer?
        Public Property Review_Text() As String
        Public Property Posted_On() As Date?
        Public Property Rating() As Double?
        Public Property Reviewer_Name() As String

        Public Overridable Property Hotel() As Hotel
    End Class
    Partial Public Class ReviewsMap
        Inherits EntityTypeConfiguration(Of Reviews)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Reviews")

            Me.Property(Function(t) t.Hotel_ID).HasColumnName("Hotel_ID")

            Me.HasOptional(Function(t) t.Hotel).WithMany(Function(t) t.Reviews).HasForeignKey(Function(d) d.Hotel_ID)
        End Sub
    End Class

    Partial Public Class Room_Feature
        Public Property ID() As Integer
        Public Property Room_ID() As Integer?
        Public Property Description() As String
        Public Property Feature_Image() As String

        Public Overridable Property Rooms() As Room
    End Class
    Partial Public Class Room_FeatureMap
        Inherits EntityTypeConfiguration(Of Room_Feature)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Room_Features")

            Me.HasOptional(Function(t) t.Rooms).WithMany(Function(t) t.Room_Features).HasForeignKey(Function(t) t.Room_ID)
        End Sub
    End Class

    Partial Public Class Room_Types
        Public Sub New()
            Rooms = New HashSet(Of Room)()
        End Sub

        Public Property ID() As Integer
        Public Property Type_Name() As String

        Public Overridable Property Rooms() As ICollection(Of Room)
    End Class

    Partial Public Class Room
        Public Sub New()
            Pictures = New HashSet(Of Picture)()
            Room_Features = New HashSet(Of Room_Feature)()
            Reservations = New HashSet(Of Reservations)()
        End Sub

        Public Property ID() As Integer
        Public Property Hotel_ID() As Integer?
        Public Property Room_Type() As Integer?
        Public Property Room_Short_Description() As String
        Public Property Nighly_Rate() As Decimal?
        Public Property Room_Image1() As String
        Public Property Room_Image2() As String
        Public Property Room_Image3() As String
        Public Property Room_Image4() As String
        Public Property Room_image5() As String

        Public Overridable Property Pictures() As ICollection(Of Picture)
        Public Overridable Property Room_Types() As Room_Types
        Public Overridable Property Hotels() As Hotel
        Public Overridable Property Room_Features() As ICollection(Of Room_Feature)
        Public Overridable Property Reservations() As ICollection(Of Reservations)
    End Class
    Partial Public Class RoomMap
        Inherits EntityTypeConfiguration(Of Room)

        Public Sub New()
            Me.HasKey(Function(t) t.ID)

            Me.ToTable("Rooms")

            Me.HasRequired(Function(t) t.Hotels).WithMany(Function(t) t.Rooms).HasForeignKey(Function(d) d.Hotel_ID)

            Me.HasOptional(Function(t) t.Room_Types).WithMany(Function(t) t.Rooms).HasForeignKey(Function(d) d.Room_Type)
        End Sub
    End Class
End Namespace
