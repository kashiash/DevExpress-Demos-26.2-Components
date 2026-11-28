Imports System
Imports System.Collections.Generic

Namespace DevExpress.Web.Demos
    Partial Public Class Booking
        Inherits BasePage

        Public Sub New()
            MyBase.New("Booking")
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            HotelImage.ImageUrl = State.Hotel.PrimaryPicture.Url

            HotelSummaryControl.hotel = State.Hotel

            RoomFeaturesDataView.DataSource = State.Room.Room_Features
            RoomFeaturesDataView.DataBind()

            BindPriceRepeater()
        End Sub

        Protected Sub ReportPopupControl_WindowCallback(ByVal sender As Object, ByVal e As PopupWindowCallbackArgs)
            InvoiceDocumentViewer.OpenReport(DataProvider.CreateReport(State))
        End Sub

        Private Sub BindPriceRepeater()
            Dim prices As New List(Of Object)()
            If State.NightsCount < 4 Then
                For i As Integer = 0 To State.NightsCount - 1
                    Dim [date] = State.CheckInDate.Add(TimeSpan.FromDays(i))
                    prices.Add(New With {Key .Period = [date].ToString("dddd, MMMM dd, yyyy"), Key .Price = State.Room.Nighly_Rate})
                Next i
            Else
                prices.Add(New With {Key .Period = State.CheckInDate.ToString("dddd, MMMM dd, yyyy"), Key .Price = State.Room.Nighly_Rate})
                prices.Add(New With {Key .Period = String.Format("{0:MMM d} - {1:MMM d}", State.CheckInDate.Add(TimeSpan.FromDays(1)), State.CheckOutDate.Subtract(TimeSpan.FromDays(1))), Key .Price = State.Room.Nighly_Rate * (State.NightsCount - 2)})

                prices.Add(New With {Key .Period = State.CheckOutDate.ToString("dddd, MMMM dd, yyyy"), Key .Price = State.Room.Nighly_Rate})
            End If
            PriceRepeater.DataSource = prices
            PriceRepeater.DataBind()
        End Sub
        Protected Sub CheckCaptchaButton_Click(ByVal sender As Object, ByVal e As EventArgs)
            AccountCaptchaEditor.IsValid = AccountCaptcha.Code = AccountCaptchaEditor.Text
        End Sub
    End Class
End Namespace
