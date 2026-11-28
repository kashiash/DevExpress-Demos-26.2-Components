<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.RadarLineSeries" Codebehind="RadarLineSeries.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px" RenderFormat="Svg"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback">
        <SeriesSerializable>
            <dx:Series Name="Day (max)" ArgumentScaleType="DateTime" LabelsVisibility="False">
                <Points>
                    <dx:SeriesPoint Values="6" ArgumentSerializable="01/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="7" ArgumentSerializable="02/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="10" ArgumentSerializable="03/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="14" ArgumentSerializable="04/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="18" ArgumentSerializable="05/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="21" ArgumentSerializable="06/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="22" ArgumentSerializable="07/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="22" ArgumentSerializable="08/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="19" ArgumentSerializable="09/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="15" ArgumentSerializable="10/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="10" ArgumentSerializable="11/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="7" ArgumentSerializable="12/01/2001 00:00:00.000"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:RadarLineSeriesView>
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:RadarLineSeriesView>
                </ViewSerializable>
            </dx:Series>
            <dx:Series Name="Night (min)" ArgumentScaleType="DateTime" LabelsVisibility="False">
                <Points>
                    <dx:SeriesPoint Values="2" ArgumentSerializable="01/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="2" ArgumentSerializable="02/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="3" ArgumentSerializable="03/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="5" ArgumentSerializable="04/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="8" ArgumentSerializable="05/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="11" ArgumentSerializable="06/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="13" ArgumentSerializable="07/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="13" ArgumentSerializable="08/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="11" ArgumentSerializable="09/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="8" ArgumentSerializable="10/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="5" ArgumentSerializable="11/01/2001 00:00:00.000"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="3" ArgumentSerializable="12/01/2001 00:00:00.000"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:RadarLineSeriesView>
                        <LineMarkerOptions Size="8"></LineMarkerOptions>
                    </dx:RadarLineSeriesView>
                </ViewSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend AlignmentHorizontal="Right"></Legend>
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Average Temperature in London"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.weather.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:RadarDiagram>
                <AxisX>
                    <DateTimeScaleOptions MeasureUnit="Month" GridAlignment="Month" AutoGrid="False"/>
                    <Label TextPattern="{A:MMMM}">
                    </Label>
                </AxisX>
                <AxisY>
                    <Label TextPattern="{V}°C" />
                     
                </AxisY>
            </dx:RadarDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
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
            <dx:LayoutGroup Caption="Diagram Settings">
                <Items>
                    <dx:LayoutItem Caption="Diagram Type">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbDiagramType" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;DiagramType&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="Axis Label Settings">
                <Items>
                    <dx:LayoutItem Caption="Text Direction">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbTextDirection" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;TextDirection&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
