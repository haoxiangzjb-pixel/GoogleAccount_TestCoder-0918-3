using Microsoft.AspNetCore.Mvc;

namespace MyWebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController98765 : ControllerBase
    {
        // GET: api/RandomController98765
        [HttpGet]
        public IActionResult Get()
        {
            return Ok("This is the randomly named controller.");
        }

        // GET: api/RandomController98765/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            return Ok($"This is the randomly named controller with id: {id}.");
        }

        // POST: api/RandomController98765
        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            return Ok($"Successfully posted value: {value}");
        }

        // PUT: api/RandomController98765/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            return Ok($"Successfully updated id {id} with value: {value}");
        }

        // DELETE: api/RandomController98765/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return Ok($"Successfully deleted item with id: {id}");
        }
    }
}