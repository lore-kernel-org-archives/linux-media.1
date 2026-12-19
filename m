Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648229;
	b=b8UBaDH0+DEzc+XTrZcMYUbFKsXbFdw7Tuah8IixHREy55ANDmVY90oFRjTbHyXT+TH4
	 zlH/qrv0rGUUk67YEQb5u0YU26xpFEw39IA8IuXwqhiS7fmZczUcq0IMDydjVwfC4q9Pa
	 B2fZp+TRRfYiJjL5FNoCtYtssgbZUHjOrdfAvfsM1tQTIJ1/iXLf6riH0FYdLR4qxRnHR
	 qJimBy25Dap6cQQSM5WkX9CSBZkd18yi7MDLyO4Nm+8qtq6qmUdOBRI4ilcGBQBnNFWFb
	 Ky3O47h99TZbdBCdEde4Hkz3MQPQduI8siNFI+x7VpCkOAbIfjGBF+aHC04Y7pFNpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
	b=ByNdSPdUJ0gT/g4iTgCCShLOd3Z+aGK8HGt4HfbFghGLuIFkPt6SVY6uaxbcl4afVGFy
	 GPVexNzLj3ejQKJ9KPpLUf6ZxgPc2hUJqr//jDK77XKL83gWr8y2BbJwlCc2tW4vwuY6M
	 0Z37gGAjW2r72UcosIAvcYlZVhFRNAdkjNuGxNQokcpxeick40T4MdFm1J/OLmgv/JZVp
	 h4Z6+iMermqpAjSiUi4XzHc8Q0YnT6jxd+KXEyAGpcbXfHUVXdOJ690v3F3HBecBtxdbR
	 TU2tTmCX4tcZhKLwOXqkWanKwU7jzv6FHTL3D8qVFBwQas/3loCaJSQVX06zMNuFllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91254606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 02:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91254606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yVrkhtvl
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso1077653a91.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 18:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648229; x=1798253029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=yVrkhtvl7jK0s3MQhnxAaTq2afIWH/naNWGtYziMNrUn3eXiQiQu6TLu+J62WwkVtk
         y6tGdNwXlCwmX9puuirwT6JaEYnWFSdYaHU1dlaHVMLHQzATZZgd2Qud/iY+Fapmwbb9
         GpwLq7ounS87SNOC/f18k98fDyYPXm6tT4E63o9BKG/ZVQak6iXTXYHJ/1LpK+Jepi/p
         zCt9GEnANXCLKWPseivMrhjbSDAhQsfbkhCeO8fgGavhfFvaUCA3hiXEEIGrPYZVgSeq
         OxrTt/fEr4wLd5fRS1cEaTR77RGGqJIe2Wav9zDCqgGCBzckvNLD2P+Es/HG11kZ4959
         PgoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648229; x=1798253029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZpe1OMtt2YWxm4yc5R+Lh/l4/gmQyT7MLl0+Ww7v/c=;
        b=kSPXwyTP93uLvKzz0Aliq/CNdNIFSodSKm5WM9hGZHjPbuPMRdCTNFRpq/h+sn52Ab
         qKlBm0S9h2/hseN7lmqyebZ2pLXNSiTzfF8xdMbt2/YTUneXrttQ848ufTk6JyZLHLNC
         g/1SulpXPvXSnTeWO9D1OGhKtz+Ifhk5Zuh7VWiX1e/tCRODHzJMMU3OnT6wZj+agW4/
         T65kxgkm1X8RDsCzRKfOMXhprCc4DsWi94W32LOq/5GDM5FftBK9v3TDAFBGP2/tV+9M
         uiH0MmzkPSUxDqdWr0+p8L1HTNmwiCjY5f57PLjZxPGRp/ELL0EsWsiCdc0T6kfIprS4
         tdSg==
X-Forwarded-Encrypted: i=1; AL+hErH+cKzoyjp4zSZP7ZUuZmHsBI1U1XrEVPAfNksu3wEoUYgVSsG2RcLAkMu+9cKDBICS16aY4w1WqbN2hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzCwmp3Z0WWovY/H9u3K2lxHs1Q7TuqmieolJDNsU24L2Q5eXr
	ISN4607OLWB3qtEZLUcY8j6Y9ijW9Vp3N0268e7QwhcIa6fVBJI9nd5X
X-Gm-Gg: AZFdTZd1gt1emYaUrQvhMgHRK5RsVU3on0rfG4lnuGmLSWcIr5Q3jkJxSkIVIbmoBXD
	Ia+IDsyiwe3vQvsSQMED9itkXWFH20x1IavhkHcwWxA5UcMaSOfLSDREsokTetspi4FvqoRafIs
	XP5xzkDQTKlXr/u2DNaA2ZEQNkWbyzxih6FyA0V9UzT9jqKBdJ/fLUN5hDriBJW2JVe7GFo9rv5
	T8wmOaSRMOjczAy9fhV+//EVS9ZINSAHa/Wh9SspCIb7z0lioPP/q9ci/E2YSdVsgMVhqvuLw68
	g0mjWVAsy8Lpz76YRAexMyaLr1Kropkcw5NCboNZAjT+EpEnXnNeZMnYmVK28fMUZnW2Jl6w4sI
	eDdw8sQdNVIB/a/JXFVod6f5HGXRcUmwIVT4bEPtVNLxYXDq3kqDuSSkapBu7BDzWj4+8af2hWN
	LiyjfwVRDQeYiPyvR4AYhJa2uJO09+Oy4E9mpgZvLIZz0seuQ6ZJJ5umJoljzKpsb5VdQuCYEdW
	pgJong6RGjk7TGI9s/0SxGxy7mqqGUGnzv+iGy6zN0R8y2WB4dtisENZUCAW+C0QcaiGOjSHQ5H
	2zygr9sjSPMVA/Z6fN9XsyOaI+ISm57oHEAG5L4z5WTgYlYohmN7fmobVZ9FNPiEvsNLe2BbvGn
	r+C1rohNWnSJGeJMfxOOqSwzrbE9h5OHvqYo=
X-Received: by 2002:a17:90b:440b:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b9b38902ddmr441485a91.2.1797648228690;
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm3667419a91.3.2026.12.18.18.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:48 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>
Cc: Dawei Feng <dawei.feng@seu.edu.cn>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] media: bcm2835-unicam: Fix refcount underflow in unicam_async_complete()
Date: Sat, 19 Dec 2026 10:43:39 +0800
Message-ID: <20261219024340.2243100-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

unicam_probe() acquires the baseline reference on struct unicam_device,
which is released on probe failure or in unicam_remove(). Each call to
unicam_register_node() acquires its own reference via unicam_get() and
assigns unicam_node_release() as vdev->release. If registration fails
before video_register_device() succeeds, unicam_register_node() drops
that reference on its err_unicam_put path; once video_register_device()
succeeds and node->registered is true, unicam_unregister_nodes() calls
vb2_video_unregister_device(), which invokes unicam_node_release() and
calls unicam_put(node->dev).

Because unicam_async_complete() does not take a reference of its own,
calling unicam_put(unicam) at its unregister label drops the baseline
reference held by unicam_probe() while the async notifier and platform
device are still active, leading to slab-use-after-free accesses in
async unbind and unicam_remove():

  BUG: KASAN: slab-use-after-free in __v4l2_async_register_subdev
  Read of size 8
  Call Trace:
   __v4l2_async_register_subdev
   v4l2_async_nf_try_complete

Fixes: 392cd78d495f ("media: bcm2835-unicam: Add support for CCP2/CSI2 camera interface")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Split the dummy_buf_cpu_addr DMA double-free fix into patch 2/2 and drop
  the redundant change summary, per Dave Stevenson's review.
- Clarify why unicam_unregister_nodes() does not need an additional
  unicam_put() when node->registered is true: vb2_video_unregister_device()
  invokes vdev->release (unicam_node_release()), which calls
  unicam_put(node->dev). Verified in QEMU/KASAN when UNICAM_METADATA_NODE
  fails after UNICAM_IMAGE_NODE registers: unicam_node_release() runs for
  unicam-image during unwind and unicam_release() runs once per removal
  (10/10 iterations) with no refcount leak and no UAF.
- v1: https://lore.kernel.org/linux-media/20261214171834.68328-1-0xbeac@gmail.com/
 drivers/media/platform/broadcom/bcm2835-unicam.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam.c
index e7c708c..6cb284b 100644
--- a/drivers/media/platform/broadcom/bcm2835-unicam.c
+++ b/drivers/media/platform/broadcom/bcm2835-unicam.c
@@ -2510,7 +2510,6 @@ static int unicam_async_complete(struct v4l2_async_notifier *notifier)
 
 unregister:
 	unicam_unregister_nodes(unicam);
-	unicam_put(unicam);
 
 	return ret;
 }
-- 
2.53.0

