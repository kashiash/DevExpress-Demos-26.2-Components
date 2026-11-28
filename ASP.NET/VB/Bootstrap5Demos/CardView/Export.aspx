<%@ Page Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Export" Codebehind="Export.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExportingTo">
        <%--BeginCollapse--%>
        <div>
            <b>Export To:</b>
            <div class="btn-group mx-sm-3" role="group" aria-label="Export Formats">
                <dx:BootstrapButton runat="server" Text="PDF" ID="ButtonPDF1" OnClick="ButtonPDF1_Click">
                    <CssClasses Icon="far fa-file-pdf" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLS" ID="ButtonXLS1" OnClick="ButtonXLS1_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLSX" ID="ButtonXLSX1" OnClick="ButtonXLSX1_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="CSV" ID="ButtonCSV1" OnClick="ButtonCSV1_Click">
                    <CssClasses Icon="far fa-file-alt" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="RTF" ID="ButtonRTF1" OnClick="ButtonRTF1_Click">
                    <CssClasses Icon="far fa-file-word" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapCardView ID="CardViewExport" runat="server" DataSourceID="DataSource1">
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ProductName" />
                <dx:BootstrapCardViewColumn FieldName="Category" />
                <dx:BootstrapCardViewColumn FieldName="Supplier" />
                <dx:BootstrapCardViewColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="2" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />            
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource1" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
            CommandText="SELECT p.ProductName, c.CategoryName AS Category, p.QuantityPerUnit, p.UnitPrice, s.CompanyName AS Supplier FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub ButtonPDF1_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExport.ExportPdfToResponse()
            End Sub
            Protected Sub ButtonXLS1_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExport.ExportXlsToResponse()
            End Sub
            Protected Sub ButtonXLSX1_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExport.ExportXlsxToResponse()
            End Sub
            Protected Sub ButtonCSV1_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExport.ExportCsvToResponse()
            End Sub
            Protected Sub ButtonRTF1_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExport.ExportRtfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ExportSelectedRecords">
        <%--BeginCollapse--%>
        <div>
            <b>Export To:</b>
            <div class="btn-group mx-sm-3" role="group" aria-label="...">
                <dx:BootstrapButton runat="server" Text="PDF" ID="ButtonPDF3" OnClick="ButtonPDF3_Click">
                    <CssClasses Icon="far fa-file-pdf" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLS" ID="ButtonXLS3" OnClick="ButtonXLS3_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLSX" ID="ButtonXLSX3" OnClick="ButtonXLSX3_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="CSV" ID="ButtonCSV3" OnClick="ButtonCSV3_Click">
                    <CssClasses Icon="far fa-file-alt" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="RTF" ID="ButtonRTF3" OnClick="ButtonRTF3_Click">
                    <CssClasses Icon="far fa-file-word" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapCardView ID="CardViewExportSelectedRecords" runat="server" DataSourceID="DataSource3" AutoGenerateColumns="False" KeyFieldName="ProductID">
            <SettingsExport ExportSelectedCardsOnly="true"></SettingsExport>
            <%--BeginCollapse--%>
            <Columns>                
                <dx:BootstrapCardViewColumn FieldName="ProductName" />
                <dx:BootstrapCardViewColumn FieldName="Category" />
                <dx:BootstrapCardViewColumn FieldName="Supplier" />
                <dx:BootstrapCardViewColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
            </Columns>
            <%--EndCollapse--%>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowSelectCheckbox="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ProductName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Category" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Supplier" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="QuantityPerUnit" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="UnitPrice" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="2" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />            
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource3" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
            CommandText="SELECT p.ProductName, p.ProductID, c.CategoryName AS Category, p.QuantityPerUnit, p.UnitPrice, s.CompanyName AS Supplier FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />
        <%--EndHide--%>

        <script runat="server">
            Protected Sub ButtonRTF3_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportSelectedRecords.ExportRtfToResponse()
            End Sub
            Protected Sub ButtonCSV3_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportSelectedRecords.ExportCsvToResponse()
            End Sub
            Protected Sub ButtonXLSX3_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportSelectedRecords.ExportXlsxToResponse()
            End Sub
            Protected Sub ButtonXLS3_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportSelectedRecords.ExportXlsToResponse()
            End Sub
            Protected Sub ButtonPDF3_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportSelectedRecords.ExportPdfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ExportWithFormatConditions">
        <%--BeginCollapse--%>
        <div>
            <b>Export To:</b>
            <div class="btn-group mx-sm-3" role="group" aria-label="Export Formats">
                <dx:BootstrapButton runat="server" Text="PDF" ID="ButtonPDF4" OnClick="ButtonPDF4_Click">
                    <CssClasses Icon="far fa-file-pdf" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLS" ID="ButtonXLS4" OnClick="ButtonXLS4_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLSX" ID="ButtonXLSX4" OnClick="ButtonXLSX4_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="RTF" ID="ButtonRTF4" OnClick="ButtonRTF4_Click">
                    <CssClasses Icon="far fa-file-word" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <dx:BootstrapCardView ID="CardViewExportWithFormatConditions" runat="server" DataSourceID="DataSource4" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapCardViewSpinEditColumn>
                <dx:BootstrapCardViewColumn FieldName="Quantity" />
                <dx:BootstrapCardViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:CardViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="ItalicText" />
                <dx:CardViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="RedText" />
                <dx:CardViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText" />
                <dx:CardViewFormatConditionHighlight FieldName="Discount" Expression="[Discount] > 0" Format="GreenFillWithDarkGreenText" />
                <dx:CardViewFormatConditionColorScale FieldName="Quantity" Format="GreenWhite" />
                <dx:CardViewFormatConditionIconSet FieldName="Quantity" Format="Ratings4" />
                <dx:CardViewFormatConditionTopBottom FieldName="Total" Rule="TopPercent" Threshold="20" Format="Custom">
                    <LayoutItemStyle Font-Bold="true" ForeColor="#9c0006" />
                </dx:CardViewFormatConditionTopBottom>
            </FormatConditions>
            <%--BeginCollapse--%>
            <SettingsPager ItemsPerPage="2" NumericButtonCount="6"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />            
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource4" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
            CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub ButtonPDF4_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportWithFormatConditions.ExportPdfToResponse()
            End Sub
            Protected Sub ButtonXLS4_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportWithFormatConditions.ExportXlsToResponse()
            End Sub
            Protected Sub ButtonXLSX4_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportWithFormatConditions.ExportXlsxToResponse()
            End Sub
            Protected Sub ButtonRTF4_Click(ByVal sender As Object, ByVal e As EventArgs)
                CardViewExportWithFormatConditions.ExportRtfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>