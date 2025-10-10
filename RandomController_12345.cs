using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        // GET: api/Random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { Id = 42, Name = "Random Item", Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        // GET: api/Random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Item {id}", Value = new Random().Next(1, 100) };
            return Ok(item);
        }

        // POST: api/Random
        [HttpPost]
        public IActionResult Post([FromBody] dynamic value)
        {
            // In a real application, you would process the input and create a new resource.
            // Here we just return a success message.
            var response = new { Success = true, Message = "Item created successfully", ReceivedData = value };
            return Ok(response);
        }

        // PUT: api/Random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic value)
        {
            // In a real application, you would update the resource with the given id.
            // Here we just return a success message.
            var response = new { Success = true, Message = $"Item {id} updated successfully", Id = id, ReceivedData = value };
            return Ok(response);
        }

        // DELETE: api/Random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // In a real application, you would delete the resource with the given id.
            // Here we just return a success message.
            var response = new { Success = true, Message = $"Item {id} deleted successfully", Id = id };
            return Ok(response);
        }
    }
}