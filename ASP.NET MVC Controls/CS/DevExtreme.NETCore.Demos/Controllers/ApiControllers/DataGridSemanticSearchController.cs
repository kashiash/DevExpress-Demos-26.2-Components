using DevExtreme.AspNet.Data;
using DevExtreme.AspNet.Mvc;
using DevExtreme.NETCore.Demos.DataProviders;
using DevExtreme.NETCore.Demos.Models.DataGrid;
using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace DevExtreme.NETCore.Demos.Controllers.ApiControllers {

    [Route("api/[controller]/[action]")]
    public class DataGridSemanticSearchController : Controller {
        SmartFilterProvider smartFilter;

        public DataGridSemanticSearchController(SmartFilterProvider smartFilterProvider) {
            smartFilter = smartFilterProvider;
        }

        [HttpGet]
        public async Task<object> Get(string searchValue, float similarityFactor, DataSourceLoadOptions loadOptions) {
            if (string.IsNullOrEmpty(searchValue)) {
                return DataSourceLoader.Load(SampleData.DictionaryItems, loadOptions);
            }

            await smartFilter.FillCacheAsync(new[] { searchValue });

            var result = Search(searchValue, similarityFactor);

            return DataSourceLoader.Load(result, loadOptions);
        }

        IEnumerable<DictionaryItem> Search(string searchValue, float similarityFactor = 0.31f) {
            return SampleData.DictionaryItems
                .Select(item => new {
                    Entry = item,
                    Similarity = smartFilter.GetSimilarity(DictionaryItem.GetItemDescription(item), searchValue)
                })
                .OrderByDescending(x => x.Similarity)
                .Where(x => x.Similarity > similarityFactor)
                .Select(x => x.Entry);
        }
    }
}
