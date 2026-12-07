# Capability discovery, spend control and failure handling

## What the upstream project documents

Read from the public `elwinhe/forgegui-plugins` repository at commit `292748bca127fecc6740efe13ac18827fa972a07` on 2026-12-07, plugin version 1.9.7. This is source reading only. No ForgeGUI call was made, no key was used and no hook or script from it was run. The repository carries no license file, so this library links to it and describes its public behavior in original words, and copies none of its text, code or scripts.

- It is a Claude Code marketplace plugin whose MCP server is a remote HTTP endpoint that takes a bearer API key from sensitive user configuration. A separate Codex package reads the key from an environment variable.
- Its documented key scopes are `library:read` for free discovery, `generation:read` for inspecting jobs and `generation:write` for paid generation and for style and upload writes. A key is separate from any Claude or Roblox credential.
- Generation spends credits on the user's ForgeGUI account. Studio is a separate connection that the plugin does not configure.
- The upstream README suggests an uncapped, "as long as needed" generation prompt. This library does not follow that default. It requires an approved plan and ceiling.

## Tool families named upstream

Treat these as hints for what to look for. Names and schemas change, so only a live schema counts.

| Family | Names seen upstream | Cost class |
| --- | --- | --- |
| Discovery and reuse | `library_search`, `generation_list`, `generation_status`, `asset_capabilities`, `generations_by_style` | Free read |
| Generation | `generation_image`, `generation_gui`, `generation_model_3d`, `generation_retry` | Paid write |
| Style identity | `style_list`, `style_get`, `style_create`, `style_revise` | Free but needs write scope |
| Upload and publish | `image_upload_authorize`, `image_upload_register`, `asset_prepare`, `artifact_publish` | Account-bound, permanent effects |

A tool that is absent is not an error. Say nothing about it unless it blocks the request, and use the fallback.

## Discovery checklist

1. List the callable tools. Look for a server whose tools match the families above.
2. Read each schema you intend to call: required fields, enumerations, reference limits and any request ID field.
3. Make one free call, such as a library search, and confirm it returns data. A server that loads has not proven the key works.
4. Record in `CAPABILITIES.md`: tool, version if shown, free or paid, scopes if known, date and session.
5. Confirm Studio import separately. A generated artifact is not an imported asset.

## Spend rules

- Ask once with a concrete plan: counts, asset types, quality tier, credit ceiling and what leaves the machine (prompts, reference images).
- Approval covers that plan only. A larger set, a retry of a different kind or a change of tier needs a new approval.
- Reuse before generating. Search the project's own registry, then the service's free library and prior jobs.
- Stop and report on any out-of-credits signal. Do not loop on it.
- Never put a key in a prompt, a command argument, a file or the registry.

## Job lifecycle

| Step | Rule |
| --- | --- |
| Request | Send a stable request ID. The same ID on a retry lets the service return the same job instead of charging twice |
| Track | Store the job ID in the registry as soon as it is returned |
| Poll | Check status until a terminal result. Do not generate the next dependent asset first |
| Unknown outcome | Do not retry automatically. Look the job up by request ID, then ask the user if it stays unknown |
| Failure | Read the error code. Fix the cause (schema, reference limit, unsupported mode) before any new paid call |
| Success | Inspect the artifact itself. Then import and record |

## Failure handling

| Signal | Action |
| --- | --- |
| Insufficient credits or an upgrade link | Stop paid calls, report the shortfall and offer the free fallback |
| Schema or enumeration mismatch | Rediscover the tools. Do not guess parameters |
| Unsupported style or reference combination | Resolve it before spending. Do not drop references silently |
| Authentication failure | Tell the user to check the key in the tool's own settings. Do not request the key |
| Import unavailable in the connected Studio | Keep the artifact on disk, record it as not imported and hand off the manual steps |

## Safety and privacy

- The upstream plugin ships an automatic Stop hook that runs a shell script. This library does not install, review or enable it. Do not enable a third-party hook without reading it and getting the user's approval.
- Do not run a third-party installer, marketplace command or download without explicit approval and a stated source.
- Do not publish assets on the user's behalf. Publishing creates permanent, moderated assets and needs explicit approval.
- Prompts, game descriptions and reference images go to a third party. Get consent first and avoid private or unrelated material.

## Fallback ladder

Existing owned assets, then Studio MCP generation tools, then Blender or procedural scripts, then user-supplied files, then a written asset brief with prompts, sizes and acceptance checks. Each step is a valid delivery when the better one is not available. [Capability matrix](../../../../integrations/capability-matrix.md)
