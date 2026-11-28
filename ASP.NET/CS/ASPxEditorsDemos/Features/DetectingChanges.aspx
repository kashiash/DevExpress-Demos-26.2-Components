<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Features_DetectingChanges" Codebehind="DetectingChanges.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .buttonContainer {
            padding-top: 12px;
            width: 400px;
            text-align: right;
        }
        .buttonContent {
            display: inline-block;
        }
        .leftPadding {
            padding-left: 8px;
        }
        .buttonWidth {
            width: 150px;
        }
        @media(max-width:480px) {
            .smallScreenEditorsWidth, .buttonContainer, .buttonWidth {
                width: 290px !important;
            }
            .leftPadding {
                padding-left: 0;
            }
            .topPadding {
                padding-top: 8px;
            }
        }
    </style>
    <script src="<%= Page.ResolveClientUrl("~/Scripts/DirtyForm.js") %>"></script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGlobalEvents ID="ASPxGlobalEvents1" runat="server" ClientSideEvents-ControlsInitialized="onControlsInitialized"></dx:ASPxGlobalEvents>
    <h3>Change one of the editors to make a form dirty. On an attempt to close the form, the <b>onbeforeunload</b> event will be executed and the "Confirm" dialog will be displayed.</h3>
    <br />
    <dx:ASPxFormLayout ID="FormLayout" ClientInstanceName="FormLayout" runat="server" Width="100%" UseDefaultPaddings="false">
        <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="480" />
        <Items>
            <dx:LayoutItem Caption="Text Box" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxTextBox ID="TextBox" runat="server" CssClass="smallScreenEditorsWidth" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Combo Box" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxComboBox ID="ComboBox" runat="server" CssClass="smallScreenEditorsWidth">
                            <Items>
                                <dx:ListEditItem Text="Item 1" Value="1" />
                                <dx:ListEditItem Text="Item 2" Value="2" />
                                <dx:ListEditItem Text="Item 3" Value="3" />
                            </Items>
                        </dx:ASPxComboBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Check Box List" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxCheckBoxList ID="CheckBoxList" runat="server" CssClass="smallScreenEditorsWidth" Width="100%">
                            <Items>
                                <dx:ListEditItem Text="Item 1" Value="1" />
                                <dx:ListEditItem Text="Item 2" Value="2" />
                                <dx:ListEditItem Text="Item 3" Value="3" />
                            </Items>
                        </dx:ASPxCheckBoxList>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Token Box" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxTokenBox ID="TokenBox" runat="server" CssClass="smallScreenEditorsWidth">
                            <Items>
                                <dx:ListEditItem Text="Item 1" Value="1" />
                                <dx:ListEditItem Text="Item 2" Value="2" />
                                <dx:ListEditItem Text="Item 3" Value="3" />
                            </Items>
                        </dx:ASPxTokenBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Date Edit" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxDateEdit runat="server" ID="DateEdit" CssClass="smallScreenEditorsWidth">
                            <CalendarProperties>
                                <FastNavProperties DisplayMode="Inline" />
                            </CalendarProperties>
                        </dx:ASPxDateEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:EmptyLayoutItem Height="12px"></dx:EmptyLayoutItem>
            <dx:LayoutItem Caption="Track Bar" Width="400" CssClass="smallScreenEditorsWidth">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer runat="server" SupportsDisabledAttribute="True">
                        <dx:ASPxTrackBar ID="TrackBar" runat="server" Width="100%" CssClass="smallScreenEditorsWidth" />
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
    <div class="buttonContainer">
        <div class="buttonContent">
            <dx:ASPxButton ID="SaveButton" ClientInstanceName="SaveButton" runat="server"
                Text="Save Changes" Width="100%" CssClass="buttonWidth" ClientEnabled="false">
                <ClientSideEvents Click="onSubmitForm" />
            </dx:ASPxButton>
        </div>
        <div class="buttonContent leftPadding topPadding">
            <dx:ASPxButton ID="CancelButton" ClientInstanceName="CancelButton" runat="server"
                Text="Cancel Changes" Width="100%" CssClass="buttonWidth" AutoPostBack="false" ClientEnabled="false">
                <ClientSideEvents Click="cancelChanges" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
