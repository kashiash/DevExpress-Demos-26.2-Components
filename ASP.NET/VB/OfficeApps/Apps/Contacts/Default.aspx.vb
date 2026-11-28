Imports DevExpress.Web
Imports DevExpress.Web.Internal
Imports OfficeApps.Model
Imports System
Imports System.Drawing
Imports System.Drawing.Imaging
Imports System.IO
Imports System.Linq
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Apps_Contacts_Default
        Inherits System.Web.UI.Page

        Private ReadOnly Property SelectedAddressBook() As String
            Get
                If Not ContactsPageHiddenField.Contains("addressBook") Then
                    ContactsPageHiddenField("addressBook") = "All"
                End If
                Return ContactsPageHiddenField("addressBook").ToString()
            End Get
        End Property

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            Master.GetMobileSearchBox().NullText = "Search contacts"
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText
            Master.GetRightPanel().SettingsCollapsing.ExpandEffect = PanelExpandEffect.PopupToTop
            Dim loadingContainer = Master.GetLoadingContainer()
            loadingContainer.ImageUrl = "~/Content/Icons/bar-contacts-selected.svg"
            loadingContainer.Title = "Contacts"
            Title = Utils.GetPageTitle("Contacts")
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            BindAddressBookMenu()
            BindAddressBookComboBox()

            BindContactsCardView()

            ViewFormLayout.Visible = IsPostBack
            EditFormLayout.Visible = IsPostBack
        End Sub

        Protected Sub BindContactsCardView()
            Dim contacts = DataHelper.FindContacts(SelectedAddressBook)
            cvContacts.DataSource = contacts
            cvContacts.DataBind()

            GroupNameLabel.Text = SelectedAddressBook
            GroupCountLabel.Text = String.Format("{0} Contacts", contacts.Count)
        End Sub

        Protected Sub cvContacts_CustomUnboundColumnData(ByVal sender As Object, ByVal e As ASPxCardViewColumnDataEventArgs)
            If e.Column.FieldName = "UnboundPhotoUrl" Then
                Dim photoUrlObj = e.GetListSourceFieldValue("PhotoUrl")
                Dim photoUrl = If(photoUrlObj IsNot Nothing, photoUrlObj.ToString(), String.Empty)
                e.Value = ContactsHelper.GetContactPhotoUrl(photoUrl)
            End If
        End Sub
        Protected Sub cvContacts_AfterPerformCallback(ByVal sender As Object, ByVal e As ASPxCardViewAfterPerformCallbackEventArgs)
            If e.CallbackName = "APPLYSEARCHPANELFILTER" Then
                cvContacts.Selection.UnselectAll()
            End If
        End Sub

        Protected Sub ContactsViewCallbackPanel_Callback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim args = e.Parameter.Split(","c)
            Dim command As String = args.FirstOrDefault()

            If command = "cbChangeAddressBook" Then
                cvContacts.SearchPanelFilter = String.Empty
                cvContacts.Selection.UnselectAll()
            End If
            If command = "cbUpdateContact" Then
                Dim contactID = -1
                Dim contactIDString = args(1)

                Dim needUpdatePhoto = Boolean.Parse(args(2))
                Dim isNewContact = String.IsNullOrEmpty(contactIDString) OrElse Not Integer.TryParse(contactIDString, contactID)
                Dim contact = If(isNewContact, New Contact(), DataHelper.FindContact(contactID))

                LoadContactInfoFromPage(contact, needUpdatePhoto)
                If isNewContact Then
                    DataHelper.DataProvider.AddContact(contact)
                Else
                    DataHelper.DataProvider.UpdateContact(contact)
                End If
            End If
            If command = "cbDeleteContacts" Then
                DataHelper.DeleteContacts(ContactsHelper.GetSelectedCardKeysByCallbackArgs(args, 1))
            End If

            BindContactsCardView()
        End Sub

        Protected Sub cvContacts_CustomDataCallback(ByVal sender As Object, ByVal e As ASPxCardViewCustomDataCallbackEventArgs)
            Dim args = e.Parameters.Split(","c)
            Dim command As String = args.FirstOrDefault()

            Dim contactID = -1
            If command = "cbViewContact" AndAlso Integer.TryParse(args(1), contactID) Then
                e.Result = New Object() { GetClientContactInfo(DataHelper.FindContact(contactID)) }
            End If
        End Sub
        Protected Sub PhotoBinaryImage_CustomCallback(ByVal sender As Object, ByVal e As CallbackEventArgsBase)
            Dim args = e.Parameter.Split(","c)
            Dim command As String = args.FirstOrDefault()

            Dim contactID = -1
            If command = "cbEditContact" AndAlso Integer.TryParse(args(1), contactID) Then
                Dim contact = DataHelper.FindContact(contactID)
                PhotoBinaryImage.ContentBytes = File.ReadAllBytes(Server.MapPath(ContactsHelper.GetContactPhotoUrl(contact.PhotoUrl)))
                PhotoBinaryImage.JSProperties("cpContactInfo") = New Object() { GetClientContactInfo(contact) }
            End If
        End Sub

        Protected Sub ContactsViewCallbackPanel_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            e.Properties("cpAddressBookContactsCount") = DataHelper.AddressBooks.ToDictionary(Function(n) n, Function(n) DataHelper.FindContacts(n).Count)
        End Sub

        Protected Sub BindAddressBookMenu()
            For Each addressBook In DataHelper.AddressBooks
                Dim item = AddressBookMenu.Items.Add(addressBook, addressBook)
                item.ItemStyle.CssClass = addressBook
            Next addressBook
        End Sub
        Protected Sub BindAddressBookComboBox()
            AddressBookComboBox.DataSource = DataHelper.AddressBooks.Where(Function(b) b <> "All")
            AddressBookComboBox.DataBind()
        End Sub

        Protected Sub LoadContactInfoFromPage(ByVal contact As Contact, ByVal needUpdatePhoto As Boolean)
            contact.FirstName = FirstNameTextBox.Text
            contact.LastName = LastNameTextBox.Text
            contact.Email = EmailTextBox.Text
            contact.Address = AddressTextBox.Text
            contact.Country = CountryTextBox.Text
            contact.City = CityTextBox.Text
            contact.Phone = PhoneTextBox.Text
            contact.AddressBook = AddressBookComboBox.Text

            If PhotoBinaryImage.ContentBytes IsNot Nothing Then
                If needUpdatePhoto Then
                    contact.PhotoUrl = ContactsHelper.SavePhoto(contact, ResizeBinaryImage(PhotoBinaryImage.ContentBytes, New Size(360, 360)))
                End If
            Else
                contact.PhotoUrl = ""
            End If
        End Sub

        Protected Function GetClientContactInfo(ByVal contact As Contact) As Object
            Return New With {Key .FullName = contact.FullName, Key .AddressBook = contact.AddressBook, Key .PhotoUrl = ResolveClientUrl(ContactsHelper.GetContactPhotoUrl(contact.PhotoUrl)), Key .FirstName = contact.FirstName, Key .LastName = contact.LastName, Key .Email = contact.Email, Key .Country = contact.Country, Key .City = contact.City, Key .Address = contact.Address, Key .Phone = contact.Phone}
        End Function

        Private Function ResizeBinaryImage(ByVal contentBytes() As Byte, ByVal size As Size) As Byte()
            Using memoryStream = New MemoryStream()
            Using creator = New BinaryImageThumbnailCreator(contentBytes)
                Using thumbnail = creator.CreateImageThumbnail(size)
                    Dim encoderParameters As New EncoderParameters(1)
                    encoderParameters.Param(0) = New EncoderParameter(Encoder.Quality, 90L)
                    thumbnail.Save(memoryStream, ImageUtils.GetEncoderInfo(ImageFormat.Jpeg.Guid), encoderParameters)
                End Using
                Return memoryStream.ToArray()
            End Using
            End Using
        End Function
    End Class
End Namespace
