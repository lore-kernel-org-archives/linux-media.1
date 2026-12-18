Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586011;
	b=nkWFc3fA6BZkVQEB+edVjWYOjB8ZNXXgbLnAJPkOrchDXj9R20vkj6Y/2qhfh/PEcy5c
	 6ItJ+4LZ1YT5EXR+KGWufogzbIjDJIEnzQhIMbI2teDFO32BCbna4bY+/uH1VJ8UZCjNT
	 UyPdTsockwNqJFFas49YRjGz+BGntjrL7Mxiev4F7/hih1EAgeNK96AiEwLWAD6TMkq6Z
	 1A555lwqSIVhNTTHGe0W4OB1Fd91PSPAesRwpvEeZQW/JKq25PY8TLy5AoIIfkD0pbPAL
	 wlEW0Rg+b3bW0Qox+/6MeQW6T4sGOrX9KLFyQQXyY6QRQ9bHqd8wGEWus1uyVKuHMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586011;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=APbBqgn+JhNR8UaOTyBdi8qk78fRRRYPav7ku5px4J8=;
	b=qyBYvciYh2JvOy/PXV44JGAbZ4rHqDqrjAbCNiAWEvtzfSfikywKSrNcJ/16obltzav0
	 HD+gurUe3FYlJO6SQA1wWZ/7Rz0UWiP8OTdynJGD4xcneAxJ/uSx4une/Bb2V4t8GaJdn
	 m67Baxs54MlUD9tT1Vbnxr2nZMgreb8kaqz/8zovUahsWZeeJtAVv1QSImOYwk9zRtL8n
	 G13WCFLb3YX7NSimDYPQVtbeZTFzsIz9mLQnEIgRkHlz9awICCU7JXTngB90XLjCF3odh
	 kkUCs06IgIFjHqMHfHhosgX1y/K+fuomDoqAL2442r0iTa7/zaBNYTtNZGIJs+cgaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=BHLbKx9c;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ADB606A68A;
	Fri, 18 Dec 2026 09:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ADB606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=BHLbKx9c
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id D84341481;
	Fri, 18 Dec 2026 10:23:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585835;
	bh=V6H71YQs+m3idtNGTiJJZdmRw9XLZE2u7tpH/ssXaLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BHLbKx9cQFYG9iS9YQfqqE9Z5wOxmTyV+ln4+vGe8LzFuT0MNiIXc0k4K1iX43iIG
	 138Sk9mXoca1UKtVEI1btqIVemNJeMJL9Bzp6k2nMYotwCZD9ECNVrfv9wN9Cu4mkZ
	 u3yFox/JcmOJSp5qXlISemvdiXGLQsxt01UAQN64=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:20 +0000
Subject: [PATCH v2 3/7] media: v4l2-isp: Update users to initialise and
 validate new struct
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
Message-Id: <20261218-v4l2-isp-resume-v2-3-f0b5fb6c22ca@ideasonboard.com>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
In-Reply-To: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9061;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=V6H71YQs+m3idtNGTiJJZdmRw9XLZE2u7tpH/ssXaLo=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxRx9qgs8Yw8KP99YZrQQ+xDNhl1VpXvVZJK
 CbmG/xA2i6JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8UQAKCRDISVd6bEV1
 MgX2EACPJjBQhiqRzLDHUT2Ht878re5GLJhjBDs0dgk3Popb2yWwfrN265Dw6OU5E6HNY6pLDzN
 I9OOgatpFal4eB1uhx+YGUNDy9TSg8mVs6cb9Oem281PHtvfVTzF0xcmz1yPvMcyVYEphbpHsXM
 C8HlqnwGtZVBxZjtuwNePSG75m8AXfNaRTX7gO8s8rOjPAKXmoaHKi3q/dv8DhqLp2wx6Fu7TKR
 pcSmW43Tz2++yPFWjbj2KXjQf3Gbzxn+LS0HO/tqHVf5qi/Wx4do0cfMgBmD4FTu/DPUbLuxYpU
 z2mcznJ9c1TwsebBChlVHn3GQWG8mdlXdkpFhTuXOVeugZlRl6rpfeUd3Wqj21g/HfOCB/+pTL2
 rBP5UyHT1frqZdmSIuW5grXQwA0/PnKbd0Z2DGAePxDeeBFVUp35cTIQlT2293bBr31hRWuVVe9
 OdO8Z3mu8ctk5RarIImGlK7ApTDwzFWjig/tvNojD7BFwP6iTQ47sZ+qMVt8bOslwi1jfD41nB5
 mnp2GgZkhlTbZXati2yW4lc9wmrFxbUKmgsQ1m02qrX7AjAmvrOC5hEAQmiuJwKbMjlHHztlqP5
 bjs8BSIRpHDO1prdzt0qpcWIRFuUFVL77cb0k/hVeNUeFD1/JhfZVU6nrqX8ki1HkYfZigHrDf/
 mTp7MwWeOcPLJtg==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Update users of the v4l2-isp framework to initialise and validate the
new struct v4l2_isp. This has no practical effect for now, but will
reduce the churn in follow-on patches.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-common.h  |  2 ++
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 10 ++++++++++
 drivers/media/platform/arm/mali-c55/mali-c55-common.h  |  1 +
 drivers/media/platform/arm/mali-c55/mali-c55-params.c  |  9 +++++++++
 drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++++++++
 drivers/media/platform/dreamchip/rppx1/rppx1.c         |  8 ++++++++
 drivers/media/platform/dreamchip/rppx1/rppx1.h         |  5 +++++
 drivers/media/platform/rockchip/rkisp1/rkisp1-common.h |  3 +++
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  9 +++++++++
 9 files changed, 57 insertions(+)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
index cb470802e61e85426c5a41150372753a405a2d32..222c2e91ce429904a50a702a9d38f286dfd7c5a6 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
@@ -11,6 +11,7 @@
 #include <media/media-device.h>
 #include <media/videobuf2-core.h>
 #include <media/v4l2-device.h>
+#include <media/v4l2-isp.h>
 #include <media/v4l2-subdev.h>
 #include <media/videobuf2-v4l2.h>
 
@@ -222,6 +223,7 @@ struct c3_isp_params {
 	struct video_device vdev;
 	struct v4l2_format vfmt;
 	struct media_pad pad;
+	struct v4l2_isp v4l2_isp;
 
 	struct mutex lock; /* Protects vb2_q, vdev */
 	struct c3_isp_device *isp;
diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
index ae0777a20bdaff822657c310e20b2011fc1e8ff2..25f6a7d9bad9d61d641690f43faceaae0f938da5 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
@@ -883,6 +883,16 @@ int c3_isp_params_register(struct c3_isp_device *isp)
 	params->vfmt.fmt.meta.dataformat = V4L2_META_FMT_C3ISP_PARAMS;
 	params->vfmt.fmt.meta.buffersize = sizeof(struct c3_isp_params_cfg);
 	params->isp = isp;
+
+	params->v4l2_isp.dev = isp->dev;
+	params->v4l2_isp.params.max_size = sizeof(struct c3_isp_params_cfg);
+	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(c3_isp_params_block_types_info);
+	params->v4l2_isp.params.types_info = c3_isp_params_block_types_info;
+
+	ret = v4l2_isp_validate(&params->v4l2_isp);
+	if (ret)
+		return ret;
+
 	INIT_LIST_HEAD(&params->pending);
 	spin_lock_init(&params->buff_lock);
 	mutex_init(&params->lock);
diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-common.h b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
index 50f2b7a85f62cc911b45c2c7c1a6b43f0118f070..2321bca75772880039d826217e72df704d0a44f1 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-common.h
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
@@ -200,6 +200,7 @@ struct mali_c55_stats {
 
 struct mali_c55_params {
 	struct mali_c55 *mali_c55;
+	struct v4l2_isp v4l2_isp;
 	struct video_device vdev;
 	struct vb2_queue queue;
 	struct media_pad pad;
diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
index 4c358cd9460a5d0f3bd619a5bdff38b02ceee1bf..6fb3d8f537bc53fbe2d734aa10af0c9246066d3b 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
@@ -1014,6 +1014,15 @@ int mali_c55_register_params(struct mali_c55 *mali_c55)
 	struct vb2_queue *vb2q = &params->queue;
 	int ret;
 
+	params->v4l2_isp.dev = mali_c55->dev;
+	params->v4l2_isp.params.max_size = v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE);
+	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(mali_c55_params_block_types_info);
+	params->v4l2_isp.params.types_info = mali_c55_params_block_types_info;
+
+	ret = v4l2_isp_validate(&params->v4l2_isp);
+	if (ret)
+		return ret;
+
 	mutex_init(&params->lock);
 	INIT_LIST_HEAD(&params->buffers.queue);
 	spin_lock_init(&params->buffers.lock);
diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
index e8d27cef8832af247579b39aec15cbf2b67f09a4..9576705b286716736e1ce5e54bffd55c3122a0c9 100644
--- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
+++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
@@ -39,6 +39,16 @@ rppx1_ext_params_blocks_info[] = {
 	RPPX1_PARAMS_BLOCK_INFO(GA_MV, ga),
 };
 
+int rppx1_params_init(struct rppx1 *rpp)
+{
+	rpp->isp.dev = rpp->dev;
+	rpp->isp.params.max_size = v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE);
+	rpp->isp.params.num_block_types = ARRAY_SIZE(rppx1_ext_params_blocks_info);
+	rpp->isp.params.types_info = rppx1_ext_params_blocks_info;
+
+	return v4l2_isp_validate(&rpp->isp);
+}
+
 int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 		 rppx1_reg_write write, void *priv)
 {
diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.c b/drivers/media/platform/dreamchip/rppx1/rppx1.c
index a3c923a57d922f85d8a04adb5b68322849683fc8..ddb2c74edde7498e0cf997dd446291281781e8c5 100644
--- a/drivers/media/platform/dreamchip/rppx1/rppx1.c
+++ b/drivers/media/platform/dreamchip/rppx1/rppx1.c
@@ -61,6 +61,7 @@ EXPORT_SYMBOL_GPL(rppx1_destroy);
 struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
 {
 	struct rppx1 *rpp;
+	int ret;
 	u32 reg;
 
 	/* Allocate library structure */
@@ -71,6 +72,13 @@ struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
 	rpp->base = base;
 	rpp->dev = dev;
 
+	ret = rppx1_params_init(rpp);
+	if (ret) {
+		dev_err(dev, "failed to initialise V4L2 ISP\n");
+		rppx1_destroy(rpp);
+		return NULL;
+	}
+
 	/* Check communication with RPP and verify it truly is a X1. */
 	reg = rppx1_read(rpp, RPPX1_RPP_HDRREGS_VERSION_REG);
 	if (reg != 3) {
diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.h b/drivers/media/platform/dreamchip/rppx1/rppx1.h
index 825499f8f709ce0d94ce9161bcd7d8cf02ce7095..24b78afdd6be07643b00581c31829c065d0b9fbe 100644
--- a/drivers/media/platform/dreamchip/rppx1/rppx1.h
+++ b/drivers/media/platform/dreamchip/rppx1/rppx1.h
@@ -11,6 +11,8 @@
 #include <linux/device.h>
 #include <linux/types.h>
 
+#include <media/v4l2-isp.h>
+
 #include "rpp_module.h"
 
 /* RPP_HDR Base Addresses */
@@ -189,9 +191,12 @@ struct rppx1 {
 
 	struct rpp_module rmap;
 	struct rpp_module rmapmeas;
+
+	struct v4l2_isp isp;
 };
 
 void rppx1_write(struct rppx1 *rpp, u32 offset, u32 value);
 u32 rppx1_read(struct rppx1 *rpp, u32 offset);
+int rppx1_params_init(struct rppx1 *rpp);
 
 #endif /* __MEDIA_RPPX1_H__ */
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
index 94f03310e92f110062313bf2a34afb0692d9122c..2e75372727a86dbffcfaa0666e02e201ef260395 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
@@ -19,6 +19,7 @@
 #include <media/media-entity.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
+#include <media/v4l2-isp.h>
 #include <media/videobuf2-v4l2.h>
 
 #include "rkisp1-regs.h"
@@ -410,6 +411,7 @@ struct rkisp1_params_ops {
  * @buf.curr:		pointer to the current rkisp1_params_buffer
  * @config_lock:	locks the buffer list 'params'
  * @params:		queue of rkisp1_buffer
+ * @v4l2_isp:		pointer to the v4l2-isp central struct
  * @metafmt		the currently enabled metadata format
  * @quantization:	the quantization configured on the isp's src pad
  * @ycbcr_encoding	the YCbCr encoding
@@ -428,6 +430,7 @@ struct rkisp1_params {
 	} buf;
 
 	struct v4l2_ctrl_handler ctrls;
+	struct v4l2_isp v4l2_isp;
 
 	const struct v4l2_meta_format *metafmt;
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index f440e15afc74c029510e0777a9ec2f6ea4d5be88..756332d8bd154c3175ad5d563f6e5cf615f42499 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2887,6 +2887,15 @@ int rkisp1_params_register(struct rkisp1_device *rkisp1)
 	int ret;
 
 	params->rkisp1 = rkisp1;
+	params->v4l2_isp.dev = rkisp1->dev;
+	params->v4l2_isp.params.max_size = sizeof(struct rkisp1_ext_params_cfg);
+	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(rkisp1_ext_params_block_types_info);
+	params->v4l2_isp.params.types_info = rkisp1_ext_params_block_types_info;
+
+	ret = v4l2_isp_validate(&params->v4l2_isp);
+	if (ret)
+		return ret;
+
 	mutex_init(&node->vlock);
 	INIT_LIST_HEAD(&params->buf.queue);
 	spin_lock_init(&params->buf.lock);

-- 
2.43.0

