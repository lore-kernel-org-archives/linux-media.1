Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586012;
	b=2jw+CctfZ7J0olETd+69Dsi+ma80ps4ztVKRc4Vme43EOsLCpabCNSwxRVaGZs3wZgod
	 fUdiK4A4OkR7VewHOv0+izOVZNTItcV5EMw3/FnphQUDtrqkgzCSjvDskO+kO9znX3m5J
	 mOAYde/Gid95coOV4PbwKBOX3LTVTq3GrbVdHoUHh4lw/smDLc8Kt2eVUkbGiNJdZ5ZMT
	 +qr70Wn1zKCqdGmiAgQU5U/TprrEAdmSyfuGKnewZ+d1zXMrDaIGVFWohOPrnHODUnyRg
	 8avzKoEBFKXPsKLJFhLm/Frv+ySdhefFtDV+bLZhrl1+kik4QY5rV0dUQlMncr+z03g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586012;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qAjxbZOyE7TYExYELNiXXM04Q75P3Rg0OKPwOcu6xh4=;
	b=Fd8qaLbAtstWkHNXOi9Zjf3rM7ruuyL4cw1ROK+wCkg/tPmDmmN9ZsaH7FoJ0MNiDEa7
	 Oix01AheSDz6wjOEKOaEJl7m5MSN9ZdMuCGX3y9owVbC5nnU3JDzmSdBXFnreMbc8eg1g
	 AVA0lzRRBdOkQ2uZ47wtvzUI7WY6Cdi4qw/HbW7qqL/eh1XhiLK5KTJjN5BT4s7n4b0YH
	 Zew1xm0JtUClg8qaoNR78UaSR9QXkk4WLAn5YRhdgkgDPQXiDHlJySmgEfY+mm/8KCVMJ
	 1g+rlrhZ6XkgF7/xf+9N1QW67PH+SQ7VP+9SpchnigxZt1knc3eWfTtXo4KU2DalFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DxmwtJ1D;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82F6606A331;
	Fri, 18 Dec 2026 09:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82F6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DxmwtJ1D
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9CD881CE5;
	Fri, 18 Dec 2026 10:23:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585836;
	bh=83tRbL9cPBVtjjlWtWjm5UxrwZeN43BI4uYdlCdGINY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DxmwtJ1DtJZKOmiAyj025z2FIwmUGJ/KQtItIlZq9HJi4oferAYr5wwFyvSDS0NEN
	 IB0F9k8gP7owbjG+Jq+SNjmaWCGgalbH+fvid5C6sAwRZtse1NiixmVMGmN0IoJNe9
	 swL0ryLmy13jBxlZguuWhIrouckVKyySHA0SLaSs=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:21 +0000
Subject: [PATCH v2 4/7] media: v4l2-isp: Use centrally-held data in
 framework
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
Message-Id: <20261218-v4l2-isp-resume-v2-4-f0b5fb6c22ca@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10537;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=83tRbL9cPBVtjjlWtWjm5UxrwZeN43BI4uYdlCdGINY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxR+i2yxne63LJZxdboNGViOymPwomkqWDP/
 E6Kzfgu+laJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8UQAKCRDISVd6bEV1
 MoYsEACM8xBEzqePz8yD3467fg9MaYQV3c1bCjXFd85WO/tKrZo+CNsQHvAMTdk3OFLEE/QmWrC
 Wm9A3NOQNGkNzoGCInD2MN17MDauX2AiGWNYwlA3yv490bt7eS1dPRi0kT1QXByleq51HbBc4X3
 akhpPqv3Iq1Aim0zyzF2kZE4CkDpVx9BLFPA6pofJZUeS2E2nsgDiupb8qOXyJTn9qenkuGJdVT
 xX2kFeyckD6FjCqGhic6Y5dOQfRMJ0Bjd/0NyO+9yiBncKyLNoG29Q2gYihlMRV2Z1kPq/cvAYi
 Qa5qF7hQNrqCcBMVVI2sQJSrbmWsLv73/FM4PJMsj518Y06MA3NfgTJY09+oJYaCrO006QZHZr8
 Wx0Xt70HXskwA6KiRK2f0ODDCf8X9nGb3J0ogWCux0EGfSosdWfoM9XiaoLJwuybep8gE+bDCAd
 9oF+euha8uAwGg6tmslUe3IesSgzrfi6SiikS/NV925l8p3LGwvcQZMEb+P8Xiii1z/85Ip+ecW
 MZ//ul56AySePAvjprtUkqdEaPkcW+5Cq4BPTfb3g+E8zqrI6JsYvHUs235fpR/Skrr9P1IZfGr
 5uRGt4YgM9/2EEP23vtCNIIu0GlbR4RF7oC1GmrotHchBPoHmkAs3cDzrhijUu1guW3bxxKWeOu
 uameqaLj4aIv1JA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Update the framework's APIs to use the centrally held data rather
than require users to pass data in to each function call.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c |  9 +++------
 drivers/media/platform/arm/mali-c55/mali-c55-params.c |  8 ++------
 drivers/media/platform/dreamchip/rppx1/rpp_params.c   |  7 ++-----
 .../media/platform/rockchip/rkisp1/rkisp1-params.c    |  9 +++------
 drivers/media/v4l2-core/v4l2-isp.c                    | 19 +++++++++----------
 include/media/v4l2-isp.h                              | 18 ++++++------------
 6 files changed, 25 insertions(+), 45 deletions(-)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
index 25f6a7d9bad9d61d641690f43faceaae0f938da5..f0b330520f97ad3bb701de3aed35670158508829 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
@@ -809,8 +809,7 @@ static int c3_isp_params_vb2_buf_prepare(struct vb2_buffer *vb)
 	struct c3_isp_params_cfg *cfg = buf->cfg;
 	int ret;
 
-	ret = v4l2_isp_params_validate_buffer_size(params->isp->dev, vb,
-						   params->vfmt.fmt.meta.buffersize);
+	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
 	if (ret)
 		return ret;
 
@@ -820,10 +819,8 @@ static int c3_isp_params_vb2_buf_prepare(struct vb2_buffer *vb)
 	 */
 	memcpy(cfg, usr_cfg, payload_size);
 
-	return v4l2_isp_params_validate_buffer(params->isp->dev, vb,
-					(struct v4l2_isp_params_buffer *)cfg,
-					c3_isp_params_block_types_info,
-					ARRAY_SIZE(c3_isp_params_block_types_info));
+	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb,
+					(struct v4l2_isp_params_buffer *)cfg);
 }
 
 static int c3_isp_params_vb2_buf_init(struct vb2_buffer *vb)
diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
index 6fb3d8f537bc53fbe2d734aa10af0c9246066d3b..07e02ca4daec025fd014d798da2684c729ffc18a 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
@@ -707,14 +707,12 @@ static int mali_c55_params_buf_prepare(struct vb2_buffer *vb)
 	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
 	struct mali_c55_params_buf *buf = to_mali_c55_params_buf(vbuf);
 	struct v4l2_isp_params_buffer *config = vb2_plane_vaddr(vb, 0);
-	struct mali_c55 *mali_c55 = params->mali_c55;
 	int ret;
 
 	if (!config)
 		return -EFAULT;
 
-	ret = v4l2_isp_params_validate_buffer_size(mali_c55->dev, vb,
-			v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE));
+	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
 	if (ret)
 		return ret;
 
@@ -726,9 +724,7 @@ static int mali_c55_params_buf_prepare(struct vb2_buffer *vb)
 
 	memcpy(buf->config, config, v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE));
 
-	return v4l2_isp_params_validate_buffer(mali_c55->dev, vb, buf->config,
-					       mali_c55_params_block_types_info,
-					       ARRAY_SIZE(mali_c55_params_block_types_info));
+	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb, buf->config);
 }
 
 static void mali_c55_params_buf_queue(struct vb2_buffer *vb)
diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
index 9576705b286716736e1ce5e54bffd55c3122a0c9..1e6758462127bfd72b580dc76d2b20cd085d906f 100644
--- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
+++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
@@ -57,16 +57,13 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
 	size_t block_offset;
 	int ret;
 
-	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb,
-				v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE));
+	ret = v4l2_isp_params_validate_buffer_size(&rpp->isp, vb);
 	if (ret)
 		return ret;
 
 	cfg = vb2_plane_vaddr(&vbuf->vb2_buf, 0);
 
-	ret = v4l2_isp_params_validate_buffer(rpp->dev, vb, cfg,
-					      rppx1_ext_params_blocks_info,
-					      ARRAY_SIZE(rppx1_ext_params_blocks_info));
+	ret = v4l2_isp_params_validate_buffer(&rpp->isp, vb, cfg);
 	if (ret)
 		return ret;
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 756332d8bd154c3175ad5d563f6e5cf615f42499..8974c520d1879f3f0f642819a41984f6ac3ee01d 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2735,8 +2735,7 @@ static int rkisp1_params_prepare_ext_params(struct rkisp1_params *params,
 		vb2_plane_vaddr(&vbuf->vb2_buf, 0);
 	int ret;
 
-	ret = v4l2_isp_params_validate_buffer_size(params->rkisp1->dev, vb,
-						   params->metafmt->buffersize);
+	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
 	if (ret)
 		return ret;
 
@@ -2746,10 +2745,8 @@ static int rkisp1_params_prepare_ext_params(struct rkisp1_params *params,
 	 */
 	memcpy(cfg, usr_cfg, payload_size);
 
-	return v4l2_isp_params_validate_buffer(params->rkisp1->dev, vb,
-				(struct v4l2_isp_params_buffer *)cfg,
-				rkisp1_ext_params_block_types_info,
-				ARRAY_SIZE(rkisp1_ext_params_block_types_info));
+	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb,
+				(struct v4l2_isp_params_buffer *)cfg);
 }
 
 static int rkisp1_params_vb2_buf_prepare(struct vb2_buffer *vb)
diff --git a/drivers/media/v4l2-core/v4l2-isp.c b/drivers/media/v4l2-core/v4l2-isp.c
index a979c0690d19d9956a45657561b510546b3aa8c2..925632e1037db18f0948ceb0ce7c652e167516c9 100644
--- a/drivers/media/v4l2-core/v4l2-isp.c
+++ b/drivers/media/v4l2-core/v4l2-isp.c
@@ -54,15 +54,15 @@ int v4l2_isp_validate(struct v4l2_isp *isp)
 }
 EXPORT_SYMBOL_GPL(v4l2_isp_validate);
 
-int v4l2_isp_params_validate_buffer_size(struct device *dev,
-					 struct vb2_buffer *vb,
-					 size_t max_size)
+int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
+					 struct vb2_buffer *vb)
 {
 	size_t header_size = offsetof(struct v4l2_isp_params_buffer, data);
 	size_t payload_size = vb2_get_plane_payload(vb, 0);
+	struct device *dev = isp->dev;
 
 	/* Payload size can't be greater than the destination buffer size */
-	if (payload_size > max_size) {
+	if (payload_size > isp->params.max_size) {
 		dev_dbg(dev, "Payload size is too large: %zu\n", payload_size);
 		return -EINVAL;
 	}
@@ -77,13 +77,12 @@ int v4l2_isp_params_validate_buffer_size(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(v4l2_isp_params_validate_buffer_size);
 
-int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
-				    const struct v4l2_isp_params_buffer *buffer,
-				    const struct v4l2_isp_params_block_type_info *type_info,
-				    size_t num_block_types)
+int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
+				    const struct v4l2_isp_params_buffer *buffer)
 {
 	size_t header_size = offsetof(struct v4l2_isp_params_buffer, data);
 	size_t payload_size = vb2_get_plane_payload(vb, 0);
+	struct device *dev = isp->dev;
 	size_t block_offset = 0;
 	size_t buffer_size;
 
@@ -118,7 +117,7 @@ int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
 		block = (const struct v4l2_isp_params_block_header *)
 			(buffer->data + block_offset);
 
-		if (block->type >= num_block_types) {
+		if (block->type >= isp->params.num_block_types) {
 			dev_dbg(dev,
 				"Invalid block type %u at offset %zu\n",
 				block->type, block_offset);
@@ -147,7 +146,7 @@ int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
 		 * with data that a later kernel, once it implements the type,
 		 * would validate and possibly reject.
 		 */
-		info = &type_info[block->type];
+		info = &isp->params.types_info[block->type];
 		if (!info->size) {
 			dev_dbg(dev, "Unsupported block type %u at offset %zu\n",
 				block->type, block_offset);
diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
index dc3e612ef79ea510ec1535f483fc16c6ec3d4569..b758d9b0e7f5c29cd8c4197f4a4a86cf3e5334fc 100644
--- a/include/media/v4l2-isp.h
+++ b/include/media/v4l2-isp.h
@@ -91,9 +91,8 @@ int v4l2_isp_validate(struct v4l2_isp *isp);
 
 /**
  * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
- * @dev: the driver's device pointer
+ * @isp: the driver's &struct v4l2_isp pointer
  * @vb: the videobuf2 buffer
- * @max_size: the maximum allowed buffer size
  *
  * This function performs validation of the size of a V4L2 ISP parameters buffer
  * before the driver can access the actual data buffer content.
@@ -106,17 +105,14 @@ int v4l2_isp_validate(struct v4l2_isp *isp);
  * against @max_size and it's validated to be large enough to accommodate at
  * least one ISP configuration block.
  */
-int v4l2_isp_params_validate_buffer_size(struct device *dev,
-					 struct vb2_buffer *vb,
-					 size_t max_size);
+int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
+					 struct vb2_buffer *vb);
 
 /**
  * v4l2_isp_params_validate_buffer - Validate a V4L2 ISP parameters buffer
- * @dev: the driver's device pointer
+ * @isp: the driver's &struct v4l2_isp pointer
  * @vb: the videobuf2 buffer
  * @buffer: the V4L2 ISP parameters buffer
- * @type_info: the array of per-block-type validation info
- * @num_block_types: the number of block types in the type_info array
  *
  * This function completes the validation of a V4L2 ISP parameters buffer,
  * verifying each configuration block correctness before the driver can use
@@ -129,10 +125,8 @@ int v4l2_isp_params_validate_buffer_size(struct device *dev,
  * to prevent userspace from modifying its content after it has been submitted
  * to the driver, and then call this function to complete validation.
  */
-int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
-				    const struct v4l2_isp_params_buffer *buffer,
-				    const struct v4l2_isp_params_block_type_info *type_info,
-				    size_t num_block_types);
+int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
+				    const struct v4l2_isp_params_buffer *buffer);
 
 /**
  * struct v4l2_isp_stats_block_type_info - V4L2 ISP stats per-block-type info

-- 
2.43.0

