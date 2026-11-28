<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.CustomDrawAxisLabels" Codebehind="CustomDrawAxisLabels.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomDrawAxisLabel="WebChartControl1_CustomDrawAxisLabel" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="All items" ArgumentScaleType="DateTime">
                <Points>
                    <dx:SeriesPoint Values="0.1" ArgumentSerializable="03/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.2" ArgumentSerializable="04/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.2" ArgumentSerializable="05/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.2" ArgumentSerializable="06/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.1" ArgumentSerializable="07/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.3" ArgumentSerializable="08/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.1" ArgumentSerializable="09/01/2016 00:00:00.000"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView></dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="Default"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Energy" ArgumentScaleType="DateTime">
                <Points>
                    <dx:SeriesPoint Values="0.9" ArgumentSerializable="03/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="3.4" ArgumentSerializable="04/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="1.2" ArgumentSerializable="05/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="1.3" ArgumentSerializable="06/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="-1.6" ArgumentSerializable="07/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0" ArgumentSerializable="08/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="2.9" ArgumentSerializable="09/01/2016 00:00:00.000"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView></dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="Default"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Food" ArgumentScaleType="DateTime">
                <Points>
                    <dx:SeriesPoint Values="-0.2" ArgumentSerializable="03/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0.2" ArgumentSerializable="04/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="-0.2" ArgumentSerializable="05/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="-0.1" ArgumentSerializable="06/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0" ArgumentSerializable="07/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0" ArgumentSerializable="08/01/2016 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="0" ArgumentSerializable="09/01/2016 00:00:00.000"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:LineSeriesView></dx:LineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="Default"></dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
        <Titles>
            <dx:ChartTitle Text="US Consumer Price Index"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.bls.gov" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram LabelsResolveOverlappingMinIndent="3">
                <AxisX Title-Text="Months" VisibleInPanesSerializable="-1">
                    <DateTimeScaleOptions MeasureUnit="Month" GridAlignment="Month"/>
                    <Label Staggered="True" textPattern="{A:y}">
                    </Label>
                    
                </AxisX>
                <AxisY Title-Text="Change" VisibleInPanesSerializable="-1">
                    
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Axis Labels Settings">
                <Items>
                    <dx:LayoutItem Caption="Custom Draw">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbCustomDraw" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;CustomDraw&quot;); }" />
                                </dx:ASPxCheckBox>  
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Series Labels Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ShowLabels&quot;); }" />
                                </dx:ASPxCheckBox>                  
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
