using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController : ControllerBase
    {
        private readonly ILogger<SampleController> _logger;

        public SampleController(ILogger<SampleController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from Sample API Controller",
                Timestamp = DateTime.UtcNow,
                Status = "Success"
            };
            
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleData = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Description = "This is a sample item retrieved by ID"
            };

            return Ok(sampleData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            if (requestData == null)
            {
                return BadRequest("Request data cannot be null");
            }

            var response = new
            {
                Message = "Data received successfully",
                ReceivedData = requestData,
                Status = "Created"
            };

            return CreatedAtAction(nameof(GetById), new { id = 1 }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            if (id <= 0 || requestData == null)
            {
                return BadRequest("Invalid ID or request data");
            }

            var response = new
            {
                Message = $"Item {id} updated successfully",
                UpdatedData = requestData,
                Status = "Updated"
            };

            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var response = new
            {
                Message = $"Item {id} deleted successfully",
                Status = "Deleted"
            };

            return Ok(response);
        }
    }
}