using DevExtreme.NETCore.Demos.DataProviders;
using DevExtreme.NETCore.Demos.Models.DataGrid;
using DevExtreme.NETCore.Demos.Models.SampleData;
using Microsoft.Extensions.Hosting;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace DevExtreme.NETCore.Demos.Services {
    public class EmbeddingsInitializerService : IHostedService {
        readonly SmartFilterProvider smartFilter;

        public EmbeddingsInitializerService(SmartFilterProvider smartFilterProvider) {
            smartFilter = smartFilterProvider;
        }

        public Task StartAsync(CancellationToken cancellationToken) {
            return smartFilter.FillCacheAsync(SampleData.DictionaryItems.Select(DictionaryItem.GetItemDescription));
        }

        public Task StopAsync(CancellationToken cancellationToken) => Task.CompletedTask;
    }
}
