<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ScatterLineSeries" Codebehind="ScatterLineSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart" RenderFormat="Svg"
        OnCustomCallback="WebChartControl1_CustomCallback" CrosshairEnabled="False"
        ToolTipEnabled="True">
        <SeriesSerializable>
            <dx:Series Name="Archimedean Spiral" ArgumentScaleType="Numerical" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:ScatterLineSeriesView>
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:ScatterLineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="HideOverlapped" TextPattern="{V:F1}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Cardioid" ArgumentScaleType="Numerical" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:ScatterLineSeriesView>
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:ScatterLineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="HideOverlapped" TextPattern="{V:F1}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Cartesian Folium" ArgumentScaleType="Numerical" LabelsVisibility="False">
                <ViewSerializable>
                    <dx:ScatterLineSeriesView>
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:ScatterLineSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PointSeriesLabel ResolveOverlappingMode="HideOverlapped" TextPattern="{V:F1}">
                    </dx:PointSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
        <Titles>
            <dx:ChartTitle Text="Function in Cartesian Coordinates"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram LabelsResolveOverlappingMinIndent="3">
                <AxisX Title-Text="Arguments" VisibleInPanesSerializable="-1" Alignment="Zero">                     
                    <Tickmarks crossaxis="True" />
                </AxisX>
                <AxisY Title-Text="Values" VisibleInPanesSerializable="-1" Alignment="Zero">                     
                    <Tickmarks crossaxis="True" />
                </AxisY>
            </dx:XYDiagram>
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