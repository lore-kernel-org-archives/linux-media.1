Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752740;
	b=Sgn1W90Ev2RR7e5tYtdaNfubdyVC6TutrWrmDUIqvCcCM7PCVGT4erVOrivD/80mL9fH
	 Y5QxIsKb9oyqNvtAGDFtD4aHAEAaeTHYdITZhP7IeyKSyQm+g6zEMGg9F6ioVegqF2Zq1
	 F3/Ohfiu8bC7uLM1+lQb3sdPB3pM1JXp8PjblFnsnTYIyM8cuAjk+yblgqOwD6ar5nbMj
	 Anp/xm08XRxmr9iuIfsaGvvF4n8cDiCcAXz9NDl7gWandw3z6yaBOuIp4s8yTysDG1MLk
	 rSNy/FxU/KgDCkL+BNuyG7EIlSEDVNA9+ZknG7sv7UFP3MVrx4+mYzsEuBrZfYmdrOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752740;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ckJ3YctwylxJ+kkgP7zYY0gVVCntOmtMQcdUxDxric=;
	b=GrxXgUfHC8k07JimCWHCXaSCDW++XOPJA4b6DK7xqSkgImIK9VdOhMOVtxkobAOtP8cV
	 C+VHj/gLrtdHsOjecYQvjOdphYQ8/fB//+nZQ+19JI+IYO+dNIxHFYW4NbyyCGcuitUCv
	 XvQbl+BDjX1CYzSRMGGN/elF3ahbin/5zxz4jCXFK17zb6koXVmUCD9GmEYwXu9nTSaIn
	 O4YONADWafkXqzSaqRoLJTtsrzqmc69rUZpI3tX/yedE1jt40oXX+Y/+qsyr2zCwuzDsU
	 2zNdqHOV4LbZRUoTW4hi7WuAJpbHe6gNUB6DLn653UYRlGt4Dauv/BbeL+mnAwPPVkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="q4C/I12W";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C355760A262D;
	Tue,  8 Dec 2026 17:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C355760A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q4C/I12W
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 741591477;
	Tue,  8 Dec 2026 09:58:56 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7B8663F86F;
	Tue,  8 Dec 2026 09:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752739; bh=PtgE+WNswYyMeZX3FmCB/qPFiBzhXP19EqGRWWBLhW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=q4C/I12WdIjpWKZBPYkqhneJHYNnhTHWucjxbVDpH1l1chDsOYrMbYNR6n0llyqSb
	 annIBFHsKgv1QfjJSHXpbsjFIq9apdpo01a3a34S1cvIW+ZvftSEC2dIG0iIE80mig
	 Abeeit6mgj1dERju/q4+KpLEW1NDezjZwVhJP+Aw=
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
Subject: [PATCH v2 25/27] media: mali-vpu: handle firmware event responses
Date: Tue,  8 Dec 2026 17:57:38 +0000
Message-ID: <20261208175752.2626037-26-charvi.mehta@arm.com>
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

Add protocol definitions needed to parse firmware event responses.
Report corrupt and unsupported streams, and propagate unsupported-stream
events to the session as -EOPNOTSUPP. Ignore informational events that
require no session action.

Also retain sequence bit-depth and interlace information. Reject non-8-bit
streams and interlaced streams on variants without interlaced support.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-firmware.c | 44 ++++++++++
 .../platform/arm/mali-vpu/mali-vpu-firmware.h | 13 +++
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   | 87 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 23 +++++
 .../arm/mali-vpu/mali-vpu-variant-v76.c       |  1 +
 .../platform/arm/mali-vpu/mali-vpu-variant.h  |  2 +
 6 files changed, 170 insertions(+)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
index 671670f980b53..cf0daa1e8482e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
@@ -925,6 +925,7 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 		struct mve_response_frame_alloc_parameters alloc_params;
 		struct mve_response_sequence_parameters seq_params;
 		struct mve_buffer_param buffer_param;
+		struct mve_response_event event;
 		struct mve_response_error error;
 	} fw_msg = {};
 	size_t size = sizeof(fw_msg);
@@ -1009,6 +1010,9 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 
 		msg->code = MALI_VPU_FW_CODE_SEQUENCE_PARAMS;
 		msg->data.seq_params.planar.buffers_min = fw_msg.seq_params.num_buffers_planar;
+		msg->data.seq_params.bitdepth.luma = fw_msg.seq_params.bitdepth_luma;
+		msg->data.seq_params.bitdepth.chroma = fw_msg.seq_params.bitdepth_chroma;
+		msg->data.seq_params.interlaced = fw_msg.seq_params.interlace;
 		break;
 	case MVE_RESPONSE_CODE_INPUT_FLUSHED:
 		msg->code = MALI_VPU_FW_CODE_INPUT_FLUSH;
@@ -1029,6 +1033,46 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 	case MVE_BUFFER_CODE_PARAM:
 		ret =  mali_vpu_convert_buffer_param(msg, &fw_msg.buffer_param, size);
 		break;
+	case MVE_RESPONSE_CODE_EVENT: {
+		size_t message_offset = offsetof(struct mve_response_event, event_data.message);
+		size_t message_size;
+
+		msg->code = MALI_VPU_FW_CODE_EVENT;
+
+		if (size < sizeof(fw_msg.event.event_code))
+			return -EPROTO;
+
+		switch (fw_msg.event.event_code) {
+		case MVE_EVENT_ERROR_STREAM_CORRUPT:
+			if (size <= message_offset)
+				return -EPROTO;
+
+			message_size = min(size - message_offset,
+					   sizeof(fw_msg.event.event_data.message));
+
+			dev_warn_ratelimited(fw->dev,
+					     "firmware reports corrupt stream: %.*s\n",
+					     (int)message_size,
+					     fw_msg.event.event_data.message);
+
+			break;
+		case MVE_EVENT_ERROR_STREAM_NOT_SUPPORTED:
+			if (size <= message_offset)
+				return -EPROTO;
+
+			message_size = min(size - message_offset,
+					   sizeof(fw_msg.event.event_data.message));
+			dev_warn_ratelimited(fw->dev,
+					     "firmware reports unsupported stream: %.*s\n",
+					     (int)message_size,
+					     fw_msg.event.event_data.message);
+			msg->code = MALI_VPU_FW_CODE_STREAM_NOT_SUPPORTED;
+			break;
+		default:
+			break;
+		}
+		break;
+	}
 	case MVE_RESPONSE_CODE_ERROR: {
 		size_t message_offset = offsetof(struct mve_response_error, message);
 		size_t message_size;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
index 7763dcf30f5d9..6c6a95514864e 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
@@ -45,13 +45,22 @@ struct mali_vpu_fw_job {
 
 /**
  * struct mali_vpu_fw_seq_param - Sequence parameters.
+ * @interlaced: Whether the decoded sequence is interlaced.
  * @planar: Planar output-buffer requirements.
  * @planar.buffers_min:	Minimum number of planar buffers required.
+ * @bitdepth: Decoded luma and chroma bitdepths.
+ * @bitdepth.luma: Decoded luma bitdepth.
+ * @bitdepth.chroma: Decoded chroma bitdepth.
  */
 struct mali_vpu_fw_seq_param {
+	bool interlaced;
 	struct {
 		u32 buffers_min;
 	} planar;
+	struct mali_vpu_fw_bitdepth {
+		u32 chroma;
+		u32 luma;
+	} bitdepth;
 };
 
 /**
@@ -103,6 +112,8 @@ struct mali_vpu_fw_error {
  * @MALI_VPU_FW_CODE_ALLOC_PARAM: Firmware reported new frame allocation parameters.
  * @MALI_VPU_FW_CODE_COLOR_DESC: Firmware reported colour-description metadata.
  * @MALI_VPU_FW_CODE_DPB_HELD_FRAMES: Firmware reported the number of frames held in the DPB.
+ * @MALI_VPU_FW_CODE_STREAM_NOT_SUPPORTED: Firmware rejected the coded stream.
+ * @MALI_VPU_FW_CODE_EVENT: Firmware reported an informational event.
  * @MALI_VPU_FW_CODE_UNKNOWN: Unrecognized firmware message.
  * @MALI_VPU_FW_CODE_MAX: Sentinel marking the end of the message-code enum.
  */
@@ -123,6 +134,8 @@ enum mali_vpu_fw_code {
 	MALI_VPU_FW_CODE_ALLOC_PARAM,        /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_COLOR_DESC,         /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_DPB_HELD_FRAMES,    /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_STREAM_NOT_SUPPORTED, /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_EVENT,              /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_UNKNOWN,            /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_MAX
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
index 67674b67d2d88..340985880e2fe 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
@@ -254,6 +254,8 @@ struct mve_msg_header {
 		#define MVE_RESPONSE_CODE_FRAME_ALLOC_PARAM   (2014)
 		/* struct mve_response_sequence_parameters */
 		#define MVE_RESPONSE_CODE_SEQUENCE_PARAMETERS (2015)
+		/* struct mve_response_event (variable size) */
+		#define MVE_RESPONSE_CODE_EVENT               (2016)
 
 		/* BUFFERs are sent from host to firmware,
 		 * and then return at some time:
@@ -397,6 +399,91 @@ struct mve_response_error {
 	char message[MVE_MAX_ERROR_MESSAGE_SIZE];
 };
 
+/*
+ * Per-frame processing statistics emitted when firmware profiling is
+ * enabled.
+ */
+struct mve_event_processed {
+	u8 pic_format;
+	u8 qp;
+	u8 pad0;
+	u8 pad1;
+	u32 parse_start_time;	/* Timestamp, absolute time */
+	u32 parse_end_time;	/* Timestamp, absolute time */
+	u32 parse_idle_time;	/* Waiting for in/out buffers or available RAM */
+	u32 pipe_start_time;	/* Timestamp */
+	u32 pipe_end_time;	/* Timestamp, end-start = process time. Idle time while in a frame
+				 * is not measured.
+				 */
+	u32 pipe_idle_time;	/* Always 0 in decode, */
+	u32 parser_coreid;	/* Core used to parse this frame */
+	u32 pipe_coreid;	/* Core used to pipe this frame */
+	u32 bitstream_bits;	/* Number of bitstream bits used for this frame. */
+	u32 intermediate_buffer_size;	/* Size of intermediate (mbinfo/residuals) buffer after this
+					 * frame was parsed.
+					 */
+	u32 total_memory_allocated;	/* after the frame was parsed. Including reference frames */
+	u32 bus_read_bytes;		/* bus read bytes */
+	u32 bus_write_bytes;		/* bus written bytes */
+	u32 afbc_bytes;
+	u32 slice0_end_time;		/* Timestamp, absolute time */
+	u32 stream_start_time;		/* Timestamp, absolute stream start time */
+	u32 stream_open_time;		/* Timestamp, absolute stream open time */
+};
+
+/*
+ * Encoder reference-frame metadata emitted when reference-frame exposure
+ * is enabled.
+ */
+struct mve_event_ref_frame {
+	u32 ref_width;		/* Width of display area in luma pixels */
+	u32 ref_height;		/* Height of display area in luma pixels */
+	u32 ref_mb_width;	/* Width in macroblocks */
+	u32 ref_mb_height;	/* Height in macroblocks */
+	u32 ref_left_crop;	/* Left crop in luma pixels */
+	u32 ref_top_crop;	/* Top crop in luma pixels */
+	u32 ref_frame_size;
+	u32 ref_display_order;
+	u32 ref_addr;
+	u16 bit_width;		/* bit width of the YUV either 8 or 10 */
+	u16 tiled_headers;
+};
+
+/*
+ * Trace-buffer allocations emitted by firmware build with event tracing
+ * enabled.
+ */
+struct mve_event_trace_buffers {
+	u16 reserved;
+	u8 num_cores;
+	u8 rasc_mask;
+		#define MVE_MAX_TRACE_BUFFERS 40
+	/* this array will contain one buffer per rasc in rasc_mask per num_core */
+	struct {
+		u32 rasc_addr;	/* rasc address of the buffer */
+		u32 size;	/* size of the buffer in bytes */
+	} buffers[MVE_MAX_TRACE_BUFFERS];
+};
+
+/*
+ * Firmware event response. Profiling and tracing events are informational,
+ * while stream-error events may require host action.
+ */
+struct mve_response_event {
+	u32 event_code;
+		#define MVE_EVENT_ERROR_STREAM_CORRUPT		(1) /* message, text string */
+		#define MVE_EVENT_ERROR_STREAM_NOT_SUPPORTED	(2) /* message, text string */
+		#define MVE_EVENT_PROCESSED			(3) /* struct mve_event_processed */
+		#define MVE_EVENT_REF_FRAME			(4) /* struct mve_event_ref_frame */
+		#define MVE_EVENT_TRACE_BUFFERS			(5)
+	union {
+		struct mve_event_processed event_processed;
+		struct mve_event_ref_frame event_ref_frame;
+		struct mve_event_trace_buffers event_trace_buffers;
+		char message[MVE_MAX_ERROR_MESSAGE_SIZE];
+	} event_data;
+};
+
  #define MVE_CHROMA_FORMAT_420 (0x1)
 
 /* format bitfield: */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index a84a197096ff0..86f89e78bcf40 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -563,6 +563,21 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 		struct vb2_queue *dst_q;
 		u32 buffers_min;
 
+		if (fw_msg->data.seq_params.interlaced &&
+		    !sess->vpu_dev->variant->supports_interlaced) {
+			dev_err(sess->vpu_dev->dev, "interlaced streams are not supported\n");
+			return -EOPNOTSUPP;
+		}
+
+		if (fw_msg->data.seq_params.bitdepth.luma != 8 ||
+		    fw_msg->data.seq_params.bitdepth.chroma != 8) {
+			dev_err(sess->vpu_dev->dev,
+				"bitdepth luma=%u chroma=%u is not supported\n",
+				fw_msg->data.seq_params.bitdepth.luma,
+				fw_msg->data.seq_params.bitdepth.chroma);
+			return -EOPNOTSUPP;
+		}
+
 		buffers_min = fw_msg->data.seq_params.planar.buffers_min;
 		dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
 
@@ -574,9 +589,17 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 		}
 
 		sess->min_buffers_required = buffers_min;
+		sess->dst_port.curr_fmt.fmt.pix_mp.field =
+			fw_msg->data.seq_params.interlaced ?
+			V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;
 
 		return mali_vpu_session_fw_send_flush(sess, false);
 	}
+	case MALI_VPU_FW_CODE_STREAM_NOT_SUPPORTED:
+		return -EOPNOTSUPP;
+	case MALI_VPU_FW_CODE_EVENT:
+		/* No session action is required for informational events. */
+		return 0;
 	case MALI_VPU_FW_CODE_UNKNOWN:
 	case MALI_VPU_FW_CODE_MAX:
 	default:
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
index 3dbeb87ce3d51..fe02d354604f0 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
@@ -60,6 +60,7 @@ const struct mali_vpu_variant mali_vpu_v76_variant = {
 	.dma_mask = DMA_BIT_MASK(40),
 	.expected_hw_pid = MALI_VPU_HW_PID_V76,
 	.max_lsid = MALI_VPU_MAX_LSID_V76,
+	.supports_interlaced = true,
 
 	.rst_names = mali_v76_rst_names,
 	.num_rsts = ARRAY_SIZE(mali_v76_rst_names),
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
index 09e4425ef5737..aad256e5db7d4 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
@@ -41,6 +41,7 @@ struct mali_vpu_format_caps {
  * @fw_subdir: Firmware subdirectory for this hardware variant.
  * @dma_mask: DMA addressing capability mask.
  * @max_lsid: Maximum number of hardware LSID slots in a VPU element.
+ * @supports_interlaced: Whether interlaced decoding is supported.
  * @fmt_caps: Format capability tables for encode/decode paths.
  * @frmsz_caps: Frame dimension limits and defaults.
  */
@@ -51,6 +52,7 @@ struct mali_vpu_variant {
 	const char *fw_subdir;
 	u64 dma_mask;
 	u32 max_lsid;
+	bool supports_interlaced;
 
 	struct mali_vpu_format_caps	fmt_caps;
 	struct mali_vpu_framesize_caps	frmsz_caps;
-- 
2.43.0

