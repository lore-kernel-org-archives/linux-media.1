Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763355;
	b=WgWoPoJuZ2vOzzQ8SbMbm5jJ3Ws58CAhSpGqB5imJLVkjZ5VSLalclpSwEy3bDjAb71U
	 4N7LAZ+HtZkD6b1mYUZ8b814WPJeUMxpTJlhQpzoTZQFPfT+k1L73MXYm5WLzkgdxTSoG
	 WGxWuLlPDOFPJt0kGqQjPB4fOh7c2HsdY6NoqchYWsAr2e2MtmytiMW2bLbXWBGvHSJ32
	 ryaAsXkmfGA4ZoKlQ6PCZR25lUdBlc2AtOFooINzueFyQX1hAd6Hya5J++qgkjg3FNRg5
	 OCKEBRscMGUErCZ02rDpY3kFcsbfM8xqdhXnSJ8t89Je3/eXWvdDw9VSoABclHl9VCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763355;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=xhsUZ8J3iDqD3l6VtpK6xmsnbP5tH+tF9bYbqUIhf9M=;
	b=U6wjxB3cfp2aJVs1mnfCpEzMo/mZSj9eKM9vLosoE/X7gp+Z1AiI7mUS9l6VVwY2k9ag
	 qpfXlbdAeMlkf7uiy8wKOwdLa6K3DTWN+L0ODfJiKEpEExZ+8ay/ma1B8rVxrV80R2c07
	 R6tpcOYZtbGGu2feGyegbBAScDLaMctKPHBHIxoofHVvV+H2tZqmLnRSknP7xThktJZ95
	 4VO7rc6Z0gAyWDZV/Wcdwzy0BGNuSy4OcaQnVoTa7gP75yxufkpmUKFB8EMsYhYKWlXG4
	 rgHi6rhOO/bsqXG9ALKPiVhNIC3cbUzUNNNi7+Tz8dXdvbJlBdqJY1rsPlBi7DQr8gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="CFBF/Szt";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E322860A260A;
	Tue,  8 Dec 2026 20:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E322860A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CFBF/Szt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763353;
	bh=G+49kM5XH3BHbndAtythrStLUmG1vXePfFMcCf9rOuE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CFBF/Szt0ZMsVzZHxrkbWGKap0d3OM9gDzQ6+iq7y+J8niTDPYZEAfAIJGcSApQ2K
	 yrDtue43gvIRIPVawZi+wks3nhSt6zMSOZJAHML+7XEbEplNDBZnR1Lvci24gaR9s3
	 omzNCl3OXdHe5kVJdvKjSiqzYbOTSfwqPjpKiDo+SEGhXKAJAIEYgil+Pv6To7r0mY
	 z5AlutAfD/AWgdaDU94yu69p1aIIs9lUHnp8zcUH3Rf5fQBwsT8bP8U4SZ9ix0y5Di
	 Rgh2krcp4BCwXXAabWFA6ZyoFlEEcVIehY7D8Be5FEfVZTu4LKGEg/7lerzDaojx/m
	 kJ8+AHJA11fZw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F0B9E17E1286;
	Tue, 08 Dec 2026 21:55:51 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:32 -0500
Subject: [PATCH v6 3/6] media: v4l2-core: Add a unique client ID to v4l2_fh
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
Message-Id: <20261208-v4l2-add-fdinfo-v6-3-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

The generic /proc/<pid>/fdinfo/<fd> header only reports the inode of the
/dev/video<N> device node, which is shared by all opens of that device.
Userspace tools scanning fdinfo therefore cannot tell whether two file
descriptors (from dup(), fork() or SCM_RIGHTS) refer to the same V4L2
context or to independent opens, leading to double-counting of
cumulative per-context data.

Add a client_id to struct v4l2_fh, allocated from a global 64-bit
counter in v4l2_fh_init(), so that it is unique across all V4L2 devices
and never reused. Expose it from the V4L2 core as the "v4l2-client-id"
fdinfo key, similar to "drm-client-id" in DRM.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 3 +++
 drivers/media/v4l2-core/v4l2-fh.c  | 4 ++++
 include/media/v4l2-fh.h            | 3 +++
 3 files changed, 10 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index d19c080881a4..ae7fcc637081 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -30,6 +30,7 @@
 #include <media/v4l2-device.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-fh.h>
 
 #define VIDEO_NUM_DEVICES	256
 #define VIDEO_NAME              "video4linux"
@@ -500,6 +501,8 @@ static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 	seq_printf(m, "v4l2-driver:\t%s\n",
 		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
 
+	seq_printf(m, "v4l2-client-id:\t%llu\n", file_to_v4l2_fh(filp)->client_id);
+
 	if (vdev->fops->show_fdinfo)
 		vdev->fops->show_fdinfo(m, filp);
 unlock:
diff --git a/drivers/media/v4l2-core/v4l2-fh.c b/drivers/media/v4l2-core/v4l2-fh.c
index b184bed8aca9..803f45a6a150 100644
--- a/drivers/media/v4l2-core/v4l2-fh.c
+++ b/drivers/media/v4l2-core/v4l2-fh.c
@@ -9,6 +9,7 @@
  * Contact: Sakari Ailus <sakari.ailus@iki.fi>
  */
 
+#include <linux/atomic.h>
 #include <linux/bitops.h>
 #include <linux/slab.h>
 #include <linux/export.h>
@@ -18,11 +19,14 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mc.h>
 
+static atomic64_t v4l2_fh_client_id = ATOMIC64_INIT(0);
+
 void v4l2_fh_init(struct v4l2_fh *fh, struct video_device *vdev)
 {
 	fh->vdev = vdev;
 	/* Inherit from video_device. May be overridden by the driver. */
 	fh->ctrl_handler = vdev->ctrl_handler;
+	fh->client_id = atomic64_inc_return(&v4l2_fh_client_id);
 	INIT_LIST_HEAD(&fh->list);
 	set_bit(V4L2_FL_USES_V4L2_FH, &fh->vdev->flags);
 	/*
diff --git a/include/media/v4l2-fh.h b/include/media/v4l2-fh.h
index aad4b3689d7e..c4220582d620 100644
--- a/include/media/v4l2-fh.h
+++ b/include/media/v4l2-fh.h
@@ -27,6 +27,8 @@ struct v4l2_ctrl_handler;
  * @list: list of file handlers
  * @vdev: pointer to &struct video_device
  * @ctrl_handler: pointer to &struct v4l2_ctrl_handler
+ * @client_id: globally unique identifier of this file handle, used to
+ *	       distinguish duplicated and shared file descriptors
  * @prio: priority of the file handler, as defined by &enum v4l2_priority
  *
  * @wait: event' s wait queue
@@ -43,6 +45,7 @@ struct v4l2_fh {
 	struct list_head	list;
 	struct video_device	*vdev;
 	struct v4l2_ctrl_handler *ctrl_handler;
+	u64			client_id;
 	enum v4l2_priority	prio;
 
 	/* Events */

-- 
2.56.1

