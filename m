Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975667;
	b=reVZi+Ek5UJX8oqZJxQo26L/fkqiyGTWueZ3NUW3jIAof2P1blvxyJ5LHTwfirzNbl9I
	 uywYlx57cyLdi2f1VNGa9EI+Y6WcGm2DE4B5fki7HtVu8YhxvRJiPPLlB9m037/dHw6zg
	 3D1Gw8FrBaVQeOGrI55ONKDPrfyf3I0ixcvB50Ji5HdAbizLBILP61XyT/xyA8LqUoySN
	 aRXGWcLnopwskerwFML9uE1+VrlGwwZH76VL0MwPLyGNt3mODeeZjRGaeMOWAji0RPkRZ
	 FJNWOHt7doWu6TlBTgtX56qjhoKTr98vYgpLvJTgJbrZOYS8RQ1HLxS8zkes8l3/Qzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=3lVfL1mlR2A47rYjV1wnTpyC5lFkf9SVjaTqWCB/Wt2ptTbaOJrovK5OvxxpkDSK3TtP
	 YDWXI3/SpTaX/zw7GyCNsxnKMZuOuYNrEhGQEzRasVvAJmjjM/7OsT+nKxrtcQwdlbi9T
	 jlqLHjSm42EN7Btwma/feZZUPHkY0SJ1afdvEeqiYhDBhxirzt/Y7iZB96wJjrBfsji0G
	 1skUhkL3F/SHD1bsDOTQqixZyX9DIzM+rzIiFkLufUNlgO1d2mEx0lccUMsLMeLJLcXh3
	 WZX/AuI8hbMsu88DxMWJyWAWZP6YaMAVBOtd+IZMjcMwy/xnSM+YVqOyZCuMygPXCiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW+4llOj;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61849606A681
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61849606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nW+4llOj
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c4322d310e7so650429066b.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975665; x=1796580465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=nW+4llOjmx4bDy9lGsQQye5Xd8bhVj0Yue0sHhSl88g6b9jxsieOR3xF6BKzYsgRdQ
         ZnqAzSW4eRKdzulHH4IpMBLfjtznWycPV8zKUt2kCPaw0yxjg1/d/fFIb/G2zjiVg84e
         hH9CM9ZB2MSvFjU7L4CDO2RIjPCz/k2elgJaBzGTsRdbX2zeEULG4KBqqBwt5UV9/aVq
         kuLjD1zv6pl5WglVY3h8fleQ8i9WEzZYG53N21U+btIMqrNp2apxfJyq93CYcmYTFg4v
         LFo2DD87zdPFY7FOtvQWs+KFEthOihdnf7cbfrexwjFolocc+xPuc+EkVPPkr/8OuIFx
         8HoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975665; x=1796580465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=Wpw8M5+Xx6Y20BB3e+EPiQ7CMx4UEfjlV0pua8bF6n5s7seyBwsa1L2me56mV2Cq+4
         dsFlD7p/xlrMKOCIq1Pt6fEIFoCplbhwwyLZLMBw3xZJ6tgXX7W5/2w9nxvQjTyxYtI+
         +vR24peVrKg6+FnoPb28s9M/P74Yklt38s7tApXurpD6IEv8y5DYLbH9MLgeT/vyjXlw
         AdXmr/8pJVUuQemtEl4B0aGCiqFvdmdN9XrRsMc1htGNQ6KBJsKE8qPds9Ylp4e/2TIb
         +iH+VHkDZH7Dm2OsY8c9xfENDuqLe7+o8GohZ60Zz29lUrJJTW4I7AtOXKt51q71LFq2
         kSlg==
X-Forwarded-Encrypted: i=1; AL+hErHfoXNKJ9imz6EaB19snAEf+iFQG5CltqFofm7O0W4dSRBVQAvr/ofAOx52PvbMpP9ViY5v+ubKtz43qQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9vZaT+dE4QoLR+5yx9NjFJ6uxQh/BOQCBqzetkHWPHY2vKzmSK
	ar+XHcPFhgJvELqvO5rZClkNf6poqE/DiKcRLQFfuKJsm+bQm6RtY3rY
X-Gm-Gg: AZFdTZf8B2XEBwY8ZgoQPExaAdiH6h2q3nP3jNsONXIo/DTPNjyaJqNmwG5vKplnkyO
	yJ+vTRIg60rA6ko01hsMonveiJjOU/iusDGVNnbpvYRWEIMuYa8E6lHC752hDEmWcq957Dx98ff
	QTHPV40eDX/BiwwYPLsFf9XpZ4ujoAbfb/QhVvmAV4FSYsr9jn5wCxGeE8qA3IQpBSm3vu/hk4K
	CfBgY+DGeRWEOWdkd5wiYChPXu6pNa0GfiaVCXTl5DUwTj3MR3Mo6xBJ8UeQNg7n6gf/nachFGj
	tedO7OmJ2ZVM5ec7IenzQayPFoCy5shJ6MexrTGdRh4/yY5jqjzMQYHY9/7SiEdGNEKBe5vvulQ
	boQoNR0vpiFhRExnOE92JPu6RlW9ojDsMjRwy9wEInRuBTD5cfAQEQzqyLs7EzU3DrZ9qHwqKEP
	w1cjMzT5G/wvNejRdFNMC3cDf5bSRbFmp4KHNBKqSK6gXobWxsi7LwzEwfiRs0vj5QO31HDF2su
	iTe1s4v7AEt0OnPob4ksLXDnGLXztAYRAq+i8Hah9WJXQO5ESWudDuDXpO6SH4ppQKNgNlOwaA7
	kcKEmjXF4z52YxGkbj8q/dHk2kzFzGmJa+/CYy31nYtygW8cUggVvSKqejs/YuI6G/DWovgK9C3
	Gd+WvcBMYeg==
X-Received: by 2002:a17:907:1301:b0:c50:5005:8ed0 with SMTP id a640c23a62f3a-c513a9997acmr1850697066b.13.1795975664653;
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:44 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v2 03/15] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Sun, 29 Nov 2026 20:07:10 +0200
Message-ID: <20261129180722.142186-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

Add support for exposing /dev/v4l-subdev* nodes for the CSI and VIP bridge
sub-devices to userspace by setting V4L2_SUBDEV_FL_HAS_DEVNODE flag. Call
v4l2_device_register_subdev_nodes() in the async complete notifier
callback to expose all devices in the pipeline, including auxiliary ones.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/media/platform/nvidia/tegra-video/Kconfig |  1 +
 drivers/media/platform/nvidia/tegra-video/csi.c   |  1 +
 drivers/media/platform/nvidia/tegra-video/vi.c    | 14 ++++++++++++++
 drivers/media/platform/nvidia/tegra-video/vip.c   |  1 +
 4 files changed, 17 insertions(+)

diff --git a/drivers/media/platform/nvidia/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
index c53441822fdf2..d6cfbbb3870e1 100644
--- a/drivers/media/platform/nvidia/tegra-video/Kconfig
+++ b/drivers/media/platform/nvidia/tegra-video/Kconfig
@@ -5,6 +5,7 @@ config VIDEO_TEGRA
 	depends on VIDEO_DEV
 	select MEDIA_CONTROLLER
 	select VIDEOBUF2_DMA_CONTIG
+	select VIDEO_V4L2_SUBDEV_API
 	select V4L2_FWNODE
 	help
 	  Choose this option if you have an NVIDIA Tegra SoC.
diff --git a/drivers/media/platform/nvidia/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
index 44bd53dbbf7fd..add526de536f9 100644
--- a/drivers/media/platform/nvidia/tegra-video/csi.c
+++ b/drivers/media/platform/nvidia/tegra-video/csi.c
@@ -680,6 +680,7 @@ static int tegra_csi_channel_init(struct tegra_csi_channel *chan)
 	v4l2_set_subdevdata(subdev, chan);
 	subdev->fwnode = of_fwnode_handle(chan->of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	/* initialize media entity pads */
 	ret = media_entity_pads_init(&subdev->entity, chan->numpads,
diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index 71921931457be..1df4700ab35d6 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -1392,6 +1392,12 @@ int tegra_v4l2_nodes_setup_tpg(struct tegra_video_device *vid)
 		csi_chan = list_next_entry(csi_chan, list);
 	}
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto cleanup;
+	}
+
 	return 0;
 
 cleanup:
@@ -1548,12 +1554,14 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	struct tegra_vi_graph_entity *entity;
 	struct v4l2_async_connection *asd;
 	struct v4l2_subdev *subdev;
+	struct tegra_video_device *vid;
 	struct tegra_vi_channel *chan;
 	struct tegra_vi *vi;
 	int ret;
 
 	chan = container_of(notifier, struct tegra_vi_channel, notifier);
 	vi = chan->vi;
+	vid = dev_get_drvdata(vi->client.host);
 
 	dev_dbg(vi->dev, "notify complete, all subdevs registered\n");
 
@@ -1610,6 +1618,12 @@ static int tegra_vi_graph_notify_complete(struct v4l2_async_notifier *notifier)
 	subdev = tegra_channel_get_remote_source_subdev(chan);
 	v4l2_set_subdev_hostdata(subdev, chan);
 
+	ret = v4l2_device_register_subdev_nodes(&vid->v4l2_dev);
+	if (ret) {
+		dev_err(vi->dev, "failed to register subdev nodes\n");
+		goto unregister_video;
+	}
+
 	return 0;
 
 unregister_video:
diff --git a/drivers/media/platform/nvidia/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
index b73ba0eab5573..040776775aacc 100644
--- a/drivers/media/platform/nvidia/tegra-video/vip.c
+++ b/drivers/media/platform/nvidia/tegra-video/vip.c
@@ -165,6 +165,7 @@ static int tegra_vip_channel_init(struct tegra_vip *vip)
 	v4l2_set_subdevdata(subdev, &vip->chan);
 	subdev->fwnode = of_fwnode_handle(vip->chan.of_node);
 	subdev->entity.function = MEDIA_ENT_F_VID_IF_BRIDGE;
+	subdev->flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
 
 	err = media_entity_pads_init(&subdev->entity, TEGRA_VIP_PADS_NUM, vip->chan.pads);
 	if (err)
-- 
2.53.0

