import { corsHeaders } from "../_shared/cors.ts";
import { jsonResponse } from "../_shared/response.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  return jsonResponse(
    {
      error:
        "submit-answer is scaffolded but not wired yet. The app still uses the existing frontend adaptive flow by default.",
    },
    501
  );
});
