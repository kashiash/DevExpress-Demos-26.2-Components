(function() {
    var minRowIndex = 9, maxRowIndex = 17;
    var currencyColumns = [3, 5, 6, 7],
        discountColumns = [6],
        weightColumns = [2];
    var convertCurrencyCommand = { name: 'ConvertCurrency', text: 'Get Value In Euros', conversionRate: 0.87 },
        discountCommand = { name: 'GetDiscountStructure', text: 'How the discount is calculated?' },
        convertUnitsCommand = { name: 'ConvertUnits', text: 'Get Value In Lbs', conversionRate: 2.20462 };

    function showPopoverAtElement(element, contentText) {
        $('#popoverContainer').dxPopover('show', element);
        $('#popoverContainer').dxPopover('instance').content().html('<div class="custom-content">' + contentText + '</div>');
        $('#popoverContainer').dxPopover('repaint');
    }

    function SpreadsheetPopupMenuShowing(s, e) {
        if(e.menuType === DevExpress.AspNetCore.Spreadsheet.PopupMenuType.Cell) {
            e.menuItems.Clear();
            if(needToAddCustomMenuItems(s)) {
                if(isSelectedCellOfType(s, currencyColumns))
                    addCustomMenuItem(e.menuItems, convertCurrencyCommand);
                if(isSelectedCellOfType(s, discountColumns))
                    addCustomMenuItem(e.menuItems, discountCommand);
                if(isSelectedCellOfType(s, weightColumns))
                    addCustomMenuItem(e.menuItems, convertUnitsCommand);
            }
        }
        else if(e.menuType !== DevExpress.AspNetCore.Spreadsheet.PopupMenuType.AutoFilter)
            e.cancel = true;
    }
    function SpreadsheetCustomCommandExecuted(s, e) {
        if(e.commandName === convertCurrencyCommand.name || e.commandName === convertUnitsCommand.name) {
            var command = e.commandName === convertCurrencyCommand.name ? convertCurrencyCommand : convertUnitsCommand;
            showPopoverAtElement(getActiveCellElement(s), convertActiveCellValue(s, command));
        }
        else if(e.commandName === discountCommand.name) {
            getContextMenuCustomData(function(contentText) {
                showPopoverAtElement(getActiveCellElement(s), contentText);
            });
        }
    }
    function needToAddCustomMenuItems(spreadsheet) {
        var selection = spreadsheet.GetSelection();
        return isSingleCellSelected(selection) && isSelectionWithinTable(selection) && spreadsheet.GetActiveCellValue() !== null;
    }
    function isSingleCellSelected(selection) {
        return selection.leftColumnIndex === selection.rightColumnIndex && selection.topRowIndex === selection.bottomRowIndex;
    }
    function isSelectionWithinTable(selection) {
        return selection.activeCellRowIndex >= minRowIndex && selection.activeCellRowIndex <= maxRowIndex;
    }
    function isSelectedCellOfType(spreadsheet, typedColumnsIndices) {
        var selection = spreadsheet.GetSelection();
        return typedColumnsIndices.indexOf(selection.activeCellColumnIndex) >= 0
    }
    function addCustomMenuItem(menuItems, command) {
        var item = new DevExpress.AspNetCore.Spreadsheet.PopupMenuItem(command.name, command.text, null, null);
        menuItems.Add(item);
    }
    function getActiveCellElement(spreadsheet) {
        var renderHelper = spreadsheet.getRenderHelper();
        return renderHelper.getActiveCellElement();
    }
    function convertActiveCellValue(spreadsheet, command) {
        var convertedValue = convertNumericValue(getActiveCellNumericValue(spreadsheet), command);
        if(command.name === convertUnitsCommand.name)
            convertedValue = convertedValue + ' lbs';
        else
            convertedValue = '€' + convertedValue;
        return convertedValue;
    }
    function getActiveCellNumericValue(spreadsheet) {
        return spreadsheet.GetActiveCellValue().replace(/\$|(?:\skg)/g, '');
    }
    function convertNumericValue(value, conversionCommand) {
        return Math.round(value * conversionCommand.conversionRate * 100) / 100;
    }

    window.SpreadsheetPopupMenuShowing = SpreadsheetPopupMenuShowing;
    window.SpreadsheetCustomCommandExecuted = SpreadsheetCustomCommandExecuted;
})();
