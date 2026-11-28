Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.ASPxScheduler.Drawing

Namespace DevExpress.Web.Demos.Bootstrap
    Public NotInheritable Class CustomAppointmentsHelper

        Private Sub New()
        End Sub

        Public Const ImagePath As String = "~/Content/CustomAppointments/"
        Public Const CustomImagesOccurenceIndex As Integer = 0
        Public Const CustomImagesExceptionIndex As Integer = 1
        Public Const CustomImagesBizTripIndex As Integer = 2
        Public Const CustomImagesHolidayIndex As Integer = 3


        Private Shared customImages_Renamed As ImagePropertiesCollection
        Public Shared ReadOnly Property CustomImages() As ImagePropertiesCollection
            Get
                If customImages_Renamed Is Nothing Then
                    customImages_Renamed = CreateCustomImages()
                End If
                Return customImages_Renamed
            End Get
        End Property
        Private Shared Function CreateCustomImages() As ImagePropertiesCollection
            Dim images As New ImagePropertiesCollection()
            AddCustomImage(images, "CustomReccurence.png")
            AddCustomImage(images, "CustomException.png")
            AddCustomImage(images, "CustomBizTrip.png")
            AddCustomImage(images, "CustomHoliday.png")
            Return images
        End Function
        Private Shared Sub AddCustomImage(ByVal target As ImagePropertiesCollection, ByVal fileName As String)
            Dim url As String = ImagePath & fileName
            Dim image As New ImageProperties(url)
            image.Width = Unit.Pixel(15)
            image.Height = Unit.Pixel(15)
            target.Add(image)
        End Sub
        Public Shared Sub AddNotRecurrentAppointmentImages(ByVal c As AppointmentImageInfoCollection)
            AddImageByIndex(c, CustomImagesBizTripIndex)
            AddImageByIndex(c, CustomImagesHolidayIndex)
        End Sub
        Public Shared Sub AddRecurrentAppointmentImages(ByVal c As AppointmentImageInfoCollection, ByVal isException As Boolean)
            If isException Then
                AddImageByIndex(c, CustomImagesExceptionIndex)
                AddImageByUrl(c, "~/Content/CustomAppointments/Warning.png", Unit.Pixel(24), Unit.Pixel(24))
            Else
                AddImageByIndex(c, CustomImagesOccurenceIndex)
            End If
        End Sub
        Private Shared Sub AddImageByIndex(ByVal c As AppointmentImageInfoCollection, ByVal index As Integer)
            Dim info As New AppointmentImageInfo()
            info.ImageIndex = index
            c.Add(info)
        End Sub
        Private Shared Sub AddImageByUrl(ByVal c As AppointmentImageInfoCollection, ByVal url As String, ByVal width As Unit, ByVal height As Unit)
            Dim imageProperties As New ImageProperties(url)
            imageProperties.Width = width
            imageProperties.Height = height
            Dim info As New AppointmentImageInfo()
            info.ImageProperties = imageProperties
            c.Add(info)
        End Sub
        Private Shared Sub AddImageByType(ByVal c As AppointmentImageInfoCollection, ByVal type As DevExpress.XtraScheduler.Drawing.AppointmentImageType)
            c.AddStandard(type)
        End Sub
    End Class
End Namespace
