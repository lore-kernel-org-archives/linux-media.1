Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586014;
	b=HJ8bCBarb2BuNfoCG/dAkQ9J2+Sd12XOvXd3zmd49GMn4EeWGYUeiolfZaop+shNqNPt
	 7+xkUrbSnIcaohwliswNbhgBpVLd+pyI/ecFgNsbj/Or4IUSdzl892VcYo+evzijgOsWc
	 PKLgDH5it3KuKu9Su7x3HMjEhWtN6dmDDUwtQyoj7cVQAVkJX/fYRWb1eFkTRZRwIbLk9
	 rRIqd+Qeg9K7GNWprtI7d3Q8x0Y7nj9tEVJUUqsy00sgFHtSNJyBcaT8sJk7k5PyFUzDV
	 tEJ9RALmuMr+8CJmUFhlDf6LPOoUAo9FCgv2Ip4YZaqZ0e1cucazAw0lDHk0QpGCIhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586014;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oT0MwW5puc/iWqflB6+to5zgXTT0co116m4ElxQ3Tb0=;
	b=NPSNNx03vZEQCcXMu764jTb2eymvillQU+Zo3e5OPpUGEdQF0svhZbR2kEDDiVnoFB8X
	 OZRVCq+sH8BbctXr0Wa7lSNK6Kqa32dTVoLdnSfFxrffxuOKAihVHAxG9KXNg7TesLScK
	 PoTqHRYyGtm3PY6o+tBTiReaAcEvkKDc4eSpw5O7leN7CAxbchiqYTNngbYPOPO+MOQMS
	 DYdgd+AeOy9aU/EJatnpPObyLNFSlP/HyyklEwlb1ZODl/NoRzc3KKdRkA2B7o2WPDCSj
	 nA7P7uRGSx8LDko+dlpqR6ynCYjbnIhfLZcX7B88b8j1Vm6pB0Lp+ZZPLhCwa62gTAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IOkJS4wS;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B652F606A683;
	Fri, 18 Dec 2026 09:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B652F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=IOkJS4wS
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 2DD8B1F39;
	Fri, 18 Dec 2026 10:23:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797585837;
	bh=z2RFIP4Wc7Vitbm3zOkK1nNOOLdZjXvRLKqytRnyYFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=IOkJS4wSkNj+BYK7iJuaV6YVtSafxfR3FTxET8DX5P++fwy/uxUnCRjUHFBGxYpXE
	 iKqrDTACLdM08QDy9eESyD6TUCuJ/xJozgWU+nA0QqAhF2hezRT56sSwb8jxWRs8L/
	 +mV7uwfGxqHRif7sbM2DEIAZ99PoZ6rvFqel5cLI=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Fri, 18 Dec 2026 09:26:23 +0000
Subject: [PATCH v2 6/7] media: v4l2-isp: Introduce "reset buffer" concept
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
Message-Id: <20261218-v4l2-isp-resume-v2-6-f0b5fb6c22ca@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8087;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=z2RFIP4Wc7Vitbm3zOkK1nNOOLdZjXvRLKqytRnyYFY=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJPxS8PdMIbhwzj6BXCm9mJWU0BahONimpuzhh
 nmFUQBMmNWJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayT8UgAKCRDISVd6bEV1
 Msy1D/4qlCLM/9OZReMTADWXmkMSKp+01eduzFpsOBPJdeZhUmBQU5bxvHaoahLq+mSTRHLW9Y/
 ggBURBH1ZNsh9kAcT4c6F4/yyIawOxoSwlDySI4TiEoLXSMKxunLPYos4vrAs3z0oE+qSvpt/wK
 vb9+5lpsPiRwTxsZi4oqX4/ukdKZb2Pjf83ivQ0TzdFezG8pL0d+0o7YXv0wlqwrDx7MxH/oYwY
 2OggzyGCig7NdiI8dGMOcS394mGdV6kVm1zS1kZrSyqe0CmIOtPjDmT69v32MJ+hAB7nO03vCiC
 0lpSxIVkJYmT65pD2QTnXRvifDIwE+LtcGm4RYXWO0TumBQtrwDoSjfNziMJ8jUx1W5eAcxiG5L
 rnsAqu/SZjifJp3HLNXv9CIrC2Ul/BHm+6t/311RaGDNQOoIRXOCVscnS4f1UxXE0WF4umM9MDX
 TWk3BVHGK4g5lgTDhWsy8QJ/nZmQD4rMT+Wf5OsolXP528AggXtATr+aac+hPL4kG0OVhHy0saU
 ik0prdfXYwz4EsMbioyGc9lD2SbtDHANY51qSG6ndFc9+2SFCTy9zrD4rZd8IjRzaSnLKoUGWI4
 pVxMDnVKozj3+xJdhswciitLomT2O1WfsGLtl53cugeuVUxkUxSNACZRcuYAx0A/cRGqJhLR8/3
 HpWWx5xZfX0g99w==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

The extensible parameters format defined in the v4l2-isp framework
is designed to allow userspace to pass a truncated buffer of params
for an ISP, which need not include all of its available configuration
settings. This allows heavy configuration like lens shading tables to
be passed by userspace to the driver a single time, and subsequent
per-frame buffers to be much lighter. This is problematic in the case
of suspend or hibernate and resume, in which scenario the hardware
will lose all settings, but userspace has no way of knowing that they
need to be re-applied.

Introduce the concept of a "reset buffer" to v4l2-isp. When a driver
initialises the reset buffer through the v4l2-isp framework, each
block will be copied to a VB2Q-independent instance of a
v4l2_isp_params_buffer. An existing copy of the same block that was
already written to the reset buffer will be overwritten. This leaves
us with a copy of the last-seen version of each parameters block.

The intention with using the existing v4l2_isp_params_buffer is to
facilitate a driver easily using the normal function to apply a
params buffer to also apply the reset buffer on device reset.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - Dropped the flag to signify that a block should be stored
	  and re-applied. Now all blocks are stored unconditionally
	  provided the reset buffer was initialised. The effect is
	  that the "last seen" version of each block is recorded.
---
 Documentation/userspace-api/media/v4l/v4l2-isp.rst | 19 +++++++
 drivers/media/v4l2-core/v4l2-isp.c                 | 65 ++++++++++++++++++++++
 include/media/v4l2-isp.h                           | 15 +++++
 3 files changed, 99 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/v4l2-isp.rst b/Documentation/userspace-api/media/v4l/v4l2-isp.rst
index 8a3f05b5e85fd335e68e349234e2cfe5e7e83099..6bd72c7741816676d22a3197ae72ae6796973a5f 100644
--- a/Documentation/userspace-api/media/v4l/v4l2-isp.rst
+++ b/Documentation/userspace-api/media/v4l/v4l2-isp.rst
@@ -56,6 +56,25 @@ returns an error.
 Extension to the parameters format can be implemented by adding new blocks
 definition without invalidating the existing ones.
 
+ISP Reset buffers
+-----------------
+The parameters buffer format described by :c:type:`v4l2_isp_params_buffer`
+allows intentionally for userspace to pass a truncated buffer of parameters for
+an ISP which does not need to include all of its available configuration
+settings. This allows heavy configuration like lens shading tables to be passed
+by userspace a single time, and subsequent per-frame buffers to be much lighter.
+
+In the case of a suspend or hibernate action followed by a system resume this
+presents a problem. The hardware will have lost all settings, but userspace has
+no way of knowing that they were lost and need to be re-applied.
+
+The V4L2 ISP framework includes the concept of a "reset buffer". As part of the
+validation process, the framework will store the "last-seen" instance of each
+configuration block type in an instance of v4l2_isp_params_buffer. Drivers can
+then simply re-apply that "reset buffer" using their normal configuration
+function when resuming from hibernation with an active stream
+
+
 ISP statistics
 ==============
 
diff --git a/drivers/media/v4l2-core/v4l2-isp.c b/drivers/media/v4l2-core/v4l2-isp.c
index 925632e1037db18f0948ceb0ce7c652e167516c9..303af7e6be90718212a0534a6a39ef865658d3dc 100644
--- a/drivers/media/v4l2-core/v4l2-isp.c
+++ b/drivers/media/v4l2-core/v4l2-isp.c
@@ -54,6 +54,69 @@ int v4l2_isp_validate(struct v4l2_isp *isp)
 }
 EXPORT_SYMBOL_GPL(v4l2_isp_validate);
 
+int v4l2_isp_params_init_reset_buf(struct v4l2_isp *isp)
+{
+	isp->params.reset_buf = devm_kzalloc(isp->dev, isp->params.max_size,
+					     GFP_KERNEL);
+	if (!isp->params.reset_buf)
+		return -ENOMEM;
+
+	isp->params.reset_buf->version = V4L2_ISP_PARAMS_VERSION_V0;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(v4l2_isp_params_init_reset_buf);
+
+static void v4l2_isp_params_update_reset_buf(struct v4l2_isp *isp,
+					     const struct v4l2_isp_params_block_header *block,
+					     const struct v4l2_isp_params_block_type_info *info)
+{
+	struct v4l2_isp_params_buffer *buffer = isp->params.reset_buf;
+	struct v4l2_isp_params_block_header *new_block;
+	struct v4l2_isp_params_block_header *old_block;
+
+	/*
+	 * If the reset buffer was never initialised then the driver didn't ask
+	 * us to handle this and we can just do nothing.
+	 */
+	if (!buffer) {
+		dev_dbg(isp->dev, "Reset buffer is not initialised\n");
+		return;
+	}
+
+	v4l2_isp_params_for_each_block(buffer, old_block) {
+		if (old_block->type != block->type)
+			continue;
+
+		memcpy(old_block, block, block->size);
+		return;
+	}
+
+	/*
+	 * If we didn't find an existing stored copy for the given block type
+	 * then we simply add it to the end of the array.
+	 */
+	new_block = (struct v4l2_isp_params_block_header *)
+		&buffer->data[buffer->data_size];
+
+	/*
+	 * This looks awkward! We're memcpy()ing with block->size but setting
+	 * new_block->size with info->size. The reason is that the source buffer
+	 * might have only contained the block header rather than a full block.
+	 * In that case, we need to only memcpy() the amount of space that it
+	 * actually used in the source buffer.
+	 *
+	 * In future though userspace might queue a buffer with a full block for
+	 * the same block type. If we only reserved here enough space for the
+	 * header then things would need to be rearranged in the reset buffer.
+	 * Much easier to just reserve enough space for the full block right
+	 * away.
+	 */
+	memcpy(new_block, block, block->size);
+	new_block->size = info->size;
+	buffer->data_size += new_block->size;
+}
+
 int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
 					 struct vb2_buffer *vb)
 {
@@ -170,6 +233,8 @@ int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
 		if (info->block_validate && info->block_validate(dev, block))
 			return -EINVAL;
 
+		v4l2_isp_params_update_reset_buf(isp, block, info);
+
 		block_offset += block->size;
 		buffer_size -= block->size;
 	}
diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
index 5f13651b53d3c06fc676b32826daa68ad77b5cf6..4cd1f088f030e524553f4962c44a398ee27eb4eb 100644
--- a/include/media/v4l2-isp.h
+++ b/include/media/v4l2-isp.h
@@ -72,6 +72,8 @@ struct v4l2_isp_params_block_type_info {
  * @dev: pointer to the &struct device associated with the ISP
  * @params: sub-struct holding data related to the V4L2 ISP parameters
  * @params.types_info: pointer to array of params block information structs
+ * @params.reset_buf: pointer to a buffer containing a copy of any block
+ *		      flagged as needing re-application on device reset
  * @params.num_block_types: number of possible params block types
  * @params.max_size: maximum size in bytes of the data member of
  *		     &struct v4l2_isp_params_buffer
@@ -88,6 +90,7 @@ struct v4l2_isp {
 
 	struct {
 		const struct v4l2_isp_params_block_type_info *types_info;
+		struct v4l2_isp_params_buffer *reset_buf;
 		size_t num_block_types;
 		size_t max_size;
 	} params;
@@ -104,6 +107,18 @@ struct v4l2_isp {
  */
 int v4l2_isp_validate(struct v4l2_isp *isp);
 
+/**
+ * v4l2_isp_params_init_reset_buf - Init a buffer to store device reset data
+ * @isp: pointer to the &struct v4l2_isp to allocate the buffer for
+ *
+ * This function allocates memory for &struct v4l2_isp.params.reset_buf, which
+ * is intended to be populated with the "last seen" copy of each parameter block
+ * queued by userspace.
+ *
+ * @return 0 on success, -ENOMEM on failure
+ */
+int v4l2_isp_params_init_reset_buf(struct v4l2_isp *isp);
+
 /**
  * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
  * @isp: the driver's &struct v4l2_isp pointer

-- 
2.43.0

