Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413518;
	b=nzgExm/eALCw1dwM93xUPxRiLCgPjwZI30t2QeeljkmTxPBsQYwbDLcUJSo8/6AiPohv
	 9TNO16yoKu6FCbSo4jXiaW/b487Qk1hUe1qfUcAgH6+9pJ0c3Yi6X1i9Vfg0+DbSOIO9I
	 rRmC4EWtjMUuGCUiZHYruoz5bysltGoxZoB1HNT7CjgiWvMyQUvWKZiPIWcce84EsfZ5C
	 FVGcHJuDc1xehuBRu/SsxRn3Udc2Zfu7UdtOudxPBQ5mWt4cl/+Z8QZ/rN++OzlCw1HbY
	 3z5qZBLHF6ZsonblbUBCtP7n25MnhSW0jyCmd7U4Fm3Ho9ck5wJyPkZM7HHFyWJRGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
	b=Imu6SfCsmai2hg9XKetW/tOd94UNkSGzpsBZ+0EpiWQm5CCCcS+/EKaNrkVckpNf7RVK
	 E3QSpj98EEerQVRCdhi/+Q5y0maGk5G2oxWwnd2TEnXOdDbyX1vi892ONmRuwFylO546T
	 LO0JOnDjqWQS0PaFG9aC+Xhahf4wZpHfBRzfbD6IhNesqL+r96s+XduUvgcTu2pFWmMD7
	 cUNw1Z4RgqykR/HF01UI9uDaLTY5e6ROjxpNWSG7Azj8zX682CKIAdLQD8vLR8bn+Wspe
	 168iNf9gAlgXtW8HrejiQ8GthKHF6Rtl/xziFmqODkOoei1svZPYRnLbCvczgSsCw7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nENHZi;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA33606A32D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA33606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9nENHZi
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c567aacc198so56171566b.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413516; x=1798018316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=W9nENHZi2nRizzUCQo470W9/IBnxS+VjspX5DORu1pCBMBE4PMv46b8ZTjSe3UMcX2
         0/UQzPG59GmNN3RR5828nyprrTX+L/5EXcm3DeDXOSRwe2EHHXnJsIid3bfBnbfVA7jN
         jGWZNpe3iSCBDT2yzLUOue9bezZME88aesPGHeJ24h21hp8WPpFywnUEoO3jNicIJj1N
         cgCUgWt10htzsb3jpKfBj4kA1GMKbq2xsFtP0Zyfa6RmIUofWck5Lk5ONAtncXlZRvzR
         59B2zJdilJxQYzeEyBhpE6CkSK7A22YYRfPpXIgzs1IlRSnekhzsNjSH/iIWp4att5Cp
         35vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413516; x=1798018316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcNr3XTcEhRCVgcKp7ICmskC4mQW9/eqfdWzGzvT5B0=;
        b=ZTPDaqs2DRKl8ChSdD3BvC8J7vbkD8nKyNKkY1omqj1gyCf2dunoCa7k/2iU47qAkM
         A+aAd5aq+pko+ySaqeB6Rb5OKcre8gVlagxCnQzSdYWaBbb2UkEQIhQ42dM66mvZiwvg
         fzckvL9bqUuW713L5BhLrcQ8Ylp+Qxq6wbNZVpGy0dwdoiRvDyoEEry5WbM2fYk+gVjo
         zevELikfWcJ6se9eWKHABmgpfgD1wKHMIT5JcfzAGFDthiqM+QzqquqelvybbJol5r14
         75PmI7vvty+ZxYUNiFcqOjeL81tNkyhcCfvWM2fWY46koqJ4PqoBy+C8veETs3abT9NU
         i5TQ==
X-Gm-Message-State: AB4q+uGreLHIjIns8y47JoKquWIeHLqESlbsQUBwOH5IzelCZkM/FtVX
	HJxF014NLYoiWB33ItlR/1ltd/7UIXoGoTAkWmYw4FU1d/f4G/GQsjQj
X-Gm-Gg: AZFdTZf9pJUP5YaDPCIIyV68czmEiL537E54Dbcn3uy7Z4nKt8LnjaaabrZuhTT8aGO
	4wKRjTsbetGOKn4VpWQMrd1DMs+CCGozp+HwPozwelhnfBbo0J8tanUteyXISc0j92CjOVpIfWV
	xlVnoRMY3JSSE520FGJLQmgFLTFTgLsVUB31z6WAArkaloW37we061083YjwGcZBH73mFJn37Zc
	ceBdCU/mzDZa33mzjPAhiNfMQIknloaj/OdKbCOJJUkh/zkiULuSU+ysavcNwBr1e2DWT/aMvK+
	ZeGekUNpNYYDlqskDW/juY0IZosqhafI/Plo6oyN+P3F49e7PiyU4LmrUN2XNs9aXFa/CeNG17w
	hG7j5dxHA2Zr+K7T2yC09BoEOU1hLvz13kGAK87PQ7Wu9tL81o7Q4Li5CqKLvtzvXbqrThtNKjt
	XEzNiH1wDwC+tsJjm5FbMQCaw5ibrIHqLchs2xRLMVx66x0DaKmPbknd7NBUGZN0wt/PKX8wwMT
	gHJGSGEjuJbswUbP5R4hb+3XkCxQmss9GV8cl35urarRiu2VQANscUzm4RwrNUVGbj6A22oHftB
	I3s7THvKy7uP+vpfgktQECOJYPeNkPTa2KR5adZGAn8WwvQpuSA+seNjF9/i/BagX8PfDdhtdtO
	e/Vd0LirqEs1EYm6RM9ANy37jdiSVQRg=
X-Received: by 2002:a17:907:a30c:b0:c48:9228:bdcb with SMTP id a640c23a62f3a-c566e24b5a8mr180382266b.3.1797413515615;
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:55 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 2/3] staging: media: tegra-video: vi: Setup controls before registering video device
Date: Wed, 16 Dec 2026 11:31:32 +0200
Message-ID: <20261216093133.148097-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

tegra_vi_graph_notify_complete() registers the video device before calling
tegra_channel_setup_ctrl_handler(), without holding chan->video_lock.
Once /dev/videoX is exposed, userspace can open it and run VIDIOC_REQBUFS
under chan->video_lock while v4l2_ctrl_handler_setup() invokes vi_s_ctrl()
holding only chan->ctrl_handler._lock:

  CPU0                                CPU1
  tegra_vi_graph_notify_complete()
    video_register_device(...)
                                    VIDIOC_REQBUFS
                                      mutex_lock(&chan->video_lock)
                                      vb2_core_reqbufs()
                                        q->is_busy = 1;
                                      mutex_unlock(&chan->video_lock)
    tegra_channel_setup_ctrl_handler()
      v4l2_ctrl_handler_setup()
        mutex_lock(&hdl->_lock)
        vi_s_ctrl()
          vb2_is_busy(&chan->queue)  <-- unlocked read, returns -EBUSY
    goto unregister_video;

This creates a data race on chan->queue.is_busy (and chan->hflip /
chan->vflip) and makes v4l2_ctrl_handler_setup() return -EBUSY even for
the initial default values. tegra_vi_graph_notify_complete() then jumps
to unregister_video, tearing down the video device and failing channel
initialization.

Set up channel controls before video_register_device() in both
tegra_vi_graph_notify_complete() and tegra_v4l2_nodes_setup_tpg(), and
return directly on control setup failure before the video device is
registered.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 33 +++++++++-----------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 7bf17ed5a91a1..d6dd6830e493f 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -1388,6 +1388,10 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
+		ret = tegra_channel_setup_ctrl_handler(vi_chan);
+		if (ret < 0)
+			goto cleanup;
+
 		ret = video_register_device(&vi_chan->video,
 					    VFL_TYPE_VIDEO, -1);
 		if (ret < 0) {
@@ -1411,10 +1415,6 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 			goto cleanup;
 		}
 
-		ret = tegra_channel_setup_ctrl_handler(vi_chan);
-		if (ret < 0)
-			goto cleanup;
-
 		v4l2_set_subdev_hostdata(&csi_chan->subdev, vi_chan);
 		vi_tpg_fmts_bitmap_init(vi_chan);
 		csi_chan = list_next_entry(csi_chan, list);
@@ -1585,17 +1585,13 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
-	/*
-	 * Video device node should be created at the end of all the device
-	 * related initialization/setup.
-	 * Current video_register_device() does both initialize and register
-	 * video device in same API.
-	 *
-	 * TODO: Update v4l2-dev driver to split initialize and register into
-	 * separate APIs and then update Tegra video driver to do video device
-	 * initialize followed by all video device related setup and then
-	 * register the video device.
-	 */
+	ret = tegra_channel_setup_ctrl_handler(chan);
+	if (ret < 0) {
+		dev_err(vi->dev,
+			"failed to setup channel controls: %d\n", ret);
+		goto unregister_video;
+	}
+
 	ret = video_register_device(&chan->video, VFL_TYPE_VIDEO, -1);
 	if (ret < 0) {
 		dev_err(vi->dev,
@@ -1611,13 +1607,6 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 			goto unregister_video;
 	}
 
-	ret = tegra_channel_setup_ctrl_handler(chan);
-	if (ret < 0) {
-		dev_err(vi->dev,
-			"failed to setup channel controls: %d\n", ret);
-		goto unregister_video;
-	}
-
 	ret = vi_fmts_bitmap_init(chan);
 	if (ret < 0) {
 		dev_err(vi->dev,
-- 
2.53.0

