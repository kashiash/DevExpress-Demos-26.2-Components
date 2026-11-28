using Microsoft.AspNetCore.Antiforgery;
using Microsoft.AspNetCore.Mvc;

namespace DevExtreme.NETCore.Demos.Controllers.ApiControllers {
    [Route("api/[controller]/[action]")]
    public class CommonController : Controller {
        [HttpGet]
        public IActionResult GetAntiForgeryToken([FromServices] IAntiforgery xsrf) {
            var tokenSet = xsrf.GetAndStoreTokens(HttpContext);
            return Ok(new {
                token = tokenSet.RequestToken,
                headerName = tokenSet.HeaderName,
            });
        }
    }
}
