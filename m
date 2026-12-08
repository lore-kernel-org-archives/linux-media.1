Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756834;
	b=YHI+PmFP6Eo/FKtU031msMzYfWctWa97hHVwDc6aLMBy1U9YMCVVzClYyKeCZkO5XZCU
	 IL7j4FfeGvG6H/M853OmTiEzG+UJF14gXUC/QtfEl8vJLMFRwywLpoXqlfTttj0oyY8B+
	 wZqHsKupG0xI5XW0J3PK7K4q49QZNQUOWF0gUuG7ZGhBmFm7aQPOJkaUc+YFiLyi5ykxj
	 8DbAYI5ivBp/ClcAy4t0cnISrOKqzcoQ6Png4I9pDNtgdFpn5k4bE3opKwCGXrkTb5chO
	 PJbHXvqPjoHCdMxh9fWKX+bSObIByUQwL4c4INCIrLG+CoOeT+3hdm755lNYDbrDXtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
	b=wjqao4S2NvENc2WmIVxak91K+r+F/1yb4AQIfptYBwIS3TrlAZMbZ3cc1UH7UEBO4IJH
	 pAVpceGKegNoWi2zXk7d6p9S55rZ/0oPPP1rTPv4Rut4mfZIWxFWOci+tbK9w/zN2pqjY
	 cXtNr0gNVbEeTc/EHs2MJ9ZfcJldUVVrV+HMk3F726+L3I+7KT240twZtpOBT1q4t+y7G
	 FrtM2QalxQIjZkaYlOT6/pWGHbjvqwMFowKCiDW1I6l66P1ZkXWsopDB0HebHDMMg7oJf
	 AhyHDrWwEjmAJrlmym1ORfUXyu0rI1eNOAV/hqjZ+oXHHFT4c9jHrukZ+yjHsAkmjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="H6/92t+v";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EED606A6A1
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EED606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6/92t+v
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a574bffso7543166b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756833; x=1797361633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=H6/92t+vSikoaOYGSQ1uIf/WdqGKkTGTwJQl/1jvOF6rvvxogQ8CNl++XFaYcBuZMS
         GRsr+d0QQZ79MosxaoF+tIitn8servEypBakv7MwxXKCkv+SLmFemEj07miIn7vysIN/
         739Rz1alKPGPU6CZjnIpJU3uw1NGFLUI6eeMusVfaeAPapN7k1oVEwJiFevuOK2CXBSL
         9+ZCe8JYlOmnEIXQpFO/oWx/Sk19b7aQ+gAvnUUmRUpHW3fsanyPzqehIZkryrWaipZT
         lVpfLL/sw9x+Tt6obYRVjQUXITAFy7IbSDsG8JkNsrjStiz8kTWkuzQ3/Xrh0sBsER5A
         X56g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756833; x=1797361633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f/HOt5e/K2+JUqZL/yvHjm3Mj3awp5vr0sICnmHbLxA=;
        b=I+qp/Z16zXCV5ZVTjDVBbwWxmkESF+dD5r83/tiDw+bbI6q8zG3GE27o0HpvaVZsqz
         xJ1198M6cpV89LWtDDEYXpc7AjIU0bmN1004v0ny76Y/WefmvouHHytKvRg9ipS7uteP
         htd6aE4VEJopqG1CXy/Ur6AW5LK624eDHOOkUhcUBoVwUZ3lSXLjgpluYqdKAx667+zd
         CY2gkICKjaVa0U7eecFu9in49memF251Q8S0vMEL3o46UGjO5VEvZL3q23m+ccbZjB2C
         DdtA7tDanoFJSyxVoY9JNvdjtN/1yOxupp6cCr/+gkwJxmZlyN3eMgXVc9XMuw+W3cgv
         LyTA==
X-Forwarded-Encrypted: i=1; AL+hErFi7EqhGXXy72K89pDSz4XDvGozUfkYTEmmGufsRELdbQ+v8SLb/JU98n19B44CrB4aPt6aT8zOY35Glg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jcU+4PspEPZ7oZ7ssnkBRB4hP7+KbnGIZIufE64FD40xMzpIn
	dyORp54enFA9EplT7u3CFcgnTfA0aYXl8qXSt8/xSc6G+KwQ9Iql4mUl
X-Gm-Gg: AZFdTZcL6SVmit4ERk4UgNkcBoZr0ToflI0ikPhbjAESf1YZnoEnAk01uWtn0AmQKkp
	Kn6fUC3KmMP9CcgAT4AWN51AuRxLuZKSvZb1I+d4cZ7dzwePCZDhK+dP8H7EjxKyBwZ4fBmez5b
	oV3VO1OWGcLFLWE5hyInnzRAHCd2r55+SxN+WtQINHFsqyv6U3D0kETyQIj6ZaBrfi3UHPXFyij
	ujXX11ZhV/NUqNkXBSDmjg5ZchCZ0dqSAqtKRm9Gv9Isv3+MjlZudz06gBf/Co7he9lxhCckQUj
	oZhZ6EY+bq7ASlDy7xBoigEuJPcb48s/xQCIKEi0d+jTdc84HeSxvPkXCmq7HPv7fXdQ7SuP9Rt
	IrN1tbXUHOFpfMPJTKiqsRyV6ShAGogXfNI9HFxhAMnQVX3+ujT1qGVec2tW7WQMKKhAMyDAr79
	Lv6gmR8+N2yDXnBFflEX/iEQdlLURIkLtGfiUHUKbwOWymaIdyt7HC2RnTcUU6fE85t7gRIos7D
	wWZhPpBp4MBVM/g5uSYRexAfT+wwN+iwgz/dpN52FgZ5GcbBXr64h3Rnp9jkltDONhaBwCp9DwR
	YKfoQAQ7T1mctK49c/dDEqw4Q/ieFd1X4uYpVOOFaxGVffXdgliH6BrWV9ybFZjWuO40yu2gYdb
	9FK/lUjtJig==
X-Received: by 2002:a17:907:2d2c:b0:c46:6a50:40c2 with SMTP id a640c23a62f3a-c55966c9a29mr33727566b.39.1796756832725;
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:12 -0800 (PST)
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
Subject: [PATCH v3 03/16] media: tegra-video: vi: Expose all sub-devices in the pipeline
Date: Tue,  8 Dec 2026 21:06:32 +0200
Message-ID: <20261208190645.69219-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

