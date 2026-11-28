<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_EditForms_EmployeeEditForm" Codebehind="EmployeeEditForm.ascx.cs" %>
<dx:BootstrapPopupControl ID="EmployeeEditPopup" ClientInstanceName="employeeEditPopup" runat="server" 
    ShowCloseButton="false" CloseOnEscape="true" CloseAction="None" ShowFooter="true"
    OnCallback="EmployeeEditPopup_WindowCallback" PopupAnimationType="Fade">
    <ClientSideEvents EndCallback="DevAV.EmployeeEditPopup_EndCallback"/>
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
    <SettingsBootstrap Sizing="Large" />
    <ContentCollection>
        <dx:ContentControl runat="server">
            <dx:BootstrapFormLayout ID="EmployeeEditFormLayout" runat="server">
                <Items>
                    <dx:BootstrapLayoutItem Caption="First Name" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="FirstNameTextBox" ClientInstanceName="firstNameTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Name is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Last Name" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="LastNameTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Last name is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Prefix" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="PrefixComboBox" runat="server" >
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Title" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="TitleTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Title is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Address" RequiredMarkDisplayMode="Required" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="AddressTextBox" runat="server" NullText="Address" NullTextDisplayMode="UnfocusedAndFocused" MaxLength="50">
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption=" " RequiredMarkDisplayMode="Hidden" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="CityTextBox" runat="server" NullText="City" NullTextDisplayMode="UnfocusedAndFocused" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="City is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem ShowCaption="false" RequiredMarkDisplayMode="Hidden" ColSpanMd="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="StateComboBox" runat="server" NullText="State" NullTextDisplayMode="UnfocusedAndFocused" IncrementalFilteringMode="StartsWith">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="State is required" />
                                    </ValidationSettings>
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem ShowCaption="false" RequiredMarkDisplayMode="Hidden" ColSpanMd="3">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="ZipCodeTextBox" runat="server" NullText="Zipcode" >
                                    <MaskSettings Mask="00000" ErrorText="Invalid zipcode, format: #####" />
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Home" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="HomeNumberTextBox" runat="server" >
                                    <MaskSettings Mask="(999) 000-0000" ErrorText="Invalid number, format example: (818) 844-3383"  />
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Home number is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Email" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="EmailTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Email is required" />
                                        <RegularExpression ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.[a-zA-Z]+([-.][a-zA-Z]+)*" ErrorText="Invalid email, format example: info@devexpress.com" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Mobile" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="MobileNumberTextBox" runat="server" >
                                    <MaskSettings Mask="(999) 000-0000" ErrorText="Invalid number, format example: (818) 844-3383"  />
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Mobile number is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Skype" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapTextBox ID="SkypeTextBox" runat="server" MaxLength="30">
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Hire Date" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapDateEdit ID="HireDateEdit" runat="server" >
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Hire date is required" />
                                    </ValidationSettings>
                                </dx:BootstrapDateEdit>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Dept." ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl runat="server">
                                <dx:BootstrapComboBox ID="DeptComboBox" runat="server" >
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Department is required" />
                                    </ValidationSettings>
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                </Items>
            </dx:BootstrapFormLayout>
        </dx:ContentControl>
    </ContentCollection>
    <FooterTemplate>
        <dx:BootstrapButton ID="EmployeeSaveButton" runat="server" AutoPostBack="false" Text="Save" Width="100px">
            <ClientSideEvents Click="DevAV.EmployeeSaveButton_Click" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="EmployeeCancelButton" runat="server" AutoPostBack="False" UseSubmitBehavior="False" Text="Cancel" Width="100px">
            <ClientSideEvents Click="DevAV.EmployeeCancelButton_Click" />
        </dx:BootstrapButton>
    </FooterTemplate>
</dx:BootstrapPopupControl>
