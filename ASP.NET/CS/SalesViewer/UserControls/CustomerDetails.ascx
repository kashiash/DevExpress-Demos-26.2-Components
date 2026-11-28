<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.CustomerDetails" Codebehind="CustomerDetails.ascx.cs" %>
<%@ Register Src="~/UserControls/HorizontalBarChart.ascx" TagPrefix="uc" TagName="HorizontalBarChart" %>
<link rel="stylesheet" href="https://atlas.microsoft.com/sdk/javascript/mapcontrol/3/atlas.min.css" type="text/css">
<script src="https://atlas.microsoft.com/sdk/javascript/mapcontrol/3/atlas.min.js"></script>
<dx:ASPxCallbackPanel ID="CustomerDetailsCallbackPanel" EnableCallbackAnimation="true" runat="server">
    <ClientSideEvents Init="OnDataDependentControlInit" />
    <PanelCollection>
        <dx:PanelContent>
            <dx:ASPxPanel ID="CustomerDetailsHolder" runat="server" Visible="false">
                <PanelCollection>
                    <dx:PanelContent>
                        <div>
                            <div id="mapHolder"></div>
                            <script type="text/javascript" id="dxss_map">
                                (function() {
                                    var stateCheck = setInterval(function() {
                                        if(document.readyState === 'complete') {
                                            clearInterval(stateCheck);
                                            CreateMap('<%= Location.Latitude %>', '<%= Location.Longitude %>');
                                        }
                                    }, 100);
                                })();
                            </script>
                        </div>
                        <div id="customerChart">
                            <uc:HorizontalBarChart runat="server" ID="HorizontalBarChart" SubTitle="PURCHASES BY PRODUCT" ShowLegend="true" Height="180px" Width="520px" />
                        </div>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxPanel>
            <dx:ASPxPanel ID="EmptyDataMessageHolder" runat="server" Visible="true">
                <PanelCollection>
                    <dx:PanelContent>
                        <h3 class="verticalAlignMiddle">No data to display</h3>
                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxPanel>
        </dx:PanelContent>
    </PanelCollection>
</dx:ASPxCallbackPanel>
