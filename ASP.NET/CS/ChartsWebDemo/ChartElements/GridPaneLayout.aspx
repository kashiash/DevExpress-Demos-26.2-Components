<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.GridPaneLayout" Codebehind="GridPaneLayout.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="480px"
        Width="700px" ClientInstanceName="chart" CrosshairEnabled="True" RenderFormat="Svg">
        <BorderOptions Visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram PaneDistance="20" RuntimePaneCollapse="False">
                <AxisX Visibility="True" VisibleInPanesSerializable="0;3">
                    <Tickmarks MinorVisible="False" />
                    <Label>
                        <ResolveOverlappingOptions AllowRotate="False" />
                    </Label>
                    <Gridlines Visible="True">
                    </Gridlines>
                    <DatetimeScaleoptions Autogrid="False" Gridalignment="Day" Gridspacing="6">
                    </DatetimeScaleoptions>
                </AxisX>
                <AxisY Interlaced="True" Visibility="False" VisibleInPanesSerializable="-1">
                    <NumericScaleOptions Autogrid="False" />
                </AxisY>
                <SecondaryAxesY>
                    <dx:SecondaryAxisY AxisID="0" Name="AverageResponseTime" Visibility="False" VisibleInPanesSerializable="-1">
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="1" Interlaced="True" Name="Memory" Visibility="False" VisibleInPanesSerializable="3">
                        <gridlines visible="True">
                        </gridlines>
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="2" Name="CPU" Visibility="False" VisibleInPanesSerializable="3">
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="3" Interlaced="True" Name="AveragePageLoadTime" Visibility="False" VisibleInPanesSerializable="1">
                        <gridlines visible="True">
                        </gridlines>
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="4" Interlaced="True" Name="HTTPErrorStatusCodes" Visibility="False" VisibleInPanesSerializable="2">
                        <gridlines visible="True">
                        </gridlines>
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="5" Interlaced="True" Name="Visitors" Visibility="False" VisibleInPanesSerializable="0">
                        <gridlines visible="True">
                        </gridlines>
                    </dx:SecondaryAxisY>
                </SecondaryAxesY>
                <Margins Bottom="15" Left="15" Right="15" Top="10" />
                <DefaultPane LayoutOptions-RowSpan="2" Title-Text="User Traffic / Average Response Time" Title-Visibility="True"/>
                <Panes>
                    <dx:XYDiagramPane Name="Visitors" PaneID="0" Title-Visibility="True"/>
                    <dx:XYDiagramPane Name="Average Page Load Time" PaneID="1" Title-Visibility="True"/>
                    <dx:XYDiagramPane Name="HTTP Error Status Codes" PaneID="2" Title-Visibility="True"/>
                    <dx:XYDiagramPane Name="Memory / CPU usage" PaneID="3" Title-Visibility="True"/>
                </Panes>
                <PaneLayout AutoLayoutMode="Grid">
                    <ColumnDefinitions>
                        <dx:LayoutDefinition Weight="5"/>
                        <dx:LayoutDefinition Weight="3"/>
                    </ColumnDefinitions>
                </PaneLayout>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend Name="Default Legend" Visibility="False"></legend>
        <SeriesSerializable>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V} per sec" Name="Unique Users" ValueDataMembersSerializable="TrafficTime">
                <ViewSerializable>
                    <dx:LineSeriesView MarkerVisibility="False">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V:0.##} sec" Name="Average Page Load Time" ValueDataMembersSerializable="AveragePageLoadTime">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView AxisYName="AveragePageLoadTime" PaneName="Average Page Load Time">
                    </dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" Name="New Visitors" ValueDataMembersSerializable="NewVisitors">
                <ViewSerializable>
                    <dx:StackedBarSeriesView AxisYName="Visitors" PaneName="Visitors">
                    </dx:StackedBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" Name="Return Visitors" ValueDataMembersSerializable="ReturnVisitors">
                <ViewSerializable>
                    <dx:StackedBarSeriesView AxisYName="Visitors" PaneName="Visitors">
                    </dx:StackedBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V} ms" Name="Average Response Time" ValueDataMembersSerializable="ResponseTime">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="AverageResponseTime" MarkerVisibility="False">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" ArgumentScaleType="DateTime" Name="Client-Side Errors" ValueDataMembersSerializable="ClientErrors">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="HTTPErrorStatusCodes" MarkerVisibility="False" PaneName="HTTP Error Status Codes">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" Name="Server-Side Errors" ValueDataMembersSerializable="ServerErrors">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="HTTPErrorStatusCodes" MarkerVisibility="False" PaneName="HTTP Error Status Codes">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V} MB" Name="Memory" ValueDataMembersSerializable="MemoryUsage">
                <ViewSerializable>
                    <dx:AreaSeriesView AxisYName="Memory" MarkerVisibility="False" PaneName="Memory / CPU usage" Transparency="0">
                    </dx:AreaSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V}%" Name="CPU" ValueDataMembersSerializable="CPUUsage">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="CPU" MarkerVisibility="False" PaneName="Memory / CPU usage">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Titles>
            <dx:ChartTitle Alignment="Near" Text="Website Performance Indicators By Last Month" Visibility="True" />
        </Titles>
        <Crosshairoptions GroupHeaderPattern="{A:M/d/yy}" ShowOnlyInFocusedPane="False">
        </Crosshairoptions>
    </dx:WebChartControl>
</asp:Content>
