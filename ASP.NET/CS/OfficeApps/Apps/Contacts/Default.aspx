<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Layouts/App.master" Inherits="DevExpress.Web.Demos.Apps_Contacts_Default" Codebehind="Default.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_App" %>
<%@ Reference Control="~/UserControls/LoadingContainer.ascx" %>
<asp:Content runat="server" ContentPlaceHolderID="AppStylesPlaceHolder">
    <link rel="stylesheet" type="text/css" href='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Contacts/Contacts.css")) %>' />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppScriptsPlaceHolder">
    <script src='<%= DevExpress.Web.Demos.Utils.GetResourceWithVersionSuffix(ResolveUrl("~/Apps/Contacts/Contacts.js")) %>'></script>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppHeaderLeftContentPlaceHolder">
</asp:Content>
<asp:Content ContentPlaceHolderID="AppLeftPanelContentPlaceholder" runat="server">
    <dx:ASPxMenu runat="server" ID="AddressBookMenu" ClientInstanceName="addressBookMenu" Orientation="Vertical" AllowSelectItem="true" CssClass="categories-menu" SeparatorCssClass="menu-separator">
        <ClientSideEvents ItemClick="ControlHandlers.onAddressBookMenuItemClick" />
        <ItemStyle CssClass="menu-item">
            <HoverStyle CssClass="menu-item-hover" />
            <SelectedStyle CssClass="menu-item-selected" />
        </ItemStyle>
        <ItemTextTemplate>
            <span class="menu-item-text"><%# Eval("Text") %></span><span class="menu-item-count"></span>
        </ItemTextTemplate>
    </dx:ASPxMenu>
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentPlaceholder">
    <dx:ASPxCallbackPanel runat="server" ID="ContactsViewCallbackPanel" ClientInstanceName="contactsViewCallbackPanel" 
        OnCallback="ContactsViewCallbackPanel_Callback" 
        OnCustomJSProperties="ContactsViewCallbackPanel_CustomJSProperties">
        <ClientSideEvents EndCallback="ControlHandlers.onContactsViewCallbackPanelEndCallback" />
        <PanelCollection>
            <dx:PanelContent>
                <div class="contacts-container">
                    <div class="current-group-info-wrapper">
                        <dx:ASPxLabel runat="server" ID="GroupNameLabel" CssClass="group-name" />
                        <dx:ASPxLabel runat="server" ID="GroupCountLabel" CssClass="group-count" />
                    </div>
                    <div class="contacts-wrapper">
                        <dx:ASPxCardView runat="server" ID="cvContacts" CssClass="card-view-contacts" ClientInstanceName="contactsCardView" KeyFieldName="ID" 
                            OnCustomUnboundColumnData="cvContacts_CustomUnboundColumnData"
                            OnAfterPerformCallback="cvContacts_AfterPerformCallback"
                            OnCustomDataCallback="cvContacts_CustomDataCallback"
                            Width="100%">
                            <ClientSideEvents BeginCallback="ControlHandlers.onCardViewContactsBeginCallback" SelectionChanged="ControlHandlers.onCardViewContactsSelectionChanged" CardClick="ControlHandlers.onCardViewContactsCardClick" />
                            <Settings LayoutMode="Breakpoints" VerticalScrollableHeight="500" />
                            <SettingsAdaptivity>
                                <BreakpointsLayoutSettings CardsPerRow="4">
                                    <Breakpoints>
                                        <dx:CardViewBreakpoint MaxWidth="1600" CardsPerRow="3" />
                                        <dx:CardViewBreakpoint MaxWidth="1260" CardsPerRow="2" />
                                        <dx:CardViewBreakpoint MaxWidth="640" CardsPerRow="1" />
                                    </Breakpoints>
                                </BreakpointsLayoutSettings>
                            </SettingsAdaptivity>
                            <SettingsBehavior AllowSelectByCardClick="true" />
                            <SettingsPager Mode="EndlessPaging" EndlessPagingMode="OnScroll" SettingsBreakpointsLayout-ItemsPerPage="50" />
                            <SettingsSearchPanel CustomEditorID="SearchBox" ColumnNames="FullName" />
                            <Styles>
                                <Table CssClass="contacts-table" />
                                <BreakpointsCard CssClass="contact" />
                                <SelectedCard CssClass="selected" />
                            </Styles>
                            <CardLayoutProperties ColCount="2">
                                <SettingsItems ShowCaption="False" />
                                <Items>
                                    <dx:CardViewColumnLayoutItem ColumnName="UnboundPhotoUrl" RowSpan="2" CssClass="contact-avatar">
                                        <ParentContainerStyle CssClass="contact-avatar-wrapper" />
                                    </dx:CardViewColumnLayoutItem>
                                    <dx:CardViewColumnLayoutItem ColumnName="FullName" CssClass="contact-full-name">
                                        <ParentContainerStyle CssClass="contact-full-name-wrapper" />
                                    </dx:CardViewColumnLayoutItem>
                                    <dx:CardViewColumnLayoutItem ColumnName="Email" CssClass="contact-email" />
                                </Items>
                                <Styles>
                                    <LayoutGroup CssClass="group" />
                                    <LayoutItem CssClass="item" />
                                </Styles>
                            </CardLayoutProperties>
                            <Columns>
                                <dx:CardViewImageColumn FieldName="UnboundPhotoUrl" UnboundType="String">
                                    <PropertiesImage Style-CssClass="contact-avatar" />
                                </dx:CardViewImageColumn>
                                <dx:CardViewColumn FieldName="FullName" UnboundType="String" UnboundExpression="FirstName + ' ' + LastName">
                                    <Settings AllowEllipsisInText="True" />
                                </dx:CardViewColumn>
                                <dx:CardViewColumn FieldName="Email" Settings-AllowEllipsisInText="True">
                                </dx:CardViewColumn>
                            </Columns>
                        </dx:ASPxCardView>
                    </div>
                </div>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
</asp:Content>
<asp:Content ContentPlaceHolderID="AppRightPanelContentPlaceholder" runat="server">
    <dx:ASPxCallbackPanel ID="DetailFormCallbackPanel" ClientInstanceName="detailFormCallbackPanel" runat="server" CssClass="contact-form-wrapper" DefaultButton="SaveContactActionButton" EnableViewState="false">
        <PanelCollection>
            <dx:PanelContent>
                <dx:ASPxFormLayout ID="ViewFormLayout" ClientInstanceName="contactViewForm" runat="server" Width="100%" CssClass="contact-view-form inactive-form">
                    <Styles>
                        <LayoutItem CssClass="form-item">
                            <CaptionCell CssClass="form-item-caption-cell" />
                            <Caption CssClass="form-item-caption" />
                        </LayoutItem>
                        <LayoutGroup CssClass="form-group">
                            <Cell CssClass="form-cell" />
                        </LayoutGroup>
                        <LayoutGroupBox CssClass="row" />
                    </Styles>
                    <SettingsItemCaptions Location="Top" />
                    <Items>
                        <dx:LayoutItem CssClass="contact-main-info" ShowCaption="False">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <div class="contact-avatar-wrapper">
                                        <dx:ASPxImage ID="ContactPhoto" CssClass="contact-avatar" runat="server" ClientInstanceName="photoImage" />
                                    </div>
                                    <div class="contact-info-wrapper">
                                        <dx:ASPxLabel ID="ContactNameLabel" runat="server" CssClass="contact-name" ClientInstanceName="contactNameLabel" AllowEllipsisInText="true" Width="100%" />
                                        <dx:ASPxLabel ID="ContactGroupNameLabel" runat="server" CssClass="contact-group-name" ClientInstanceName="contactGroupNameLabel" AllowEllipsisInText="true" Width="100%" />
                                        <dx:ASPxButton CssClass="send-mail-button" ID="SendMailButton" runat="server" RenderMode="Link" Text="Send a mail" AutoPostBack="false">
                                            <Image Url="~/Content/Icons/mail-filled.svg" Width="18" Height="13" />
                                        </dx:ASPxButton>
                                        <dx:ASPxButton AutoPostBack="false" runat="server" CssClass="close-button" ID="CloseButton">
                                            <ClientSideEvents Click="ControlHandlers.onRightPanelCloseButtonClick" />
                                            <Image Url="~/Content/Icons/cancel.svg" Width="14" Height="14" />
                                        </dx:ASPxButton>
                                    </div>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem ShowCaption="False" CssClass="action-form-item">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <span class="action-label">Contacts</span>
                                    <div class="action-buttons">
                                        <dx:ASPxButton ID="EditButton" runat="server" CssClass="button" AutoPostBack="false">
                                            <ClientSideEvents Click="ControlHandlers.onRightPanelEditButtonClick" />
                                            <Image Url="~/Content/Icons/edit-gray.svg" Width="26" Height="26" />
                                        </dx:ASPxButton>
                                        <dx:ASPxButton ID="DeleteButton" runat="server" CssClass="button" AutoPostBack="false">
                                            <ClientSideEvents Click="ControlHandlers.onRightPanelDeleteButtonClick" />
                                            <Image Url="~/Content/Icons/del-gray.svg" Width="20" Height="20" />
                                        </dx:ASPxButton>
                                    </div>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutGroup GroupBoxDecoration="None" CssClass="contact-advanced-info">
                            <Items>
                                <dx:LayoutItem Caption="First Name">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="FirstNameLabel" runat="server" ClientInstanceName="firstNameLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Last Name" FieldName="LastName">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="LastNameLabel" runat="server" ClientInstanceName="lastNameLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="E-mail" FieldName="Email">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="EmailLabel" runat="server" ClientInstanceName="emailLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Country" FieldName="Country">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="CountryLabel" runat="server" ClientInstanceName="countryLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="City" FieldName="City">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="CityLabel" runat="server" ClientInstanceName="cityLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Address" FieldName="Address">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="AddressLabel" runat="server" ClientInstanceName="addressLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Phone" FieldName="Phone">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxLabel ID="PhoneLabel" runat="server" ClientInstanceName="phoneLabel" AllowEllipsisInText="true" Width="100%" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:ASPxFormLayout>
                <dx:ASPxFormLayout ID="EditFormLayout" runat="server" ClientInstanceName="contactEditForm" Width="100%" CssClass="contact-edit-form inactive-form">
                    <SettingsItemCaptions Location="Top" />
                    <Styles>
                        <LayoutItem CssClass="form-item">
                            <CaptionCell CssClass="form-item-caption-cell" />
                            <Caption CssClass="form-item-caption" />
                        </LayoutItem>
                        <LayoutGroup CssClass="form-group">
                            <Cell CssClass="form-cell" />
                        </LayoutGroup>
                        <LayoutGroupBox CssClass="row" />
                    </Styles>
                    <Items>
                        <dx:LayoutItem Caption="ImageUrl" FieldName="ImageUrl" ShowCaption="False" CssClass="contact-avatar-wrapper">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxBinaryImage ID="PhotoBinaryImage" ClientInstanceName="photoBinaryImage" runat="server" Width="100%" CssClass="contact-avatar" OnCustomCallback="PhotoBinaryImage_CustomCallback">
                                        <ClientSideEvents ValueChanged="ControlHandlers.onPhotoBinaryImageUpdated" EndCallback="ControlHandlers.onPhotoBinaryImageEndCallback" />
                                        <ButtonPanelStyle CssClass="button-panel" />
                                        <ButtonStyle CssClass="button" />
                                        <EditingSettings Enabled="true" />
                                    </dx:ASPxBinaryImage>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutGroup GroupBoxDecoration="None" CssClass="contact-advanced-info">
                            <Items>
                                <dx:LayoutItem Caption="Address Book" FieldName="AddressBook">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxComboBox ID="AddressBookComboBox" runat="server" Width="100%" ClientInstanceName="addressBookComboBox">
                                                <ValidationSettings SetFocusOnError="True" ValidateOnLeave="true" Display="Dynamic" ErrorTextPosition="Bottom" ErrorDisplayMode="ImageWithText">
                                                    <RequiredField IsRequired="True" ErrorText="Address Book is required" />
                                                </ValidationSettings>
                                            </dx:ASPxComboBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="First Name" FieldName="FirstName">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="FirstNameTextBox" runat="server" Width="100%" ClientInstanceName="firstNameTextBox" MaxLength="50">
                                                <ValidationSettings SetFocusOnError="True" ValidateOnLeave="true" Display="Dynamic" ErrorTextPosition="Bottom" ErrorDisplayMode="ImageWithText">
                                                    <RequiredField IsRequired="True" ErrorText="First Name is required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Last Name" FieldName="LastName">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="LastNameTextBox" runat="server" Width="100%" ClientInstanceName="lastNameTextBox" MaxLength="50">
                                                <ValidationSettings SetFocusOnError="True" ValidateOnLeave="true" Display="Dynamic" ErrorTextPosition="Bottom" ErrorDisplayMode="ImageWithText">
                                                    <RequiredField IsRequired="True" ErrorText="Last Name is required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="E-mail" FieldName="Email">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="EmailTextBox" runat="server" Width="100%" ClientInstanceName="emailTextBox">
                                                <ValidationSettings SetFocusOnError="True" ValidateOnLeave="true" Display="Dynamic" ErrorTextPosition="Bottom" ErrorDisplayMode="ImageWithText">
                                                    <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                                    <RequiredField IsRequired="True" ErrorText="E-mail is required" />
                                                </ValidationSettings>
                                            </dx:ASPxTextBox>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Country" FieldName="Country">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="CountryTextBox" runat="server" Width="100%" ClientInstanceName="countryTextBox" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="City" FieldName="City">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="CityTextBox" runat="server" Width="100%" ClientInstanceName="cityTextBox" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Address" FieldName="Address">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="AddressTextBox" runat="server" Width="100%" ClientInstanceName="addressTextBox" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                                <dx:LayoutItem Caption="Phone" FieldName="Phone">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer runat="server">
                                            <dx:ASPxTextBox ID="PhoneTextBox" runat="server" Width="100%" ClientInstanceName="phoneTextBox" />
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutItem ShowCaption="False" CssClass="action-buttons">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server">
                                    <dx:ASPxButton ID="SaveContactActionButton" runat="server" AutoPostBack="false" Text="Save" ClientSideEvents-Click="ControlHandlers.onSaveContactActionButtonClick">
                                        <ClientSideEvents Click="ControlHandlers.onSaveContactActionButtonClick"></ClientSideEvents>
                                    </dx:ASPxButton>
                                    <dx:ASPxButton runat="server" AutoPostBack="false" Text="Cancel" ClientSideEvents-Click="ControlHandlers.onCancelContactActionButtonClick" CssClass="secondary-button">
                                        <ClientSideEvents Click="ControlHandlers.onCancelContactActionButtonClick"></ClientSideEvents>
                                    </dx:ASPxButton>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:ASPxFormLayout>
            </dx:PanelContent>
        </PanelCollection>
    </dx:ASPxCallbackPanel>
    <dx:ASPxHiddenField ID="ContactsPageHiddenField" runat="server" ClientInstanceName="contactsPageHiddenField" />
</asp:Content>
<asp:Content runat="server" ContentPlaceHolderID="AppContentToolbarPlaceholder">
    <dx:ASPxMenu runat="server" ID="AppContentToolbar" CssClass="content-menu" AutoPostBack="false" SeparatorCssClass="menu-separator" ClientInstanceName="appContentToolbar">
        <ClientSideEvents ItemClick="ControlHandlers.onContentMenuItemClick" />
        <ItemStyle CssClass="item">
            <HoverStyle CssClass="item-hover" />
        </ItemStyle>
        <ItemImage Width="20px" Height="20px" />
        <Items>
            <dx:MenuItem Name="new" Text="New Contact" Image-Url="~/Content/Icons/new-menu.svg" />
            <dx:MenuItem Name="delete" Text="Delete" Image-Url="~/Content/Icons/del-menu.svg" />
        </Items>
    </dx:ASPxMenu>
</asp:Content>
