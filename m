Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835025;
	b=jbPGMSf04TsOHNtv0/2Sjn38LWws9D5hoFDFnJIESklUgTdl2M/F+75LMsjqWjBIcHK8
	 pk3dmPW2AvbH9Wd0+PxqHgZyJXX4ZJ7U6s5WTMdSiTjlBa4wpaI3divv3ma6OFexmb5Cd
	 wnvYmwVXJDCFU6igPZHiKV4qj6eNHjRtt8z34fMjcNB8e3iabZSL1YOPfknoBOmkt/xI7
	 vjHdk8i9d0XEyjApHhmb9FKAcrVe8YRYgNYXnAIOmVNOWm2ljYr4tLDGefnJo1qhXDyHR
	 2QZj3n8AQHjqr1y/52NN2pG2DsngIfXMFU0chQU3Si7hI1yEgHnLaK3gfAIWolPQTvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835025;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=PSXN86/AUhHMYiYVhP2EsLU3Bi3wT2eXYtqHbyr6IiQ=;
	b=b/7IoGXKOC4dwZJeH/E2D7pDCvmntRgvDcLdhYEXCPX9guNFzbtiRowzwNtSdFV/fS5V
	 BSQ7AztWP9EOmecZ2UtiyZ2R9SWOYVkBs/ObnvYsUN3sZ7ulttfJ6lu7Zs5Wi4pqLueAf
	 I7HftkHheYUL/l/CbrOVjY2dorQatNonvBPe9GsG+2uCXBzZy0KBqOtBSVoTEgX6dR6Mk
	 yEy4qyx8T0MYTR0ONzbSLyjy3QDXVjCXwMx4Ufy8CCkXFrGeJQc5KEBSiZAObI1iPhM1T
	 qYenawogJV4+PSnuwp+sj9AqUoFtFOCmV3AZ/gncoZLZh7lOSXUG+51D/NqQGfpzSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OPjcTdql;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A245606A680;
	Wed,  9 Dec 2026 16:50:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A245606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OPjcTdql
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835017;
	bh=rhWkKKVVR8uiQNFzrCanmduhaylYoU1Ty/yWOYP/br0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=OPjcTdqlAsgTMUT6knWYHrvwuXoAZQIer42lpQa6hc/UYOwe08CITaR+jkkhBgje2
	 ONk07fsFoE1Yma0P+wVEoob89AiWc0uKkZPB1wpMxnWuDoeDWua3tP7d7eyBdFE7LA
	 YvgqZr70/xIBMbUUpvYqdL98nchRgJMOfBOE6QMLi2CeRtcamF/ux7NF75Xx8GR50k
	 /BB4iGNhs8dQHGF+uzs88YJvUGXbExIiJb754PAVRjaB1JOhbKsjgddO8UAfONxLip
	 Ptlx7X7HxjAIG1U1nsQo02wD9+mxyGLJGIl011nALREqEa5e0xqfLnV/RFB3DDgPvb
	 YuAdouFJVS4jA==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 3AC8717E0183;
	Wed, 09 Dec 2026 17:50:16 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:12 -0500
Subject: [PATCH v7 1/6] media: v4l2: Add callback for show_fdinfo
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
Message-Id: <20261209-v4l2-add-fdinfo-v7-1-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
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

Allow v4l2 drivers to add information in the fdinfo file matching the
opened /dev/videoX file. The core prints the standard "v4l2-driver:"
key with the driver name and then calls the driver's optional
show_fdinfo callback, added to struct v4l2_file_operations, to let
drivers append their own key:value pairs.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 26 ++++++++++++++++++++++++++
 include/media/v4l2-dev.h           |  6 ++++++
 2 files changed, 32 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index fd267fb74905..d19c080881a4 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -481,6 +481,31 @@ static int v4l2_release(struct inode *inode, struct file *filp)
 	return ret;
 }
 
+/* Override for the show_fdinfo function */
+static void v4l2_show_fdinfo(struct seq_file *m, struct file *filp)
+{
+	struct video_device *vdev = video_devdata(filp);
+	struct device *parent;
+
+	/*
+	 * Hold videodev_lock until the driver callback returns, so that
+	 * video_unregister_device() cannot complete, and the driver cannot
+	 * release its resources, while they are being accessed.
+	 */
+	mutex_lock(&videodev_lock);
+	if (!video_is_registered(vdev))
+		goto unlock;
+
+	parent = vdev->dev.parent;
+	seq_printf(m, "v4l2-driver:\t%s\n",
+		   parent ? dev_driver_string(parent) : vdev->v4l2_dev->name);
+
+	if (vdev->fops->show_fdinfo)
+		vdev->fops->show_fdinfo(m, filp);
+unlock:
+	mutex_unlock(&videodev_lock);
+}
+
 static const struct file_operations v4l2_fops = {
 	.owner = THIS_MODULE,
 	.read = v4l2_read,
@@ -494,6 +519,7 @@ static const struct file_operations v4l2_fops = {
 #endif
 	.release = v4l2_release,
 	.poll = v4l2_poll,
+	.show_fdinfo = v4l2_show_fdinfo,
 };
 
 /**
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index 2e0f6d2e6a78..51c283a8335e 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -191,6 +191,11 @@ int v4l2_prio_check(struct v4l2_prio_state *global, enum v4l2_priority local);
  * @mmap: operations needed to implement the mmap() syscall
  * @open: operations needed to implement the open() syscall
  * @release: operations needed to implement the release() syscall
+ * @show_fdinfo: optional callback, called by procfs when userspace reads
+ *	/proc/<pid>/fdinfo/<fd>. It is only called while the video device is
+ *	registered, with the global videodev_lock held, so it must not take
+ *	any lock held by the driver around video_register_device() or
+ *	video_unregister_device(), and should return quickly.
  *
  * .. note::
  *
@@ -212,6 +217,7 @@ struct v4l2_file_operations {
 	int (*mmap) (struct file *, struct vm_area_struct *);
 	int (*open) (struct file *);
 	int (*release) (struct file *);
+	void (*show_fdinfo)(struct seq_file *, struct file *);
 };
 
 /*

-- 
2.56.1

