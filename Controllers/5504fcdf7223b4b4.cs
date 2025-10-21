using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        // GET: api/<SampleController>
        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { message = "Hello from Sample Controller", timestamp = DateTime.UtcNow });
        }

        // GET api/<SampleController>/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            return Ok(new { id = id, name = $"Item {id}", description = "Sample item description" });
        }

        // POST api/<SampleController>
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            // In a real application, you would have a proper model instead of dynamic
            return Ok(new { message = "Item created successfully", data = value });
        }

        // PUT api/<SampleController>/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            return Ok(new { message = $"Item {id} updated successfully", data = value });
        }

        // DELETE api/<SampleController>/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }
            
            return Ok(new { message = $"Item {id} deleted successfully" });
        }
    }
}