Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756847;
	b=GreIvTiLiIKFRWt46TXhaIZvTRRA+NZmvlvZ9KTJXZomNkrWweksMeQQ1+0u43DyzRkT
	 UT1oZygN1gFp8uiQNsqHr5OZmuLA1gS2tOH33J8ehFqdqJ+Aima6p2kI0iso0Jf2JDDK7
	 JUgzOIKVNTv9QOE/V4WXe50lKTqAJfSpU4gpT4UDdjIccWEKeSc8l4AbKKbD0D72Coert
	 sLCHa/0CabWz8Zeq1oY0FJug7NUW28eugbyw/rhDWZDtTQECnIZDJ3+dofta+SgV+dEmy
	 oz4+R33qhcLS9MuX3GabDEl4GXefCGNxRJPPEGWOKx1Vap07PaYqFE+1YLTpAMTlVKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
	b=R2ccsN3YBXQYUFDXKpaKN1xouHYGpcKAP91aJGun1g3fd1IPsw3xUlA5qcGnfYtrXIhO
	 RvggIAQmgLX0ZC2oxRf49tOnFka74uhJ+x39+arhEttpLjAQ7WvNNPxJhDcilbysaDqY4
	 N7o8t0PiBmbk9i0d29mEB7peB8AZBnIEEdy7RqiAU7d7nbgOGLj52rTPn4+rVuSDcwMU6
	 vKb1B2ea9V4rBtnrKpUvfCima4wjCeBzRl0kRgsRkpHHXDvdP9HNuLO4jOROFuT4nuVk8
	 DJ3n9qsLtntRiff1qJ91qxWjAmw2jTxbRdZygh96eK/J6rcAEyVvZ10McuVnWFwD+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXQ9tAn;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D3F60A3819
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D3F60A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXQ9tAn
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so209252a12.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756845; x=1797361645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=rGXQ9tAnWIOIGh1UIPEKff7XuEYFnCMQY5WrtiaF8Mff/H9yzd00x/VgBylzHViD8r
         1EJyUHESczvGj2sJBCEpxT9B3aM60+3Ba4p6RuM9naJ33MCN7dRaITAsUehnFkVlJXBW
         IDG8DvF8deS3Sbbz3yD/sl2evijTShnOJjz4Ljx5n57E3+eFoVy1TO9E8+1kstxB/bla
         SIDUloqCtsCUPLAcSSONulDRnEpcurLbfDG5ujdMRXOeBNmpIqpbDwNlTg/XuPYKLHTI
         stszaFxacW139VMGtJEu8a1soMUTatF548F9l3PsUx9Undk/wWjLmE4RKZruXIIu491Q
         8TFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756845; x=1797361645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rUQlrJM6V1zh1SgadBAYvYIUz0WD+g8jepXHHq1/VM=;
        b=SgopUt96+kBFE6A8oZEl5Ip3xT0NuhbnIHZEN/snIENVklzdQpgeYUNK27rPL1A4UB
         sAOnB2LG8oBPpxlcGkwcHamj+g7sIWWBR2iRzyX/p0m3ici4DdbUF3jMRITdUu/F+3GS
         JA0DCLukvlUs45hscCQOihYb7NcP/2wYWfGyt8ui1plFsjy5VFDGI/Pvdw9bnR1uTgoe
         ZYxfpVDAO3s4aD2RiQqc4CTzSynH+0tjPIH/7aPWY92w7xSQmiI8ivDXeNI+7qY0THp4
         ImTkAcP3/f7e0OiAs4SJuA+9VBApy1O21IlHRqySejqIjvRMua/U8S8rpXRFME2I3yG3
         9FPw==
X-Forwarded-Encrypted: i=1; AL+hErH2AhdJhmLCsxAXBKmHwhKm7Uv93Jplj1Ecgm2nwsp/O2vHI+l29pqiYeEtzffR9YgOYOasX8XZnXFrpQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGT6OtSSC0lAWHm3XjUS2zjUv2HnBCToZTDlJFdBuyVgZVeQEio
	cTpWD7hNPpPQ7D+G+iIQOV5Ph+pBeqiCiJBJ+UPxJkuQXI7UoysU8mqZ
X-Gm-Gg: AZFdTZdBADBSrpnRFb9fE3CMOVp5gAP2OVQ4Bur8FfD9P6lRHuJKYCRkOFoHurH8OJ4
	qllpZTpITH4sthEU/YIjqA7CYAScRCb5KBBrSEZOhVFKtr3ObiS6EINmegWMl/tkd5B3gTNG5KY
	e4lCMfxcxReTFPje1HOQaE5o9xctOcHg81ViQd1GqcnWw+ObFUlIpPw1UJnEQcgeIuLt8NJL2CY
	WL1oHMYoFMMEdug8P7TqWqspb5EnUmNwFwKUwmgXjI8742UUMj2VsCqWGFCKUdla0eWlucpvMH7
	aGTreVq4ShVPhhaww0Tiyn65IV2ezQgiL69Qs57V2LNq7XZtOiui6WGzR2+UWb3vdtJcUVmzsRp
	atgv27I/kEtV2ITe2+yNI8U9n1MyVXUwqRQ8oFWTubOmlaqJYHvvdYjp6dHTG1jlV9ZblzY0zT7
	DzUqHdpB9OA99OfNuTAGKzNSj9dnf2gIhrCmzCcxTNSuG/XPQqarDKQAFEz2oE5fV7eLgwlJ+mI
	nOZb3QOiec3IYBGF1AUytHyIwHrpsharBacSJdR/6H94dM+GLtpHi9im0giaNW/KHTswfim1oes
	CbA5LeRX718O+GV+vB+t9tQi2w743zy3dkRXsS8BhLy/u5aiGeemo3LW9tIavCpl6IZ1R65Sl+J
	52jwBYgkg2g==
X-Received: by 2002:a05:6402:1f45:b0:6bb:d63d:e313 with SMTP id 4fb4d7f45d1cf-6be65dd878fmr87962a12.13.1796756844953;
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:24 -0800 (PST)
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
Subject: [PATCH v3 12/16] media: tegra-video: video: Resolve video device via media graph on notifications
Date: Tue,  8 Dec 2026 21:06:41 +0200
Message-ID: <20261208190645.69219-13-clamor95@gmail.com>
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

Walk downstream from the notifying subdevice along source pad links via
find_pipeline_video_device() to locate the associated video_device and
channel instead of relying on v4l2_get_subdev_hostdata(sd), and filter
notifications to V4L2_EVENT_SOURCE_CHANGE before forwarding events and
marking streaming vb2 queues in error.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/video.c | 74 +++++++++++++++----
 1 file changed, 59 insertions(+), 15 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
index 2e84385708bac..9b8f57415778f 100644
--- a/drivers/media/platform/nvidia/tegra-video/video.c
+++ b/drivers/media/platform/nvidia/tegra-video/video.c
@@ -7,38 +7,82 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 
+#include <media/media-entity.h>
+#include <media/v4l2-dev.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-subdev.h>
 
 #include "video.h"
 
-static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+/* Walk from the caller to the video device via active links */
+static struct video_device *find_pipeline_video_device(struct v4l2_subdev *sd)
 {
-	struct tegra_video_device *vid;
+	struct media_entity *entity = &sd->entity;
+	struct video_device *vdev = NULL;
 
-	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+	while (entity) {
+		struct media_pad *src_pad = NULL;
+		struct media_pad *remote_pad;
+		unsigned int i;
 
-	/* cleanup channels here as all video device nodes are released */
-	tegra_channels_cleanup(vid->vi);
+		if (is_media_entity_v4l2_video_device(entity)) {
+			vdev = media_entity_to_video_device(entity);
+			break;
+		}
 
-	v4l2_device_unregister(v4l2_dev);
-	media_device_unregister(&vid->media_dev);
-	media_device_cleanup(&vid->media_dev);
-	kfree(vid);
+		for (i = 0; i < entity->num_pads; i++) {
+			if (entity->pads[i].flags & MEDIA_PAD_FL_SOURCE) {
+				src_pad = &entity->pads[i];
+				break;
+			}
+		}
+
+		if (!src_pad)
+			break;
+
+		remote_pad = media_pad_remote_pad_first(src_pad);
+		if (!remote_pad)
+			break;
+
+		entity = remote_pad->entity;
+	}
+
+	return vdev;
 }
 
 static void tegra_v4l2_dev_notify(struct v4l2_subdev *sd,
 				  unsigned int notification, void *arg)
 {
-	struct tegra_vi_channel *chan;
 	const struct v4l2_event *ev = arg;
+	struct video_device *video;
 
-	if (notification != V4L2_DEVICE_NOTIFY_EVENT)
+	if (notification != V4L2_DEVICE_NOTIFY_EVENT ||
+	    ev->type != V4L2_EVENT_SOURCE_CHANGE)
 		return;
 
-	chan = v4l2_get_subdev_hostdata(sd);
-	v4l2_event_queue(&chan->video, arg);
-	if (ev->type == V4L2_EVENT_SOURCE_CHANGE && vb2_is_streaming(&chan->queue))
-		vb2_queue_error(&chan->queue);
+	video = find_pipeline_video_device(sd);
+	if (video) {
+		struct tegra_vi_channel *chan = video_get_drvdata(video);
+
+		v4l2_event_queue(video, ev);
+		if (vb2_is_streaming(&chan->queue))
+			vb2_queue_error(&chan->queue);
+	}
+}
+
+static void tegra_v4l2_dev_release(struct v4l2_device *v4l2_dev)
+{
+	struct tegra_video_device *vid;
+
+	vid = container_of(v4l2_dev, struct tegra_video_device, v4l2_dev);
+
+	/* cleanup channels here as all video device nodes are released */
+	tegra_channels_cleanup(vid->vi);
+
+	v4l2_device_unregister(v4l2_dev);
+	media_device_unregister(&vid->media_dev);
+	media_device_cleanup(&vid->media_dev);
+	kfree(vid);
 }
 
 static int host1x_video_probe(struct host1x_device *dev)
-- 
2.53.0

