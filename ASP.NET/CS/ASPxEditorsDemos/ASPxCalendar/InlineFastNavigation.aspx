<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCalendar_InlineFastNavigation" Codebehind="InlineFastNavigation.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCalendar runat="server" ID="calendar">
        <FastNavProperties DisplayMode="Inline" />
    </dx:ASPxCalendar>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <SettingsItemCaptions />
                <Items>
                    <dx:LayoutItem Caption="Max View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox runat="server" ID="maxViewComboBox" AutoPostBack="true" SelectedIndex="2">
                                    <Items>
                                        <dx:ListEditItem Text="Days" Value="Days" />
                                        <dx:ListEditItem Text="Months" Value="Months" />
                                        <dx:ListEditItem Text="Years" Value="Years" />
                                        <dx:ListEditItem Text="Decades" Value="Decades" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Enable Period Navigation">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="enablePeriodNavigationCheckBox" AutoPostBack="true" Checked="true" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Fast Nav Header Back Element">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox runat="server" ID="showFastNavHeaderBackElementCheckBox" AutoPostBack="true" Checked="false" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
