<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCalendar_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCalendar ID="calendar" runat="server" />
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Options">
                <SettingsItemCaptions />
                <Items>
                    <dx:LayoutItem Caption="PickerType" Name="PickerType">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbPickerType" runat="server" AutoPostBack="true" SelectedIndex="0">
                                    <Items>
                                        <dx:ListEditItem Text="Days" Value="Days"/>
                                        <dx:ListEditItem Text="Months" Value="Months" />
                                        <dx:ListEditItem Text="Years" Value="Years" />
                                        <dx:ListEditItem Text="Decades" Value="Decades" />
                                    </Items>
                                </dx:ASPxComboBox>                                
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="HighlightToday" Name="HighlightToday">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbHighlightToday" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="HighlightWeekends" Name="HighlightWeekends">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbHighlightWeekends" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowClearButton" Name="ShowClearButton">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowClearButton" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowTodayButton" Name="ShowTodayButton">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowTodayButton" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowDayHeaders" Name="ShowDayHeaders">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowDayHeaders" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowHeader" Name="ShowHeader">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowHeader" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="ShowWeekNumber" Name="ShowWeekNumber">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowWeekNumber" runat="server" AutoPostBack="True" Checked="True" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="EnableMultiSelect" Name="EnableMultiSelect">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbEnableMultiSelect" runat="server" AutoPostBack="True" Checked="False" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
