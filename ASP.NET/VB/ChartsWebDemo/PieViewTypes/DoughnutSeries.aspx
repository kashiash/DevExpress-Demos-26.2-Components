<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DoughnutSeries" Codebehind="DoughnutSeries.aspx.vb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" OnObjectSelected="WebChartControl1_ObjectSelected"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        ToolTipEnabled="False" CrosshairEnabled="True" RenderFormat="Svg">
        <Legend Name="Default Legend"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Area of Countries" LegendTextPattern="{A}">
                <Points>
                    <dx:SeriesPoint Values="17.0752" ArgumentSerializable="Russia" SeriesPointID="0"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9.98467" ArgumentSerializable="Canada" SeriesPointID="1"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9.63142" ArgumentSerializable="USA" SeriesPointID="2"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="9.59696" ArgumentSerializable="China" SeriesPointID="3"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="8.511965" ArgumentSerializable="Brazil" SeriesPointID="4"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="7.68685" ArgumentSerializable="Australia" SeriesPointID="5"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="3.28759" ArgumentSerializable="India" SeriesPointID="6"></dx:SeriesPoint>
                    <dx:SeriesPoint Values="81.2" ArgumentSerializable="Others" SeriesPointID="7"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:DoughnutSeriesView Rotation="90" RuntimeExploding="True">
                        <totallabel visible="True" textpattern="Total
{TV:0.00}M km²">
                        </totallabel>
                    </dx:DoughnutSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:DoughnutSeriesLabel Position="Radial" ColumnIndent="20" TextColor="Black" BackColor="Transparent" DXFont="Tahoma, 8pt, style=Bold" TextPattern="{VP:P0}" >
                        <Border Visibility="False"></Border>
                    </dx:DoughnutSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <ClientSideEvents
            ObjectSelected="function(s, e) {
                                var hitInDoughnut = e.hitInfo.inSeries &amp;&amp; !e.hitInfo.inLegend; 
                                if(hitInDoughnut) {
                                    var itemCount = cbExplodedPoints.GetItemCount();
                                    cbExplodedPoints.SetSelectedIndex(itemCount - 1);
                                }
                                e.processOnServer = hitInDoughnut;
                            }" 
            ObjectHotTracked="function(s, e) {
                                var hitInPie = e.hitInfo.inSeries &amp;&amp; !e.hitInfo.inLegend;
                                s.SetCursor(hitInPie ? 'pointer' : 'default');
                            }" />
        <BorderOptions Visibility="False" />
        <Titles>
            <dx:ChartTitle Text="Area of Countries"></dx:ChartTitle>
            <dx:ChartTitle Dock="Bottom" Alignment="Far" Text="From www.nationmaster.com" DXFont="Tahoma, 8pt" TextColor="Gray"></dx:ChartTitle>
        </Titles>
        <DiagramSerializable>
            <dx:SimpleDiagram></dx:SimpleDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Hole Radius">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbHoleRadius" runat="server">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;HoleRadius&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Exploded Points">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbExplodedPoints" runat="server" ClientInstanceName="cbExplodedPoints">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;ExplodedPoints&quot;); }" />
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
                                        var showLabels = chbShowLabels.GetChecked()
                                        cmbLabelPosition.SetEnabled(showLabels);
                                        chbValueAsPercent.SetEnabled(showLabels);
                                    }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Value as Percent">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbValueAsPercent" runat="server" ClientInstanceName="chbValueAsPercent">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(&quot;ValueAsPercent&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Label Position">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLabelPosition" runat="server" ClientInstanceName="cmbLabelPosition">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;LabelPosition&quot;); }" />                    
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show Total Label">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="cbShowTotalLabel" runat="server" Checked="True" CheckState="Checked" ClientInstanceName="chbShowTotaLabel">
                                    <clientsideevents checkedchanged="function(s, e) { chart.PerformCallback(&quot;ShowTotalLabel&quot;); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>