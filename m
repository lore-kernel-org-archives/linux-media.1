Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575301;
	b=d9c1ptSGvee/9J0WZF+pSiUVBGqmn/9jC6mL/IQqypzbNNpnauwY6i+1UgKBXxokcWMc
	 5PeRohPhS0PRS2+En0wEDS8zgVDcuf8LC9Q/GLJz8ysekVdn/G2OSI1wpTNvwcHBbP0nP
	 ya7szXqLCcXBHvDDL5+JbV5sFxa0vMhTMarmOtiDci70RcUkqjXnHWy9pODCdd/Y/MKQs
	 /hmr39tewxTH6EbB6R+gP/b2cS009UtidA0B2WtLVjzv1E7nlgmqOjsQvZInLo6qa9W/e
	 epaC472gt88wkEgPwEdj1mXhxxY3YjKMOE4zNXObgynEjyVPkGjrkMoi9L67nC9x+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575301;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0CjYwCCrO8oxMi+M4s7HCHGEzvFi7FmKUK5WBs4GNMw=;
	b=1eG0Djyz2eMMAw5stDux7d+sTsBUB+c9gJJjnJBVL0EiVljJ83+XHuZ2wGenwTvVWNib
	 Dk5FDWUYp1z1C2Gy8ku0tVWqrd97AazU0lJKfKdIXg2P+D77qYe0DuPY9FqsveMARDjgK
	 xP9N9EWh+3mZ5GDctIQsD7EIHLkYy2Iu3lqnQtOJi/HV4Qk/I4Qd7hobojSN9PRP4Jk+7
	 mCz9B2/6pMpsgObRbwl5uzMGhHdq4Hdnqu94SGJzPzcwpR+CZR+b+gHwjk6ZUVJqhSUXS
	 KwBX3cNyCpnVkWRBpuofx7FjUbyznuyU8aeOTqtr5i+NSGKe3IhaAnvxjQI+7TueZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=M3foMgSt;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A5606A32F;
	Fri, 18 Dec 2026 06:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=M3foMgSt
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9C765B2D;
	Fri, 18 Dec 2026 07:25:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797575129;
	bh=yPifVUJvVnyeglDpkd/3aygW5RW7ZeYtIXSIzeNJEm0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=M3foMgStIbg43tPqGegv7B3uA/Pvk/ixV2oEdmBnqAIpfCJilJT6tRSnExUgK1Y1J
	 WGtVLAtuvZCfGvgtz2lV2XaiyIfaep98txflvmwQPqkIhHSbUTqJwqlkXBmLavNv1W
	 na3sqdI/2dwBiTjKKcGZ0OlsTynPEYFm/psHe0Aw=
From: Jai Luthra <jai.luthra@ideasonboard.com>
Date: Fri, 18 Dec 2026 11:56:22 +0530
Subject: [PATCH v8 1/5] media: videobuf2-core: Move type check out of
 vb2_core_expbuf()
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
Message-Id: <20261218-b4-vchiq-isp-v8-1-0d3c6d1cefc5@ideasonboard.com>
References: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
In-Reply-To: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hans@jjverkuil.nl>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Paul Elder <paul.elder@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4673;
 i=jai.luthra@ideasonboard.com; h=from:subject:message-id;
 bh=yPifVUJvVnyeglDpkd/3aygW5RW7ZeYtIXSIzeNJEm0=;
 b=owEBbQKS/ZANAwAKAUPekfkkmnFFAcsmYgBrJNJybml5DhadHqy+2S4hEvD/Ed0wzqGMRFgp5
 Viaevv7InGJAjMEAAEKAB0WIQRN4NgY5dV16NRar8VD3pH5JJpxRQUCayTScgAKCRBD3pH5JJpx
 Ram2EACz2WoV269WGE3IrgsY5rHMvCcXyo3KJ2bEu9yiYWSoSojY1OARdc8qnmUNJ6jE2cuTCSn
 z+oDWCCV+zwJcFOcgiAmUddh/+8x8oqBeSF5h5vlI3O8TFnzVNybmowPnf68WSiwC7vfDh+0TYh
 zP6bVJ694tkjXo2Qm+35/f8QNeebwR/YDv4uGQups3QNJ16IjkwyF9dtHb1uwOMejarIQbL9O4K
 zHNY6rfYpsVPxaCPMNDiednDf0a89aovHiEqCqkiAGgRkUB2ngr0zNZjc/kIDCU8N+7Vbs0aJ8G
 YlOqrBS6K0nRmAwTlMKFnAhKfP0NfPt7T/rYt/zJ3LthJZkYFXhZfAMbf6P1eJl247rUBVbNL/g
 IFH+o9ImsWVOkH422oelyTAwrRl/G84OdpL0kK00EzBAienMZZovEj7Fyq4g6aIsJXemovffqt7
 qlnc3W8EwZkwX6Kq818Byoi+VB3qE87gZQ3FHbDDTji66dy1W9RLXMFJSaVr6Zo38dwJOTbtYiE
 JV69HNY5v+7RG94hITGSpSPjduHTafzWug+wQsYX6785GSBCMWQgAhePV5esbDu/hxIKp59a8/r
 H+XsRF4vC3bD8zp8b04D6A6M5BWI8UHdPnFmdY4Lr8zjqovwJ+MStBwBC+vFAl8FcIccDbRxf2S
 oDy1oLQ7d8evSvA==
X-Developer-Key: i=jai.luthra@ideasonboard.com; a=openpgp;
 fpr=4DE0D818E5D575E8D45AAFC543DE91F9249A7145

vb2_core_expbuf() takes the type of the exportbuffer as an argument and
checks if it matches the type of the vb2 queue. Move that check to the
caller (vb2_expbuf).

There is only one other user of this, which is dvb-core, where the check
was anyway redundant as it passed the vb2 queue type instead. So update
it too.

Suggested-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Link: https://lore.kernel.org/all/20260910150454.GP1892234%40killaraus.ideasonboard.com
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
Tested-by: Paul Elder <paul.elder@ideasonboard.com>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
---
 drivers/media/common/videobuf2/videobuf2-core.c | 9 ++-------
 drivers/media/common/videobuf2/videobuf2-v4l2.c | 8 ++++++--
 drivers/media/dvb-core/dvb_vb2.c                | 3 +--
 include/media/videobuf2-core.h                  | 5 ++---
 4 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index b0a6084f1757..5e318165659f 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -2419,8 +2419,8 @@ static int __find_plane_by_offset(struct vb2_queue *q, unsigned long offset,
 	return 0;
 }
 
-int vb2_core_expbuf(struct vb2_queue *q, int *fd, unsigned int type,
-		    struct vb2_buffer *vb, unsigned int plane, unsigned int flags)
+int vb2_core_expbuf(struct vb2_queue *q, int *fd, struct vb2_buffer *vb,
+		    unsigned int plane, unsigned int flags)
 {
 	struct vb2_plane *vb_plane;
 	int ret;
@@ -2441,11 +2441,6 @@ int vb2_core_expbuf(struct vb2_queue *q, int *fd, unsigned int type,
 		return -EINVAL;
 	}
 
-	if (type != q->type) {
-		dprintk(q, 1, "invalid buffer type\n");
-		return -EINVAL;
-	}
-
 	if (plane >= vb->num_planes) {
 		dprintk(q, 1, "buffer plane out of range\n");
 		return -EINVAL;
diff --git a/drivers/media/common/videobuf2/videobuf2-v4l2.c b/drivers/media/common/videobuf2/videobuf2-v4l2.c
index 5a1ee5eb9c0f..aee1a9244a7b 100644
--- a/drivers/media/common/videobuf2/videobuf2-v4l2.c
+++ b/drivers/media/common/videobuf2/videobuf2-v4l2.c
@@ -877,14 +877,18 @@ int vb2_expbuf(struct vb2_queue *q, struct v4l2_exportbuffer *eb)
 {
 	struct vb2_buffer *vb;
 
+	if (eb->type != q->type) {
+		dprintk(q, 1, "invalid buffer type\n");
+		return -EINVAL;
+	}
+
 	vb = vb2_get_buffer(q, eb->index);
 	if (!vb) {
 		dprintk(q, 1, "can't find the requested buffer %u\n", eb->index);
 		return -EINVAL;
 	}
 
-	return vb2_core_expbuf(q, &eb->fd, eb->type, vb,
-				eb->plane, eb->flags);
+	return vb2_core_expbuf(q, &eb->fd, vb, eb->plane, eb->flags);
 }
 EXPORT_SYMBOL_GPL(vb2_expbuf);
 
diff --git a/drivers/media/dvb-core/dvb_vb2.c b/drivers/media/dvb-core/dvb_vb2.c
index 672b0efdca21..fe7a6554b30e 100644
--- a/drivers/media/dvb-core/dvb_vb2.c
+++ b/drivers/media/dvb-core/dvb_vb2.c
@@ -357,8 +357,7 @@ int dvb_vb2_expbuf(struct dvb_vb2_ctx *ctx, struct dmx_exportbuffer *exp)
 		return -EINVAL;
 	}
 
-	ret = vb2_core_expbuf(&ctx->vb_q, &exp->fd, q->type, vb2,
-			      0, exp->flags);
+	ret = vb2_core_expbuf(&ctx->vb_q, &exp->fd, vb2, 0, exp->flags);
 	if (ret) {
 		dprintk(1, "[%s] index=%d errno=%d\n", ctx->name,
 			exp->index, ret);
diff --git a/include/media/videobuf2-core.h b/include/media/videobuf2-core.h
index 4b4f4c15c53a..feda638d0064 100644
--- a/include/media/videobuf2-core.h
+++ b/include/media/videobuf2-core.h
@@ -959,7 +959,6 @@ int vb2_core_streamoff(struct vb2_queue *q, unsigned int type);
  * @q:		pointer to &struct vb2_queue with videobuf2 queue.
  * @fd:		pointer to the file descriptor associated with DMABUF
  *		(set by driver).
- * @type:	buffer type.
  * @vb:		pointer to struct &vb2_buffer.
  * @plane:	index of the plane to be exported, 0 for single plane queues
  * @flags:	file flags for newly created file, as defined at
@@ -973,8 +972,8 @@ int vb2_core_streamoff(struct vb2_queue *q, unsigned int type);
  *
  * Return: returns zero on success; an error code otherwise.
  */
-int vb2_core_expbuf(struct vb2_queue *q, int *fd, unsigned int type,
-		    struct vb2_buffer *vb, unsigned int plane, unsigned int flags);
+int vb2_core_expbuf(struct vb2_queue *q, int *fd, struct vb2_buffer *vb,
+		    unsigned int plane, unsigned int flags);
 
 /**
  * vb2_core_queue_init() - initialize a videobuf2 queue

-- 
2.56.1

