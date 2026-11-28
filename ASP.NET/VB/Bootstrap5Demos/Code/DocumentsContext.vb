Imports System
Imports System.Collections.Generic
Imports System.Data.Entity
Imports System.Data.Entity.ModelConfiguration

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class DocumentsContextSL
        Inherits DbContext

        Shared Sub New()
            Database.SetInitializer(Of DocumentsContextSL)(Nothing)
        End Sub

        Public Sub New()
            MyBase.New("DocumentsConnectionStringSL")
        End Sub

        Protected Overrides Sub OnModelCreating(ByVal modelBuilder As DbModelBuilder)
            modelBuilder.Configurations.Add(New DBDocumentItemMap())
        End Sub

        Public Property Items() As DbSet(Of DocumentItem)
    End Class

    Public Class DocumentItem
        Public Property ID() As Integer
        Public Property Name() As String
        Public Property IsFolder() As Boolean
        Public Property ContentSize() As Long
        Public Property CreationTime() As Date
        Public Property LastWriteTime() As Date
        Public Property Data() As Byte()
        Public Property ParentID() As Integer
    End Class

    Public Class DBDocumentItemMap
        Inherits EntityTypeConfiguration(Of DocumentItem)

        Public Sub New()
            Me.HasKey(Function(i) i.ID)

            Me.Property(Function(i) i.Name).IsRequired()
            Me.Property(Function(i) i.IsFolder).IsRequired()

            Me.ToTable("Items")
        End Sub
    End Class
End Namespace
