Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543718;
	b=ny9BK7niV8/1pcFCQXA1ILPCmovb/f3welhNgH8v4Vk4Ihb4tDnxT7Hlz6w9/Vel7vVj
	 Nn4MvFcQIAfzscOdvHHp/QUz/H6h3NCC5BUi4Yi/tqyUFi+BdM3ROtU8HtM6EHIETslTE
	 IPvqwh9o1K/Bj7/TFHIvH85k3UKABuuh3HL2K558pMwsvCUjyYeXjjZzFGpopT1P/Resr
	 nuO10M7tcEHeF3I3py5XJ5BLZnGOPZv2TnwjuqHud2lu4WdJZPxez6/2UkhVZdrlffLZr
	 Vda+MxIhj4YJZrmpD6jVfsdFGh09Ifg2rMkKnMV4F1IfAYVPB8y2a82uJ+Zw1YHkIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543718;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yEpHSr8Q7nGxvAEps0rdWkEu+y0AIx6AfGFFgj4acKI=;
	b=2RBDjgCt5MaEKeFhssl9P9owj14bmEUo3SSo7nx+jzE6IURUBOy74tHgWDXBrevg/Njj
	 WSYPGLB5KHSTomj/teT85dcgLWGeEwPb5y/x6tQy/LE0JZ6zkEpCT1kEBQAr1RCP7GTNA
	 qz8m433oNVnuPAoVcuWsykYKNuqnbCrto/1aQO3hdN2qWSQSqO/t4n7F3DHPuIeZ6GJpo
	 SMj5o6jJI6Fhi/4j90f2m0bp1+oih4rm1lw2YfRJtB30XEwwy/TqqhVCNCXV6sA8sW+ke
	 Ijdty6EQ0MHODEkpIu9y/YZSsviAkFzhFjBuz/MQ7kEOGtNDnLxykNKmgdSI/oL+Tag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qn+yB5UI;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8E5606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B8E5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=qn+yB5UI
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 010C12813;
	Thu, 17 Dec 2026 22:38:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543538;
	bh=XojUXG/VYbqtlU7fx21CXSiLnu6ScIq1xcOVmw6nl60=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=qn+yB5UIqQbXW/wAUELuaY6bREACQZhBDXhwbztWtp6KTbcTngW4bGqorvpFI8cBF
	 K0s6lav3ctXCg/y830UCsO/LXzz3yzPwgzwLKrYZNUtgZIqZhulB43Hzccsz6kBza0
	 pJmH2f7GMEWWm3m5pwTHI+sgKj6yQ1RoVwt8Azek=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:39 +0000
Subject: [PATCH v2 15/16] media: rkisp1: Expose startup and shutdown
 functions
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-15-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6563;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=XojUXG/VYbqtlU7fx21CXSiLnu6ScIq1xcOVmw6nl60=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcTtgI9maC3DT0mozi1IipTmPE3WLccxEqgf
 XeslTjwp8KJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEwAKCRDISVd6bEV1
 MtaEEACDkQVWDvrplZn3X7bghj6DiX6ENRuP31DMgZhpBLmvaxmsyNBjeZ9bWyBk07sJw2tqRlO
 aF9dsPTabJYyvcNuicssOr/cgNusCnvW4S0Q1ZP7YcSiWa8Pu1WRFnYDxgKdPlUV1DT3LBf6CAj
 5KH1eyw6nqj/uiaJLFMD129/t7gCuwsB6C+BRCxWchEd+VHHTfBURwvLy/OrxMOl9zFX5X0UJXo
 HgEOmRpAaNidGpmwBNnDrMyR0o6UyIYkUU4DsJBuclQ++z9zVE8gUyxaW+G4t88GS2C/pW8KvWs
 zclvs5CDQdOoZVEbu/zWRngM/XiGd0PyXVebiYTCYLLwLPFCk0S/UcGBTuAbgQOaiYwiaS/oux7
 amk+DpPjA633eb/TFTHvwNAi0NRJAQIeEalXRdKcdJ0DoM9+cV7PnVOfxpX2K/qr0kK0ljd+QKD
 +vQwTi8B7zqO0Ko5hLSG85HdBKVasJsGJUNGBWZFwAS8yTnVNRiGSVkE9StT67yNWN+J2YpelgJ
 O2AC7idD3JvuTE2Dzf4sugK5h/P30c+1gY368Mz2kfYtV9wmB+U8sIbxAUnkoJZ1SC+aC766ZEz
 M/3GaGLCrRusCfrg27iv9S9oj+4aZVTnpauhHR5KsFvSIi2YTz89QreOxsyq1lWL1BCVaDvBs6h
 Dh4YPmci1ho3qWg==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Expose the startup and shutdown functions throughout the module so
that they can be called from different source files to the one that
they are defined in - this is in preparation for the runtime resume
and suspend operations being updated to accommodate hibernation and
suspension with an active stream.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-capture.c  | 14 ++++++++++----
 .../media/platform/rockchip/rkisp1/rkisp1-common.h   |  9 +++++++++
 .../media/platform/rockchip/rkisp1/rkisp1-params.c   |  9 +++++++--
 .../media/platform/rockchip/rkisp1/rkisp1-stats.c    | 20 +++++++++++---------
 4 files changed, 37 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 3204f5afe3bbf1a5de88d57b50a120e716b1345b..3e199814a50f4042624393ee28bbf3b6485e5844 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -953,8 +953,8 @@ static int rkisp1_vb2_buf_prepare(struct vb2_buffer *vb)
 	return 0;
 }
 
-static void rkisp1_return_all_buffers(struct rkisp1_capture *cap,
-				      enum vb2_buffer_state state)
+void rkisp1_return_all_buffers(struct rkisp1_capture *cap,
+			       enum vb2_buffer_state state)
 {
 	struct rkisp1_buffer *buf;
 
@@ -1061,7 +1061,7 @@ static void rkisp1_cap_stream_disable(struct rkisp1_capture *cap)
  * rkisp1_pipeline_stream_enable() and disable the DMA engine.
  * Should be called before video_device_pipeline_stop()
  */
-static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
+void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
 	__must_hold(&cap->rkisp1->stream_lock)
 {
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
@@ -1077,7 +1077,7 @@ static void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap)
  * Enable the DMA Engine and call s_stream(true) through the pipeline.
  * Should be called after video_device_pipeline_start()
  */
-static int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
+int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap)
 	__must_hold(&cap->rkisp1->stream_lock)
 {
 	struct rkisp1_device *rkisp1 = cap->rkisp1;
@@ -1173,6 +1173,12 @@ rkisp1_vb2_start_streaming(struct vb2_queue *queue, unsigned int count)
 	return ret;
 }
 
+bool rkisp1_vb2_is_streaming(struct rkisp1_capture *cap)
+{
+	return vb2_is_streaming(&cap->vnode.buf_queue) &&
+	       vb2_start_streaming_called(&cap->vnode.buf_queue);
+}
+
 static const struct vb2_ops rkisp1_vb2_ops = {
 	.queue_setup = rkisp1_vb2_queue_setup,
 	.buf_init = rkisp1_vb2_buf_init,
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
index 90942b22df313d83d9722cc550f01758cda9fa27..8f379a783da1fa97a330a7ec547354eb936cfadd 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
@@ -691,6 +691,15 @@ void rkisp1_stats_unregister(struct rkisp1_device *rkisp1);
 int rkisp1_params_register(struct rkisp1_device *rkisp1);
 void rkisp1_params_unregister(struct rkisp1_device *rkisp1);
 
+/* suspend / resume handling helpers */
+bool rkisp1_vb2_is_streaming(struct rkisp1_capture *cap);
+void rkisp1_stats_vb2_return_all_buffers(struct rkisp1_stats *stats);
+void rkisp1_params_vb2_return_buffers(struct rkisp1_params *params);
+void rkisp1_return_all_buffers(struct rkisp1_capture *cap,
+			       enum vb2_buffer_state state);
+int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap);
+void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap);
+
 #if IS_ENABLED(CONFIG_DEBUG_FS)
 void rkisp1_debug_init(struct rkisp1_device *rkisp1);
 void rkisp1_debug_cleanup(struct rkisp1_device *rkisp1);
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index cc42b5afbf65a9a992323c40cff1a6fe2d8b61e4..1f08b57e616159a389411e13f9217c4f4fcddd57 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2761,9 +2761,8 @@ static int rkisp1_params_vb2_buf_prepare(struct vb2_buffer *vb)
 	return 0;
 }
 
-static void rkisp1_params_vb2_stop_streaming(struct vb2_queue *vq)
+void rkisp1_params_vb2_return_buffers(struct rkisp1_params *params)
 {
-	struct rkisp1_params *params = vq->drv_priv;
 	struct rkisp1_params_buffer *buf;
 	LIST_HEAD(tmp_list);
 
@@ -2778,7 +2777,13 @@ static void rkisp1_params_vb2_stop_streaming(struct vb2_queue *vq)
 
 	list_for_each_entry(buf, &tmp_list, queue)
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
+}
+
+static void rkisp1_params_vb2_stop_streaming(struct vb2_queue *vq)
+{
+	struct rkisp1_params *params = vq->drv_priv;
 
+	rkisp1_params_vb2_return_buffers(params);
 	params->enabled_blocks = 0;
 }
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
index fba95a1786be0d6782829a5604d41893dda8e826..c476310b401b39c3bf1784fcc6b521421192877f 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
@@ -128,23 +128,25 @@ static int rkisp1_stats_vb2_buf_prepare(struct vb2_buffer *vb)
 	return 0;
 }
 
-static void rkisp1_stats_vb2_stop_streaming(struct vb2_queue *vq)
+void rkisp1_stats_vb2_return_all_buffers(struct rkisp1_stats *stats)
 {
-	struct rkisp1_stats *stats = vq->drv_priv;
-	struct rkisp1_buffer *buf;
-	unsigned int i;
+	struct rkisp1_buffer *buf, *tmp;
 
 	guard(spinlock_irq)(&stats->lock);
-	for (i = 0; i < RKISP1_ISP_STATS_REQ_BUFS_MAX; i++) {
-		if (list_empty(&stats->stat))
-			break;
-		buf = list_first_entry(&stats->stat,
-				       struct rkisp1_buffer, queue);
+
+	list_for_each_entry_safe(buf, tmp, &stats->stat, queue) {
 		list_del(&buf->queue);
 		vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_ERROR);
 	}
 }
 
+static void rkisp1_stats_vb2_stop_streaming(struct vb2_queue *vq)
+{
+	struct rkisp1_stats *stats = vq->drv_priv;
+
+	rkisp1_stats_vb2_return_all_buffers(stats);
+}
+
 static const struct vb2_ops rkisp1_stats_vb2_ops = {
 	.queue_setup = rkisp1_stats_vb2_queue_setup,
 	.buf_queue = rkisp1_stats_vb2_buf_queue,

-- 
2.43.0

