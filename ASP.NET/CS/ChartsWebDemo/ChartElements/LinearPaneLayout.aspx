<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.LinearPaneLayout" Codebehind="LinearPaneLayout.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="480px"
        Width="700px" ClientInstanceName="chart" CrosshairEnabled="True" RenderFormat="Svg">
        <BorderOptions Visibility="False" />
        <DiagramSerializable>
            <dx:XYDiagram PaneDistance="20">
                <AxisX Visibility="True" VisibleInPanesSerializable="1">
                    <Label>
                        <ResolveOverlappingOptions AllowRotate="False" />
                    </Label>
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0.5" />
                    <Gridlines Visible="True">
                    </Gridlines>
                    <Datetimescaleoptions AutoGrid="False" GridAlignment="Day" GridSpacing="6">
                    </Datetimescaleoptions>
                </AxisX>
                <AxisY Interlaced="True" Visibility="False" VisibleInPanesSerializable="-1">
                </AxisY>
                <SecondaryAxesY>
                    <dx:SecondaryAxisY AxisID="0" Interlaced="True" Name="Secondary AxisY 1" Visibility="False" VisibleInPanesSerializable="0">
                        <Gridlines Visible="True">
                        </Gridlines>
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="1" Name="Secondary AxisY 2" Visibility="False" VisibleInPanesSerializable="0">
                    </dx:SecondaryAxisY>
                    <dx:SecondaryAxisY AxisID="2" Interlaced="True" Name="Secondary AxisY 3" Visibility="False" VisibleInPanesSerializable="1">
                        <Gridlines Visible="True">
                        </Gridlines>
                    </dx:SecondaryAxisY>
                </SecondaryAxesY>
                <Margins Bottom="15" Left="15" Right="15" Top="10" />
                <DefaultPane Title-Text="Visitors" Title-Visibility="True">
                </DefaultPane>
                <Panes>
                    <dx:XYDiagramPane Name="User Traffic / Average Response Time" PaneID="0" Title-Visibility="True">
                    </dx:XYDiagramPane>
                    <dx:XYDiagramPane Name="Average Page Load Time" PaneID="1" Title-Visibility="True">
                    </dx:XYDiagramPane>
                </Panes>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend Name="Default Legend" visibility="False"></Legend>
        <Seriesserializable>
            <dx:Series ArgumentDataMember="ReportDate" ArgumentScaleType="DateTime" Name="New Visitors" ValueDataMembersSerializable="NewVisitors">
                <ViewSerializable>
                    <dx:StackedBarSeriesView>
                    </dx:StackedBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" Name="Return Visitors" ValueDataMembersSerializable="ReturnVisitors">
                <ViewSerializable>
                    <dx:StackedBarSeriesView>
                    </dx:StackedBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V} per sec" Name="Unique Users" ValueDataMembersSerializable="TrafficTime">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="Secondary AxisY 1" PaneName="User Traffic / Average Response Time">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V} ms" Name="Average Response Time" ValueDataMembersSerializable="ResponseTime">
                <ViewSerializable>
                    <dx:LineSeriesView AxisYName="Secondary AxisY 2" PaneName="User Traffic / Average Response Time">
                    </dx:LineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series ArgumentDataMember="ReportDate" CrosshairLabelPattern="{S} : {V:0.##} sec" Name="Average Page Load Time" ValueDataMembersSerializable="AveragePageLoadTime">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView AxisYName="Secondary AxisY 3" PaneName="Average Page Load Time">
                    </dx:SideBySideBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </Seriesserializable>
        <Titles>
            <dx:ChartTitle Alignment="Near" Text="Website Performance Indicators By Last Month" Visibility="True" />
        </Titles>
        <Crosshairoptions GroupHeaderPattern="{A:M/d/yy}" LinesMode="Free" ShowOnlyInFocusedPane="False">
        </Crosshairoptions>       
    </dx:WebChartControl>
</asp:Content>
