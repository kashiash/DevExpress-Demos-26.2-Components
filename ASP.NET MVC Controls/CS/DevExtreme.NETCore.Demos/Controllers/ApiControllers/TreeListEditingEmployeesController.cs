using DevExtreme.AspNet.Data;
using DevExtreme.AspNet.Mvc;
using DevExpress.Utils.Serializing.Helpers;
using DevExtreme.NETCore.Demos.Models.TreeList;
using Microsoft.AspNetCore.Mvc;
using System.Linq;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Caching.Memory;

namespace DevExtreme.NETCore.Demos.Controllers.ApiControllers {

    [Route("api/[controller]")]
    public class TreeListEditingEmployeesController : Controller {
        InMemoryEmployeesDataContext db;

        public TreeListEditingEmployeesController(IHttpContextAccessor httpContextAccessor, IMemoryCache memoryCache) {
            db = new InMemoryEmployeesDataContext(httpContextAccessor, memoryCache);
        }

        [HttpGet]
        public object Get(DataSourceLoadOptions loadOptions) {
            return DataSourceLoader.Load(db.Employees, loadOptions);
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public IActionResult Post(string values) {
            var newEmployee = new Employee();
            JsonPopulateObjectExtensions.PopulateObject(values, newEmployee);

            db.Employees.Add(newEmployee);
            db.SaveChanges();

            return Ok();
        }

        [HttpPut]
        public IActionResult Put(int key, string values) {
            var employee = db.Employees.First(e => e.ID == key);

            JsonPopulateObjectExtensions.PopulateObject(values, employee);
            db.SaveChanges();

            return Ok();
        }

        [HttpDelete]
        public void Delete(int key) {
            var employee = db.Employees.First(e => e.ID == key);
            db.Employees.Remove(employee);
            db.SaveChanges();
        }
    }
}
