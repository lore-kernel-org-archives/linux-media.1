Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752731;
	b=jp6M1oqlWjM6/cZNhWynCMkPWWzcJI5ILwxbgNZjSwzBFly8o9qRJoYvruKXWCVibf8b
	 SnIeAns6/4fScPlRbWq/aLqSSdEnFq6gpwffVQwN+nfXbkKh6OMmBj3ed4s8X/+lwQbfj
	 pYp7FCX5s5r2rOwNV7EmaX8RDaTtvcTIYcgIE7E8gbPjButVlFt2H+0hE8YNhejw98FZF
	 kgXTFMq5K8duIZgbKVaajEBqb7KgVJ4lg23yVearq/ToeQIEetfnxH9aJmrCWb1bCcz8F
	 ey0xZ75CXlOuWWJ3cAOVZWt2NyQxtODAL5hDY9cY7jF3dEIIOUYSbmCv61jaHXrguPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752731;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rWKxuNJx0RqzW0h6o6eddfGYuXWkvpaAzFjMi+Un/xQ=;
	b=PW1mb7ItCObgiC9zLzSEXObOTclmJDoV3g5CHsse5cD7A0ySxI1VMThFMr/82hwwVDGJ
	 McQpSRpTG+n+aNo45A7Youwmkl1XcU4W8jeGsXQnuaZDWfOLsybU8QkGD67Scg/Hduhx0
	 IZxmKHjRYyh/bhUgxnyZ3D0+vlNZQBu5QMkuZcEudjjetMlWX/pSX/uQGAF5PdpGalR/w
	 6/MPLaw848sJAEdLGra74R3hxmnl0HUhaBHiUNdSeoFJTncRzwwhh7wjbkG4ZRIbRAMor
	 dzSeS/2lojPNU2Y1DO1vkcRnCCjd1eeMcGZ9FNsUTEZ2dFjbNbPXTLUb0B353NZ0rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aCWaTiWo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E756606A6B0;
	Tue,  8 Dec 2026 17:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E756606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=aCWaTiWo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 919101476;
	Tue,  8 Dec 2026 09:58:46 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 60AE63F86F;
	Tue,  8 Dec 2026 09:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752729; bh=PhPf2qnId1aTyi8btfS9oHw/J2RjBxZi6cpr2or6XiM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aCWaTiWol//gNM2Fex4MG5SJg/3ETVd5ZyCmmi2aANJMeK0fCll9J66kT0D+IRI4W
	 mcFW+71Nh1nGXePCtUzasg7Y6Phos1MOuvGynLlz4BYtXQwSlOKJp5mzgW7623/2Rp
	 EBVv0NphHsDStllBrVgXwb2xzLVfh8MWfI0xGd4U=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 20/27] media: mali-vpu: handle firmware buffer exchange
Date: Tue,  8 Dec 2026 17:57:33 +0000
Message-ID: <20261208175752.2626037-21-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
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

From: Rath Sankaralingam <rath.sankaralingam@arm.com>

Send queued bitstream and frame buffers to firmware using the v3 buffer
protocol. Populate the buffer descriptors with firmware-visible plane
addresses, allocation and payload sizes, strides, frame dimensions,
formats, flags and user data as appropriate for each buffer type.

Use non-zero buffer IDs to associate firmware responses with tracked
in-flight buffers.

Pass returned metadata to V4L2 and complete the corresponding vb2
buffer. Set LAST on explicit EOS.

Return -EPROTO for a missing buffer ring record and propagate
-EPROTO from deferred submission. Mark unrecognized codes as unknown.

Signed-off-by: Rath Sankaralingam <rath.sankaralingam@arm.com>
Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   | 100 ++++++
 .../platform/arm/mali-vpu/mali-vpu-buffer.h   |  16 +
 .../platform/arm/mali-vpu/mali-vpu-firmware.c | 306 ++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-firmware.h |  10 +
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   | 133 ++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.c  |  50 +++
 6 files changed, 615 insertions(+)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
index be5cb438e6713..15298e5a933b7 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
@@ -54,6 +54,8 @@ int mali_vpu_vb2_buffer_init(struct vb2_buffer *vb2_buf)
 	vpu_buf->dev = sess->vpu_dev->dev;
 	vpu_buf->mmu = &sess->mmu;
 	vpu_buf->nplanes = vb2_buf->num_planes;
+	vpu_buf->field = V4L2_FIELD_NONE;
+	vpu_buf->fw_buffer_id = 0;
 	vpu_buf->attr = MALI_VPU_BUF_ATTR_NONE;
 
 	for (i = 0; i < vb2_buf->num_planes; ++i) {
@@ -76,6 +78,40 @@ bool mali_vpu_is_buffer_mapped(struct mali_vpu_buffer *vpu_buf)
 	return (vpu_buf->planes[0].pages &&  vpu_buf->planes[0].pages->va);
 }
 
+static int mali_vpu_buffer_clear_bytesused(struct mali_vpu_buffer *vpu_buf)
+{
+	struct vb2_buffer *vb2_buf = &vpu_buf->m2m_buf.vb.vb2_buf;
+	u32 i;
+
+	for (i = 0; i < vb2_buf->num_planes; i++) {
+		vb2_set_plane_payload(vb2_buf, i, 0);
+		vb2_buf->planes[i].data_offset = 0;
+	}
+
+	return 0;
+}
+
+static int mali_vpu_buffer_update_bytesused_to_v4l2(struct mali_vpu_buffer *vpu_buf)
+{
+	struct vb2_buffer *vb2_buf = &vpu_buf->m2m_buf.vb.vb2_buf;
+	u32 i;
+
+	if (vpu_buf->nplanes != vb2_buf->num_planes) {
+		dev_dbg(vpu_buf->dev,
+			"mali VPU buf and vb2 buf have different num_planes. vpu_buf=%u vb2_buf=%u.\n",
+			vpu_buf->nplanes, vb2_buf->num_planes);
+		return -EINVAL;
+	}
+
+	for (i = 0; i < vpu_buf->nplanes; i++) {
+		vb2_buf->planes[i].bytesused =
+			vpu_buf->planes[i].payload_size + vpu_buf->planes[i].offset;
+		vb2_buf->planes[i].data_offset = vpu_buf->planes[i].offset;
+	}
+
+	return 0;
+}
+
 static void mali_vpu_buffer_update_flags_from_v4l2(struct vb2_buffer *vb2_buf)
 {
 	struct vb2_v4l2_buffer *v4l2_buf = to_vb2_v4l2_buffer(vb2_buf);
@@ -87,6 +123,25 @@ static void mali_vpu_buffer_update_flags_from_v4l2(struct vb2_buffer *vb2_buf)
 		vpu_buf->flags |= MALI_VPU_BUFFER_EOS;
 }
 
+static void mali_vpu_buffer_update_flags_to_v4l2(struct mali_vpu_buffer *vpu_buf)
+{
+	struct vb2_v4l2_buffer *v4l2_buf = &vpu_buf->m2m_buf.vb;
+
+	v4l2_buf->flags &= ~(V4L2_BUF_FLAG_ERROR |
+			     V4L2_BUF_FLAG_KEYFRAME |
+			     V4L2_BUF_FLAG_LAST);
+
+	if (vpu_buf->flags & MALI_VPU_BUFFER_EOS)
+		v4l2_buf->flags |= V4L2_BUF_FLAG_LAST;
+
+	if (vpu_buf->flags & MALI_VPU_BUFFER_CORRUPT)
+		v4l2_buf->flags |= V4L2_BUF_FLAG_ERROR;
+
+	if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
+	    vpu_buf->flags & MALI_VPU_BUFFER_REJECTED)
+		mali_vpu_buffer_clear_bytesused(vpu_buf);
+}
+
 int mali_vpu_buffer_update_info_from_v4l2(struct vb2_buffer *vb2_buf)
 {
 	struct vb2_v4l2_buffer *v4l2_buf = to_vb2_v4l2_buffer(vb2_buf);
@@ -114,6 +169,30 @@ int mali_vpu_buffer_update_info_from_v4l2(struct vb2_buffer *vb2_buf)
 	return 0;
 }
 
+enum vb2_buffer_state mali_vpu_buffer_update_info_to_v4l2(struct mali_vpu_buffer *vpu_buf)
+{
+	struct vb2_v4l2_buffer *v4l2_buf = &vpu_buf->m2m_buf.vb;
+	struct vb2_buffer *vb2_buf = &v4l2_buf->vb2_buf;
+	int ret;
+
+	vb2_buf->timestamp = vpu_buf->user_data;
+
+	if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type)) {
+		ret = mali_vpu_buffer_update_bytesused_to_v4l2(vpu_buf);
+		if (ret)
+			goto error;
+	}
+
+	mali_vpu_buffer_update_flags_to_v4l2(vpu_buf);
+	if ((v4l2_buf->flags & V4L2_BUF_FLAG_ERROR) != 0)
+		goto error;
+
+	return VB2_BUF_STATE_DONE;
+
+error:
+	return VB2_BUF_STATE_ERROR;
+}
+
 int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf)
 {
 	struct mali_vpu_session *sess = vb2_get_drv_priv(vb2_buf->vb2_queue);
@@ -144,6 +223,20 @@ int mali_vpu_vb2_buffer_out_validate(struct vb2_buffer *vb2_buf)
 	return 0;
 }
 
+mali_vpu_mmu_va mali_vpu_buffer_plane_va(struct mali_vpu_buffer *vpu_buf, u32 plane)
+{
+	struct mali_vpu_buffer_plane *vpu_buf_plane;
+
+	if (plane >= vpu_buf->nplanes)
+		return 0;
+
+	vpu_buf_plane = &vpu_buf->planes[plane];
+	if (!vpu_buf_plane->pages)
+		return 0;
+
+	return vpu_buf_plane->pages->va + vpu_buf_plane->pages->offset;
+}
+
 static int mali_vpu_buffer_plane_map(struct mali_vpu_buffer *vpu_buf, mali_vpu_mmu_va begin,
 				     mali_vpu_mmu_va end, u32 plane)
 {
@@ -255,6 +348,13 @@ int mali_vpu_buffer_set_frame_layout(struct mali_vpu_buffer *vpu_buf)
 
 	pix_mp = &port->curr_fmt.fmt.pix_mp;
 
+	vpu_buf->width = pix_mp->width;
+	vpu_buf->height = pix_mp->height;
+	vpu_buf->field = pix_mp->field;
+	vpu_buf->format = mali_vpu_find_format(sess, pix_mp->pixelformat, vpu_buf->type);
+	if (!vpu_buf->format)
+		return -EINVAL;
+
 	if (vpu_buf->nplanes != pix_mp->num_planes)
 		return -EINVAL;
 
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
index f44f8615245eb..e641f3a6817be 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
@@ -13,6 +13,8 @@
 #define MALI_VPU_BUFFER_MAX_PLANES 3
 
 #define MALI_VPU_BUFFER_EOS                  0x00000001
+#define MALI_VPU_BUFFER_CORRUPT              0x00000004
+#define MALI_VPU_BUFFER_REJECTED             0x00000008
 
 /**
  * enum mali_vpu_buffer_attributes - Buffer submission state.
@@ -44,6 +46,8 @@ struct mali_vpu_buffer_plane {
 	u32 stride;
 };
 
+struct mali_vpu_format_desc;
+
 /**
  * struct mali_vpu_buffer - Buffer descriptor.
  * @m2m_buf: Embedded v4l2-mem2mem buffer.
@@ -53,6 +57,11 @@ struct mali_vpu_buffer_plane {
  * @type: Type of the buffer (output/capture).
  * @user_data: Userdata(timestamp) to be copied to capture buffer.
  * @flags: Buffer Flags.
+ * @width: Frame width in pixels.
+ * @height: Frame height in pixels.
+ * @field: Frame field layout and returned display order.
+ * @fw_buffer_id: Non-zero identifier while registered for firmware submission.
+ * @format: Buffer format.
  * @planes: Array of planes.
  * @attr: Firmware Queuing Status Attribute.
  */
@@ -64,6 +73,11 @@ struct mali_vpu_buffer {
 	u32 type;
 	u64 user_data;
 	u32 flags;
+	u32 width;
+	u32 height;
+	enum v4l2_field field;
+	u32 fw_buffer_id;
+	const struct mali_vpu_format_desc *format;
 	struct mali_vpu_buffer_plane planes[MALI_VPU_BUFFER_MAX_PLANES];
 	enum mali_vpu_buffer_attributes attr;
 };
@@ -84,11 +98,13 @@ int mali_vpu_buffer_map(struct mali_vpu_buffer *vpu_buf, mali_vpu_mmu_va begin,
 			mali_vpu_mmu_va end);
 void mali_vpu_buffer_unmap(struct mali_vpu_buffer *vpu_buf);
 bool mali_vpu_is_buffer_mapped(struct mali_vpu_buffer *vpu_buf);
+mali_vpu_mmu_va mali_vpu_buffer_plane_va(struct mali_vpu_buffer *vpu_buf, u32 plane);
 
 int mali_vpu_buffer_update_info_from_v4l2(struct vb2_buffer *vb2_buf);
 int mali_vpu_buffer_set_plane_payload(struct mali_vpu_buffer *vpu_buf, u32 plane,
 				      u32 bytesused, u32 offset);
 int mali_vpu_buffer_set_frame_layout(struct mali_vpu_buffer *vpu_buf);
 size_t mali_vpu_buffer_plane_size(struct mali_vpu_buffer *vpu_buf, u32 plane);
+enum vb2_buffer_state mali_vpu_buffer_update_info_to_v4l2(struct mali_vpu_buffer *vpu_buf);
 
 #endif /* __MALI_VPU_BUFFER_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
index 38f644054cb7f..ed7d0bf45ab37 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
@@ -13,6 +13,7 @@
 
 #include "mali-vpu-firmware.h"
 #include "mali-vpu-firmware-cache.h"
+#include "mali-vpu-formats.h"
 #include "mali-vpu-mmu.h"
 #include "mali-vpu-protocol-def-v3.h"
 
@@ -370,6 +371,8 @@ int mali_vpu_fw_construct(struct mali_vpu_fw *fw, const struct mali_vpu_fw_bin *
 	fw->dev = dev;
 	fw->mmu = mmu;
 	fw->ncores = ncores;
+	xa_init_flags(&fw->inflight_buffers, XA_FLAGS_ALLOC1);
+	fw->next_buffer_id = 1;
 	hash_init(fw->rpc_mem);
 
 	/* Initialise firmware core and protocol regions */
@@ -401,6 +404,8 @@ void mali_vpu_fw_cleanup(struct mali_vpu_fw *fw)
 	if (!fw)
 		return;
 
+	xa_destroy(&fw->inflight_buffers);
+
 	mali_vpu_fw_unmap_protocol(fw);
 	mali_vpu_fw_unmap_core_regions(fw);
 
@@ -673,6 +678,166 @@ int mali_vpu_fw_send_state_change(struct mali_vpu_fw *fw, enum mali_vpu_fw_state
 	return ret;
 }
 
+static struct mali_vpu_buffer *
+mali_vpu_fw_resolve_returned_buffer(struct mali_vpu_fw *fw,
+				    u64 host_handle,
+				    enum v4l2_buf_type expected_type)
+{
+	struct mali_vpu_buffer *vpu_buf;
+	u32 id;
+
+	if (!host_handle || host_handle > UINT_MAX)
+		return ERR_PTR(-EPROTO);
+
+	id = host_handle;
+
+	vpu_buf = xa_load(&fw->inflight_buffers, id);
+	if (!vpu_buf)
+		return ERR_PTR(-EPROTO);
+
+	if (vpu_buf->fw_buffer_id != id ||
+	    vpu_buf->type != expected_type ||
+	    vpu_buf->attr != MALI_VPU_BUF_ATTR_QUEUED)
+		return ERR_PTR(-EPROTO);
+
+	if (xa_erase(&fw->inflight_buffers, id) != vpu_buf)
+		return ERR_PTR(-EPROTO);
+
+	vpu_buf->fw_buffer_id = 0;
+	vpu_buf->attr = MALI_VPU_BUF_ATTR_NONE;
+
+	return vpu_buf;
+}
+
+static int
+mali_vpu_convert_buffer_frame(struct mali_vpu_fw *fw,
+			      struct mali_vpu_fw_msg *msg,
+			      u32 buf_type,
+			      struct mve_buffer_frame *mve_frame_buf)
+{
+	struct mali_vpu_buffer *vpu_buf;
+	unsigned int i;
+
+	vpu_buf = mali_vpu_fw_resolve_returned_buffer(fw,
+						      mve_frame_buf->host_handle,
+						      buf_type);
+	if (IS_ERR(vpu_buf))
+		return PTR_ERR(vpu_buf);
+
+	msg->code = MALI_VPU_FW_CODE_BUFFER;
+	msg->data.vpu_buf = vpu_buf;
+
+	if (buf_type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) {
+		vpu_buf->width = mve_frame_buf->visible_frame_width;
+		vpu_buf->height = mve_frame_buf->visible_frame_height;
+		vpu_buf->field = V4L2_FIELD_NONE;
+		if (mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_INTERLACE)
+			vpu_buf->field =
+				mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_BOT_FIRST ?
+				V4L2_FIELD_INTERLACED_BT : V4L2_FIELD_INTERLACED_TB;
+
+		if (vpu_buf->width == 0 || vpu_buf->height == 0) {
+			for (i = 0; i < vpu_buf->nplanes; i++)
+				(void)mali_vpu_buffer_set_plane_payload(vpu_buf, i, 0, 0);
+		}
+	}
+
+	vpu_buf->user_data = mve_frame_buf->user_data_tag;
+	vpu_buf->flags = 0;
+
+	if (mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_EOS)
+		vpu_buf->flags |=  MALI_VPU_BUFFER_EOS;
+
+	if (mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_REJECTED)
+		vpu_buf->flags |=  MALI_VPU_BUFFER_REJECTED;
+
+	if (mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_CORRUPT)
+		vpu_buf->flags |=  MALI_VPU_BUFFER_CORRUPT;
+
+	return 0;
+}
+
+static int
+mali_vpu_convert_buffer_bitstream(struct mali_vpu_fw *fw,
+				  struct mali_vpu_fw_msg *msg,
+				  u32 buf_type,
+				  struct mve_buffer_bitstream *mve_stream_buf)
+{
+	struct mali_vpu_buffer *vpu_buf =
+		mali_vpu_fw_resolve_returned_buffer(fw,
+						    mve_stream_buf->host_handle,
+						    buf_type);
+	if (IS_ERR(vpu_buf))
+		return PTR_ERR(vpu_buf);
+
+	msg->code = MALI_VPU_FW_CODE_BUFFER;
+	msg->data.vpu_buf = vpu_buf;
+
+	vpu_buf->user_data = mve_stream_buf->user_data_tag;
+	vpu_buf->flags = 0;
+
+	if (mve_stream_buf->bitstream_flags & MVE_BUFFER_BITSTREAM_FLAG_EOS)
+		vpu_buf->flags |= MALI_VPU_BUFFER_EOS;
+
+	return 0;
+}
+
+static int mali_vpu_fw_get_buffer(struct mali_vpu_fw *fw,
+				  struct mali_vpu_fw_proto_page *buf_host_page,
+				  struct mali_vpu_fw_proto_page *buf_mve_page,
+				  struct mali_vpu_fw_msg *msg, u32 buf_type)
+{
+	u16 code;
+	union {
+		struct mve_buffer_frame frame;
+		struct mve_buffer_bitstream bitstream;
+	} fw_msg;
+	size_t size = sizeof(fw_msg);
+	int ret;
+
+	ret = mali_vpu_fw_read_msg(fw, buf_host_page, buf_mve_page, &code,
+				   &fw_msg, &size);
+	if (ret < 0)
+		return ret;
+
+	/*
+	 * Firmware queues the buffer before sending an INPUT or OUTPUT
+	 * response. The matching buffer ring must contain a record.
+	 */
+	if (!ret)
+		return -EPROTO;
+
+	switch (code) {
+	case MVE_BUFFER_CODE_FRAME:
+		if (size != sizeof(fw_msg.frame) ||
+		    (!fw_msg.frame.host_handle &&
+		     !(fw_msg.frame.frame_flags & MVE_BUFFER_FRAME_FLAG_EOS)))
+			return -EPROTO;
+
+		ret = mali_vpu_convert_buffer_frame(fw, msg, buf_type, &fw_msg.frame);
+		if (ret)
+			return ret;
+		break;
+	case MVE_BUFFER_CODE_BITSTREAM:
+		if (size != sizeof(fw_msg.bitstream) ||
+		    (!fw_msg.bitstream.host_handle &&
+		     !(fw_msg.bitstream.bitstream_flags & MVE_BUFFER_BITSTREAM_FLAG_EOS)))
+			return -EPROTO;
+
+		ret = mali_vpu_convert_buffer_bitstream(fw, msg, buf_type,
+							&fw_msg.bitstream);
+		if (ret)
+			return ret;
+		break;
+	default:
+		dev_dbg(fw->dev, "unknown buf code. code: %u.\n", code);
+		msg->code = MALI_VPU_FW_CODE_UNKNOWN;
+		break;
+	}
+
+	return 1;
+}
+
 int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 {
 	u16 code;
@@ -681,6 +846,8 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 		struct mve_response_error error;
 	} fw_msg = {};
 	size_t size = sizeof(fw_msg);
+	struct mali_vpu_fw_proto_page *buf_host_page;
+	struct mali_vpu_fw_proto_page *buf_mve_page;
 	int ret;
 
 	if (!fw || !msg)
@@ -732,6 +899,20 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 		fw->pending_response_count--;
 		break;
 	}
+	case MVE_RESPONSE_CODE_INPUT:
+		buf_host_page = &fw->buf_in_host;
+		buf_mve_page = &fw->buf_in_mve;
+
+		ret = mali_vpu_fw_get_buffer(fw, buf_host_page, buf_mve_page, msg,
+					     V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
+		break;
+	case MVE_RESPONSE_CODE_OUTPUT:
+		buf_host_page = &fw->buf_out_host;
+		buf_mve_page = &fw->buf_out_mve;
+
+		ret = mali_vpu_fw_get_buffer(fw, buf_host_page, buf_mve_page, msg,
+					     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
+		break;
 	case MVE_RESPONSE_CODE_ERROR: {
 		size_t message_offset = offsetof(struct mve_response_error, message);
 		size_t message_size;
@@ -791,6 +972,131 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 	return ret;
 }
 
+static int mali_vpu_fw_track_buffer(struct mali_vpu_fw *fw,
+				    struct mali_vpu_buffer *vpu_buf)
+{
+	u32 id;
+	int ret;
+
+	if (vpu_buf->fw_buffer_id)
+		return -EBUSY;
+
+	ret = xa_alloc_cyclic(&fw->inflight_buffers, &id, vpu_buf,
+			      XA_LIMIT(1, UINT_MAX),
+			      &fw->next_buffer_id, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	vpu_buf->fw_buffer_id = id;
+
+	return 0;
+}
+
+static void mali_vpu_fw_untrack_buffer(struct mali_vpu_fw *fw,
+				       struct mali_vpu_buffer *vpu_buf)
+{
+	void *entry;
+
+	if (!vpu_buf->fw_buffer_id)
+		return;
+
+	entry = xa_erase(&fw->inflight_buffers, vpu_buf->fw_buffer_id);
+	WARN_ON_ONCE(entry && entry != vpu_buf);
+
+	vpu_buf->fw_buffer_id = 0;
+}
+
+static int mali_vpu_fw_put_buffer_frame(struct mali_vpu_fw *fw,
+					struct mali_vpu_fw_msg *fw_msg,
+					struct mali_vpu_fw_proto_page *host_page,
+					struct mali_vpu_fw_proto_page *mve_page)
+{
+	struct mve_buffer_frame mve_frame_buf = { 0 };
+	struct mali_vpu_buffer *vpu_buf = fw_msg->data.vpu_buf;
+	struct mve_buffer_frame_planar *planar;
+	u32 i;
+
+	mve_frame_buf.host_handle = vpu_buf->fw_buffer_id;
+
+	mve_frame_buf.format = vpu_buf->format->mve_frame_fmt;
+	if (V4L2_FIELD_IS_INTERLACED(vpu_buf->field))
+		mve_frame_buf.frame_flags |= MVE_BUFFER_FRAME_FLAG_INTERLACE;
+	planar = &mve_frame_buf.data.planar;
+
+	for (i = 0; i < vpu_buf->nplanes; i++) {
+		struct mali_vpu_buffer_plane *plane = &vpu_buf->planes[i];
+
+		if (plane->stride > 0)
+			planar->plane_top[i] = mali_vpu_buffer_plane_va(vpu_buf, i);
+
+		planar->stride[i] = plane->stride;
+		if (V4L2_FIELD_IS_INTERLACED(vpu_buf->field)) {
+			/* Interleave the fields, with one frame row between their bases. */
+			planar->plane_bot[i] = planar->plane_top[i] + plane->stride;
+			planar->stride[i] *= 2;
+		}
+		planar->max_frame_width = vpu_buf->width;
+		planar->max_frame_height = vpu_buf->height;
+	}
+
+	return mali_vpu_fw_write_msg(fw, host_page, mve_page, MVE_BUFFER_CODE_FRAME,
+				     &mve_frame_buf, sizeof(mve_frame_buf));
+}
+
+static int mali_vpu_fw_put_buffer_bitstream(struct mali_vpu_fw *fw,
+					    struct mali_vpu_fw_msg *fw_msg,
+					    struct mali_vpu_fw_proto_page *host_page,
+					    struct mali_vpu_fw_proto_page *mve_page)
+{
+	struct mve_buffer_bitstream mve_stream_buf = { 0 };
+	struct mali_vpu_buffer *vpu_buf = fw_msg->data.vpu_buf;
+
+	if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type))
+		mve_stream_buf.bitstream_filled_len = vpu_buf->planes[0].payload_size;
+
+	mve_stream_buf.host_handle = vpu_buf->fw_buffer_id;
+	mve_stream_buf.user_data_tag = vpu_buf->user_data;
+	mve_stream_buf.bitstream_alloc_bytes = mali_vpu_buffer_plane_size(vpu_buf, 0);
+	mve_stream_buf.bitstream_offset = vpu_buf->planes[0].offset;
+	mve_stream_buf.bitstream_buf_addr = mali_vpu_buffer_plane_va(vpu_buf, 0);
+
+	if (vpu_buf->flags & MALI_VPU_BUFFER_EOS)
+		mve_stream_buf.bitstream_flags |= MVE_BUFFER_BITSTREAM_FLAG_EOS;
+
+	return mali_vpu_fw_write_msg(fw, host_page, mve_page, MVE_BUFFER_CODE_BITSTREAM,
+				     &mve_stream_buf, sizeof(mve_stream_buf));
+}
+
+int mali_vpu_fw_send_buffer(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *fw_msg)
+{
+	struct mali_vpu_buffer *vpu_buf = fw_msg->data.vpu_buf;
+	struct mali_vpu_fw_proto_page *host;
+	struct mali_vpu_fw_proto_page *mve;
+	int ret;
+
+	if (V4L2_TYPE_IS_OUTPUT(fw_msg->data.vpu_buf->type)) {
+		host = &fw->buf_in_host;
+		mve = &fw->buf_in_mve;
+	} else {
+		host = &fw->buf_out_host;
+		mve = &fw->buf_out_mve;
+	}
+
+	ret = mali_vpu_fw_track_buffer(fw, vpu_buf);
+	if (ret)
+		return ret;
+
+	if (V4L2_TYPE_IS_OUTPUT(fw_msg->data.vpu_buf->type))
+		ret = mali_vpu_fw_put_buffer_bitstream(fw, fw_msg, host, mve);
+	else
+		ret = mali_vpu_fw_put_buffer_frame(fw, fw_msg, host, mve);
+
+	if (ret)
+		mali_vpu_fw_untrack_buffer(fw, vpu_buf);
+
+	return ret;
+}
+
 static void mali_vpu_fw_dbg_rpc(struct mali_vpu_fw *fw, const char *direction,
 				const struct mve_rpc_communication_area *rpc)
 {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
index 564399bdd7c1e..4f91ff26b9afc 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
@@ -8,7 +8,9 @@
 
 #include <linux/hashtable.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 
+#include "mali-vpu-buffer.h"
 #include "mali-vpu-mmu.h"
 
 #define MALI_VPU_FW_HTABLE_BITS 3
@@ -18,6 +20,8 @@ struct device;
 struct mali_vpu_mmu;
 struct mali_vpu_fw_bin;
 struct mali_vpu_mmu_pages;
+struct mve_buffer_frame;
+struct mve_buffer_bitstream;
 
 /**
  * enum mali_vpu_fw_state - Firmware execution state.
@@ -174,6 +178,9 @@ struct mali_vpu_fw_proto_page {
  * @shared_bss_pages: Shared BSS pages mapped into every core instance.
  * @ncores: Number of firmware core-instance regions constructed.
  * @pending_response_count: Number of requests awaiting a firmware response.
+ * @inflight_buffers: XArray mapping non-zero firmware-visible buffer IDs to
+ *			buffers currently owned by firmware.
+ * @next_buffer_id: Next candidate ID for cyclic buffer-ID allocation.
  * @rpc_mem: Keeps track of RPC allocated memory. Maps MVE virtual address to
  *		'struct mali_vpu_mmu_pages' object.
  */
@@ -194,6 +201,8 @@ struct mali_vpu_fw {
 	struct mali_vpu_mmu_pages *shared_bss_pages;
 	u32 ncores;
 	u32 pending_response_count;
+	struct xarray inflight_buffers;
+	u32 next_buffer_id;
 
 	DECLARE_HASHTABLE(rpc_mem, MALI_VPU_FW_HTABLE_BITS);
 };
@@ -202,6 +211,7 @@ int mali_vpu_fw_construct(struct mali_vpu_fw *fw, const struct mali_vpu_fw_bin *
 			  struct device *dev, struct mali_vpu_mmu *mmu, u32 ncores);
 void mali_vpu_fw_cleanup(struct mali_vpu_fw *fw);
 int mali_vpu_fw_send_job(struct mali_vpu_fw *fw, u16 cores, u16 frames);
+int mali_vpu_fw_send_buffer(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *fw_msg);
 int mali_vpu_fw_send_ping(struct mali_vpu_fw *fw);
 int mali_vpu_fw_send_state_change(struct mali_vpu_fw *fw, enum mali_vpu_fw_state state);
 int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg);
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
index f99677d468a5b..8473d15f140a7 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
@@ -236,6 +236,10 @@ struct mve_msg_header {
 		#define MVE_RESPONSE_CODE_SWITCHED_OUT        (2002)
 		/* struct mve_response_job_dequeued */
 		#define MVE_RESPONSE_CODE_JOB_DEQUEUED        (2004)
+		/* no extra data, but buffer placed in buffer queue */
+		#define MVE_RESPONSE_CODE_INPUT               (2005)
+		/* no extra data, but buffer placed in buffer queue */
+		#define MVE_RESPONSE_CODE_OUTPUT              (2006)
 		#define MVE_RESPONSE_CODE_PONG                (2009)
 		/* struct mve_response_error */
 		#define MVE_RESPONSE_CODE_ERROR               (2010)
@@ -243,6 +247,14 @@ struct mve_msg_header {
 		#define MVE_RESPONSE_CODE_STATE_CHANGE        (2011)
 		#define MVE_RESPONSE_CODE_IDLE                (2013)
 
+		/* BUFFERs are sent from host to firmware,
+		 * and then return at some time:
+		 */
+		/* struct mve_buffer_frame */
+		#define MVE_BUFFER_CODE_FRAME                 (3001)
+		/* struct mve_buffer_bitstream */
+		#define MVE_BUFFER_CODE_BITSTREAM             (3002)
+
 	u16 size; /* size in bytes of trailing data, 0 if none */
 };
 
@@ -342,4 +354,125 @@ struct mve_response_error {
 				(2 << MVE_FORMAT_BF_N) | \
 				(1 << MVE_FORMAT_BF_V))
 
+/*********************************************************************
+ *
+ *   BUFFERs are sent both ways, from host to firmware and back again
+ *
+ *   Each MVE_BUFFER_CODE_ code is followed by one of the structs
+ *   below.
+ *
+ *********************************************************************/
+
+/* Flags in mve_buffer_frame::frame_flags:
+ *                                     Set by whom?    Meaning:
+ *                                     DECODE:
+ * MVE_BUFFER_FRAME_FLAG_INTERLACE      host           Both top and bottom fields are allocated
+ * MVE_BUFFER_FRAME_FLAG_BOT_FIRST      fw             Bottom field should be displayed first
+ *
+ * MVE_BUFFER_FRAME_FLAG_REJECTED       fw             Buffer was too small, host should re-allocate
+ *
+ * MVE_BUFFER_FRAME_FLAG_CORRUPT        fw             Frame contains visual corruption
+ *
+ * MVE_BUFFER_FRAME_FLAG_EOS            fw             This is the last frame in the stream.
+ */
+
+/* mve_buffer_frame_planar stores uncompressed YUV pictures.
+ *       ________________________________________
+ *      |  ^                          |          |  ^
+ *      |<-:--visible_frame_width---->|          |  :
+ *      |  :                          |          |  :
+ *      |  :                          |          |  :
+ *      | visible_frame_height        |          | max_frame_height
+ *      |  :                          |          |  :
+ *      |  :                          |          |  :
+ *      |__v__________________________|          |  :
+ *      |                                        |  :
+ *      |<-------------max_frame_width---------->|  :
+ *      |________________________________________|  v
+ *
+ */
+struct mve_buffer_frame_planar {
+	/* Y,Cb,Cr top field */
+	u32 plane_top[3];
+
+	/* Y,Cb,Cr bottom field (interlace only) */
+	u32 plane_bot[3];
+
+	/* Stride between rows, in bytes */
+	s32 stride[3];
+
+	/* Size of largest frame allowed to put in this buffer */
+	u16 max_frame_width;
+	u16 max_frame_height;
+};
+
+/* mve_buffer_frame stores PLANAR buffer information. */
+struct mve_buffer_frame {
+	/* For identification of the buffer, this is not changed by
+	 * the firmware.
+	 */
+	u64 host_handle;
+
+	/* For matching input buffer with output buffers, the firmware
+	 * copies these values between frame buffers and bitstream buffers.
+	 */
+	u64 user_data_tag;
+
+	/* Frame buffer flags, see commentary above */
+	u32 frame_flags;
+		#define MVE_BUFFER_FRAME_FLAG_INTERLACE		(0x00000001)
+		#define MVE_BUFFER_FRAME_FLAG_BOT_FIRST		(0x00000002)
+		#define MVE_BUFFER_FRAME_FLAG_REJECTED		(0x00001000)
+		#define MVE_BUFFER_FRAME_FLAG_CORRUPT		(0x00002000)
+		#define MVE_BUFFER_FRAME_FLAG_EOS		(0x00010000)
+	/* Height (in luma samples) of visible part of frame,
+	 * may be smaller than allocated frame size.
+	 */
+	u16 visible_frame_height;
+
+	/* Width (in luma samples) of visible part of frame,
+	 * may be smaller than allocated frame size.
+	 */
+	u16 visible_frame_width;
+
+	/* Color format of buffer */
+	u16 format;
+
+	u16 reserved0; /* force 'data' to be 4-byte aligned */
+
+	union {
+		struct mve_buffer_frame_planar planar;
+	} data;
+
+	u32 reserved1; /* force size to be multiple of 8 bytes */
+};
+
+/* The bitstream buffer stores a number of bitstream bytes */
+struct mve_buffer_bitstream {
+	/* For identification of the buffer, this is not changed by
+	 * the firmware.
+	 */
+	u64 host_handle;
+
+	/* For matching input buffer with output buffers, the firmware
+	 * copies these values between frame buffers and bitstream buffers.
+	 */
+	u64 user_data_tag;
+
+	/* BufferFlags */
+	u32 bitstream_flags;
+		#define MVE_BUFFER_BITSTREAM_FLAG_EOS              (0x00000001)
+
+	/* Length of allocated buffer */
+	u32 bitstream_alloc_bytes;
+	/* Byte offset from start to first byte */
+	u32 bitstream_offset;
+	/* Number of bytes in the buffer */
+	u32 bitstream_filled_len;
+	/* Pointer to buffer start */
+	u32 bitstream_buf_addr;
+	/* Pad to force 8-byte alignment */
+	u32 reserved;
+};
+
 #endif /* __MALI_VPU_PROTOCOL_DEF_V3_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index bfa2390c73ad4..b0516a5e37cba 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -167,6 +167,7 @@ static int mali_vpu_buffer_map_fw_region(struct mali_vpu_session *sess,
 static int mali_vpu_queue_buffer(struct mali_vpu_session *sess, struct mali_vpu_buffer *vpu_buf)
 {
 	int ret;
+	struct mali_vpu_fw_msg fw_msg;
 
 	/* Map MMU buffer pages if it is not already mapped */
 	if (!mali_vpu_is_buffer_mapped(vpu_buf)) {
@@ -181,6 +182,13 @@ static int mali_vpu_queue_buffer(struct mali_vpu_session *sess, struct mali_vpu_
 			return ret;
 	}
 
+	/* put buf to fw q */
+	fw_msg.code = MALI_VPU_FW_CODE_BUFFER;
+	fw_msg.data.vpu_buf = vpu_buf;
+	ret = mali_vpu_fw_send_buffer(&sess->fw, &fw_msg);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
@@ -215,6 +223,10 @@ static int mali_vpu_submit_deferred_bufs_for_queue(struct mali_vpu_session *sess
 			continue;
 		}
 
+		/* Propagate an invalid firmware ring index. */
+		if (ret == -EPROTO)
+			return ret;
+
 		vpu_buf->attr = MALI_VPU_BUF_ATTR_NONE;
 		v4l2_m2m_buf_remove_by_buf(q_ctx, &buffer->vb);
 		v4l2_m2m_buf_done(&buffer->vb, VB2_BUF_STATE_ERROR);
@@ -256,6 +268,28 @@ static int mali_vpu_session_sched_activate(struct mali_vpu_session *sess)
 	return mali_vpu_sched_switch_in(&sess->sched_sess, &sess->vpu_dev->sched);
 }
 
+static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
+					 struct mali_vpu_buffer *vpu_buf,
+					 enum vb2_buffer_state state)
+{
+	struct vb2_v4l2_buffer *vbuf = &vpu_buf->m2m_buf.vb;
+	struct vb2_buffer *vb2_buf = &vbuf->vb2_buf;
+
+	if (vb2_buf->state != VB2_BUF_STATE_ACTIVE) {
+		dev_dbg(sess->vpu_dev->dev,
+			"ignore returned buffer. type=%u index=%u vb2_state=%u\n",
+			vpu_buf->type, vb2_buf->index, vb2_buf->state);
+		return;
+	}
+
+	if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type))
+		v4l2_m2m_src_buf_remove_by_buf(sess->m2m_ctx, vbuf);
+	else
+		v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
+
+	v4l2_m2m_buf_done(vbuf, state);
+}
+
 static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 					  const struct mali_vpu_fw_msg *fw_msg)
 {
@@ -270,6 +304,22 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 		 * switch-out scheduling.
 		 */
 		return 0;
+	case MALI_VPU_FW_CODE_BUFFER: {
+		struct mali_vpu_buffer *vpu_buf = fw_msg->data.vpu_buf;
+		enum vb2_buffer_state state;
+
+		dev_dbg(sess->vpu_dev->dev,
+			"firmware rsp: Buffer. type=%u, len=[%u, %u, %u], flags=0x%08x, eos=%u",
+			vpu_buf->type, vpu_buf->planes[0].payload_size,
+			vpu_buf->planes[1].payload_size, vpu_buf->planes[2].payload_size,
+			vpu_buf->flags, (vpu_buf->flags & MALI_VPU_BUFFER_EOS) != 0);
+
+		state = mali_vpu_buffer_update_info_to_v4l2(vpu_buf);
+
+		mali_vpu_session_buffer_done(sess, vpu_buf, state);
+
+		return 0;
+	}
 	case MALI_VPU_FW_CODE_PONG:
 		/* Receiving the responses completes the diagnostic ping. */
 		return 0;
-- 
2.43.0

