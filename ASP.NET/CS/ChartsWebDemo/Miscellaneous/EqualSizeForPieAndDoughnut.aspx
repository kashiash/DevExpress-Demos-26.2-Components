<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Miscellaneous_EqualSizeForPieAndDoughnut" Codebehind="EqualSizeForPieAndDoughnut.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px"
        Width="700px" ClientInstanceName="chart"
        OnCustomCallback="WebChartControl1_CustomCallback"
        ToolTipEnabled="True" CrosshairEnabled="False" PaletteName="Pastel Kit"
        RenderFormat="Svg">
        <borderoptions visibility="False" />
        <DiagramSerializable>
            <dx:SimpleDiagram Dimension="2" EqualPieSize="False" LabelsResolveOverlappingMinIndent="3"></dx:SimpleDiagram>
        </DiagramSerializable>
        <Legend Visibility="False"></Legend>
        <SeriesSerializable>
            <dx:Series Name="Beverages">
                <points>
                    <dx:SeriesPoint ArgumentSerializable="Chang" SeriesPointID="0" Values="304"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Chai" SeriesPointID="1" Values="518.4"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Steeleye Stout" SeriesPointID="2" Values="288"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Sasquatch Ale" SeriesPointID="3" Values="224"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Ipoh Coffee" SeriesPointID="4" Values="441.6"></dx:SeriesPoint>
                </points>
                <ViewSerializable>
                    <dx:PieSeriesView MinAllowedSizePercentage="10" RuntimeExploding="False">
                        <Titles>
                            <dx:SeriesTitle />
                        </Titles>
                    </dx:PieSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PieSeriesLabel TextPattern="{A} - {VP:P0}">
                    </dx:PieSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Condiments">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="Gula Malacca" SeriesPointID="0" Values="325.5"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Vegie-spread" SeriesPointID="1" Values="175.5"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Sirop d'érable" SeriesPointID="2" Values="342"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Genen Shouyu" SeriesPointID="3" Values="400"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Northwoods Cranberry" SeriesPointID="4" Values="100"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:PieSeriesView MinAllowedSizePercentage="0" RuntimeExploding="False">
                        <titles>
                            <dx:SeriesTitle />
                        </titles>
                    </dx:PieSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PieSeriesLabel TextPattern="{A} - {VP:P0}">
                    </dx:PieSeriesLabel>
                </LabelSerializable>
            </dx:Series>
            <dx:Series Name="Dairy Products">
                <Points>
                    <dx:SeriesPoint ArgumentSerializable="Queso Cabrales" SeriesPointID="0" Values="168"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Mozzarella di Giovanni" SeriesPointID="1" Values="112.2"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Geitost" SeriesPointID="2" Values="47.5"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Camembert Pierrot" SeriesPointID="3" Values="1088"></dx:SeriesPoint>
                    <dx:SeriesPoint ArgumentSerializable="Gorgonzola Telino" SeriesPointID="4" Values="200"></dx:SeriesPoint>
                </Points>
                <ViewSerializable>
                    <dx:PieSeriesView MinAllowedSizePercentage="10" Rotation="-30" RuntimeExploding="False">
                        <titles>
                            <dx:SeriesTitle />
                        </titles>
                    </dx:PieSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:PieSeriesLabel TextPattern="{A} - {VP:P0}">
                    </dx:PieSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Titles>
            <dx:ChartTitle Text="Company Sales Comparison by Year"></dx:ChartTitle>
        </Titles>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Common Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Equal Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chbEqualSize" runat="server" ClientInstanceName="chbEqualSize">
                                    <ClientSideEvents CheckedChanged="function(s, e) {chart.PerformCallback(&quot;EqualSize&quot;);}" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Series View">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbView" runat="server" ClientInstanceName="cbView">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;View&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutGroup Caption="The Condiments Series Settings">
                <Items>
                     <dx:LayoutItem Caption="Minimum Allowed Size">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbMinAllowedSize" runat="server" ValueType="System.String" ClientInstanceName="cbMinAllowedSize">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { chart.PerformCallback(&quot;MinAllowedSize&quot;); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutItem ShowCaption="False">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <div style="text-align: center;padding:12px 0px;">
                            <dx:ASPxButton ID="btnRestoreLayout" runat="server" Text="Restore Default Layout" AutoPostBack="False" Wrap="False" style="width:auto;">
                                <ClientSideEvents Click="function(s, e) {
                                    chbEqualSize.SetChecked(false);
                                    cbMinAllowedSize.SetSelectedIndex(0);
                                    cbView.SetSelectedIndex(0);
                                    chart.PerformCallback(&quot;Reset&quot;);
                                }" />
                            </dx:ASPxButton>
                        </div>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
