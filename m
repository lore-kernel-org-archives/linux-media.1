Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543706;
	b=G5zpoLFw4CqW0jr0YelmDsXcghix5SSa96ewAVEq4XInVe9lH4jpkok5zGGvmkEFoZTk
	 oBkovahxa3K0K4rh84IyrDluoCjhDgEdXli8PTypHPMgeS/4Vu6oa5F8uqeBFxPeT9w/d
	 rG3LSXPrzewmYzu7SFUwseS3ceyuaD9042YdLkkDfxWC50rLs/BX1PsshpTrMrKJlZjAS
	 7sXUqaYkwvtHtTwO23yUKcMHaTAQaaHxuT3Un9SHUCaMnGnSmWKRpO+bAul81kpLV3VHT
	 5heKASF88CbG3Oyvjk3GAox2RQjLGSqpwk3YgfoRsEh8wEWybsmRgQnU9Lrtv1wZyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543706;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YhlXAqa7yFJCKdHV+561qRlR1/7sOHLh/k7wtNITU/E=;
	b=1ogBijzGItBy/Ias84hkXaJauhKVN8yxuGBEXPiKUAk7hR5jloc/VTcIHRRBUFvPjKfR
	 nXQllhMwONYiBOQ35G3ikxxfInq2IwoueBPDmmguPcQ6ip0LYt2S+G08PQYDU38KsLY7b
	 Vwa/Rl8Wpsvirdthba8p9j0L9xgZ5ezGqCbjGnsMfwhs5VckwkV48JxyMnLKeGqce8qml
	 hKv5pj9HOt9GvbRAommHChCCTpnsAjqO0yVtwYYV7dPLpQlQyVPTTjm3BeWQ2hYSeyMAW
	 gaihlR0eGLhQjrCkD66eHt4h8FzDlCBP000Qnh6ag8WT4p26ccCrOjdl9nbUdcS6AvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="QOwyp/t2";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D8D606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D8D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=QOwyp/t2
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 59257DAB;
	Thu, 17 Dec 2026 22:38:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543531;
	bh=mDxY09vD8VJqL+2vrocc/h74CbUqv6d2kRTUPEGEyBU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QOwyp/t2X8rnpZfxa+ohOGLaT2VNRL4JJ0+ftaOt26bE81WttuOv/0d7AOfpku2Bo
	 BPG3/PKOmec01lLMPLA7g5nX3sIY+pMansQO1og8fWPgyt85mLweGwFN1gGQ5lSzop
	 PCrVfIwFvJOtmZc8GRhBIdQEKas2hJ9HUWbrjBJg=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:27 +0000
Subject: [PATCH v2 03/16] media: v4l2-async: Add devlinks between notifier
 and async subdevices
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-3-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5371;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=mDxY09vD8VJqL+2vrocc/h74CbUqv6d2kRTUPEGEyBU=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcQxDEu5MsfoU8bVQ3Z6jUl7d2faakDz3xzC
 MYymx3yhjWJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEAAKCRDISVd6bEV1
 Mqi/D/9CN+xvAraBeuEDQ2LUrYe0bdEUS09C+v7DdY4XwFVg4/zKM2rZYJRY24x/Gp1uLoBUfyG
 Of9m9BAKNYFIpLn7ZGYg4dihwEZr0p/TmxxBTlG3UoQO5O4pugzLEVzR/Ok6fxPAhbsODFicyWv
 qnvVRepyW5r4aAiqZNdLaSD5Zdi2PsNvMx6GIwvAHTE6jSNXr4p0J39gW77ZPc4+Gp8N3vEtCVj
 f2B1AL4hXJ1bizLQctRVur9e1zJ8IWDYx8l4MamsHim3BXFDc5jckrylDXa5ObbmO2a04rg9YQv
 DFVxb5DeN0ZVaeS+3ueSHocme9aPn6dksv8jTCBzNgxo8KmzG1NmLoIeX4YAQwJkIg9xydPnj7c
 j6W5d6zry80Ke0dtBqA6y/6+N87XjOGXJFxFCzmtVQrs/gkF7ouAnCtJQK4wjVmT8G14aEnWYNz
 hyufODwaK+ySbcxXirbc6wKcJwaYPdru6OD/2nezAB5W6BoM2IRFBGAIRf3pM+pBveNRFZ1bsVN
 bmpejyq4U1MtepjifT9edO9UqV1tTpsdC85DTIlRDs/QWWg/1HRkv3CRfs/NAGR+zOc5vzVhzVM
 GY3lrOE6h0Cjj8qQWM7OsxODCmNpe8neb1ClZgcYAMvdhOqTdzxNz3J5duOKaifNXutYQIq9Crs
 qP2/NSKviyMvdcw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

When we suspend devices with a live stream running the ordering of
the Power Management .suspend() and .resume() callbacks is important.
We expect that the 'main' driver will stop the stream in its own
.suspend() and restart it in .resume(), which means that it needs to
be first to stop and last to start to ensure that the other devices
in the pipeline are fully available when those callbacks run.

To facilitate this, add device links between the async subdevices and
their associated notifier immediately before calling .complete(). The
new V4L2_DEVICE_FL_IS_CONSUMER flag is checked, and in that case the
consumer and supplier of the device link are reversed.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- Corrected the parameter to the recursive function call in
	  v4l2_async_nf_remove_device_links()
	- Don't try to create links where the supplier and consumer
	  device are the same
	- Added DL_FLAG_STATELESS and DL_FLAG_PM_RUNTIME
---
 drivers/media/v4l2-core/v4l2-async.c | 112 +++++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
index 460bf3dbbb88264fa63e3808d323d26861c873f5..96ff9603b823aa2627a77158f5d503d36b8f9337 100644
--- a/drivers/media/v4l2-core/v4l2-async.c
+++ b/drivers/media/v4l2-core/v4l2-async.c
@@ -273,6 +273,112 @@ v4l2_async_nf_can_complete(struct v4l2_async_notifier *notifier)
 	return true;
 }
 
+static void v4l2_async_nf_remove_device_links(struct v4l2_async_notifier *notifier)
+{
+	struct v4l2_async_connection *asc;
+
+	list_for_each_entry(asc, &notifier->done_list, asc_entry) {
+		struct v4l2_async_notifier *subdev_notifier =
+			v4l2_async_find_subdev_notifier(asc->sd);
+		struct device *consumer, *supplier;
+		struct v4l2_device *v4l2_dev;
+
+		v4l2_dev = v4l2_async_nf_find_v4l2_dev(notifier);
+
+		if (v4l2_dev->flags & V4L2_DEVICE_FL_IS_CONSUMER) {
+			consumer = asc->sd->dev;
+			supplier = notifier_dev(notifier);
+		} else {
+			consumer = notifier_dev(notifier);
+			supplier = asc->sd->dev;
+		}
+
+		device_link_remove(consumer, supplier);
+
+		if (subdev_notifier)
+			v4l2_async_nf_remove_device_links(subdev_notifier);
+	}
+}
+
+static int __v4l2_async_nf_create_device_links(struct v4l2_async_notifier *notifier)
+{
+	struct v4l2_async_connection *asc;
+	struct device_link *link;
+	int ret;
+
+	list_for_each_entry(asc, &notifier->done_list, asc_entry) {
+		struct v4l2_async_notifier *subdev_notifier =
+			v4l2_async_find_subdev_notifier(asc->sd);
+		struct device *consumer, *supplier;
+		struct v4l2_device *v4l2_dev;
+
+		if (asc->match.type != V4L2_ASYNC_MATCH_TYPE_FWNODE)
+			continue;
+
+		/*
+		 * The following two checks shouldn't be possible, but better
+		 * safe than oopsing.
+		 */
+		if (!asc->sd) {
+			dev_err(notifier_dev(notifier),
+				"async connection with null sd\n");
+			return -EINVAL;
+		}
+
+		if (!asc->sd->dev) {
+			dev_err(notifier_dev(notifier),
+				"async connection with null device\n");
+			return -EINVAL;
+		}
+
+		v4l2_dev = v4l2_async_nf_find_v4l2_dev(notifier);
+
+		if (v4l2_dev->flags & V4L2_DEVICE_FL_IS_CONSUMER) {
+			consumer = asc->sd->dev;
+			supplier = notifier_dev(notifier);
+		} else {
+			consumer = notifier_dev(notifier);
+			supplier = asc->sd->dev;
+		}
+
+		/* An odd situation, but one observed in the wild */
+		if (consumer == supplier)
+			continue;
+
+		link = device_link_add(consumer, supplier,
+				       DL_FLAG_STATELESS | DL_FLAG_PM_RUNTIME);
+		if (!link)
+			return -EINVAL;
+
+		if (subdev_notifier) {
+			ret = __v4l2_async_nf_create_device_links(subdev_notifier);
+			if (ret) {
+				device_link_del(link);
+				return ret;
+			}
+		}
+	}
+
+	return 0;
+}
+
+static int v4l2_async_nf_create_device_links(struct v4l2_async_notifier *notifier)
+{
+	int ret;
+
+	if (!notifier->v4l2_dev) {
+		dev_err(notifier_dev(notifier),
+			"v4l2-async: tried to create devlinks for sub-notifier\n");
+		return -EINVAL;
+	}
+
+	ret = __v4l2_async_nf_create_device_links(notifier);
+	if (ret)
+		v4l2_async_nf_remove_device_links(notifier);
+
+	return ret;
+}
+
 /*
  * Complete the master notifier if possible. This is done when all async
  * sub-devices have been bound; v4l2_device is also available then.
@@ -281,6 +387,7 @@ static int
 v4l2_async_nf_try_complete(struct v4l2_async_notifier *notifier)
 {
 	struct v4l2_async_notifier *__notifier = notifier;
+	int ret;
 
 	/* Quick check whether there are still more sub-devices here. */
 	if (!list_empty(&notifier->waiting_list))
@@ -305,6 +412,10 @@ v4l2_async_nf_try_complete(struct v4l2_async_notifier *notifier)
 	if (!v4l2_async_nf_can_complete(notifier))
 		return 0;
 
+	ret = v4l2_async_nf_create_device_links(notifier);
+	if (ret)
+		return ret;
+
 	dev_dbg(notifier_dev(__notifier), "v4l2-async: complete\n");
 
 	return v4l2_async_nf_call_complete(notifier);
@@ -494,6 +605,7 @@ v4l2_async_nf_unbind_all_subdevs(struct v4l2_async_notifier *notifier)
 		if (subdev_notifier)
 			v4l2_async_nf_unbind_all_subdevs(subdev_notifier);
 
+		device_link_remove(notifier_dev(notifier), asc->sd->dev);
 		v4l2_async_unbind_subdev_one(notifier, asc);
 	}
 

-- 
2.43.0

