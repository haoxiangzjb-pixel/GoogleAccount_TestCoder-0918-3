using Microsoft.AspNetCore.Mvc;

namespace Workspace.Api.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController234 : ControllerBase
    {
        // GET: api/RandomController234
        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { Message = "Hello from RandomController234 API!" });
        }

        // GET: api/RandomController234/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            return Ok(new { Id = id, Name = "Sample Item" });
        }

        // POST: api/RandomController234
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            return CreatedAtAction(nameof(Get), new { id = 1 }, value);
        }

        // PUT: api/RandomController234/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            return NoContent();
        }

        // DELETE: api/RandomController234/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return NoContent();
        }
    }
}