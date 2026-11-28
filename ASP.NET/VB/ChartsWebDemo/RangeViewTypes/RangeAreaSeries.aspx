<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.RangeAreaSeries" Codebehind="RangeAreaSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        DataSourceID="chartDataSource" RenderFormat="Svg">
        <Legend AlignmentHorizontal="Right" AlignmentVertical="Top" Direction="LeftToRight"></Legend>
        <Titles>
            <dx:ChartTitle Text="Crude Oil Prices in 2015"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.eia.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <SeriesSerializable>
            <dx:Series Name="Europe Brent" ArgumentScaleType="DateTime"
                ArgumentDataMember="Date" ValueDataMembersSerializable="Min;Max"
                CrosshairLabelPattern="Month: {A:MMMM}<br/>Min Price: ${V1:0.00}<br/>Max Price: ${V2:0.00}">
                <ViewSerializable>
                    <dx:RangeAreaSeriesView>
                        <Border1 Color="27, 174, 73" Thickness="2"></Border1>
                        <Border2 Color="216, 0, 121" Thickness="2"></Border2>
                    </dx:RangeAreaSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:RangeAreaSeriesLabel TextPattern="{V:F2}">
                    </dx:RangeAreaSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX Title-Text="Date" VisibleInPanesSerializable="-1">
                    <DateTimeScaleOptions MeasureUnit="Month" GridAlignment="Month" AutoGrid="False"/>
                    <WholeRange AutoSideMargins="False" SideMarginsValue="0"></WholeRange>
                    <Label TextPattern="{A:MMMM}">
                    </Label>
                </AxisX>
                <AxisY Title-Text="$ per barrel" Title-Visibility="True" VisibleInPanesSerializable="-1" Interlaced="True">
                    <WholeRange  AlwaysShowZeroLevel="False"></WholeRange>
                    <GridLines MinorVisible="True"></GridLines>
                    <Label TextPattern="{V:N0}">
                    </Label>
                </AxisY>
            </dx:XYDiagram>
        </DiagramSerializable>
        <BorderOptions Visibility="False"></BorderOptions>
    </dx:WebChartControl>
    <asp:ObjectDataSource ID="chartDataSource" runat="server" TypeName="DevExpress.Web.Demos.SourceOfEnergy" SelectMethod="GetEuropeBrentPrices"></asp:ObjectDataSource>    
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Value1 Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Markers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowMarker1" runat="server" Text="" Width="110px" ClientInstanceName="chbShowMarker1">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        cmbMarker1Kind.SetEnabled(chbShowMarker1.GetChecked());
                                        cmbMarker1Size.SetEnabled(chbShowMarker1.GetChecked());
                                        chart.PerformCallback(&quot;ShowMarker1&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarker1Size" runat="server" ClientInstanceName="cmbMarker1Size">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Marker1Size&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarker1Kind" runat="server" ClientInstanceName="cmbMarker1Kind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Marker1Kind&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
             <dx:LayoutGroup Caption="Value2 Series Settings">
                <Items>
                    <dx:LayoutItem Caption="Show Markers">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowMarker2" runat="server" Text="" Width="110px" ClientInstanceName="chbShowMarker2">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        cmbMarker2Kind.SetEnabled(chbShowMarker2.GetChecked());
                                        cmbMarker2Size.SetEnabled(chbShowMarker2.GetChecked());
                                        chart.PerformCallback(&quot;ShowMarker2&quot;);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarker2Size" runat="server" ClientInstanceName="cmbMarker2Size">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Marker2Size&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Marker Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMarker2Kind" runat="server" ClientInstanceName="cmbMarker2Kind">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;Marker2Kind&quot;); }" />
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
                                <dx:ASPxCheckBox ID="cbShowLabels" runat="server" ClientInstanceName="chbShowLabels">
                                    <ClientSideEvents CheckedChanged="function(s, e) {
                                        chart.PerformCallback(&quot;ShowLabels&quot;);
                                        cboxLabelKind.SetEnabled(chbShowLabels.GetChecked());
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Label Kind">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelKind" runat="server" ClientInstanceName="cboxLabelKind" ValueType="System.String">
                                    <ClientSideEvents  SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelKind&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>