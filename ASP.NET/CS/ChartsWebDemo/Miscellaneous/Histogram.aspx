<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Histogram" Codebehind="Histogram.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="True" OnCustomDrawSeries="WebChartControl1_CustomDrawSeries">
        <BorderOptions Visibility="False"></BorderOptions>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Arguments" Title-Visibility="True" Visibility="True" VisibleInPanesSerializable="-1">
                    <Tickmarks MinorVisible="False" />
                </AxisX>
                <axisy Title-Text="Values" Title-Visibility="True" Visibility="True" VisibleInPanesSerializable="-1">
                    <Tickmarks MinorVisible="False" />
                    <WholeRange AlwaysShowZeroLevel="False" />
                    <Gridlines Visible="False">
                    </Gridlines>
                </axisy>
                <SecondaryAxesX>
                    <dx:SecondaryAxisX Alignment="Near" AxisID="0" Name="Secondary AxisX 1" Title-Text="Intervals" Title-Visibility="True" VisibleInPanesSerializable="0" Visibility="True">
                        <Tickmarks MinorVisible="False" />
                        <Label TextPattern="{A:#}">
                            <ResolveOverlappingOptions AllowRotate="False" AllowStagger="False" />
                        </Label>
                        <NumericScaleOptions AggregateFunction="Histogram" IntervalOptions-Pattern="{A1:#}-{A2:#}" ScaleMode="Interval" IntervalOptions-DivisionMode="Width" 
                            IntervalOptions-Width="5" IntervalOptions-Count="80" IntervalOptions-GridLayoutMode="GridAndLabelShifted" />
                    </dx:SecondaryAxisX>
                </SecondaryAxesX>
                <SecondaryAxesY>
                    <dx:SecondaryAxisY Alignment="Near" AxisID="0" Name="Secondary AxisY 1" Title-Text="Number of Points" Title-Visibility="True" VisibleInPanesSerializable="0" Visibility="True">
                        <Tickmarks MinorVisible="False" />
                    </dx:SecondaryAxisY>
                </SecondaryAxesY>
                <Panes>
                    <dx:XYDiagramPane Name="Pane 1" PaneID="0">
                    </dx:XYDiagramPane>
                </Panes>
            </dx:XYDiagram>
        </DiagramSerializable>
        <Legend Name="Default Legend" Visibility="False"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Series 1" CrosshairLabelPattern="{A}: {V}">
                <ViewSerializable>
                    <dx:PointSeriesView>
                        <PointMarkerOptions>
                            <FillStyle FillMode="Solid"/>
                        </PointMarkerOptions>
                    </dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Histogram 1" CrosshairLabelPattern="{A}: {V2}">
                <ViewSerializable>
                    <dx:OverlappedRangeBarSeriesView AxisXName="Secondary AxisX 1" AxisYName="Secondary AxisY 1" PaneName="Pane 1">
                         <FillStyle FillMode="Solid"/>
                    </dx:OverlappedRangeBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Series 2" CrosshairLabelPattern="{A}: {V}">
                <ViewSerializable>
                    <dx:PointSeriesView>
                        <PointMarkerOptions>
                            <FillStyle FillMode="Solid"/>
                        </PointMarkerOptions>
                    </dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Histogram 2" CrosshairLabelPattern="{A}: {V2}">
                <ViewSerializable>
                    <dx:OverlappedRangeBarSeriesView AxisXName="Secondary AxisX 1" AxisYName="Secondary AxisY 1" PaneName="Pane 1">
                         <FillStyle FillMode="Solid"/>
                    </dx:OverlappedRangeBarSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Series 3" CrosshairLabelPattern="{A}: {V}">
                <ViewSerializable>
                    <dx:PointSeriesView>
                        <PointMarkerOptions>
                            <FillStyle FillMode="Solid"/>
                        </PointMarkerOptions>
                    </dx:PointSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Histogram 3" CrosshairLabelPattern="{A}: {V2}">
                <ViewSerializable>
                    <dx:OverlappedRangeBarSeriesView AxisXName="Secondary AxisX 1" AxisYName="Secondary AxisY 1" PaneName="Pane 1">
                         <FillStyle FillMode="Solid"/>
                    </dx:OverlappedRangeBarSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Titles>
            <dx:ChartTitle Text="Point Distribution by Arguments"></dx:ChartTitle>
        </Titles>
        <CrosshairOptions LinesMode="Free" ShowGroupHeaders="False" ShowValueLine="True">
        </CrosshairOptions>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="General">
                <Items>
                     <dx:LayoutItem Caption="Interval Division Mode">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDivisionMode" runat="server" ClientInstanceName="cbDivisionMode" SelectedIndex="1">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { spnWidth.SetEnabled(cbDivisionMode.prevInputValue == &quot;Width&quot;); spnCount.SetEnabled(cbDivisionMode.prevInputValue == &quot;Count&quot;); chart.PerformCallback(&quot;DivisionMode&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnWidth" runat="server" ClientInstanceName="spnWidth" MinValue="1" MaxValue="10" NumberType="Integer" Increment="1">
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;Width&quot;); }"/>
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnCount" runat="server" ClientInstanceName="spnCount" MinValue="10" MaxValue="90" NumberType="Integer" Increment="1">
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;Count&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Histogram Chart Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbView" runat="server" ClientInstanceName="cbView" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;View&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Series Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxSpinEdit ID="spnSeriesCount" runat="server" ClientInstanceName="spnSeriesCount" MinValue="1" MaxValue="3" NumberType="Integer" Increment="1">
                                    <ClientSideEvents NumberChanged="function(s, e) { chart.PerformCallback(&quot;SeriesCount&quot;); }" />
                                </dx:ASPxSpinEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem ShowCaption="False">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <div style="text-align: center;padding:12px 0px;">
                                    <dx:ASPxButton ID="btnGeneratePoints" runat="server" Text="Generate Points" AutoPostBack="False" style="width:auto;">
                                        <ClientSideEvents Click="function(s, e) { chart.PerformCallback(&quot;GeneratePoints&quot;); }" />
                                    </dx:ASPxButton>
                                </div>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
