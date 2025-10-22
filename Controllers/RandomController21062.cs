using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController21062 : ControllerBase
    {
        // GET: api/RandomController21062
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return new string[] { "value1", "value2" };
        }

        // GET: api/RandomController21062/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            return "value";
        }

        // POST: api/RandomController21062
        [HttpPost]
        public void Post([FromBody] string value)
        {
            // Implementation for creating a new item
        }

        // PUT: api/RandomController21062/5
        [HttpPut("{id}")]
        public void Put(int id, [FromBody] string value)
        {
            // Implementation for updating an existing item
        }

        // DELETE: api/RandomController21062/5
        [HttpDelete("{id}")]
        public void Delete(int id)
        {
            // Implementation for deleting an item
        }
    }
}