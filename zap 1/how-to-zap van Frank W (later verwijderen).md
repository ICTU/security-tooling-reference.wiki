# ZAP Scanner

## Overview

The OWASP Zed Attack Proxy (ZAP) is an open-source web application security scanner. It is intended to be used by both those new to application security as well as professional penetration testers. In this project, ZAP is used to automatically find security vulnerabilities in the BVD application during development and testing.

The ZAP scanner in this project is configured to run an automation plan from the ci/cd pipeline, it runs the following:
- Execute predefined sequences of actions using a Zest script.
- Scan the application's API using the OpenAPI specifications.
- Perform a spider scans to discover all the exposed resources.
- Run active and passive security scans across the api and the discovered resources from the spider scan.
- Generate reports in both machine-readable (XML) and human-readable (HTML) formats so it is accessible in the ICTU Qualitytime tool.

### Known limitations

**Important: PATCH HTTP method is not supported in ZAP sequences (bvd-happy-flow.zst).**

When attempting to use PATCH in a sequence, the sequence will stop at the overview. If you try to implement PATCH via another route, you will encounter the following error:

```
java.lang.IllegalArgumentException: Method not supported: PATCH
```


## ZAP Scan in GitLab CI/CD

The ZAP scan is integrated into the GitLab CI/CD pipeline as a job in the `.gitlab-ci.yml` file. And does the following:

1. Runs in the "zap" stage of the pipeline.
2. Uses the zaproxy/zaproxy:stable Docker image.
3. Executes for both merge requests and the main branch.
4. Sets environment variables based on the context (merge request or main branch)
5. Performs variable replacements in the configuration files.
6. Runs the ZAP scan using the zap.sh command with the bvd-zap-scan.yaml automation plan.
7. Stores the reports as artifacts, which can be accessed from the GitLab UI.

### The automation plan

The ZAP scan is configured using the `bvd-zap-scan.yaml` file, which defines:
- The application context (URLs, authentication, session management)
- Various scan jobs (passive scan, script execution, OpenAPI scanning, spider scanning, etc.)
- Report generation settings

## Additional Notes

- **Environment Variables**: The ZAP Automation Framework does not automatically interpolate environment variables inside YAML fields like urls or includePaths. Unlike some systems (e.g., shell or Docker Compose), ZAP treats ${RELEASE_NAME} as a literal string unless you're using it within a Zest script or in explicitly handled places like env.parameters.

- **Logging in Zest Scripts**: Logging doesn't work directly in Zest scripts. For Zest, you can:
  - Use ZestActionPrint to a variable
  - Then log that variable via a secondary mechanism (e.g., scan rule or script output)
  - Zest itself doesn't push logs to stdout in headless mode

- **Zest Scripting**: For more information on Zest scripting, refer to the [Zest GitHub repository](https://github.com/zaproxy/zest).

## Running the zap scan locally with the run-zap-scan.sh

The `run-zap-scan.sh` script is used to run ZAP scans locally.

```bash
  ./run-zap-scan.sh -r mr155
```

The following actions are executed
1. Creates a temporary directory structure for ZAP scan outputs
2. Sets environment variables (RELEASE_NAME, ZEST_SCRIPT, ENCODING_SCRIPT)
3. Substitutes environment variables in configuration files
4. Runs the ZAP scan using Docker with the zaproxy/zap-stable image
5. Outputs the scan results to the temporary directory


### Usage
To run a ZAP scan locally:

```bash
  ./run-zap-scan.sh -r mr155
```
After running the script, the scan reports can be found in the `./zap-temp/reports` directory.

### Debugging

The script includes commented-out code for debugging purposes. To enter the ZAP container for debugging:

1. Uncomment the debugging section in the script
2. Run the script
3. You will be placed in a shell inside the ZAP container


## How to get started with ZAP scanner and editing files. 

This is a brief summary of how to use the ZAP scanner.
Every time we make an adjustment to the ZAP scanner or its configuration, we include it in this guide.


#### Where do I get the Zap scanner editor?

Go to https://www.zaproxy.org/download/ and find the right distribution for your OS.
Note: You need JRE version 11 or higher.

#### Where can I find more information, what's useful to look at?

On the ZAP proxy site, you can find a lot of information, although it's sometimes a bit hidden.
Information about what you can use with the automation framework can be found here, for example: https://www.zaproxy.org/docs/desktop/addons/automation-framework/

ZAP proxy is quite complex when you start from scratch, so it's helpful to watch the YouTube videos: https://www.zaproxy.org/videos/
It will help avoid mistakes.
ZAP also has a Google Group with helpful information, searching the group will usually find enough leads to continue.
The groups can be found here: https://groups.google.com/g/zaproxy-users

#### What do we do at BVD?

At BVD, we use the automation framework which does the following:

1. openapi scanning
   In this step, the API is read, and the endpoints are scanned.
2. spider scan
   In this step, all links and routes are traversed and subsequently scanned.
3. spiderAjax scan
   In this step, all async steps are scanned.
4. Sequence-activeScan
   In this step, a previously recorded sequence is followed and all pages are scanned and tested.
5. Reporting
   We output both HTML and XML. The XML is specifically for QualityTime.

![zap-scanner-editor](images/zap-scanner-editor.png)


#### How do I create an automation plan?

**ATTENTION:**

**Do not start a plan without exit criteria; always include a max duration. If you don't do this, your plan will run forever, the ZAP scanner will freeze, and you will lose everything.**

An automation plan is a YAML file, as you may have already seen, in which the components of the plan are described.
When you create a new plan, there are several options to choose from. There are many, and the basics are explained in the first YouTube video about the automation plan.
Below you can see the BVD plan, which is easy to expand using the bar with the plus and minus signs.

A plan is minimally based on a context, which must always contain the base URL.
In a context, you could also define things like authentication.

![automation-plan-overview](images/automation-plan-overview.png)

#### How do I record a sequence?

Go to the script tab and add an existing script or create a new one. Otherwise, Click on the recorder icon in the toolbar to create a new sequence. It might take some searching, but the menu is definitely there.

![recorder-icoon](images/recorder-icoon.png)

Fill in the form below and wait for Firefox to start, then click through the application and stop the recording.

![record-sequence](images/record-sequence.png)

You will now see the new sequence under the menu scripts -> Sequence.
Save the sequence somewhere (git dir) and include it in the automation script with the sequence-activeScan step.
Make sure the script tab is set correctly so that the zest script is loaded.

Extra.

* If the browser doesn't start, open Firefox separately. ZAP works with a proxy and records the URLs that way.
* Chromium doesn't work on Mac.


#### What should I pay attention to when delivering a plan?
Make sure all URLs are correct and that the fragments that are variable, such as the MR in the pipeline, are replaced.
The ZAP image has few tools build in so we need to use `sed` for example in the ci/cd pipeline.