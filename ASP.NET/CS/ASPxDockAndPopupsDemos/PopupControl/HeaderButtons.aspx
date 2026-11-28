<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupControl_HeaderButtons" Codebehind="HeaderButtons.aspx.cs" %>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Header buttons visibility">
                <Items>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowPinButton" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" Text="Show PinButton" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowRefreshButton" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" Text="Show RefreshButton" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowCollapseButton" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" Text="Show CollapseButton" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowMaximizeButton" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" Text="Show MaximizeButton" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowCloseButton" runat="server" AutoPostBack="True" Checked="True"
                                    CssClass="DemoCheckBox" Text="Show CloseButton" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <link rel="stylesheet" href="https://atlas.microsoft.com/sdk/javascript/mapcontrol/3/atlas.min.css" type="text/css">
    <script src="https://atlas.microsoft.com/sdk/javascript/mapcontrol/3/atlas.min.js"></script>
    <%--start highlighted block--%>
    <script type="text/javascript">
        var map = (function() {
            var azureMap = null;
            var mapElementID = "myMap";
            function getMapElement() { return document.getElementById(mapElementID); }
            function showMap() {
                if(!azureMap) {
                    createMap();
                }
            }
            function createMap() {
                if(typeof atlas === "undefined" || !atlas.Map) return;
                var mapOptions = {
                    authOptions: {
                        authType: 'subscriptionKey',
                        subscriptionKey: '5cIe6STcXC7Arbbl7B7W4wZVOeLHGhE2HBiA9DTBDQG9Bxm7TpmYJQQJ99BEACYeBjFllM6LAAAgAZMPdufc'
                    },
                    style: 'road',
                    zoom: 4,
                    center: [-100, 40],
                    showLogo: false,
                    showFeedbackLink: false,
                    interactive: true,
                    keyboard: false
                };
                azureMap = new atlas.Map(getMapElement(), mapOptions);
                azureMap.events.add('ready', function() {
                    azureMap.controls.add(new atlas.control.StyleControl({
                        mapStyles: ['road', 'grayscale_dark', 'night', 'road_shaded_relief', 'satellite', 'satellite_road_labels'],
                        layout: 'list'
                    }), {
                        position: 'top-right'
                    });
                    azureMap.controls.add(new atlas.control.ZoomControl(), {
                        position: 'bottom-right'
                    });
                });
            }
            return {
                showMap: showMap,
                createMap: createMap
            };
        })();
        function onPopupShown(s, e) {
            var windowInnerWidth = window.innerWidth;
            if(popup.GetWidth() > windowInnerWidth) {
                s.SetWidth(windowInnerWidth);
                s.UpdatePosition();
            }
            map.showMap();
        }
    </script>
    <%--end highlighted block--%>
    <dx:ASPxPopupControl ID="Popup" runat="server" Width="400px" Height="400px"
        ShowPinButton="True" ShowRefreshButton="True" ShowCollapseButton="True" ShowMaximizeButton="True"
        ClientInstanceName="popup" PopupElementID="popupArea" ShowOnPageLoad="True"
        PopupVerticalAlign="TopSides" PopupHorizontalAlign="LeftSides"
        AllowDragging="True" AllowResize="false" CloseAction="CloseButton"
        ScrollBars="None" HeaderText="Map" ShowFooter="true" FooterText="" PopupAnimationType="Fade">
        <ContentStyle Paddings-Padding="0">
        </ContentStyle>
        <ClientSideEvents Shown="onPopupShown" EndCallback="map.createMap"></ClientSideEvents>
        <ContentCollection>
            <dx:PopupControlContentControl>
                <div id='myMap' style="position: relative; width: 100%; height: 100%">
                </div>
            </dx:PopupControlContentControl>
        </ContentCollection>
    </dx:ASPxPopupControl>
    <table style="float: left; width: 400px; height: 400px; margin-right: 50px; margin-bottom: 50px;" id="popupArea">
        <tr>
            <td style="cursor: pointer; text-align: center; white-space: nowrap;">Click here to invoke a popup window
            </td>
        </tr>
    </table>
</asp:Content>
