<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_EditForms_CusomerEmployeeEditForm" Codebehind="CustomerEmployeeEditForm.ascx.cs" %>
<dx:BootstrapPopupControl ID="CustomerEmployeeEditPopup" ClientInstanceName="customerEmployeeEditPopup" runat="server" 
    PopupAnimationType="Fade" CloseOnEscape="true" CloseAction="None" ShowFooter="true"
    OnCallback="CustomerEmployeeEditPopup_WindowCallback" ShowCloseButton="false">
    <ClientSideEvents EndCallback="DevAV.CustomerEditPopup_EndCallback" />
    <SettingsAdaptivity Mode="Always" VerticalAlign="WindowCenter" />
    <SettingsBootstrap Sizing="Large" />
    <ContentCollection>
        <dx:ContentControl ID="PopupControlContentControl1" runat="server">
            <dx:BootstrapFormLayout ID="EmployeeEditFormLayout" runat="server" ClientInstanceName="fl">
                <Items>
                    <dx:BootstrapLayoutItem Caption="First Name" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer1" runat="server">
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
                            <dx:ContentControl ID="LayoutItemNestedControlContainer2" runat="server">
                                <dx:BootstrapTextBox ID="LastNameTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings >
                                        <RequiredField IsRequired="True" ErrorText="Last name is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Prefix" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer3" runat="server">
                                <dx:BootstrapComboBox ID="PrefixComboBox" runat="server" >
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Position" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer4" runat="server">
                                <dx:BootstrapTextBox ID="PositionTextBox" runat="server" MaxLength="30">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Position is required" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Store" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer5" runat="server">
                                <dx:BootstrapComboBox ID="StoreComboBox" runat="server" ValueType="System.String" IncrementalFilteringMode="Contains">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Address" ColSpanMd="12">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer6" runat="server">
                                <dx:BootstrapTextBox ID="AddressTextBox" runat="server" NullText="Address" NullTextDisplayMode="UnfocusedAndFocused" MaxLength="50">
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption=" " ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapTextBox ID="CityTextBox" runat="server" NullText="City" NullTextDisplayMode="UnfocusedAndFocused" MaxLength="30">
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem ShowCaption="False" ColSpanMd="3">
                        <ContentCollection>
                            <dx:ContentControl>
                                <dx:BootstrapComboBox ID="StateComboBox" runat="server" NullText="State" NullTextDisplayMode="UnfocusedAndFocused" IncrementalFilteringMode="StartsWith">
                                </dx:BootstrapComboBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem ShowCaption="False" ColSpanMd="3">
                        <ContentCollection>
                            <dx:ContentControl>
                                    <dx:BootstrapTextBox ID="ZipCodeTextBox" runat="server" NullText="Zipcode" >
                                        <MaskSettings Mask="00000" ErrorText="Invalid zipcode, format: #####" />
                                    </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Business" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer8" runat="server">
                                <dx:BootstrapTextBox ID="BusinessPhoneTextBox" runat="server" >
                                    <MaskSettings Mask="(999) 000-0000" ErrorText="Invalid number, format example: (818) 844-3383"  />
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Email" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer9" runat="server">
                                <dx:BootstrapTextBox ID="EmailTextBox" runat="server" MaxLength="50">
                                    <ValidationSettings>
                                        <RequiredField IsRequired="True" ErrorText="Email is required" />
                                        <RegularExpression ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorText="Invalid email, format example: info@devexpress.com" />
                                    </ValidationSettings>
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption="Mobile" ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer10" runat="server">
                                <dx:BootstrapTextBox ID="MobileNumberTextBox" runat="server" >
                                    <MaskSettings Mask="(999) 000-0000" ErrorText="Invalid number, format example: (818) 844-3383" />
                                </dx:BootstrapTextBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                    <dx:BootstrapLayoutItem Caption=" " ColSpanMd="6">
                        <ContentCollection>
                            <dx:ContentControl ID="LayoutItemNestedControlContainer11" runat="server">
                                <dx:BootstrapCheckBox ID="PurchaseAuthorityCheckBox" runat="server" Text="Purchase authority?">
                                </dx:BootstrapCheckBox>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapLayoutItem>
                </Items>
            </dx:BootstrapFormLayout>
        </dx:ContentControl>
    </ContentCollection>
    <FooterTemplate>
        <dx:BootstrapButton ID="CustomerSaveButton" runat="server" AutoPostBack="false" Text="Save" Width="100px">
            <ClientSideEvents Click="DevAV.CustomerSaveButton_Click" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="CustomerCancelButton" runat="server" AutoPostBack="False" UseSubmitBehavior="False" Text="Cancel" Width="100px">
            <ClientSideEvents Click="DevAV.CustomerCancelButton_Click" />
        </dx:BootstrapButton>
    </FooterTemplate>
</dx:BootstrapPopupControl>
