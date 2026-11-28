<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ASPxTrackBar_Range" Codebehind="Range.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .container {
            display: table;
            width: 100%;
            margin-bottom: 5px;
        }
        .value {
            padding-top: 20px;
        }
        .paddingBottom {
            padding-bottom: 24px !important;
        }
        @media (min-width:470px) {
            .paddingBottom {
                padding-bottom: 100px !important;
            }
            .container {
                padding-bottom: 0;
            }
            .container > div {
                display: table-cell;
                width: 170px;
            }
            .value {
                width: 150px;
                padding-left: 20px;
                padding-top: 0;
                display: table-cell;
                vertical-align: top;
            }
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function updateTrackBarLabels() {
            updateTickTrackBarLabels(tickTrackBar);
            updateItemTrackBarLabels(itemTrackBar);
        }
        function updateTickTrackBarLabels(trackBar) {
            tickStart.SetText("SelectionStart: " + trackBar.GetPositionStart());
            tickEnd.SetText("SelectionEnd: " + trackBar.GetPositionEnd());
        }
        function updateItemTrackBarLabels(trackBar) {
            itemStart.SetText("SelectionStart: " + trackBar.GetPositionStart());
            itemEnd.SetText("SelectionEnd: " + trackBar.GetPositionEnd());
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGlobalEvents runat="server">
        <ClientSideEvents ControlsInitialized="updateTrackBarLabels" />
    </dx:ASPxGlobalEvents>
    <div style="max-width: 470px" class="horizontal-center-aligned">
        <div class="container paddingBottom">
            <div>
                <%--start highlighted block--%>
                <dx:ASPxTrackBar runat="server" ID="trackBar1" MinValue="0" MaxValue="50" Step="1" LargeTickInterval="10" SmallTickFrequency="5" Width="256"
                    AllowRangeSelection="true" PositionStart="10" PositionEnd="20" ScalePosition="LeftOrTop" ClientInstanceName="tickTrackBar" CssClass="center">
                    <ClientSideEvents PositionChanged="updateTickTrackBarLabels" />
                </dx:ASPxTrackBar>
                <%--end highlighted block--%>
            </div>
            <div class="value">
                <dx:ASPxLabel runat="server" ClientInstanceName="tickStart" ForeColor="Gray" />
                <br />
                <dx:ASPxLabel runat="server" ClientInstanceName="tickEnd" ForeColor="Gray" />
            </div>
        </div>
        <div class="container">
            <div>
                <%--start highlighted block--%>
                <dx:ASPxTrackBar runat="server" ID="trackBar2" AllowRangeSelection="true" PositionStart="0" PositionEnd="2" Width="256"
                    ScalePosition="LeftOrTop" ClientInstanceName="itemTrackBar" ValueToolTipPosition="RightOrBottom" CssClass="center">
                    <Items>
                        <dx:TrackBarItem Text="Item1" Value="1" />
                        <dx:TrackBarItem Text="Item2" Value="2" />
                        <dx:TrackBarItem Text="Item3" Value="3" />
                        <dx:TrackBarItem Text="Item4" Value="4" />
                    </Items>
                    <ClientSideEvents ValueChanged="updateItemTrackBarLabels" />
                </dx:ASPxTrackBar>
                <%--end highlighted block--%>
            </div>
            <div class="value">
                <dx:ASPxLabel runat="server" ClientInstanceName="itemStart" ForeColor="Gray" />
                <br />
                <dx:ASPxLabel runat="server" ClientInstanceName="itemEnd" ForeColor="Gray" />
            </div>
        </div>
    </div>
</asp:Content>
