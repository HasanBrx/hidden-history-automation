# Hidden History - Cloud Automation V0.1

A free GitHub Actions smoke test. Manually run the workflow to generate two simple spoken videos (Turkish and English), then download the artifact.

## Setup
1. Create a PRIVATE GitHub repository named `hidden-history-automation`.
2. Upload `build.sh`, `README.md` and `.github/workflows/preview.yml`, preserving directories.
3. Go to Actions > Hidden History preview > Run workflow.
4. After the workflow finishes, open the run and download `hidden-history-test-videos` under Artifacts.

## Current scope
- No API keys, no YouTube uploads, no scheduling, no external AI model calls.
- The videos are technical tests with basic synthetic voices and solid backgrounds, not publish-ready content.
- Later steps: source-reviewed scripts, natural voice, visual assets, subtitles, approval workflow, YouTube authorization.
