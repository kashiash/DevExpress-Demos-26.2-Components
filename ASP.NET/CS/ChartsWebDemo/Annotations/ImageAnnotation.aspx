<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.ImageAnnotationDemo" Codebehind="ImageAnnotation.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:WebChartControl ID="WebChartControl1" runat="server" Height="400px" Width="700px"
        ClientInstanceName="chart" OnCustomCallback="WebChartControl1_CustomCallback"
        CrosshairEnabled="False" ToolTipEnabled="False" RenderFormat="Png">
        <SeriesSerializable>
            <dx:Series Name="Random Series" ArgumentScaleType="Numerical">
                <ViewSerializable>
                    <dx:SideBySideBarSeriesView></dx:SideBySideBarSeriesView>
                </ViewSerializable>
                <LabelSerializable>
                    <dx:SideBySideBarSeriesLabel Position="Center">
                    </dx:SideBySideBarSeriesLabel>
                </LabelSerializable>
            </dx:Series>
        </SeriesSerializable>
        <Legend Visibility="False"></Legend>
        <BorderOptions Visibility="False"></BorderOptions>
        <DiagramSerializable>
            <dx:XYDiagram>
                <AxisX VisibleInPanesSerializable="-1">                    
                </AxisX>
                <AxisY VisibleInPanesSerializable="-1">
                    <WholeRange Auto="False" MinValueSerializable="0" MaxValueSerializable="13" AutoSideMargins="False" SideMarginsValue="0" ></WholeRange>
                </AxisY>
                <DefaultPane EnableAxisXScrolling="False" EnableAxisYScrolling="False" EnableAxisXZooming="False" EnableAxisYZooming="False"></DefaultPane>
            </dx:XYDiagram>
        </DiagramSerializable>
    </dx:WebChartControl>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Annotations Settings">
                <Items>
                     <dx:LayoutItem Caption="Shape">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                               <dx:ASPxComboBox ID="cbShape" runat="server" ValueType="System.String" SelectedIndex="1">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="Rectangle" Value="0" />
                                        <dx:ListEditItem Selected="True" Text="Rounded Rectangle" Value="1" />
                                        <dx:ListEditItem Text="Ellipse" Value="2" />
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                     <dx:LayoutItem Caption="Angle">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbAngle" runat="server" ValueType="System.String">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(); }" />
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Connector">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbConnector" runat="server" ValueType="System.String">
                                    <ClientSideEvents ValueChanged="function(s, e) { chart.PerformCallback(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="None" Value="0" />
                                        <dx:ListEditItem Selected="True" Text="Tail" Value="1" />
                                        <dx:ListEditItem Text="Arrow" Value="2" />
                                        <dx:ListEditItem Text="Notched Arrow" Value="3" />
                                        <dx:ListEditItem Text="Line" Value="4" />
                                    </Items>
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
                                <dx:ASPxCheckBox ID="chbShowLabels" runat="server" Checked="True">
                                    <ClientSideEvents CheckedChanged="function(s, e) { chart.PerformCallback(); }" />
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutItem ShowCaption="False">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <div style="text-align: center;padding:12px 0px;">
                            <dx:ASPxButton ID="btnGeneratePoints" runat="server" Text="Generate Points" AutoPostBack="False" style="width:auto;">
                                <ClientSideEvents Click="function(s, e) { chart.PerformCallback(&quot;Points&quot;); }" />
                            </dx:ASPxButton>
                        </div>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
