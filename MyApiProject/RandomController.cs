using Microsoft.AspNetCore.Mvc;

namespace MyApiProject.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { Message = "Hello from the Random Controller!" });
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            return Ok(new { Id = id, Name = $"Item {id}" });
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            // Logic to create a new item
            return CreatedAtAction(nameof(Get), new { id = 1 }, new { Id = 1, Value = value });
        }

        // PUT: api/Random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            // Logic to update item with id
            return NoContent();
        }

        // DELETE: api/Random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Logic to delete item with id
            return NoContent();
        }
    }
}