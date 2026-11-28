<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Accessibility_RightToLeft" Codebehind="RightToLeft.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" RightToLeft="True" UseDefaultPaddings="false" Width="100%">
        <SettingsAdaptivity GridSettings-ChangeCaptionLocationAtWidth="350">
        </SettingsAdaptivity>
        <SettingsItemCaptions VerticalAlign="Middle" />
        <Items>
            <dx:LayoutItem Caption="First Name:" Name="FirstName">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox runat="server" ID="FirstNameBox" RightToLeft="True" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Last Name:" Name="LastName">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox runat="server" ID="LastNameBox" RightToLeft="True" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Gender:" Name="Gender">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxRadioButton ID="MaleRadio" runat="server" Text="Male" Checked="true" GroupName="gender" RightToLeft="True" Width="100%" />
                        <dx:ASPxRadioButton ID="FemaleRadio" runat="server" Text="Female" GroupName="gender" RightToLeft="True" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Birthday:" Name="Birthday">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxDateEdit runat="server" ID="BirthdayBox" RightToLeft="True" Width="100%">
                            <CalendarProperties>
                                <FastNavProperties DisplayMode="Inline" />
                            </CalendarProperties>
                        </dx:ASPxDateEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Country:" Name="Country">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxComboBox runat="server" ID="CountryCombo" DataSourceID="CountriesDataSource" ValueField="CountryName" TextField="CountryName" Width="100%" RightToLeft="True" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="" Name="CreateAccountButton">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxButton runat="server" ID="btnCreateAccount" Text="Create Account" RightToLeft="True" AutoPostBack="false" Width="100%" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
    <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext" EntitySetName="Countries" OrderBy="it.CountryName" />
    <script type="text/javascript">
        if (ASPxClientUtils.ie && ASPxClientUtils.browserVersion > 7 && document.body.offsetWidth % 2 > 0)
            document.body.style.width = (document.body.offsetWidth - 1) + "px";
    </script>
</asp:Content>
