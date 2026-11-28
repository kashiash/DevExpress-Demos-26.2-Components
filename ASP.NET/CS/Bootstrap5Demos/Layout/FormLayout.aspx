<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Layout_FormLayout" Codebehind="FormLayout.aspx.cs" %>
<%@ Register Assembly="DevExpress.Web.Bootstrap.v26.2" Namespace="DevExpress.Web.Bootstrap" TagPrefix="dx" %>
<%@ Register Assembly="DevExpress.Web.v26.2" Namespace="DevExpress.Web" TagPrefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultFormLayout">
        <dx:BootstrapFormLayout runat="server" ID="FormLayoutDefault">
            <Items>
                <dx:BootstrapLayoutItem Caption="Contact Name" ColSpanMd="6">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="ContactNameTextBox" Text="Thomas Hardy" />
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Company Name" ColSpanMd="6">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="CompanyNameTextBox" Text="Around the Horn" />
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Title" ColSpanMd="6">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="TitleTextBox" Text="Sales Representative" />
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Phone Number" ColSpanMd="6">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox ID="PhoneNumberTextBox" Text="1715557788" runat="server">
                                <MaskSettings Mask="(000) 000-0000" IncludeLiterals="None" />
                            </dx:BootstrapTextBox>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
            </Items>
        </dx:BootstrapFormLayout>
    </demo:BootstrapDemoItem>
    <asp:ScriptManager runat="server" ID="ScriptManager"></asp:ScriptManager>
    <demo:BootstrapDemoItem runat="server" ID="VerticalLayout">
        <script runat="server">
            protected void Page_Init(object sender, EventArgs e) {
                DateTime minCheckInDate = DateTime.Now + TimeSpan.FromDays(1);
                CheckInDateEdit.MinDate = minCheckInDate;
                CheckInDateEdit.Date = minCheckInDate;
                CheckOutDateEdit.Date = minCheckInDate + TimeSpan.FromDays(2);
            }
        </script>
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapFormLayout runat="server" ID="FormLayoutVertical" LayoutType="Vertical">
                    <Items>
                        <dx:BootstrapLayoutItem Caption="Location" ColSpanLg="4" ColSpanMd="12">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapTextBox runat="server" ID="LocationTextBox" NullText="e.g. city, country or specific hotel" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Check in" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapDateEdit runat="server" ID="CheckInDateEdit">
                                        <CssClasses IconDropDownButton="fa fa-calendar" />
                                    </dx:BootstrapDateEdit>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Check out" ColSpanLg="4" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapDateEdit runat="server" ID="CheckOutDateEdit">
                                        <CssClasses IconDropDownButton="fa fa-calendar" />
                                        <DateRangeSettings StartDateEditID="CheckInDateEdit" MinDayCount="1" CalendarColumnCount="1" />
                                    </dx:BootstrapDateEdit>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem ShowCaption="False">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapButton ID="RoomRequestButton" Text="Submit" AutoPostBack="true" CausesValidation="false" runat="server">
                                        <SettingsBootstrap RenderOption="Primary" />
                                    </dx:BootstrapButton>
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                    </Items>
                </dx:BootstrapFormLayout>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BeginRow">
        <dx:BootstrapFormLayout ID="FormLayoutBeginRow" runat="server">
            <Items>
                <dx:BootstrapLayoutItem Caption="Address" ColSpanMd="12">
                    <%--BeginCollapse--%>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="AddressTextBox" Text="120 Hanover Sq." />
                        </dx:ContentControl>
                    </ContentCollection>
                    <%--EndCollapse--%>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="City">
                    <%--BeginCollapse--%>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="CityTextBox" Text="London" />
                        </dx:ContentControl>
                    </ContentCollection>
                    <%--EndCollapse--%>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Postal/ZIP Code">
                    <%--BeginCollapse--%>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="PostalCodeTextBox" Text="WA1 1DP" MaxLength="10" />
                        </dx:ContentControl>
                    </ContentCollection>
                    <%--EndCollapse--%>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Country">
                    <%--BeginCollapse--%>
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox runat="server" ID="CountryTextBox" Text="UK" />
                        </dx:ContentControl>
                    </ContentCollection>
                    <%--EndCollapse--%>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Address Type" BeginRow="true">
                    <ContentCollection>
                        <dx:ContentControl>
                            <div class="form-control-plaintext">
                                <dx:BootstrapRadioButton ID="HomeRadioButton" runat="server" Text="Home" GroupName="AddressTypeGroup">
                                    <SettingsBootstrap InlineMode="true" />
                                </dx:BootstrapRadioButton>
                                <dx:BootstrapRadioButton ID="WorkRadioButton" runat="server" Text="Work" GroupName="AddressTypeGroup" Checked="true">
                                    <SettingsBootstrap InlineMode="true" />
                                </dx:BootstrapRadioButton>
                            </div>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
            </Items>
        </dx:BootstrapFormLayout>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CaptionAndHelpText">
        <dx:BootstrapFormLayout ID="FormLayoutCaptionHelpText" runat="server" RequiredMarkDisplayMode="All" RequiredMark="*required" LayoutType="Vertical">
            <SettingsItemCaptions HorizontalAlign="Left" />
            <SettingsItemHelpTexts HorizontalAlign="Left" />
            <Items>
                <dx:BootstrapLayoutItem Caption="First Name" HelpText="Enter your first name" ColSpanLg="4" ColSpanMd="12">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox ID="FirstNameTextBox" runat="server">
                                <ValidationSettings>
                                    <RequiredField IsRequired="true" ErrorText="First Name is required" />
                                </ValidationSettings>
                            </dx:BootstrapTextBox>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Middle Name" HelpText="Enter your middle name or initial" ColSpanLg="4" ColSpanMd="12">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox ID="MiddleNameTextBox" runat="server" />
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
                <dx:BootstrapLayoutItem Caption="Last Name" HelpText="Enter your last name" ColSpanLg="4" ColSpanMd="12">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapTextBox ID="LastNameTextBox" runat="server">
                                <ValidationSettings>
                                    <RequiredField IsRequired="true" ErrorText="Last Name is required" />
                                </ValidationSettings>
                            </dx:BootstrapTextBox>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
            </Items>
        </dx:BootstrapFormLayout>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Groups">
        <dx:BootstrapFormLayout runat="server" ID="FormLayoutGroups">
            <Items>
                <dx:BootstrapLayoutGroup Caption="Personal Information">
                    <Items>
                        <%--BeginCollapse--%>
                        <dx:BootstrapLayoutItem Caption="First Name" ColSpanMd="4">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox5" Text="Nancy" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Last Name" ColSpanMd="4">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox6" Text="Davolio" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Birth Date" ColSpanMd="4">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapDateEdit runat="server" ID="BootstrapTextBox7" Date="12/8/1948" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <%--EndCollapse--%>
                    </Items>
                </dx:BootstrapLayoutGroup>
                <dx:BootstrapLayoutGroup Caption="Work Information">
                    <Items>
                        <%--BeginCollapse--%>
                        <dx:BootstrapLayoutItem Caption="Position" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox1" Text="Sales Representative" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Hire Date" ColSpanMd="6">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapDateEdit runat="server" ID="BootstrapDateEdit1" Date="5/1/1992" />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <dx:BootstrapLayoutItem Caption="Notes" ColSpanMd="12">
                            <ContentCollection>
                                <dx:ContentControl>
                                    <dx:BootstrapMemo runat="server" ID="BootstrapMemo1" Rows="4"
                                        Text="Education includes a BA in psychology from Colorado State University in 1970.  She also completed 'The Art of the Cold Call.'  Nancy is a member of Toastmasters International." />
                                </dx:ContentControl>
                            </ContentCollection>
                        </dx:BootstrapLayoutItem>
                        <%--EndCollapse--%>
                    </Items>
                </dx:BootstrapLayoutGroup>
                <dx:BootstrapLayoutItem HorizontalAlign="Right" ShowCaption="False" ColSpanMd="12">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapButton ID="BootstrapButton1" runat="server" Text="Submit" SettingsBootstrap-RenderOption="Primary" AutoPostBack="true" />
                            <dx:BootstrapButton ID="BootstrapButton2" runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Link" AutoPostBack="false">
                                <ClientSideEvents Click="function(s, e) { document.location.reload(); }" />
                            </dx:BootstrapButton>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
            </Items>
        </dx:BootstrapFormLayout>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TabbedGroups">
        <dx:BootstrapFormLayout runat="server" ID="FormLayoutTabbedGroups">
            <Items>
                <dx:BootstrapTabbedLayoutGroup>
                    <Items>
                        <dx:BootstrapLayoutGroup Caption="Info">
                            <Items>
                                <%--BeginCollapse--%>
                                <dx:BootstrapLayoutItem Caption="First Name" ColSpanMd="6">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox2" Text="Nancy" />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <dx:BootstrapLayoutItem Caption="Last Name" ColSpanMd="6">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox3" Text="Davolio" />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <dx:BootstrapLayoutItem Caption="Position" ColSpanMd="12">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapTextBox runat="server" ID="BootstrapTextBox4" Text="Sales Representative" />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <dx:BootstrapLayoutItem Caption="Birth Date" ColSpanMd="6">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapDateEdit runat="server" ID="BootstrapDateEdit2" Date="12/8/1948" />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <dx:BootstrapLayoutItem Caption="Hire Date" ColSpanMd="6">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapDateEdit runat="server" ID="BootstrapDateEdit3" Date="5/1/1992" />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <%--EndCollapse--%>
                            </Items>
                        </dx:BootstrapLayoutGroup>
                        <dx:BootstrapLayoutGroup Caption="Notes">
                            <Items>
                                <%--BeginCollapse--%>
                                <dx:BootstrapLayoutItem ShowCaption="false" ColSpanMd="12">
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <dx:BootstrapMemo runat="server" ID="BootstrapMemo2" Rows="5"
                                                Text="Education includes a BA in psychology from Colorado State University in 1970.  She also completed 'The Art of the Cold Call.'  Nancy is a member of Toastmasters International." />
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapLayoutItem>
                                <%--EndCollapse--%>
                            </Items>
                        </dx:BootstrapLayoutGroup>
                    </Items>
                </dx:BootstrapTabbedLayoutGroup>
                <dx:BootstrapLayoutItem HorizontalAlign="Right" ShowCaption="False" ColSpanMd="12">
                    <ContentCollection>
                        <dx:ContentControl>
                            <dx:BootstrapButton ID="BootstrapButton3" runat="server" Text="Submit" SettingsBootstrap-RenderOption="Primary" AutoPostBack="true" />
                            <dx:BootstrapButton ID="BootstrapButton4" runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Link" AutoPostBack="false">
                                <ClientSideEvents Click="function(s, e) { document.location.reload(); }" />
                            </dx:BootstrapButton>
                        </dx:ContentControl>
                    </ContentCollection>
                </dx:BootstrapLayoutItem>
            </Items>
        </dx:BootstrapFormLayout>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <%--BeginHide--%>
        <asp:UpdatePanel runat="server">
            <ContentTemplate>
                <%--EndHide--%>
                <dx:BootstrapFormLayout runat="server" ID="FormLayoutDataBinding" ClientInstanceName="FormLayoutDataBinding" OnLayoutItemDataBinding="FormLayoutDataBinding_LayoutItemDataBinding">
                </dx:BootstrapFormLayout>
                <div class="text-right">
                    <dx:BootstrapButton ID="SubmitButton" runat="server" Text="Submit" SettingsBootstrap-RenderOption="Primary" ValidationGroup="DataBinding" OnClick="UpdateButton_Click" >
                        <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.AreEditorsValid(FormLayoutDataBinding.GetMainElement()); }" />
                    </dx:BootstrapButton>
                    <dx:BootstrapButton ID="CancelButton" runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Link" AutoPostBack="false">
                        <ClientSideEvents Click="function(s, e) { document.location.reload(); }" />
                    </dx:BootstrapButton>
                </div>
                <script runat="server">
                    protected void Page_Load(object sender, EventArgs e) {
                        FormLayoutDataBinding.DataSource = PersonProvider.GetData();
                        FormLayoutDataBinding.DataBind();
                    }
                    protected void FormLayoutDataBinding_LayoutItemDataBinding(object sender, DevExpress.Web.Bootstrap.BootstrapLayoutItemDataBindingEventArgs e) {
                        if(e.LayoutItem.FieldName == "Notes") {
                            e.LayoutItem.ColSpanMd = 12;
                        }
                        if(e.LayoutItem.FieldName == "CountryID") {
                            e.LayoutItem.Controls.Clear();
                            BootstrapComboBox comboBox = new BootstrapComboBox();
                            comboBox.DataSource = new DevExpress.Web.Demos.WorldCitiesContextSL().Countries.ToArray();
                            comboBox.ValueField = "CountryId";
                            comboBox.TextField = "CountryName";
                            e.LayoutItem.Controls.Add(comboBox);
                        }
                    }
                    protected void UpdateButton_Click(object sender, EventArgs e) {
                        PersonProvider.UpdateData(
                            (string)FormLayoutDataBinding.GetNestedControlValueByFieldName("FirstName"),
                            (string)FormLayoutDataBinding.GetNestedControlValueByFieldName("LastName"),
                            (DateTime)FormLayoutDataBinding.GetNestedControlValueByFieldName("Birthday"),
                            (string)FormLayoutDataBinding.GetNestedControlValueByFieldName("Email"),
                            (string)FormLayoutDataBinding.GetNestedControlValueByFieldName("Notes"),
                            (int?)FormLayoutDataBinding.GetNestedControlValueByFieldName("CountryID"),
                            (string)FormLayoutDataBinding.GetNestedControlValueByFieldName("Password")
                        );
                    }
                    public class Person {
                        [Browsable(false)]
                        public int ID { get; set; }
                        [Required]
                        public string FirstName { get; set; }
                        [Required]
                        public string LastName { get; set; }
                        [DataType(DataType.Password)]
                        public string Password { get; set; }
                        [Required]
                        [RegularExpression(@"\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*")]
                        public string Email { get; set; }
                        [Range(typeof(DateTime), "01/01/1945", "01/01/2000")]
                        [DisplayFormat(DataFormatString = "dd MMMM yyyy")]
                        public DateTime? Birthday { get; set; }
                        [Display(Name = "Country of residence")]
                        public int? CountryID { get; set; }
                        [DataType(DataType.MultilineText)]
                        [DisplayFormat(NullDisplayText = "N/A")]
                        [System.ComponentModel.DataAnnotations.MaxLength(200, ErrorMessage = "Text is too long")]
                        public string Notes { get; set; }
                    }
                    public class PersonProvider {
                        static string DataObjectName = "DXPerson";
                        public static Person GetData() {
                            var session = System.Web.HttpContext.Current.Session;
                            if((session[DataObjectName] as Person) == null)
                                session[DataObjectName] = new Person { FirstName = "Andrew", LastName = "Fuller", Birthday = new DateTime(1974, 8, 3), Email = "andrew.fuller@devexpress.com", CountryID = 216};
                            return (Person)session[DataObjectName];
                        }
                        public static void UpdateData(string firstName, string lastName, DateTime birthday, string email, string notes, int? countryID, string password) {
                            Person person = GetData();
                            person.FirstName = firstName;
                            person.LastName= lastName;
                            person.Birthday = birthday;
                            person.Email = email;
                            person.Notes = notes;
                            person.CountryID = countryID;
                            person.Password = password;
                        }
                    }
                </script>
                <%--BeginHide--%>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
