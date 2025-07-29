# ZAP Scanner

## Overview



## How to get started with ZAP scanner and editing files. 

This is a brief summary of how to use the ZAP scanner.
Every time we make an adjustment to the ZAP scanner or its configuration, we include it in this guide.



#### What do we do at my project?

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

![](img/zap-scanner-editor.png)

#### How do I create an automation plan?

**ATTENTION:**

**Do not start a plan without exit criteria; always include a max duration. If you don't do this, your plan will run forever, the ZAP scanner will freeze, and you will lose everything.**

An automation plan is a YAML file, as you may have already seen, in which the components of the plan are described.
When you create a new plan, there are several options to choose from. There are many, and the basics are explained in the first YouTube video about the automation plan.
Below you can see the BVD plan, which is easy to expand using the bar with the plus and minus signs.

A plan is minimally based on a context, which must always contain the base URL.
In a context, you could also define things like authentication.


![](img/automation-plan-overview.png)
#### How do I record a sequence?

Go to the script tab and add an existing script or create a new one. Otherwise, Click on the recorder icon in the toolbar to create a new sequence. It might take some searching, but the menu is definitely there.

![](img/recorder-icoon.png)



Fill in the form below and wait for Firefox to start, then click through the application and stop the recording.

![](img/record-sequence.png)

You will now see the new sequence under the menu scripts -> Sequence.
Save the sequence somewhere (git dir) and include it in the automation script with the sequence-activeScan step.
Make sure the script tab is set correctly so that the zest script is loaded.

Extra.

* If the browser doesn't start, open Firefox separately. ZAP works with a proxy and records the URLs that way.
* Chromium doesn't work on Mac.


#### What should I pay attention to when delivering a plan?
Make sure all URLs are correct and that the fragments that are variable, such as the MR in the pipeline, are replaced.
The ZAP image has few tools build in so we need to use `sed` for example in the ci/cd pipeline.
