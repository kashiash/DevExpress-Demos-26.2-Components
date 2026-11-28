<%@ Page Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Export" Codebehind="Export.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="ExportingTo">
        <%--BeginHide--%>
        <div>
            <b>Export To:</b>
            <div class="btn-group mx-sm-3" role="group" aria-label="Export Formats">
            <%--EndHide--%>
            <%--BeginCollapse--%>
                <dx:BootstrapButton runat="server" Text="PDF" ID="ButtonPDF1" OnClick="ButtonPDF1_Click">
                    <CssClasses Icon="fa fa-file-pdf" />
                </dx:BootstrapButton>
                <%--BeginCollapse--%>
                <dx:BootstrapButton runat="server" Text="XLS" ID="ButtonXLS1" OnClick="ButtonXLS1_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLSX" ID="ButtonXLSX1" OnClick="ButtonXLSX1_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="DOCX" ID="ButtonDOCX1" OnClick="ButtonDOCX1_Click">
                    <CssClasses Icon="far fa-file-alt" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="CSV" ID="ButtonCSV1" OnClick="ButtonCSV1_Click">
                    <CssClasses Icon="far fa-file-alt" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="RTF" ID="ButtonRTF1" OnClick="ButtonRTF1_Click">
                    <CssClasses Icon="far fa-file-word" />
                </dx:BootstrapButton>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            </div>
        </div>
        <br />
        <%--EndHide--%>

<dx:BootstrapGridView ID="GridViewExport" runat="server" DataSourceID="DataSource1">
    <Settings ShowGroupPanel="True" />
    <Columns>
        <dx:BootstrapGridViewDataColumn FieldName="ProductName" />
        <dx:BootstrapGridViewDataColumn FieldName="Category" />
        <dx:BootstrapGridViewDataColumn FieldName="Supplier" />
        <dx:BootstrapGridViewDataColumn FieldName="QuantityPerUnit" />
        <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
            <PropertiesTextEdit DisplayFormatString="c" />
        </dx:BootstrapGridViewTextColumn>
    </Columns>
    <%--BeginHide--%>
    <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
    <SettingsPager NumericButtonCount="7"></SettingsPager>
    <%--EndHide--%>
</dx:BootstrapGridView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource1" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
            CommandText="SELECT p.ProductName, c.CategoryName AS Category, p.QuantityPerUnit, p.UnitPrice, s.CompanyName AS Supplier FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub ButtonPDF1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportPdfToResponse()
            End Sub
            Protected Sub ButtonXLS1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportXlsToResponse(New XlsExportOptions())
            End Sub
            Protected Sub ButtonXLSX1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportXlsxToResponse(New XlsxExportOptions())
            End Sub
            Protected Sub ButtonCSV1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportCsvToResponse(New CsvExportOptions())
            End Sub
            Protected Sub ButtonDOCX1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportDocxToResponse()
            End Sub
            Protected Sub ButtonRTF1_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExport.ExportRtfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataAwareExport">
        <%--BeginHide--%>
        <div>
            <b>Export To:</b>
            <div class="btn-group mx-sm-3" role="group" aria-label="...">
                <dx:BootstrapButton runat="server" Text="XLS" ID="ButtonXLS2" OnClick="ButtonXLS2_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" Text="XLSX" ID="ButtonXLSX2" OnClick="ButtonXLSX2_Click">
                    <CssClasses Icon="far fa-file-excel" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewExportDataAware" runat="server" DataSourceID="DataSource2">
            <Columns>
                <dx:BootstrapGridViewTextColumn FieldName="OrderID" />
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCountry" GroupIndex="0" />
                <dx:BootstrapGridViewTextColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewTextColumn FieldName="ShippedDate" />
                <dx:BootstrapGridViewTextColumn FieldName="ShipCity" />
                <dx:BootstrapGridViewTextColumn FieldName="SaleAmount">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>                
            </Columns>
            <Settings ShowGroupPanel="True" ShowFooter="True" ShowGroupFooter="VisibleIfExpanded" />
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="OrderID" SummaryType="Count" ShowInGroupFooterColumn="OrderDate" />
                <dx:ASPxSummaryItem FieldName="SaleAmount" SummaryType="Sum" ShowInGroupFooterColumn="SaleAmount" />
            </GroupSummary>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="OrderID" SummaryType="Count" ShowInColumn="OrderDate" />
                <dx:ASPxSummaryItem FieldName="SaleAmount" SummaryType="Sum" />
            </TotalSummary>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager PageSize="12" NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource2" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
            CommandText="SELECT s.SaleAmount, s.CompanyName, o.OrderDate, o.OrderID, o.ShippedDate, o.ShipCountry, o.ShipCity FROM Orders AS o INNER JOIN SalesTotalsByAmount AS s ON o.OrderID = s.OrderID" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub ButtonXLS2_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportDataAware.ExportXlsToResponse(New XlsExportOptionsEx() With {.ExportType = ExportType.DataAware})
            End Sub
            Protected Sub ButtonXLSX2_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportDataAware.ExportXlsxToResponse(New XlsxExportOptionsEx() With {.ExportType = ExportType.DataAware})
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ExportSelectedRecords">
        <%--BeginHide--%>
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
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewExportSelectedRecords" runat="server" DataSourceID="DataSource3" AutoGenerateColumns="False" KeyFieldName="ProductID">
            <SettingsExport ExportSelectedRowsOnly="true"></SettingsExport>
            <Columns>
                <dx:BootstrapGridViewCommandColumn SelectAllCheckboxMode="AllPages" ShowSelectCheckbox="true"></dx:BootstrapGridViewCommandColumn>                
                <dx:BootstrapGridViewDataColumn FieldName="ProductName" />
                <dx:BootstrapGridViewDataColumn FieldName="Category" />
                <dx:BootstrapGridViewDataColumn FieldName="Supplier" />
                <dx:BootstrapGridViewDataColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>                
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>            
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource3" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" 
            CommandText="SELECT p.ProductName, p.ProductID, c.CategoryName AS Category, p.QuantityPerUnit, p.UnitPrice, s.CompanyName AS Supplier FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />
        <%--EndHide--%>

        <script runat="server">
            Protected Sub ButtonRTF3_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportSelectedRecords.ExportRtfToResponse()
            End Sub
            Protected Sub ButtonCSV3_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportSelectedRecords.ExportCsvToResponse()
            End Sub
            Protected Sub ButtonXLSX3_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportSelectedRecords.ExportXlsxToResponse()
            End Sub
            Protected Sub ButtonXLS3_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportSelectedRecords.ExportXlsToResponse()
            End Sub
            Protected Sub ButtonPDF3_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportSelectedRecords.ExportPdfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ExportWithFormatConditions">
        <%--BeginHide--%>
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
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewExportWithFormatConditions" runat="server" DataSourceID="DataSource4" KeyFieldName="OrderID;ProductID">
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Width="260px" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="Discount" Settings-FilterMode="Value">
                    <PropertiesSpinEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <FormatConditions>
                <dx:GridViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="ItalicText" />
                <dx:GridViewFormatConditionTopBottom FieldName="UnitPrice" Rule="AboveAverage" Format="RedText" />
                <dx:GridViewFormatConditionTopBottom FieldName="Discount" Rule="TopItems" Threshold="15" Format="BoldText" />
                <dx:GridViewFormatConditionHighlight FieldName="Discount" Expression="[Discount] > 0" Format="GreenFillWithDarkGreenText" />
                <dx:GridViewFormatConditionColorScale FieldName="Quantity" Format="GreenWhite" />
                <dx:GridViewFormatConditionIconSet FieldName="Quantity" Format="Ratings4" />
                <dx:GridViewFormatConditionTopBottom FieldName="Total" Rule="TopPercent" Threshold="20" Format="Custom">
                    <CellStyle Font-Bold="true" ForeColor="#9c0006" />
                </dx:GridViewFormatConditionTopBottom>
            </FormatConditions>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <ef:EntityDataSource runat="server" ID="DataSource4" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
            CommandText="SELECT c.CompanyName, i.City, i.Region, i.Country, i.Salesperson, i.OrderID, i.OrderDate, i.ProductID, i.ProductName, i.UnitPrice, i.Quantity, i.Discount, i.ExtendedPrice, i.Freight FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub ButtonPDF4_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportWithFormatConditions.ExportPdfToResponse()
            End Sub
            Protected Sub ButtonXLS4_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportWithFormatConditions.ExportXlsToResponse()
            End Sub
            Protected Sub ButtonXLSX4_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportWithFormatConditions.ExportXlsxToResponse()
            End Sub
            Protected Sub ButtonRTF4_Click(ByVal sender As Object, ByVal e As EventArgs)
                GridViewExportWithFormatConditions.ExportRtfToResponse()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>