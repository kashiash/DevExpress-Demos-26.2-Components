<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DisplayPatterns" Codebehind="DisplayPatterns.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" 
        Width="700px" ClientInstanceName="chart" ToolTipEnabled="False"
        OnCustomCallback="WebChartControl1_CustomCallback" RenderFormat="Svg">
        <Titles>
            <dx:ChartTitle Text="Area of Countries"></dx:ChartTitle>
            <dx:ChartTitle Alignment="Far" Dock="Bottom" DXFont="Tahoma, 8pt" Text="From www.nationmaster.com" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1"></AxisX>
                <AxisY VisibleInPanesSerializable="-1" title-text="Millions of Square Kilometers" title-Visibility="True">
                    <label textpattern="{V:#,0}">
                    </label>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False" />
        <SeriesSerializable>
            <dx:Series Name="Area of Countries" LabelsVisibility="True" LegendTextPattern="{A}">
                <Points>
                    <dx:SeriesPoint Values="17075.2" ArgumentSerializable="Russian Federation" SeriesPointID="0"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9984.67" ArgumentSerializable="Canada" SeriesPointID="1"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9631.42" ArgumentSerializable="United States" SeriesPointID="2"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9596.96" ArgumentSerializable="China" SeriesPointID="3"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="8511.965" ArgumentSerializable="Brazil" SeriesPointID="4"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="7686.85" ArgumentSerializable="Australia" SeriesPointID="5"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="3287.59" ArgumentSerializable="India" SeriesPointID="6"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView ColorEach="True"></dx:SideBySideBarSeriesView>
                </ViewSerializable>
                <labelserializable>
                    <dx:SideBySideBarSeriesLabel TextPattern="{V:## ##0.0}">
                    </dx:SideBySideBarSeriesLabel>
                </labelserializable>
            </dx:Series>
        </SeriesSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Patterns">
                <Items>
                     <dx:LayoutItem Caption="Series Labels">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbSeriesLabels" runat="server" ValueType="System.String" DropDownStyle="DropDown">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;label&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Legend">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLegend" runat="server" ValueType="System.String" DropDownStyle="DropDown">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;legend&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Axis X">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbAxisX" runat="server" ValueType="System.String" DropDownStyle="DropDown">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;axisx&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Axis Y">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbAxisY" runat="server" ValueType="System.String" DropDownStyle="DropDown">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;axisy&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
