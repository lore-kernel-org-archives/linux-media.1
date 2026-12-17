Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501232;
	b=TXDY3Fj+A7ihkdxFKxlx2MF5djCG7z0QM/JT0U5tp9Jtib9KgU6IMrU3y/0xliNvDRdL
	 Z58+ZcEHWjc7FnNLRV9bl4jUbhsrEqfaD8YjEEjhdEm7lU6l8+A/7ckglDii5kaRBrJ1o
	 Nt8uePGIoKK5L4IhgiUkqujdOq/e06o5I+nrPNAM1eQce8Uc0zOjtib7ejAVJa+EpHIiW
	 NF2Mn8uiv7mDN0miY5xbbDJbzQDCecUOa/mTURlRZB0PRTF7pMWHUg8udE5F2f0iROtZQ
	 zX5ZRk7RBefmDB8jpjTiLnuqEDYxQq+evvksLc8nagcVkO7RS+j9pSRpQ0wpa0UfE6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501232;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jcuz7hCXHGEfFIizLQeg4jX59iz2PpvK1hrvSneqa1Q=;
	b=LFL0QqepmPDmneDUtV/EIWxKJjOcvhPrbnK7E3b4mtWOuKwno1hJf/F3kXAze30KCBTr
	 jhK5HGBDDk5VBE8Dn9Q5+k+E+mq1pTfUNAwq0WMLWjb0HaoRCeSs4YL0FgKG831MSHvpw
	 9hzwG0tligkWstFab/JOerB5Fzzei0TvO+D/yHaNwFhP9MCn78SLc/yo1QU8P74Z07Cz9
	 SChimZQZtCzvPeiI3nWi8D6fWh0mY0DZDaeSQlTNwEboxOo0XxCY41NNJscuDTw3o2jMG
	 ey9qTZNl0k5SjZnOKCHkSIn/+qRX4XZK3GVZtnLtbVyF3loceT7qHJ4cpkJvEGHvHIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=eQZbPGGf;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A18606A686;
	Thu, 17 Dec 2026 09:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A18606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=eQZbPGGf
Received: from [192.168.1.7] (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 521491F1A;
	Thu, 17 Dec 2026 10:50:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797501053;
	bh=w2mq59msY/0+NOzotYUGeamApiPIKXLEhfGdV9EVsek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eQZbPGGfkekzGHZIn/gIjqhfTm+1YuqsWfLh2uxk83OFnSXLCZIEW8W46XnG2ZNU4
	 gYDuenq1V4uuTgV9pxy8gz6ZCGM+63tgFLtISuLmZZXXDMvMSs96mCNa4SuieYWiVz
	 x01rS6syWQ4tMD/oOoQQF4q7EkS/ogfmjCGtj+cY=
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Date: Thu, 17 Dec 2026 10:53:22 +0100
Subject: [PATCH v3 09/24] media: v4l2-dev: Add
 video_device_context_from_file()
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
Message-Id: <20261217-multicontext-v3-9-29a163b875eb@ideasonboard.com>
References: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
In-Reply-To: <20261217-multicontext-v3-0-29a163b875eb@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 David Plowman <david.plowman@raspberrypi.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Michael Riesch <michael.riesch@collabora.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Antoine Bouyer <antoine.bouyer@nxp.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3555;
 i=jacopo.mondi@ideasonboard.com; h=from:subject:message-id;
 bh=w2mq59msY/0+NOzotYUGeamApiPIKXLEhfGdV9EVsek=;
 b=owEBbQKS/ZANAwAKAXI0Bo8WoVY8AcsmYgBrI7EYZ9ockgmbQb1b8bE7vb588UNgDsNA+w8Ou
 BRCL9CouMSJAjMEAAEKAB0WIQS1xD1IgJogio9YOMByNAaPFqFWPAUCayOxGAAKCRByNAaPFqFW
 PFHvEACvGYwVW6uBHq8BxEobB3l1I56y40twMV0jpW/z/9cKmMynHnvqAvnH+OcWPkJVqjRyKzW
 6w+SY9UobB0S/TMSRfOTBoncS02QICLRrRysnVXfB0PiI6yjfehz18qjAXkZZs6ESaQMQKzEaoW
 GgzF5/5JunO5ter53FcABA+13lfeZC/cqyPROQaaJ3+U+4JWn7tkTOvB8keH1gTFn/13I5GyBSy
 Eo2I5iGOQRh1RdYDWM1F2cmcuTtkeJ16yBFOex/wltQcO5RjGWSgkBim7AUiYM0CsGsioSWpBeN
 wZyFIPbHZqpoYncFnT96rZr5dJ+M18UB3b+LRAf888vY8BXW0G6wPV2ifNFGwDv5agSDAuJW8pi
 rocPhJnGYjFk7nNfA+VO0ekiL/3ssyQWxtYhyOir53u/OhqSlEro9BUCLb0W2gBitJEfWIWYR6I
 ke1rK69g29y+Wl8Sm4Ac1Zjc8+HHTmWrWVnzqAw1E7I3lV6cp59AWJQ5b+kUklqzWqzeyunQo9+
 GE8Y+m0r5XhQIpTYPM4/tyEZZ/j5PLkmO42lB4hm+2zL4yZ0Glh+8wK2ZMoLKqbZqV9U5uOVp0i
 ifQlIUZM0VTJTILJVqkjPhSFWVydqhClzTVRD8++JX44sGZO89LrP2wgXYAw09SlAS+WjapYHwY
 cXvnLMcZmMj0AfQ==
X-Developer-Key: i=jacopo.mondi@ideasonboard.com; a=openpgp;
 fpr=72392EDC88144A65C701EA9BA5826A2587AD026B

Introduce an helper function to get a video_device_context from file.
If no context has been bound to the file, return the video device
default context.

As a video device context lifetime is bound to the one of the file
handle it is associated with, and the intended user of this helper are
the v4l2_ioctl_ops handlers that operates on an open file handle, the
context returned by this function is guaranteed to be valid for the
whole function scope of the caller.

Signed-off-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 drivers/media/v4l2-core/v4l2-dev.c | 15 +++++++++++++++
 include/media/v4l2-dev.h           | 30 ++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-dev.c b/drivers/media/v4l2-core/v4l2-dev.c
index 5737697a97da..d38c7e6780f9 100644
--- a/drivers/media/v4l2-core/v4l2-dev.c
+++ b/drivers/media/v4l2-core/v4l2-dev.c
@@ -1226,6 +1226,21 @@ struct dentry *v4l2_debugfs_root(void)
 EXPORT_SYMBOL_GPL(v4l2_debugfs_root);
 #endif
 
+struct video_device_context *
+video_device_context_from_file(struct file *filp, struct video_device *vfd)
+{
+	struct v4l2_fh *vfh =
+		test_bit(V4L2_FL_USES_V4L2_FH, &vfd->flags) ? filp->private_data
+							    : NULL;
+
+	/* If the file handle has been bound to a context return it. */
+	if (vfh && vfh->context)
+		return vfh->context;
+
+	return vfd->default_context;
+}
+EXPORT_SYMBOL_GPL(video_device_context_from_file);
+
 #if defined(CONFIG_MEDIA_CONTROLLER)
 
 __must_check int video_device_pipeline_start(struct video_device *vdev,
diff --git a/include/media/v4l2-dev.h b/include/media/v4l2-dev.h
index b4089f03a1cb..f5a2bad2afb3 100644
--- a/include/media/v4l2-dev.h
+++ b/include/media/v4l2-dev.h
@@ -792,6 +792,36 @@ int video_device_init_context(struct video_device *vdev,
  */
 void video_device_cleanup_context(struct video_device_context *ctx);
 
+/**
+ * video_device_context_from_file - Get the video device context associated with
+ *				    an open file handle
+ * @filp: The file handle
+ * @vdev: The video device
+ *
+ * If a video device context has been bound to an open file handle by a call
+ * to the VIDIOC_BIND_CONTEXT ioctl this function returns it, otherwise returns
+ * the default video device context.
+ *
+ * The intended callers of this helper are the driver-specific v4l2_ioctl_ops
+ * handlers, which receive as first argument a file pointer. By using this
+ * helper drivers can get the context associated with such file, if any.
+ * Otherwise, if the video device  has not been bound to any media device
+ * context, the default video device context is returned.
+ *
+ * As video device contexts are reference counted and their lifetime is
+ * guaranteed to be at least the one of the file handle they are associated
+ * with, callers of this function are guaranteed to always receive a valid
+ * context reference by this function. The reference will remain valid for the
+ * whole function scope of the caller that has received the open file handle as
+ * argument. Likewise, accessing the media context from the video device context
+ * returned by this function is always safe within the same function scope.
+ *
+ * This function does not increase the reference count of the returned video
+ * device context.
+ */
+struct video_device_context *
+video_device_context_from_file(struct file *filp, struct video_device *vdev);
+
 #endif /* CONFIG_MEDIA_CONTROLLER */
 
 #endif /* _V4L2_DEV_H */

-- 
2.56.1

