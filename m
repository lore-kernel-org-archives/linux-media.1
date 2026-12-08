Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752736;
	b=0ZP6F3TnNEWkLJGOqQilwzYbZIEoY0AaQ5V7s6iLadNWsXQBo2iqgt6ba3cyHF2Cbkdb
	 9ylnQZndnltqsCvKQqEUpbq5+RNNEZ18QbMSuvMyM3URyE8u5n8FkFB3XntUBI27z1Nen
	 pFSOdr7TV+r+QmfFOSREbY8Fzp9J9FCN19a1eIgpgqc3mC+Y4+GZywXMtc6AUKbrTdRVv
	 qMk8d76XRvR2aF5yTLhNGTUpu/pIDq9+eOlpdE5zcjrUSW8rnUElMdW/6D5E6BiB8Lcgb
	 +mzz4adqkmhb2/5F6agXnFyPJmtk6p8dbIDF4+LSE2WWiieyhKLmtBWb13Epb5nJlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752736;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZN6UVLboiHHFYe0ItIScF5IIGIWZtq38PjCl3x28DfY=;
	b=jFMLEDEmo2HvMfMCOMUo2h0b/SYN+VZ4RBebVcPfJ9rgytWEZKe7ZGeuV3jHylvLI33O
	 bAtUBQqXhcZJe/2O822V2sp3PVi8AdgkBHx4668S1zcWk3KehTicfH0nTpkaH3+x1Wto6
	 S7rVUfYu8em8je5y0VkC5nlcbwhFoD5qgFQrNxxa6PrZaT9rTrSnSIu2bUq//2P24aMS8
	 wyVV0bni19sLmNHARlbd8w64SVswQHD5qEiLGJQ6fgadgTwQTK46LeE36JeqYFVIZ8dnN
	 o+thdlJ3vBB+0je71F66ybtds0gIQ8VoGjH8jFOXfRxrGYMJFa0T92jhHUubTk9phUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Bfr7+ktn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C37460A383D;
	Tue,  8 Dec 2026 17:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C37460A383D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Bfr7+ktn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6BA8D1575;
	Tue,  8 Dec 2026 09:58:52 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 715CD3F86F;
	Tue,  8 Dec 2026 09:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752735; bh=9DuPItZUgZADsYxt6Q/8oEDB6B8OPHprgeyOPpe2vjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Bfr7+ktnVLyesjuCzvePNf6eRtrdq/Cbq54mGszJAWHHa+7JGOdr9v26M3/sSriSK
	 8bDj2IboV0GpQjJUsbIXjj4BL7/BbJqSrpVcm0hlX9/araMqUTtmk4YZYVB0C5huVt
	 Ss3sDZywjThe1WTC1bD9VSAnXq3Ug6Wki4qrje+8=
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
Subject: [PATCH v2 23/27] media: mali-vpu: add decoder EOS and DRC handling
Date: Tue,  8 Dec 2026 17:57:36 +0000
Message-ID: <20261208175752.2626037-24-charvi.mehta@arm.com>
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

From: Shobhit Pandey <shobhit.pandey@arm.com>

Add decoder START/STOP command support and propagate EOS through the
firmware protocol. Handle sequence and allocation parameters, queue
flush responses, dynamic resolution changes, and V4L2 EOS/
source-change events.
Track capture reconfiguration state and prevent stale pre-DRC buffers
from being submitted back to firmware.

Mark CAPTURE dimensions as parsed after successfully applying firmware
allocation parameters, so format negotiation uses the parsed dimensions.

Snapshot the CAPTURE format and minimum buffer count at the start of
REQBUFS so both stay stable through allocation. Snapshot the CAPTURE
format for CREATE_BUFS plane-size validation as well.

Queue the EOS event before completing the final CAPTURE buffer so
userspace woken by the LAST buffer can observe the event.

Signed-off-by: Shobhit Pandey <shobhit.pandey@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   |  13 ++
 .../platform/arm/mali-vpu/mali-vpu-dec.c      |  33 ++++
 .../platform/arm/mali-vpu/mali-vpu-dec.h      |   4 +
 .../platform/arm/mali-vpu/mali-vpu-firmware.c | 102 ++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-firmware.h |  38 ++++
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   |  64 +++++++
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 162 +++++++++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  14 +-
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |  43 ++++-
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      |   8 +-
 10 files changed, 460 insertions(+), 21 deletions(-)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
index 767a5d59b7f10..643a217d632e9 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
@@ -207,6 +207,19 @@ int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf)
 
 	port = V4L2_TYPE_IS_OUTPUT(vb2_buf->vb2_queue->type) ? &sess->src_port :
 							       &sess->dst_port;
+
+	/*
+	 * During DRC, curr_fmt already describes the new resolution while
+	 * the active CAPTURE allocation still contains old-resolution buffers.
+	 * Accept requeued old buffers so session_qbuf() can return them without
+	 * submitting them to firmware.
+	 */
+	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
+	    mali_vpu_is_raw_q(sess, vb2_buf->type) &&
+	    port->stream_requested) {
+		return 0;
+	}
+
 	pix_mp = &port->curr_fmt.fmt.pix_mp;
 
 	for (i = 0; i < pix_mp->num_planes; i++) {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
index 75f7372933653..2a77db023ce17 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
@@ -3,6 +3,8 @@
  * Copyright (C) 2026 ARM Limited.
  */
 
+#include <linux/errno.h>
+
 #include "mali-vpu-dec.h"
 #include "mali-vpu-session.h"
 #include "mali-vpu-variant.h"
@@ -15,4 +17,35 @@ void mali_vpu_session_init_dec(struct mali_vpu_session *sess)
 	sess->dst_port.supported_fmts = &variant_fmts->dec_dst_fmts;
 
 	sess->min_buffers_required = 3;	/* For CAPTURE/dst queue */
+	sess->drc_pending	= false;
+}
+
+int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd *cmd)
+{
+	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+	int ret;
+
+	ret = v4l2_m2m_ioctl_try_decoder_cmd(filp, priv, cmd);
+	if (ret)
+		return ret;
+
+	mutex_lock(&sess->vq_lock);
+	mutex_lock(&sess->lock);
+
+	switch (cmd->cmd) {
+	case V4L2_DEC_CMD_STOP:
+		ret = mali_vpu_session_fw_send_eos(sess);
+		break;
+	case V4L2_DEC_CMD_START:
+		vb2_clear_last_buffer_dequeued(v4l2_m2m_get_dst_vq(sess->m2m_ctx));
+		ret = 0;
+		break;
+	default:
+		ret = -EINVAL;
+		break;
+	}
+
+	mutex_unlock(&sess->lock);
+	mutex_unlock(&sess->vq_lock);
+	return ret;
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
index 2514c897587c4..739380918d8bc 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
@@ -6,8 +6,12 @@
 #ifndef __MALI_VPU_DEC_H__
 #define __MALI_VPU_DEC_H__
 
+struct file;
 struct mali_vpu_session;
+struct v4l2_decoder_cmd;
 
 void mali_vpu_session_init_dec(struct mali_vpu_session *sess);
 
+int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd *cmd);
+
 #endif /* __MALI_VPU_DEC_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
index ed7d0bf45ab37..a7c715244f0a7 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
@@ -678,6 +678,43 @@ int mali_vpu_fw_send_state_change(struct mali_vpu_fw *fw, enum mali_vpu_fw_state
 	return ret;
 }
 
+int mali_vpu_fw_send_flush_src(struct mali_vpu_fw *fw)
+{
+	int ret;
+
+	ret = mali_vpu_fw_write_msg(fw, &fw->msg_host, &fw->msg_mve, MVE_REQUEST_CODE_INPUT_FLUSH,
+				    NULL, 0);
+	if (!ret)
+		fw->pending_response_count++;
+
+	return ret;
+}
+
+int mali_vpu_fw_send_flush_dst(struct mali_vpu_fw *fw)
+{
+	int ret;
+
+	ret = mali_vpu_fw_write_msg(fw, &fw->msg_host, &fw->msg_mve, MVE_REQUEST_CODE_OUTPUT_FLUSH,
+				    NULL, 0);
+	if (!ret)
+		fw->pending_response_count++;
+
+	return ret;
+}
+
+int mali_vpu_fw_send_eos(struct mali_vpu_fw *fw)
+{
+	struct mve_buffer_bitstream bs_buffer = {
+		.host_handle        = 0,
+		.bitstream_buf_addr = MVE_MEM_REGION_PROTECTED_ADDR_BEGIN,
+		.bitstream_flags    = MVE_BUFFER_BITSTREAM_FLAG_EOS,
+	};
+
+	return mali_vpu_fw_write_msg(fw, &fw->buf_in_host, &fw->buf_in_mve,
+				     MVE_BUFFER_CODE_BITSTREAM, &bs_buffer,
+				     sizeof(bs_buffer));
+}
+
 static struct mali_vpu_buffer *
 mali_vpu_fw_resolve_returned_buffer(struct mali_vpu_fw *fw,
 				    u64 host_handle,
@@ -709,15 +746,21 @@ mali_vpu_fw_resolve_returned_buffer(struct mali_vpu_fw *fw,
 	return vpu_buf;
 }
 
-static int
-mali_vpu_convert_buffer_frame(struct mali_vpu_fw *fw,
-			      struct mali_vpu_fw_msg *msg,
-			      u32 buf_type,
-			      struct mve_buffer_frame *mve_frame_buf)
+static int mali_vpu_convert_buffer_frame(struct mali_vpu_fw *fw,
+					 struct mali_vpu_fw_msg *msg,
+					 u32 buf_type,
+					 struct mve_buffer_frame *mve_frame_buf)
 {
 	struct mali_vpu_buffer *vpu_buf;
 	unsigned int i;
 
+	/* NULL host handle with the EOS flag denotes a firmware-generated EOS marker. */
+	if (!mve_frame_buf->host_handle &&
+	    mve_frame_buf->frame_flags & MVE_BUFFER_FRAME_FLAG_EOS) {
+		msg->code = MALI_VPU_FW_CODE_EOS;
+		return 0;
+	}
+
 	vpu_buf = mali_vpu_fw_resolve_returned_buffer(fw,
 						      mve_frame_buf->host_handle,
 						      buf_type);
@@ -763,10 +806,18 @@ mali_vpu_convert_buffer_bitstream(struct mali_vpu_fw *fw,
 				  u32 buf_type,
 				  struct mve_buffer_bitstream *mve_stream_buf)
 {
-	struct mali_vpu_buffer *vpu_buf =
-		mali_vpu_fw_resolve_returned_buffer(fw,
-						    mve_stream_buf->host_handle,
-						    buf_type);
+	struct mali_vpu_buffer *vpu_buf;
+
+	/* NULL host handle with the EOS flag denotes a firmware-generated EOS marker. */
+	if (!mve_stream_buf->host_handle &&
+	    mve_stream_buf->bitstream_flags & MVE_BUFFER_BITSTREAM_FLAG_EOS) {
+		msg->code = MALI_VPU_FW_CODE_EOS;
+		return 0;
+	}
+
+	vpu_buf = mali_vpu_fw_resolve_returned_buffer(fw,
+						      mve_stream_buf->host_handle,
+						      buf_type);
 	if (IS_ERR(vpu_buf))
 		return PTR_ERR(vpu_buf);
 
@@ -843,6 +894,8 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 	u16 code;
 	union {
 		struct mve_response_state_change state_change;
+		struct mve_response_frame_alloc_parameters alloc_params;
+		struct mve_response_sequence_parameters seq_params;
 		struct mve_response_error error;
 	} fw_msg = {};
 	size_t size = sizeof(fw_msg);
@@ -913,6 +966,37 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 		ret = mali_vpu_fw_get_buffer(fw, buf_host_page, buf_mve_page, msg,
 					     V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 		break;
+	case MVE_RESPONSE_CODE_FRAME_ALLOC_PARAM:
+		if (size != sizeof(fw_msg.alloc_params))
+			return -EPROTO;
+
+		msg->code = MALI_VPU_FW_CODE_ALLOC_PARAM;
+		msg->data.alloc_params.width = fw_msg.alloc_params.planar_alloc_frame_width;
+		msg->data.alloc_params.height = fw_msg.alloc_params.planar_alloc_frame_height;
+		break;
+	case MVE_RESPONSE_CODE_SEQUENCE_PARAMETERS:
+		if (size != sizeof(fw_msg.seq_params))
+			return -EPROTO;
+
+		msg->code = MALI_VPU_FW_CODE_SEQUENCE_PARAMS;
+		msg->data.seq_params.planar.buffers_min = fw_msg.seq_params.num_buffers_planar;
+		break;
+	case MVE_RESPONSE_CODE_INPUT_FLUSHED:
+		msg->code = MALI_VPU_FW_CODE_INPUT_FLUSH;
+
+		if (fw->pending_response_count == 0)
+			return -EPROTO;
+
+		fw->pending_response_count--;
+		break;
+	case MVE_RESPONSE_CODE_OUTPUT_FLUSHED:
+		msg->code = MALI_VPU_FW_CODE_OUTPUT_FLUSH;
+
+		if (fw->pending_response_count == 0)
+			return -EPROTO;
+
+		fw->pending_response_count--;
+		break;
 	case MVE_RESPONSE_CODE_ERROR: {
 		size_t message_offset = offsetof(struct mve_response_error, message);
 		size_t message_size;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
index 4f91ff26b9afc..43ab3e69266c1 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
@@ -43,6 +43,29 @@ struct mali_vpu_fw_job {
 	unsigned int frames;
 };
 
+/**
+ * struct mali_vpu_fw_seq_param - Sequence parameters.
+ * @planar: Planar output-buffer requirements.
+ * @planar.buffers_min:	Minimum number of planar buffers required.
+ */
+struct mali_vpu_fw_seq_param {
+	struct {
+		u32 buffers_min;
+	} planar;
+};
+
+/**
+ * struct mali_vpu_fw_alloc_param - Allocation parameters
+ * @height: in pixels
+ * @width: in pixels
+ *
+ * Dimensions of the decoded frame buffer
+ */
+struct mali_vpu_fw_alloc_param {
+	u32 height;
+	u32 width;
+};
+
 /**
  * struct mali_vpu_fw_error - Firmware error message.
  * @error_code: What kind of error that was reported.
@@ -73,6 +96,11 @@ struct mali_vpu_fw_error {
  * @MALI_VPU_FW_CODE_STATE_CHANGE: Firmware state-change request or response.
  * @MALI_VPU_FW_CODE_SWITCH_IN: Firmware was booted on a Core in a session.
  * @MALI_VPU_FW_CODE_SWITCH_OUT: The last core in a session was switched out.
+ * @MALI_VPU_FW_CODE_EOS: Firmware returned an end-of-stream marker.
+ * @MALI_VPU_FW_CODE_INPUT_FLUSH: Firmware successfully completed a OUTPUT queue flush.
+ * @MALI_VPU_FW_CODE_OUTPUT_FLUSH: Firmware successfully completed a CAPTURE queue flush.
+ * @MALI_VPU_FW_CODE_SEQUENCE_PARAMS: Firmware reported new sequence parameters.
+ * @MALI_VPU_FW_CODE_ALLOC_PARAM: Firmware reported new frame allocation parameters.
  * @MALI_VPU_FW_CODE_UNKNOWN: Unrecognized firmware message.
  * @MALI_VPU_FW_CODE_MAX: Sentinel marking the end of the message-code enum.
  */
@@ -86,6 +114,11 @@ enum mali_vpu_fw_code {
 	MALI_VPU_FW_CODE_STATE_CHANGE,       /* Driver <-> Firmware. */
 	MALI_VPU_FW_CODE_SWITCH_IN,          /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_SWITCH_OUT,         /* Driver <-> Firmware. */
+	MALI_VPU_FW_CODE_EOS,                /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_INPUT_FLUSH,        /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_OUTPUT_FLUSH,       /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_SEQUENCE_PARAMS,    /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_ALLOC_PARAM,        /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_UNKNOWN,            /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_MAX
 };
@@ -102,6 +135,8 @@ struct mali_vpu_fw_msg {
 		struct mali_vpu_fw_job job;
 		struct mali_vpu_fw_error error;
 		struct mali_vpu_buffer *vpu_buf;
+		struct mali_vpu_fw_alloc_param alloc_params;
+		struct mali_vpu_fw_seq_param seq_params;
 	} data;
 };
 
@@ -214,6 +249,9 @@ int mali_vpu_fw_send_job(struct mali_vpu_fw *fw, u16 cores, u16 frames);
 int mali_vpu_fw_send_buffer(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *fw_msg);
 int mali_vpu_fw_send_ping(struct mali_vpu_fw *fw);
 int mali_vpu_fw_send_state_change(struct mali_vpu_fw *fw, enum mali_vpu_fw_state state);
+int mali_vpu_fw_send_eos(struct mali_vpu_fw *fw);
+int mali_vpu_fw_send_flush_src(struct mali_vpu_fw *fw);
+int mali_vpu_fw_send_flush_dst(struct mali_vpu_fw *fw);
 int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg);
 int mali_vpu_fw_get_region(enum mali_vpu_fw_region region, mali_vpu_mmu_va *begin,
 			   mali_vpu_mmu_va *end);
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
index 8473d15f140a7..dddc3f62b8784 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
@@ -224,6 +224,8 @@ struct mve_msg_header {
 		 */
 		#define MVE_REQUEST_CODE_GO                   (1001) /* no extra data */
 		#define MVE_REQUEST_CODE_STOP                 (1002) /* no extra data */
+		#define MVE_REQUEST_CODE_INPUT_FLUSH          (1003) /* no extra data */
+		#define MVE_REQUEST_CODE_OUTPUT_FLUSH         (1004) /* no extra data */
 		#define MVE_REQUEST_CODE_PING                 (1006) /* no extra data */
 		#define MVE_REQUEST_CODE_JOB                  (1009) /* struct mve_request_job */
 		/*
@@ -240,12 +242,18 @@ struct mve_msg_header {
 		#define MVE_RESPONSE_CODE_INPUT               (2005)
 		/* no extra data, but buffer placed in buffer queue */
 		#define MVE_RESPONSE_CODE_OUTPUT              (2006)
+		#define MVE_RESPONSE_CODE_INPUT_FLUSHED       (2007)
+		#define MVE_RESPONSE_CODE_OUTPUT_FLUSHED      (2008)
 		#define MVE_RESPONSE_CODE_PONG                (2009)
 		/* struct mve_response_error */
 		#define MVE_RESPONSE_CODE_ERROR               (2010)
 		/* struct mve_response_state_change */
 		#define MVE_RESPONSE_CODE_STATE_CHANGE        (2011)
 		#define MVE_RESPONSE_CODE_IDLE                (2013)
+		/* struct mve_response_frame_alloc_parameters */
+		#define MVE_RESPONSE_CODE_FRAME_ALLOC_PARAM   (2014)
+		/* struct mve_response_sequence_parameters */
+		#define MVE_RESPONSE_CODE_SEQUENCE_PARAMETERS (2015)
 
 		/* BUFFERs are sent from host to firmware,
 		 * and then return at some time:
@@ -313,6 +321,62 @@ struct mve_response_job_dequeued {
 	u32 valid_job;
 };
 
+/* Decode only: This message is sent from MVE to the host so that it can
+ * allocate large enough output buffers. Output buffers that are to small
+ * will be returned to the host marked as 'rejected'.
+ */
+struct mve_response_frame_alloc_parameters {
+	/* Please note that the below information is a hint
+	 * for what buffers to allocate, it does not say
+	 * what actual resolution an output picture has.
+	 */
+
+	/* To use if allocating PLANAR YUV output buffers: */
+	u16 planar_alloc_frame_width;
+	u16 planar_alloc_frame_height;
+	u32 afbc_alloc_bytes;
+	u32 afbc_alloc_bytes_downscaled;
+	u16 afbc_width_in_superblocks;
+	u16 afbc_width_in_superblocks_downscaled;
+
+	/* For PLANAR YUV output, every plane's address need to be adjusted to get
+	 * optimal AXI bursts when the pixel data is written, the values below may
+	 * be used to calculate address offsets.
+	 */
+	u16 cropx;
+	u16 cropy;
+
+	u32 mbinfo_alloc_bytes; /* Only for debugging */
+};
+
+/* Decode only: This message is sent from MVE to the host so that it can
+ * allocate suitable output buffers. The needed size of the buffer is sent
+ * in a separate message (above).
+ * When MVE sends the message below, it enters a waiting-state and will not
+ * make any progress until the host sends an output-flush command, upon
+ * which MVE will return all output buffers, followed by a message saying
+ * that the output has been flushed. Only then should the host start
+ * enqueueing new output buffers.
+ */
+struct mve_response_sequence_parameters {
+	/* Other stream parameters affecting buffer allocation,
+	 * any change in these values will trigger a flush.
+	 */
+	u8 interlace;              /* 0 or 1 */
+	u8 chroma_format;
+		#define MVE_CHROMA_FORMAT_MONO (0x0)
+		#define MVE_CHROMA_FORMAT_420  (0x1)
+		#define MVE_CHROMA_FORMAT_422  (0x2)
+		#define MVE_CHROMA_FORMAT_440  (0x3)
+		#define MVE_CHROMA_FORMAT_ARGB (0x4)
+	u8 bitdepth_luma;          /* 8, 9 or 10 */
+	u8 bitdepth_chroma;        /* 8, 9 or 10 */
+	u8 num_buffers_planar;     /* number of planar buffers needed */
+	u8 num_buffers_afbc;
+	u8 range_mapping_enabled;
+	u8 reserved0;
+};
+
 /*
  * Fatal error message from firmware, if sent then no further
  * operation is possible.
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 71e560af88a52..9d4aada0f467e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -9,6 +9,7 @@
 #include <linux/errno.h>
 #include <linux/slab.h>
 #include <linux/string.h>
+#include <media/v4l2-event.h>
 #include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
@@ -78,6 +79,14 @@ static int mali_vpu_set_port_defaults(struct mali_vpu_session *sess)
 					     fmsz->height_default);
 }
 
+static bool mali_vpu_both_queues_streaming(const struct mali_vpu_session *sess)
+{
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(sess->m2m_ctx);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
+
+	return vb2_is_streaming(src_q) && vb2_is_streaming(dst_q);
+}
+
 static bool
 mali_vpu_both_ports_unrequested(struct mali_vpu_session *sess)
 {
@@ -148,6 +157,70 @@ static int mali_vpu_session_fw_send_state(struct mali_vpu_session *sess,
 	return 0;
 }
 
+int mali_vpu_session_fw_send_eos(struct mali_vpu_session *sess)
+{
+	int ret;
+
+	if (sess->error)
+		return sess->error;
+
+	if (!mali_vpu_both_queues_streaming(sess))
+		return -EINVAL;
+
+	ret = mali_vpu_fw_send_eos(&sess->fw);
+	if (ret)
+		return ret;
+
+	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+	return 0;
+}
+
+static int mali_vpu_session_fw_send_flush(struct mali_vpu_session *sess, bool to_src)
+{
+	int ret;
+
+	if (to_src)
+		ret = mali_vpu_fw_send_flush_src(&sess->fw);
+	else
+		ret = mali_vpu_fw_send_flush_dst(&sess->fw);
+
+	if (ret)
+		return ret;
+
+	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+	return 0;
+}
+
+static int mali_vpu_session_send_drc_event(struct mali_vpu_session *sess)
+{
+	const struct v4l2_event event = {
+		.type                 = V4L2_EVENT_SOURCE_CHANGE,
+		.u.src_change.changes = V4L2_EVENT_SRC_CH_RESOLUTION
+	};
+
+	v4l2_event_queue_fh(&sess->fh, &event);
+	return 0;
+}
+
+static int
+mali_vpu_session_update_capture_format(struct mali_vpu_session *sess,
+				       const struct mali_vpu_fw_alloc_param alloc_params)
+{
+	struct v4l2_pix_format_mplane *src = &sess->src_port.curr_fmt.fmt.pix_mp;
+	struct v4l2_pix_format_mplane *dst = &sess->dst_port.curr_fmt.fmt.pix_mp;
+	int ret = 0;
+
+	src->width = alloc_params.width;
+	src->height = alloc_params.height;
+
+	ret = v4l2_fill_pixfmt_mp(dst, dst->pixelformat, alloc_params.width,
+				  alloc_params.height);
+	if (!ret)
+		sess->capture_dims_parsed = true;
+
+	return ret;
+}
+
 static int mali_vpu_buffer_map_fw_region(struct mali_vpu_session *sess,
 					 struct mali_vpu_buffer *vpu_buf)
 {
@@ -340,6 +413,7 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 	struct vb2_v4l2_buffer *vbuf = &vpu_buf->m2m_buf.vb;
 	struct vb2_buffer *vb2_buf = &vbuf->vb2_buf;
 	struct mali_vpu_port *port;
+	bool notify_eos;
 
 	if (vb2_buf->state != VB2_BUF_STATE_ACTIVE) {
 		dev_dbg(sess->vpu_dev->dev,
@@ -361,6 +435,19 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 	else
 		v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
+	/* Queue EOS before making the final CAPTURE buffer readable. */
+	notify_eos = V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
+		     (vbuf->flags & V4L2_BUF_FLAG_LAST) &&
+		     !sess->drc_pending;
+
+	if (notify_eos) {
+		const struct v4l2_event event = {
+			.type = V4L2_EVENT_EOS,
+		};
+
+		v4l2_event_queue_fh(&sess->fh, &event);
+	}
+
 	v4l2_m2m_buf_done(vbuf, state);
 }
 
@@ -392,6 +479,7 @@ static void mali_vpu_session_set_error(struct mali_vpu_session *sess, int error)
 static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 					  const struct mali_vpu_fw_msg *fw_msg)
 {
+	int ret = 0;
 	switch (fw_msg->code) {
 	case MALI_VPU_FW_CODE_ERROR:
 		dev_warn(sess->vpu_dev->dev, "firmware rsp: Error. code=%u, message=%s\n",
@@ -438,6 +526,48 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 	case MALI_VPU_FW_CODE_IDLE:
 		dev_dbg(sess->vpu_dev->dev, "fw entered Idle/sleeping state.\n");
 		return 0;
+	case MALI_VPU_FW_CODE_EOS:
+		/*
+		 * This is driver generated dummy EOS buffer response no action
+		 * required as EOS is handled via buffer flags.
+		 */
+		return 0;
+	case MALI_VPU_FW_CODE_INPUT_FLUSH:
+		/*
+		 * Acknowledge completion of the input flush. No additional session
+		 * state update is required.
+		 */
+		return 0;
+	case MALI_VPU_FW_CODE_OUTPUT_FLUSH:
+		dev_dbg(sess->vpu_dev->dev, "fw rsp: Dst queue flushed\n");
+		if (sess->role == MALI_VPU_DECODER && sess->drc_pending)
+			return mali_vpu_session_send_drc_event(sess);
+
+		return 0;
+	case MALI_VPU_FW_CODE_ALLOC_PARAM:
+		ret = mali_vpu_session_update_capture_format(sess, fw_msg->data.alloc_params);
+		if (!ret)
+			sess->drc_pending = true;
+
+		return ret;
+	case MALI_VPU_FW_CODE_SEQUENCE_PARAMS: {
+		struct vb2_queue *dst_q;
+		u32 buffers_min;
+
+		buffers_min = fw_msg->data.seq_params.planar.buffers_min;
+		dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
+
+		if (!buffers_min || buffers_min > dst_q->max_num_buffers) {
+			dev_err(sess->vpu_dev->dev,
+				"invalid minimum buffer count %u, max is %u\n",
+				buffers_min, dst_q->max_num_buffers);
+			return -EPROTO;
+		}
+
+		sess->min_buffers_required = buffers_min;
+
+		return mali_vpu_session_fw_send_flush(sess, false);
+	}
 	case MALI_VPU_FW_CODE_UNKNOWN:
 	case MALI_VPU_FW_CODE_MAX:
 	default:
@@ -641,6 +771,22 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 	if (sess->error)
 		return sess->error;
 
+	/*
+	 * After SEQUENCE_PARAMS and DRC fw has flushed the destination queue,
+	 * but userspace can briefly requeue one of the returned buffer before
+	 * it tears down the old destination buffer allocation with REQBUF(0).
+	 * Do not give the requeued buffer back to fw as it belongs to pre DRC
+	 * allocation which will be unmapped immediately afterwards.
+	 */
+	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
+	    mali_vpu_is_raw_q(sess, vb2_buf->type) &&
+	    port->stream_requested) {
+		v4l2_buf->flags |= V4L2_BUF_FLAG_LAST;
+		mali_vpu_session_buffer_done(sess, vpu_buf, VB2_BUF_STATE_DONE);
+
+		return 0;
+	}
+
 	if (!port->stream_requested ||
 	    !mali_vpu_session_can_stream(sess) ||
 	    sess->fw_state != MALI_VPU_FW_STATE_RUNNING) {
@@ -779,6 +925,9 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 		}
 	}
 
+	if (sess->role == MALI_VPU_DECODER && mali_vpu_is_raw_q(sess, type))
+		sess->drc_pending = false;
+
 	port->sequence = 0;
 
 	return 0;
@@ -809,7 +958,8 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 	    !sess->sched_sess.lsid)
 		return 0;
 
-	if (mali_vpu_is_raw_q(sess, type)) {
+	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
+	    mali_vpu_is_raw_q(sess, type)) {
 		ret = mali_vpu_session_wait_pending(sess);
 		if (ret)
 			goto err_session;
@@ -821,7 +971,15 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 	if (ret)
 		goto err_session;
 
-	return mali_vpu_session_wait_pending(sess);
+	ret = mali_vpu_session_fw_send_flush(sess, V4L2_TYPE_IS_OUTPUT(type));
+	if (ret)
+		goto err_session;
+
+	ret = mali_vpu_session_wait_pending(sess);
+	if (ret)
+		goto err_session;
+
+	return 0;
 
 err_session:
 	mali_vpu_session_set_error(sess, ret);
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 7cb59c3a61cae..fb1142f6af50e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -94,19 +94,21 @@ enum mali_vpu_session_fw_bin_state {
  * @src_port: Source (OUTPUT) port for this session.
  * @dst_port: Destination (CAPTURE) port for this session.
  * @capture_dims_parsed: Firmware has supplied the parsed CAPTURE dimensions.
+ * @capture_alloc_fmt: CAPTURE format sampled for buffer allocation.
+ *                     Protected by @vq_lock.
  * @mmu: MMU handle for this session
  * @vq_lock: Serializes per-session queue operations. Shared by both vb2
  *           queues. video_device::lock is unset so sessions can run
  *           independently. Queue ioctls acquire this mutex through the
- *           V4L2 core. S_FMT and the asynchronous firmware-load callback
- *           acquire it explicitly. Acquire this mutex before @lock when
- *           both are needed.
+ *           V4L2 core. S_FMT, DECODER_CMD and the asynchronous firmware-load
+ *           callback acquire it explicitly. Acquire this mutex before
+ *           @lock when both are needed.
  * @lock: Protects session state, including formats, shared with firmware
  *        IRQ work and the control handler. G_FMT and TRY_FMT acquire it
  *        explicitly. Firmware response waits release it so the IRQ worker
  *        can process replies.
  * @min_buffers_required: Latest CAPTURE buffer minimum, protected by
- *                        @lock.
+ *                        @lock. REQBUFS copies it to the vb2 queue.
  * @ts_metadata: OUTPUT metadata indexed by timestamp for CAPTURE propagation.
  * @ts_metadata_idx: Next timestamp metadata slot to use.
  * @ctrl_handler: V4L2 control handler bound to this session.
@@ -123,6 +125,7 @@ enum mali_vpu_session_fw_bin_state {
  * @sched_sess: Scheduler state used to map this session to an LSID.
  * @ncores: Number of cores assigned to this session by scheduler.
  * @error: Fatal session error code.
+ * @drc_pending: Dynamic resolution change is waiting for CAPTURE reconfigure.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
@@ -130,6 +133,7 @@ struct mali_vpu_session {
 	struct mali_vpu_port		src_port;
 	struct mali_vpu_port		dst_port;
 	bool				capture_dims_parsed;
+	struct v4l2_pix_format_mplane	capture_alloc_fmt;
 	struct mali_vpu_mmu		mmu;
 	struct mutex			vq_lock;	/* Serialise queue ioctls */
 	struct mutex			lock;		/* Protects session state */
@@ -154,6 +158,7 @@ struct mali_vpu_session {
 	struct mali_vpu_sched_session	sched_sess;
 	u32				ncores;
 	int				error;
+	bool				drc_pending;
 };
 
 int mali_vpu_session_init(struct mali_vpu_session *sess);
@@ -165,6 +170,7 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 void mali_vpu_session_irq(struct mali_vpu_session *sess);
 int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_buf);
 void mali_vpu_session_reset_ts_metadata(struct mali_vpu_session *sess);
+int mali_vpu_session_fw_send_eos(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
 {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index f69de33da799d..5457b544eb790 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -15,6 +15,7 @@
 #include <media/v4l2-ioctl.h>
 #include <media/v4l2-mem2mem.h>
 
+#include "mali-vpu-dec.h"
 #include "mali-vpu-formats.h"
 #include "mali-vpu-session.h"
 #include "mali-vpu-variant.h"
@@ -306,6 +307,42 @@ static int mali_vpu_s_fmt(struct file *filp, void *fh, struct v4l2_format *fmt)
 	return ret;
 }
 
+static int mali_vpu_reqbufs(struct file *filp, void *fh,
+			    struct v4l2_requestbuffers *req)
+{
+	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+
+	lockdep_assert_held(&sess->vq_lock);
+
+	if (V4L2_TYPE_IS_CAPTURE(req->type) && req->count) {
+		struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
+
+		/* Use the same CAPTURE requirements throughout allocation. */
+		mutex_lock(&sess->lock);
+		dst_q->min_reqbufs_allocation = sess->min_buffers_required;
+		sess->capture_alloc_fmt = sess->dst_port.curr_fmt.fmt.pix_mp;
+		mutex_unlock(&sess->lock);
+	}
+
+	return v4l2_m2m_ioctl_reqbufs(filp, fh, req);
+}
+
+static int mali_vpu_create_bufs(struct file *filp, void *fh,
+				struct v4l2_create_buffers *create)
+{
+	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+
+	lockdep_assert_held(&sess->vq_lock);
+
+	if (V4L2_TYPE_IS_CAPTURE(create->format.type) && create->count) {
+		mutex_lock(&sess->lock);
+		sess->capture_alloc_fmt = sess->dst_port.curr_fmt.fmt.pix_mp;
+		mutex_unlock(&sess->lock);
+	}
+
+	return v4l2_m2m_ioctl_create_bufs(filp, fh, create);
+}
+
 static int mali_vpu_validate_format(struct mali_vpu_session *sess, u32 pixfmt)
 {
 	const struct mali_vpu_format_desc *fmt;
@@ -365,9 +402,9 @@ const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_s_fmt_vid_cap_mplane	= mali_vpu_s_fmt,
 	.vidioc_try_fmt_vid_out_mplane	= mali_vpu_try_fmt,
 	.vidioc_try_fmt_vid_cap_mplane	= mali_vpu_try_fmt,
-	.vidioc_reqbufs			= v4l2_m2m_ioctl_reqbufs,
+	.vidioc_reqbufs			= mali_vpu_reqbufs,
 	.vidioc_querybuf		= v4l2_m2m_ioctl_querybuf,
-	.vidioc_create_bufs		= v4l2_m2m_ioctl_create_bufs,
+	.vidioc_create_bufs		= mali_vpu_create_bufs,
 	.vidioc_prepare_buf		= v4l2_m2m_ioctl_prepare_buf,
 	.vidioc_expbuf			= v4l2_m2m_ioctl_expbuf,
 	.vidioc_qbuf			= v4l2_m2m_ioctl_qbuf,
@@ -378,4 +415,6 @@ const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_unsubscribe_event	= v4l2_event_unsubscribe,
 	.vidioc_streamon		= v4l2_m2m_ioctl_streamon,
 	.vidioc_streamoff		= v4l2_m2m_ioctl_streamoff,
+	.vidioc_decoder_cmd		= mali_vpu_decoder_cmd,
+	.vidioc_try_decoder_cmd		= v4l2_m2m_ioctl_try_decoder_cmd,
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
index 935493e095170..e934574544c02 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
@@ -21,15 +21,15 @@ static int mali_vpu_vb2_queue_setup(struct vb2_queue *q,
 				    struct device *alloc_devs[] __always_unused)
 {
 	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
-	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
-					&sess->src_port :
-					&sess->dst_port;
-	struct v4l2_pix_format_mplane *pix_mp = &port->curr_fmt.fmt.pix_mp;
+	const struct v4l2_pix_format_mplane *pix_mp;
 	u32 i;
 
 	lockdep_assert_held(&sess->vq_lock);
 	guard(mutex)(&sess->lock);
 
+	pix_mp = V4L2_TYPE_IS_CAPTURE(q->type) ?
+		 &sess->capture_alloc_fmt : &sess->src_port.curr_fmt.fmt.pix_mp;
+
 	if (!pix_mp->num_planes || pix_mp->num_planes > MALI_VPU_BUFFER_MAX_PLANES)
 		return -EINVAL;
 
-- 
2.43.0

