Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816060;
	b=YDZmEZCC7E10K5nmaLtP6m5H6C37JaQmfJ3zy1Vw8jtBRWe5lCdjOEwoJKJEX92BbkIV
	 ZkAawNoh4Nv5EJR3Vjx5TZTYLuB1d509vtUO4CxX9i9Iv1ofljZuaRYSpBicLCf4Xzb3e
	 hsxD7muUF7E+qhPdOShhUC8OhEcUiVxEh0crREhD8fBCad9rqggL1m6i53Cf6lJiAr0+n
	 +frKrHOdtnnWfE3VBlwwLqfa3PqEqlHjuFw6N2DnDa+zVJWp2bWfjoYVHyk6EtKzeuLlw
	 Itxea3LNNoZbaTiRq3RKWMR5LUhdXDFIdw4hT6N87DqoDKvDvA8WBgPglvV1dnzO8RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
	b=VWZR/cxFJOemgVK5gVvCvxjoX3fVSQ40HkXVwAjH0Z+qURCgSqFWYKP/53/yaOzvJiLX
	 hneed3O+JUthZgsJW2ga3qVgFFOTGn/8w20eu0kUpqnAL6spkvFY61RuWl0bBfZx168at
	 scJbo0VW4+ANUvKslccEqP/WYKuLUnrR10Wjl6EFjSfYXVRsAFsJINMBRu+0vmhLiy6Tk
	 2SzekcczcUtI9FQeaNvAuFmn4kS/SI8xFW/GmGUx7jxQGMCAs0otd/yO+ECEJfpH93pVu
	 ldrVSgJXA8kdJ5/Ep5wbfQ93flkxmI4YXeOej8ZIwiVhu4rju58BLSdR9nMjNJBO1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE1s79ff;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ECA606A33B
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ECA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IE1s79ff
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55ece5e9717so30283631cf.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816059; x=1798420859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=IE1s79ffyK8Oja5z1B3caugwpgWbFZ8/OKj831dh09cfakmWZ/BxoZxaAqDrV2Zl7d
         1qzEiQygV8yaUfy6zGFFYWYN7yFX5P1Jg5KxSF6bdlIxGGBvVH1UE+fBTetiim5vfuIE
         H7rWUwIs+ctvZ02rns/+aBppbXbGCuHMnotvR722Y46UI/pm1na/mG/PKYYm4JSsc8A1
         j8ZNSYCrP4T7ePzkPOLzFzC/BB8S6+ezbBWHFlwrLuKWpoDy02cHKir4jylwWUvzCrYJ
         S1dlHp/24KGGcOoHP5ihf9mAtDb+cjKPIAELLO5BNyq6b4EFKV4bndxjzZdhYsy5++qB
         T2uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816059; x=1798420859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2wItnhYH42VvpundlrN5gZqpqRgqKJYe1L2qXJ3bhM=;
        b=YCaxA4mfDL2cB33OvXc0PhgVEeQbZmMU7eu6lj09u400dyC8NS/kGoKXRp9AhllTbj
         Z/21lsaaKOevC8FI8kzksu7N2c0Na/xahiHEBJEUkzRH0IECLDPn9CJpWErtJKv72I0R
         uzXlTfnvbYIXjHLYOPlQIP7x5OwK1y+xoMyWJkE65/kiH1sa+tyGVzob6BFu0p0ViZcL
         InZPNnlYnjSdSvOx/6dQpq454CKeuhc7epVnvwSqVYKiMjLcpbLgIvxN8pCS1XkMNV1T
         C468Nmzf9zE+tjaLj/yiUFNw2agFuEpYc0fjPPb8OFXsA5SlrL8ydD7j+rxR2rDTAiA0
         AaSw==
X-Gm-Message-State: AB4q+uH9SFnEhFmTNLmnzoyPrtfXDEbL2/uWa9uauNzxcNheVwfD8rbY
	LDEo8r5ovGYAECx/3gNFdA5g9u9ATOXN9Rgj2MmzA337qqvQeoPnizop
X-Gm-Gg: AZFdTZdkxL8F5Z2ET5GxYqjWz2pbrHFJLE4xmRv6OoOLH6VrImLoLqd9S4XlWZEsxf4
	xByPJOf3Fa9FEwT6g7/F2Ax9Qo6PMzK3//IamrPh0/14O0co9CnFUy4vgVcovMJKF+yTsP45YRd
	9hzVnF1c+SmbWPfJ0RcHJJ7k1toSqtyeTpLpOSN4xml52oJkc7SYCsOhw4hB5fi9detfUpunRaq
	EGSxHB0yDPwg4VekZt+ltbrc1td7L27XuUeSJYKoXfb+3UOfM/owgHJjDJt6WZxox/GcGIxMi+B
	NgAfEHBL3SdBmAKsy5OYAdbysiNpukEGavMO678pWs41Q3J4wRAOODngKfQ3vAPVfgDqm3tG56G
	uHI9MkJG5yz4bMOE74DeRPDHWKCBOiVJ6HgzA7OQf3NzVR/3L7nSrm1+WhSkZyG75j5/PhFZ95b
	MriIT6qULsKk+KQk4hL1PuoDu/KhE3imiweq150RG5jyzc3GeIk1TO+rFdTb5AEUJT/pWrvnSKb
	f4Ruytkk4vbv19QdUZVBJe+apgA4Mii7lwfEqZbJkb3lO2UOeFjbg+htNV8QufDulFN0VOL2y5Q
	rGy3Ke8Z/dmBWsYp4wfPpwvBNCebLrtPV8UvC8/kocU8JIso9uqXOhPXtGEu+xLLXqZn/zBEyuE
	TIle44iM3mb3yQQOzqxP5rNlhPbLYOA==
X-Received: by 2002:a05:622a:512:b0:55e:e89:9f32 with SMTP id d75a77b69052e-56066a01896mr109311371cf.37.1797816058801;
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606fb3b58fsm42628741cf.11.2026.12.20.17.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:20:58 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eddie James <eajames@linux.ibm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
Cc: linux-media@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] media: aspeed: Serialize resolution work with the v4l2 paths
Date: Mon, 21 Dec 2026 01:20:51 +0000
Message-ID: <20261221012052.21507-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

aspeed_video_resolution_work() runs mode detection and starts frames
without any lock, racing with open(), S_INPUT, start_streaming() and
buf_queue(). Concurrent detections steal each other's results, and
concurrent frame starts can leak the BCD buffer. If stop_streaming()
runs between the worker's STREAMING test and start_frame, the engine
DMAs into a buffer already returned to vb2.

The worker cannot take video_lock, so add hw_lock nested inside it and
take it around mode detection, frame start and the STREAMING clear.

Found by static analysis.

Fixes: d2b4387f3bdf ("media: platform: Add Aspeed Video Engine driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/aspeed/aspeed-video.c | 27 +++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/aspeed/aspeed-video.c b/drivers/media/platform/aspeed/aspeed-video.c
index 95bb3b75d..32dbee9a0 100644
--- a/drivers/media/platform/aspeed/aspeed-video.c
+++ b/drivers/media/platform/aspeed/aspeed-video.c
@@ -287,6 +287,8 @@ struct aspeed_video_perf {
  *
  * version:		holds the version of aspeed SoC
  * res_work:		holds the delayed_work for res-detection if unlock
+ * hw_lock:		serializes mode detection and frame start between
+ *			res_work and the v4l2/vb2 paths
  * buffers:		holds the list of buffer queued from user
  * flags:		holds the state of video
  * sequence:		holds the last number of frame completed
@@ -323,6 +325,7 @@ struct aspeed_video {
 	struct vb2_queue queue;
 	struct video_device vdev;
 	struct mutex video_lock;	/* v4l2 and videobuf2 lock */
+	struct mutex hw_lock;
 
 	struct regmap *scu;
 	struct regmap *gfx;
@@ -1408,6 +1411,8 @@ static void aspeed_video_init_regs(struct aspeed_video *video)
 
 static void aspeed_video_start(struct aspeed_video *video)
 {
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	aspeed_video_init_regs(video);
@@ -1417,6 +1422,8 @@ static void aspeed_video_start(struct aspeed_video *video)
 
 	/* Set timings since the device is being opened for the first time */
 	aspeed_video_update_timings(video, &video->detected_timings);
+
+	mutex_unlock(&video->hw_lock);
 }
 
 static void aspeed_video_stop(struct aspeed_video *video)
@@ -1546,6 +1553,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 		return -EINVAL;
 	}
 
+	mutex_lock(&video->hw_lock);
+
 	video->input = i;
 
 	if (video->version == 6) {
@@ -1565,6 +1574,8 @@ static int aspeed_video_set_input(struct file *file, void *fh, unsigned int i)
 	if (!video->v4l2_input_status)
 		aspeed_video_update_timings(video, &video->detected_timings);
 
+	mutex_unlock(&video->hw_lock);
+
 	return 0;
 }
 
@@ -1846,6 +1857,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	struct aspeed_video *video = container_of(dwork, struct aspeed_video,
 						  res_work);
 
+	mutex_lock(&video->hw_lock);
+
 	aspeed_video_on(video);
 
 	/* Exit early in case no clients remain */
@@ -1873,6 +1886,8 @@ static void aspeed_video_resolution_work(struct work_struct *work)
 	}
 
 done:
+	mutex_unlock(&video->hw_lock);
+
 	clear_bit(VIDEO_RES_CHANGE, &video->flags);
 	wake_up_interruptible_all(&video->wait);
 }
@@ -1966,9 +1981,10 @@ static int aspeed_video_start_streaming(struct vb2_queue *q,
 	video->perf.duration_max = 0;
 	video->perf.duration_min = 0xffffffff;
 
+	mutex_lock(&video->hw_lock);
 	aspeed_video_update_regs(video);
-
 	rc = aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 	if (rc) {
 		aspeed_video_bufs_done(video, VB2_BUF_STATE_QUEUED);
 		return rc;
@@ -1983,7 +1999,9 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 	int rc;
 	struct aspeed_video *video = vb2_get_drv_priv(q);
 
+	mutex_lock(&video->hw_lock);
 	clear_bit(VIDEO_STREAMING, &video->flags);
+	mutex_unlock(&video->hw_lock);
 
 	rc = wait_event_timeout(video->wait,
 				!test_bit(VIDEO_FRAME_INPRG, &video->flags),
@@ -1995,11 +2013,15 @@ static void aspeed_video_stop_streaming(struct vb2_queue *q)
 		 * Need to force stop any DMA and try and get HW into a good
 		 * state for future calls to start streaming again.
 		 */
+		mutex_lock(&video->hw_lock);
+
 		aspeed_video_reset(video);
 
 		aspeed_video_init_regs(video);
 
 		aspeed_video_get_resolution(video);
+
+		mutex_unlock(&video->hw_lock);
 	}
 
 	aspeed_video_bufs_done(video, VB2_BUF_STATE_ERROR);
@@ -2018,9 +2040,11 @@ static void aspeed_video_buf_queue(struct vb2_buffer *vb)
 	list_add_tail(&avb->link, &video->buffers);
 	spin_unlock_irqrestore(&video->lock, flags);
 
+	mutex_lock(&video->hw_lock);
 	if (test_bit(VIDEO_STREAMING, &video->flags) &&
 	    !test_bit(VIDEO_FRAME_INPRG, &video->flags) && empty)
 		aspeed_video_start_frame(video);
+	mutex_unlock(&video->hw_lock);
 }
 
 static const struct vb2_ops aspeed_video_vb2_ops = {
@@ -2331,6 +2355,7 @@ static int aspeed_video_probe(struct platform_device *pdev)
 	video->dev = &pdev->dev;
 	spin_lock_init(&video->lock);
 	mutex_init(&video->video_lock);
+	mutex_init(&video->hw_lock);
 	init_waitqueue_head(&video->wait);
 	INIT_DELAYED_WORK(&video->res_work, aspeed_video_resolution_work);
 	INIT_LIST_HEAD(&video->buffers);
-- 
2.34.1

