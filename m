Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575307;
	b=IglrAkPFKSKmlbzyCj7ZUszeXD9bIBpO/U9RKp4NTsz5lh0jPki1yixepBaE9h7eoVtz
	 dVyOGYaGOGmylXYGgyw/O8sA5VXjoJnNtW2AqkvedUm8rYaYNriIYYz+vAdJQhVmftELq
	 OlF+E+vFs9jR/Nf2/dQQEYaKqt91AKwEIwoeGuQ2yhh4d9N8mh35dlOb5kmOhFMA/UIPM
	 dCWZF/V4lcCtlT6sl8zMaDn5ILPzUT9tm2I7vrMiLnkf8C1S6g6iBTkhr598PqlgQ1pLL
	 tpELeXrvSCAAEGAkSqb410qZDyFV+eTs4T0imE8FtKtK/o9dhJ03AOexLihK1QzMW7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575307;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lRVa1tbpr/3yWs+tcS4b1K6/zOmt4v9go18FqJgkTqM=;
	b=BstJvP1fhae0VUWLbHysK+6TmB/rPoL0+BKjslB9M2G3kpOXY2rVO33e/Z6T3kKK8hYd
	 iULORlAMALt7SkiN1GADufDF7ONcoPyCzFzOZZjGC7oXo6esd17Dcbzl8BZ5uvu2DeW1g
	 +rX5WUM7pFMkWPIvew45oWKtXHA+xjt+kUPfAEj4SwECM1NGUtzhpdJIuIXqzwOGR5OXQ
	 W22jAQO8VGvIwT16HZConegJ+FJYApkrRE0MaYlRAnoxLNq66OKGbFO+tML856usa7RAB
	 qkHAIuOElxKDQSR0sDnKffi1qx2FTbcjkH9b8Lq9nqr7A5m4R+k5//GOiFgbT1p97Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=i71HByHL;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86781606A332;
	Fri, 18 Dec 2026 06:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86781606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=i71HByHL
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 543EA7E1;
	Fri, 18 Dec 2026 07:25:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797575134;
	bh=nR24QtMrFCToP1LI3xlT+Qs0M0UlWsO9Tn9q7oyh1OI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=i71HByHLXZq9Vb7J95QNO5tF4ZgD//bO7KbB3OmWbie33kQQm3+ajp/RmUvL59qZk
	 Gj0z4Td+e5slty32ZC2XeKuX9Sm7+TM/53I5v2Ezg4g0B0rRwmsF7/6keUruJ+YOWX
	 ow4J8kqDMmGTbSrvdfKvNhVGdFeN9qDswGJ8zLXY=
From: Jai Luthra <jai.luthra@ideasonboard.com>
Date: Fri, 18 Dec 2026 11:56:23 +0530
Subject: [PATCH v8 2/5] media: videobuf2: Allow exporting of a struct
 dmabuf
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
Message-Id: <20261218-b4-vchiq-isp-v8-2-0d3c6d1cefc5@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4966;
 i=jai.luthra@ideasonboard.com; h=from:subject:message-id;
 bh=73HGcbqAiYTY9g5MJcWQPoTmyshki7XI68lkgW7PmJA=;
 b=owEBbQKS/ZANAwAKAUPekfkkmnFFAcsmYgBrJNJzBymTbnhMzCsupnOV2QuzHbqZYJKlEVaC5
 iWO6tgUJ96JAjMEAAEKAB0WIQRN4NgY5dV16NRar8VD3pH5JJpxRQUCayTScwAKCRBD3pH5JJpx
 RcmkD/90PJBzKdR3ZrvOh/LF9zj3Y46Jd6vPZrZmGXbAixs/cS3avXA2dm6ELotTLsJI7f7oBod
 anW4uLzyyLleeWpmk9KpZ+Z1VCpMZO5xAFIUmfgJDnQQvVCEtmMmhfbE649BTtIamA4VRFZCsx7
 BmQiU+VLgdm3wmXvW3PkECNHEBQFm6ot9bGpTM7b7mA4belyyxer0L+gmO+Pkw5iOG6FHfK9wfx
 NMV4bC+oFCwA0HqiTRqrCEJfhORKutaVJ8JWqftAKSDo3KJQEaLRcwwV8qRp0FsEfkiz2GK6Eqp
 kSnJg56tLtueOIAe4pAHxuaMGtxWA3iCguy+m8RSvzEhKfQHzMkbYO/fXSs4Ifjr5sJauYHQLM1
 6zp9H8cHmc2nMDIjYjX9RWw6mGRLqldY660UNQEAD9ZXoIAfDk5afsp3dX1aZWVUEQqiZpX1IIm
 2B8MIpFwXM5aPIJeUcJwuYtbbWTjD7LoeInCdS9/gtM+gDGrlsy4/wbJzjjq/L+HXEBkvRCpyi+
 Sg4GJ7Uk4O2rpAH5tbBxLN9VxOLEkF49L/ilV/FHv8e+9KrsU8XujEUoChcwwXCvHuYoXRwc5Q6
 1OnJ3CVsVpV6xa2xl+joErkzkb/ZgzF/mYtDLSsE5s4WeCJE/V+5rQzQwxxTXv54/EjmroUXq86
 5RxHCj7PW666LdQ==
X-Developer-Key: i=jai.luthra@ideasonboard.com; a=openpgp;
 fpr=4DE0D818E5D575E8D45AAFC543DE91F9249A7145

From: Dave Stevenson <dave.stevenson@raspberrypi.com>

videobuf2 only allowed exporting a dmabuf as a file descriptor,
but there are instances where having the struct dma_buf is
useful within the kernel.

Split the current implementation into two, one step which
exports a struct dma_buf, and the second which converts that
into an fd.

Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
Tested-by: Paul Elder <paul.elder@ideasonboard.com>
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
---
Changes in v6:
- None
Changes in v5:
- Update documentation of return type to only ERR_PTR and not NULL
Changes in v4:
- Return a pointer to struct dmabuf instead of passing it as a double
  pointer argument and returning an int for errors (Laurent)
- Document the return type (Paul)
---
 drivers/media/common/videobuf2/videobuf2-core.c | 45 ++++++++++++++++---------
 include/media/videobuf2-core.h                  | 16 +++++++++
 2 files changed, 45 insertions(+), 16 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index 5e318165659f..7b99d39d7cb1 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -2419,50 +2419,63 @@ static int __find_plane_by_offset(struct vb2_queue *q, unsigned long offset,
 	return 0;
 }
 
-int vb2_core_expbuf(struct vb2_queue *q, int *fd, struct vb2_buffer *vb,
-		    unsigned int plane, unsigned int flags)
+struct dma_buf *vb2_core_expbuf_dmabuf(struct vb2_queue *q,
+				       struct vb2_buffer *vb,
+				       unsigned int plane, unsigned int flags)
 {
 	struct vb2_plane *vb_plane;
-	int ret;
-	struct dma_buf *dbuf;
+	struct dma_buf *dmabuf;
 
 	if (q->memory != VB2_MEMORY_MMAP) {
 		dprintk(q, 1, "queue is not currently set up for mmap\n");
-		return -EINVAL;
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (!q->mem_ops->get_dmabuf) {
 		dprintk(q, 1, "queue does not support DMA buffer exporting\n");
-		return -EINVAL;
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (flags & ~(O_CLOEXEC | O_ACCMODE)) {
-		dprintk(q, 1, "queue does support only O_CLOEXEC and access mode flags\n");
-		return -EINVAL;
+		dprintk(q, 1, "queue supports only O_CLOEXEC and access mode flags\n");
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (plane >= vb->num_planes) {
 		dprintk(q, 1, "buffer plane out of range\n");
-		return -EINVAL;
+		return ERR_PTR(-EINVAL);
 	}
 
 	if (vb2_fileio_is_active(q)) {
 		dprintk(q, 1, "expbuf: file io in progress\n");
-		return -EBUSY;
+		return ERR_PTR(-EBUSY);
 	}
 
 	vb_plane = &vb->planes[plane];
 
-	dbuf = call_ptr_memop(get_dmabuf,
-			      vb,
-			      vb_plane->mem_priv,
-			      flags & O_ACCMODE);
-	if (IS_ERR_OR_NULL(dbuf)) {
+	dmabuf = call_ptr_memop(get_dmabuf, vb, vb_plane->mem_priv,
+				flags & O_ACCMODE);
+	if (IS_ERR_OR_NULL(dmabuf)) {
 		dprintk(q, 1, "failed to export buffer %d, plane %d\n",
 			vb->index, plane);
-		return -EINVAL;
+		if (!dmabuf)
+			dmabuf = ERR_PTR(-EINVAL);
 	}
 
+	return dmabuf;
+}
+EXPORT_SYMBOL_GPL(vb2_core_expbuf_dmabuf);
+
+int vb2_core_expbuf(struct vb2_queue *q, int *fd, struct vb2_buffer *vb,
+		    unsigned int plane, unsigned int flags)
+{
+	struct dma_buf *dbuf;
+	int ret;
+
+	dbuf = vb2_core_expbuf_dmabuf(q, vb, plane, flags);
+	if (IS_ERR(dbuf))
+		return PTR_ERR(dbuf);
+
 	ret = dma_buf_fd(dbuf, flags & ~O_ACCMODE);
 	if (ret < 0) {
 		dprintk(q, 3, "buffer %d, plane %d failed to export (%d)\n",
diff --git a/include/media/videobuf2-core.h b/include/media/videobuf2-core.h
index feda638d0064..45bfe8a2a12a 100644
--- a/include/media/videobuf2-core.h
+++ b/include/media/videobuf2-core.h
@@ -954,6 +954,22 @@ int vb2_core_streamon(struct vb2_queue *q, unsigned int type);
  */
 int vb2_core_streamoff(struct vb2_queue *q, unsigned int type);
 
+/**
+ * vb2_core_expbuf_dmabuf() - Export a buffer as a dma_buf structure
+ * @q:		pointer to &struct vb2_queue with videobuf2 queue
+ * @vb:		pointer to &struct vb2_buffer
+ * @plane:	index of the plane to be exported, 0 for single plane queues
+ * @flags:	file flags for newly created file, as defined at
+ *		include/uapi/asm-generic/fcntl.h.
+ *		Currently, the only used flag is %O_CLOEXEC.
+ *		is supported, refer to manual of open syscall for more details.
+ *
+ * Return: returns a pointer to &struct dma_buf on success; an ERR_PTR otherwise.
+ */
+struct dma_buf *vb2_core_expbuf_dmabuf(struct vb2_queue *q,
+				       struct vb2_buffer *vb,
+				       unsigned int plane, unsigned int flags);
+
 /**
  * vb2_core_expbuf() - Export a buffer as a file descriptor.
  * @q:		pointer to &struct vb2_queue with videobuf2 queue.

-- 
2.56.1

