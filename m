Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816131;
	b=WxbK47/VSeIbafw7o/h1U47Kui96bS2MRuZyCDyB77HiXahQJXmpGyFttDJlGH7PuVe9
	 S80woqlK0KMvxnWXpYgh8qEQeXttVk07a0FmljsFWXxTJGSDwQOHi0q4U83arqGOy4Vne
	 bNh/tEljUNnnkXgsVvdRnBJFv5Ot3ba7cc0VkqWRq4NaQ22oyrVnE8CBmAC1hgO3UlOHk
	 SPELUKM9kSfYGtTfI+FABaSOEN4BC3mQq85/RqYV0bQCPBOw2s/BJ0g9pB1FrEOPwPo3g
	 vh4D2TrkmWYX6TLPiJDh5vQqJW8JJYoLJ1uuSbFmtMG7jhkq/HY43gAYUwWlky+shLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
	b=gu3A/FHaPnCOq2FKv9gzaO0lF7eAbeQQVLmHNkNOIC3h+tQdjlgd/rd070DVkWVN08HY
	 IqU+kZ28X4cLYiracVDtzWSJF3A75XGXGnq5OTsp6EqNEwM79uawEFfadDU52LNxGQktN
	 zYZaIUi8wMo5mb9TlCBbV3yr2OMlNvcAh3yMkXkKhcuwGPx+AXhtFLzMszaZYnQYkcPAx
	 l8mSQeHs/Drli5T4hRutVkopHQeTnQv7KHnV8Wg4c+U1Ts9G5WRkjpZ9+1j1ddjZW1nd7
	 B0fQHFSOGCbP6asGxIOsIRMSAqhMf9fReBIWwt7niW3BuBaeiERonY6RMPRq1vkutuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqqSMbRJ;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41094606A334
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41094606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqqSMbRJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94caa6bc4d1so533893485a.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816130; x=1798420930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=HqqSMbRJiwCr1ilEpF7GQAm7wTAmbksxGcLM06LhVYqAIM3ALnokX6G5TRykijq6+r
         RG1MaLfuG/Q5ePhU1EC9mdpGrvWUACLRrBygxhYzOEKlP4TXC4cG03vJ2FNAe7Q9cal/
         YmCD7gpIjFj5lkGY9HUvzzUDoJmKeb7ltGLNATzTGAP+xfcG4MsQuFQAROWqiZ8s91e9
         87uyQgKXjZQ3KFD6LoL8qZc7X2Tf8iMlo7M6RzOPHAcO47tebY7rMHGRAaeY/JRwwOyP
         f4sdOZ7q8krOQtx3QzY+axbQmFF7UvXHD5r48IP3n9IdiP0QjecN10SpUSfJdHppWz0b
         sYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816130; x=1798420930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXqY7UQeeJ4LLmcIYq/rTm0AHF+GTuv/TD3USA71Ubw=;
        b=z6uCn6UZp14jkWvTeDRRqUNczTJXVD92k+f+wzSuGtF1mgcICwwI9Sr/S9iaxA8NvS
         J9LUuBH4LTgu5LduR1qLRWxL6+ApXCT4VDOKKfmvINWU0SCMgSeqj+EWaqHelINRWGGK
         W7KpEeeUFXk7NI24jJuZ4Q3A3uds6VXrJQ18lVgyLctm4YVf/uzaMWPpaykpeIfs1t8g
         aemEukjLhxlbbKPLDgyoTCaQQPBzMyUroLInXxLmyk1HMCAOXizewiSRXj5CMzO1Eeio
         GqstNwL10iU8q4Y73JNhRBhTFi3NlpTWiNLTplCGfVrbToL62wjcXBgfUSuuXV+FdCU5
         2dfg==
X-Gm-Message-State: AB4q+uH2MP3vp2G9wZ35BSkBfqAb5gzxaW5VQMCea2gPBeXZvnHLtzYB
	qvrktvaFmKS39QZpN/StsSqYyoJb3N5l4s27aZXSLFaIN37un+mGu7MJ
X-Gm-Gg: AZFdTZeMweF64E3tLhZiFzklhtVCoBLrSohmG4r56v4Ftzn4e3dI4d2yVgmBnWDXovZ
	3MfAPgnyPWn6dSC8Ic2cTrhGU6EpdyJhK5PgNZBJpe3JkrKIYp4CEf+S3+tyV1CTsyhKTFBksd9
	hizxn0A/z+qJhQ2AjKh/6mJuVi9GMHM8ZlXYXrTcX3BUx7fBzK2H4o2bwEmcus3MmGgrCklCO84
	otsiUEs0zZNGWQC/rkhFAAXlexZsGi2xZ3HdiQinxR5JO27TNbwzreL9tr6w0mGnta9vqw9/zsp
	qBFbFHGuRTON1G/JIr0pWbEQ2+A4YCH/7dHDvi1pogOA23JDq7PwRK21SR1ClGW5MKGV/4J03cg
	4d4sKhyAGQwjdB22zTi15rYSmyQAok7u/VK3ddf87ilaLsP7byCetUVXaxTeQ9vqr1oPi5JfqzV
	UOzdXrmY3AP8j2Ni0waY3y0dwH4CqkzucSg71OkLC/2Y0KCP/VuPZ4YpJcn7gPlthQVhaqVC3B0
	nEdDQiaB3T6IxhNQQZVaKEOxLMfb6cfm26sR1jCWCRfTd+xrIdJEQNSSwOtlB/8H3ZKrAJKUVwL
	w/7q5W0ixTjdQO8I9pVfz1IM8i4E3NCfMAtXNZf0vzBueCktyp7VreiEChwSFrOudtiRLAl/I8b
	xIJad69bu4mIWxWMidF79asJea8PbiQ==
X-Received: by 2002:a05:620a:40c6:b0:93f:11ee:ba5f with SMTP id af79cd13be357-9520c326267mr1086407685a.79.1797816130108;
        Sun, 20 Dec 2026 17:22:10 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:09 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: stm32: dcmi: take dcmi->lock in dcmi_graph_notify_complete()
Date: Mon, 21 Dec 2026 01:21:56 +0000
Message-ID: <20261221012201.22580-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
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

The video node is registered in dcmi_probe(), but the source subdev and
the format state are set up later in dcmi_graph_notify_complete()
without dcmi->lock. An open() or ioctl that runs in between can
dereference a NULL dcmi->sd_formats, since dcmi_formats_init() sets
num_of_sd_formats first, and dcmi_set_default_fmt() can overwrite a
format that S_FMT has just applied.

Hold dcmi->lock while the source and format state are set up, and read
dcmi->source in dcmi_open() only after taking the lock.

Found by static analysis.

Fixes: 34f8d704a32a ("media: stm32-dcmi: add media controller support")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/media/platform/st/stm32/stm32-dcmi.c | 33 +++++++++++++-------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmi.c b/drivers/media/platform/st/stm32/stm32-dcmi.c
index 72a9170e9..2c7d30250 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmi.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmi.c
@@ -1527,12 +1527,14 @@ MODULE_DEVICE_TABLE(of, stm32_dcmi_of_match);
 static int dcmi_open(struct file *file)
 {
 	struct stm32_dcmi *dcmi = video_drvdata(file);
-	struct v4l2_subdev *sd = dcmi->source;
+	struct v4l2_subdev *sd;
 	int ret;
 
 	if (mutex_lock_interruptible(&dcmi->lock))
 		return -ERESTARTSYS;
 
+	sd = dcmi->source;
+
 	ret = v4l2_fh_open(file);
 	if (ret < 0)
 		goto unlock;
@@ -1845,6 +1847,7 @@ static int dcmi_framesizes_init(struct stm32_dcmi *dcmi)
 static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 {
 	struct stm32_dcmi *dcmi = notifier_to_dcmi(notifier);
+	struct v4l2_subdev *source;
 	int ret;
 
 	/*
@@ -1852,47 +1855,55 @@ static int dcmi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	 * we search for the source subdevice
 	 * in order to expose it through V4L2 interface
 	 */
-	dcmi->source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
-	if (!dcmi->source) {
+	source = media_entity_to_v4l2_subdev(dcmi_find_source(dcmi));
+	if (!source) {
 		dev_err(dcmi->dev, "Source subdevice not found\n");
 		return -ENODEV;
 	}
 
+	/*
+	 * The video device is already registered, so serialize the format
+	 * setup below against open() and the ioctls.
+	 */
+	mutex_lock(&dcmi->lock);
+
+	dcmi->source = source;
+
 	dcmi->vdev->ctrl_handler = dcmi->source->ctrl_handler;
 
 	ret = dcmi_formats_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "No supported mediabus format found\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_framesizes_init(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not initialize framesizes\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_get_sensor_bounds(dcmi, &dcmi->sd_bounds);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not get sensor bounds\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = dcmi_set_default_fmt(dcmi);
 	if (ret) {
 		dev_err(dcmi->dev, "Could not set default format\n");
-		return ret;
+		goto unlock;
 	}
 
 	ret = devm_request_threaded_irq(dcmi->dev, dcmi->irq, dcmi_irq_callback,
 					dcmi_irq_thread, IRQF_ONESHOT,
 					dev_name(dcmi->dev), dcmi);
-	if (ret) {
+	if (ret)
 		dev_err(dcmi->dev, "Unable to request irq %d\n", dcmi->irq);
-		return ret;
-	}
 
-	return 0;
+unlock:
+	mutex_unlock(&dcmi->lock);
+	return ret;
 }
 
 static void dcmi_graph_notify_unbind(struct v4l2_async_notifier *notifier,
-- 
2.34.1

