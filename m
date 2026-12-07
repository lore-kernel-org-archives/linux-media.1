Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657883;
	b=SGgetXSqyaw8vzUi8aHYYUGOwm8h5SuRPvJsrI/KFpENuvn15ri7F2U2SIHWpi26H/Rp
	 2rnNz8Ebz5rGCKoV/rDB3BnLCGuMvhsYk93pCW1IKfLIpN04xPeXtxvjDO1o4OPQmrVQi
	 tzCn2Gz2PW62rYa+i8hjO5QggISLfnT0hApPymAdCroCwU6GjqYmNzLZt5bsuuQ81Rls1
	 nylsp8Xq92cF/8wNaIDqn1YZlce7YGtB+MOlndaCJ1vprnJ2ES5KXuuCAIyqdXkhOjABN
	 2cTqRf8sWUov92POeZw91zdB0TYKPzw2zQ7Bqsj6iaocntXeP9b4G+qwDzAw+KphIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657883;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=H2GJsqu4dJmO1yIIdZF2UfXz4O4lmyi/Ueh+pDj7b94=;
	b=rdM2g7ski1BLkNqwb3VUL5Mkx34xVWhnpENXZ3ucIgPMAH+0J9VO6IUIVTXi81K3tdQh
	 hvi6OII3N6KFbCsYzBnQbplWsUcRkLB+RbG3m6TiJMCOtmmWZxBbzGviQk54Joeh7Febl
	 o6fp4CXlbfLS3E2C5HJK4eRZYtDQ2Xg9jcnVbCtf+or/RxJTvW8x6NRIIAb3R6yRImamu
	 BPil+xxzPA5way6YYEPw4CNqO5XNmqjnmC98/HVlZNIr38hjsuCoAWu6vCzxoZNcAIhcR
	 sEByuwDxdthCCqUwZchy2bXhuhd6fHUd7NdzSWJIeX6ZNEiVg5JAZ8LlIPXOAJPGpbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=O4fvJ9PA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A30606A330;
	Mon,  7 Dec 2026 15:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A30606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=O4fvJ9PA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657881;
	bh=HxE9lBTenqUGapzC0VOOwy70oGUMVBssr1WYv72WzNU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=O4fvJ9PAslw31cIIAecxzzYGeOKw8e1gZapQfxeJ1sq1JEK/5uowgrXl27pv22g8r
	 G3op1kcc9qxs4Y8QDOM4VrlCBbDfLwzp0gOm66obu39s6OqP8l89TGQtdONMY/KRt8
	 cN3wGQxj3DxKUChhpFAlHLVj7wbvpRdC3j/HabKD9RJVvcilgknIDgeVoUE3Z/WhiE
	 x/+YmcmIUGcApSOr7Bt8S/h1r78J3U2Ms9y22zWl5Gz73qcxLJ3NqAdj7hmO0NfSYa
	 XhBeRXdPHdNeBiQFgCmx34yKFT+gS7XdE9JOvUtjN6tbDISfj4dmr4gcXMcdVl1Zy8
	 aLMH5h0JwvJcA==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9FE5817E0E71;
	Mon, 07 Dec 2026 16:37:59 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Mon, 07 Dec 2026 10:37:49 -0500
Subject: [PATCH v5 3/6] media: v4l2-core: Add a unique client ID to v4l2_fh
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
Message-Id: <20261207-v4l2-add-fdinfo-v5-3-635dab3d0e5b@collabora.com>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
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
 drivers/media/v4l2-core/v4l2-dev.c | 8 +++++++-
 drivers/media/v4l2-core/v4l2-fh.c  | 4 ++++
 include/media/v4l2-fh.h            | 3 +++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index 35ccc1fb1c29..31b6b49964a7 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -30,6 +30,7 @@
 #include <media/v4l2-device.h>
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-fh.h>
 
 #define VIDEO_NUM_DEVICES	256
 #define VIDEO_NAME              "video4linux"
@@ -486,7 +487,12 @@ static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
 {
 	struct video_device *vdev = video_devdata(filp);
 
-	if (video_is_registered(vdev) && vdev->fops->show_fdinfo)
+	if (!video_is_registered(vdev))
+		return;
+
+	seq_printf(m, "v4l2-client-id:\t%llu\n", file_to_v4l2_fh(filp)->client_id);
+
+	if (vdev->fops->show_fdinfo)
 		vdev->fops->show_fdinfo(m, filp);
 }
 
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

