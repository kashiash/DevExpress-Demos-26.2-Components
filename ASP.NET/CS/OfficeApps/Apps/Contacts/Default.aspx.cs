using DevExpress.Web;
using DevExpress.Web.Internal;
using OfficeApps.Model;
using System;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Web.UI.WebControls;

namespace DevExpress.Web.Demos {
    public partial class Apps_Contacts_Default : System.Web.UI.Page {
        string SelectedAddressBook {
            get {
                if(!ContactsPageHiddenField.Contains("addressBook"))
                    ContactsPageHiddenField["addressBook"] = "All";
                return ContactsPageHiddenField["addressBook"].ToString();
            }
        }

        protected void Page_Init(object sender, EventArgs e) {
            Master.GetSearchBox().NullText = Master.GetMobileSearchBox().NullText = "Search contacts";
            Master.GetRightPanel().SettingsCollapsing.ExpandEffect = PanelExpandEffect.PopupToTop;
            var loadingContainer = Master.GetLoadingContainer();
            loadingContainer.ImageUrl = "~/Content/Icons/bar-contacts-selected.svg";
            loadingContainer.Title = "Contacts";
            Title = Utils.GetPageTitle("Contacts");
        }

        protected void Page_Load(object sender, EventArgs e) {
            BindAddressBookMenu();
            BindAddressBookComboBox();

            BindContactsCardView();

            ViewFormLayout.Visible = IsPostBack;
            EditFormLayout.Visible = IsPostBack;
        }

        protected void BindContactsCardView() {
            var contacts = DataHelper.FindContacts(SelectedAddressBook);
            cvContacts.DataSource = contacts;
            cvContacts.DataBind();

            GroupNameLabel.Text = SelectedAddressBook;
            GroupCountLabel.Text = string.Format("{0} Contacts", contacts.Count);
        }

        protected void cvContacts_CustomUnboundColumnData(object sender, ASPxCardViewColumnDataEventArgs e) {
            if(e.Column.FieldName == "UnboundPhotoUrl") {
                var photoUrlObj = e.GetListSourceFieldValue("PhotoUrl");
                var photoUrl = photoUrlObj != null ? photoUrlObj.ToString() : string.Empty;
                e.Value = ContactsHelper.GetContactPhotoUrl(photoUrl);
            }
        }
        protected void cvContacts_AfterPerformCallback(object sender, ASPxCardViewAfterPerformCallbackEventArgs e) {
            if(e.CallbackName == "APPLYSEARCHPANELFILTER")
                cvContacts.Selection.UnselectAll();
        }

        protected void ContactsViewCallbackPanel_Callback(object sender, CallbackEventArgsBase e) {
            var args = e.Parameter.Split(',');
            string command = args.FirstOrDefault();

            if(command == "cbChangeAddressBook") {
                cvContacts.SearchPanelFilter = string.Empty;
                cvContacts.Selection.UnselectAll();
            }
            if(command == "cbUpdateContact") {
                var contactID = -1;
                var contactIDString = args[1];

                var needUpdatePhoto = bool.Parse(args[2]);
                var isNewContact = string.IsNullOrEmpty(contactIDString) || !int.TryParse(contactIDString, out contactID);
                var contact = isNewContact ? new Contact() : DataHelper.FindContact(contactID);

                LoadContactInfoFromPage(contact, needUpdatePhoto);
                if(isNewContact)
                    DataHelper.DataProvider.AddContact(contact);
                else
                    DataHelper.DataProvider.UpdateContact(contact);
            }
            if(command == "cbDeleteContacts")
                DataHelper.DeleteContacts(ContactsHelper.GetSelectedCardKeysByCallbackArgs(args, 1));

            BindContactsCardView();
        }

        protected void cvContacts_CustomDataCallback(object sender, ASPxCardViewCustomDataCallbackEventArgs e) {
            var args = e.Parameters.Split(',');
            string command = args.FirstOrDefault();

            var contactID = -1;
            if(command == "cbViewContact" && int.TryParse(args[1], out contactID))
                e.Result = new object[] { GetClientContactInfo(DataHelper.FindContact(contactID)) };
        }
        protected void PhotoBinaryImage_CustomCallback(object sender, CallbackEventArgsBase e) {
            var args = e.Parameter.Split(',');
            string command = args.FirstOrDefault();

            var contactID = -1;
            if(command == "cbEditContact" && int.TryParse(args[1], out contactID)) {
                var contact = DataHelper.FindContact(contactID);
                PhotoBinaryImage.ContentBytes = File.ReadAllBytes(Server.MapPath(ContactsHelper.GetContactPhotoUrl(contact.PhotoUrl)));
                PhotoBinaryImage.JSProperties["cpContactInfo"] = new object[] { GetClientContactInfo (contact) };
            }
        }

        protected void ContactsViewCallbackPanel_CustomJSProperties(object sender, CustomJSPropertiesEventArgs e) {
            e.Properties["cpAddressBookContactsCount"] = DataHelper.AddressBooks.ToDictionary(n => n, n => DataHelper.FindContacts(n).Count);
        }

        protected void BindAddressBookMenu() {
            foreach(var addressBook in DataHelper.AddressBooks) {
                var item = AddressBookMenu.Items.Add(addressBook, addressBook);
                item.ItemStyle.CssClass = addressBook;
            }
        }
        protected void BindAddressBookComboBox() {
            AddressBookComboBox.DataSource = DataHelper.AddressBooks.Where(b => b != "All");
            AddressBookComboBox.DataBind();
        }

        protected void LoadContactInfoFromPage(Contact contact, bool needUpdatePhoto) {
            contact.FirstName = FirstNameTextBox.Text;
            contact.LastName = LastNameTextBox.Text;
            contact.Email = EmailTextBox.Text;
            contact.Address = AddressTextBox.Text;
            contact.Country = CountryTextBox.Text;
            contact.City = CityTextBox.Text;
            contact.Phone = PhoneTextBox.Text;
            contact.AddressBook = AddressBookComboBox.Text;

            if(PhotoBinaryImage.ContentBytes != null) {
                if(needUpdatePhoto)
                    contact.PhotoUrl = ContactsHelper.SavePhoto(contact, ResizeBinaryImage(PhotoBinaryImage.ContentBytes, new Size(360, 360)));
            } else
                contact.PhotoUrl = "";
        }

        protected object GetClientContactInfo(Contact contact) {
            return new {
                FullName = contact.FullName,
                AddressBook = contact.AddressBook,
                PhotoUrl = ResolveClientUrl(ContactsHelper.GetContactPhotoUrl(contact.PhotoUrl)),
                FirstName = contact.FirstName,
                LastName = contact.LastName,
                Email = contact.Email,
                Country = contact.Country,
                City = contact.City,
                Address = contact.Address,
                Phone = contact.Phone
            };
        }

        byte[] ResizeBinaryImage(byte[] contentBytes, Size size) {
            using(var memoryStream = new MemoryStream())
            using(var creator = new BinaryImageThumbnailCreator(contentBytes)) {
                using(var thumbnail = creator.CreateImageThumbnail(size)) {
                    EncoderParameters encoderParameters = new EncoderParameters(1);
                    encoderParameters.Param[0] = new EncoderParameter(Encoder.Quality, 90L);
                    thumbnail.Save(memoryStream, ImageUtils.GetEncoderInfo(ImageFormat.Jpeg.Guid), encoderParameters);
                }
                return memoryStream.ToArray();
            }
        }
    }
}
