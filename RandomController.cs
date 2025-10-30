using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomValues = new[]
            {
                new { Id = 1, Name = "Random Item 1", Value = new Random().Next(1, 100) },
                new { Id = 2, Name = "Random Item 2", Value = new Random().Next(1, 100) },
                new { Id = 3, Name = "Random Item 3", Value = new Random().Next(1, 100) }
            };

            return Ok(randomValues);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomValue = new { Id = id, Name = $"Random Item {id}", Value = new Random().Next(1, 100) };
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var result = new { Success = true, Message = "Data received successfully", ReceivedAt = DateTime.UtcNow };
            return Ok(result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            var result = new { Success = true, Message = $"Item {id} updated successfully", UpdatedAt = DateTime.UtcNow };
            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var result = new { Success = true, Message = $"Item {id} deleted successfully", DeletedAt = DateTime.UtcNow };
            return Ok(result);
        }
    }
}