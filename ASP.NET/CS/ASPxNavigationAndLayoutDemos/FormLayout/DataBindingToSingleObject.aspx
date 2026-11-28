<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FormLayout_DataBindingToSingleObject" Codebehind="DataBindingToSingleObject.aspx.cs" %>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="padding-top: 30px">
        <dx:ASPxFormLayout ID="formLayout" runat="server" AlignItemCaptionsInAllGroups="True" UseDefaultPaddings="false" Width="100%">
            <Items>
                <dx:LayoutGroup Caption="Personal Information" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false">
                    <Items>
                        <dx:LayoutItem Caption="First Name" FieldName="FirstName">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxTextBox ID="firstNameTextBox" runat="server" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Last Name" FieldName="LastName">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxTextBox ID="lastNameTextBox" runat="server" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Gender" FieldName="Gender">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxRadioButtonList ID="genderRadioButtonList" runat="server" RepeatDirection="Vertical">
                                        <Items>
                                            <dx:ListEditItem Text="Male" Value="Male" />
                                            <dx:ListEditItem Text="Female" Value="Female" />
                                        </Items>
                                        <Border BorderStyle="None" />
                                    </dx:ASPxRadioButtonList>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Birth Date" FieldName="BirthDate">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxDateEdit ID="birthDateEdit" runat="server" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxDateEdit>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Email" FieldName="Email">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxTextBox ID="emailTextBox" runat="server" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
                <dx:LayoutGroup Caption="Location" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false">
                    <Items>
                        <dx:LayoutItem Caption="Country" FieldName="Country">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxComboBox ID="countryComboBox" runat="server" DataSourceID="CountriesDataSource" Width="100%"
                                        TextField="CountryName" ValueField="CountryName" >
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Address" FieldName="Address">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxTextBox ID="addressTextBox" runat="server" Width="100%" >
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Phone Number" FieldName="PhoneNumber">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                                    <dx:ASPxTextBox ID="phoneNumberTextBox" runat="server" Width="100%">
                                        <ValidationSettings ErrorDisplayMode="ImageWithText" ErrorTextPosition="Bottom"></ValidationSettings>
                                        <MaskSettings Mask="(999) 000-0000" ErrorText="Phone number is invalid"/>
                                    </dx:ASPxTextBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                            <dx:ASPxButton ID="submitButton" runat="server" OnClick="submitButton_Click"
                                Text="Submit" Width="100" />
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
            </Items>
        </dx:ASPxFormLayout>
    </div>
    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext" EntitySetName="Countries" OrderBy="it.CountryName" />
</asp:Content>
