<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TimeSpanScale" Codebehind="TimeSpanScale.aspx.cs" %>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style type="text/css">
        div[class*="dxchartsuiTooltip"] img {
            width: 60px;
            display: block;
            margin: auto;
        }
        div[class*="dxchartsuiTooltip"] td {
            padding:3px; 
            text-align:center;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="480px" Width="700px" ClientInstanceName="chart"
        CrosshairEnabled="False" SeriesDataMember="Category" ToolTipEnabled="True" RenderFormat="Svg">
        <BorderOptions visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1" Title-Text="Year" Title-Visibility="True"/>
                <AxisY VisibleInPanesSerializable="-1" Reverse="True" Title-Text="Time " Title-Visibility="True">
                     <WholeRange AlwaysShowZeroLevel="False"></WholeRange>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend Visibility="True" Backcolor="Transparent" MarkerMode="CheckBoxAndMarker" AlignmentHorizontal="Left">
            <Border visibility="False" />
        </Legend>
        <SeriesTemplate ArgumentDataMember="Year" ValueDataMembersSerializable="Time" ValueScaleType="TimeSpan"
            TooltipPointPattern="<table><tr><td>{Year}</td><td>{Name}</td></tr><tr><td><img src='data:image/gif;base64,{Image}' alt='Flag'></td><td>{Time}</td></tr><tr><td>{Country}</td><td></td></tr></table>">
             <ViewSerializable>
                 <dx:PointSeriesView/>
             </ViewSerializable>
        </SeriesTemplate>
        <Titles>
            <dx:ChartTitle Text="Boston Marathon Winners"></dx:ChartTitle>
        </Titles>
    </dx:WebChartControl>
</asp:Content>
