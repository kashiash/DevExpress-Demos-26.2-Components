<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ScatterRadarLineSeries" Codebehind="ScatterRadarLineSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="Function" ArgumentScaleType="Numerical" LabelsVisibility="False" ToolTipPointPattern="{A:F2}: {V:F2}">
                <ViewSerializable>
                    <dx:ScatterRadarLineSeriesView Closed="False" MarkerVisibility="False">
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:ScatterRadarLineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:RadarPointSeriesLabel ResolveOverlappingMode="HideOverlapped" TextPattern="{V:N2}">
                    </dx:RadarPointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Function in Polar Coordinates"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:RadarDiagram StartAngleInDegrees="270">
                <AxisX>
                    <Label TextPattern="{A:0.##}">
                    </Label>
                    <NumericScaleOptions AutoGrid="False" GridSpacing="0.523598">
                    </NumericScaleOptions>
                    <WholeRange Auto="False" AutoSideMargins="False" MaxValueSerializable="6.28" MinValueSerializable="0" SideMarginsValue="0">
                    </WholeRange>
                </AxisX>
                <AxisY>
                     <WholeRange AutoSideMargins="False" SideMarginsValue="0">
                    </WholeRange>
                </AxisY>
            </dx:RadarDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Data Settings">
                <Items>
                    <dx:LayoutItem Caption="Function Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbFunctionType" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;FunctionType&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Markers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowMarkers" runat="server" ClientInstanceName="chbShowMarkers">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        cmbMarkerKind.SetEnabled(chbShowMarkers.GetChecked());
                                        cmbMarkerSize.SetEnabled(chbShowMarkers.GetChecked());
                                        chart.PerformCallback(&quot;ShowMarkers&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerSize" runat="server" ClientInstanceName="cmbMarkerSize">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerSize&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarkerKind" runat="server" ClientInstanceName="cmbMarkerKind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MarkerKind&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Label Settings">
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