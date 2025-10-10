using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController_12345 : ControllerBase
    {
        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { Message = "This is a randomly named controller." });
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            return Ok(new { Id = id, Message = "Item retrieved successfully." });
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            return Ok(new { Message = "Item created successfully.", Data = value });
        }

        // PUT: api/Random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            return Ok(new { Id = id, Message = "Item updated successfully.", Data = value });
        }

        // DELETE: api/Random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return Ok(new { Id = id, Message = "Item deleted successfully." });
        }
    }
}