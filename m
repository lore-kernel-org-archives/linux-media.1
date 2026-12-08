Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752738;
	b=hkhcGsl8BzAzVDM8PYNRfzAZ6ySjXNxvD4hTFZ1ErME8EYBAb9C5nk7IjwV3pCOZMSVY
	 D7tRf0F7FYxH2y060VM5nhSs/y6w04C1H1U9OZZOyK8DRJiCCHDW2hm/8/YWaax9ItULO
	 NyoOr3eYax+9kWWmSbXQFMvO44BjGCAmLIAy5o9AAmaBce214rFIJ1f5uVFH8rrZJ+qQj
	 0id2cuglxfVwbD1yXFbk68KQMvaVKNFpaYP7xaTK2iDKWp6ks0R3aHBGZmCQZFE1mSgoL
	 szhwZrdsr/a25913O8CLCLcJyqHUjkw3HyuK1Qh5c9TEczQAm6BUMsj+Gh5XUpnq19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752738;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iNPN5ScYJ/tPT3V7hgaRMW0arjPsceIH3lg6h1MOwMY=;
	b=e47jgJx6Q5XA6CnPr69DWXaOGAwYZgOgniOaXiYP3nzfbPGPwQM3tbQeot+9iVMdxsuY
	 r3FMFwYAxqlls617P9Oaxi5edOycY5t3ZJxSBTledPEjfuMGjKxcAR4pXf1rrG30mw74W
	 r4xooQgyBiOMfaun6FroRG1NmelDOvao7/6oVlvGKPBH7j7PjlWQDOcnLQ4OOwWaGu5KD
	 7KWqQDZ23i7HHE9/VoB6aLEwWljE3tgbTpyLFryfDUINLuL8tbzhbY1JrHuLATCkF44Jj
	 kwQYlXxbJrpWH5XPyWFn5P2wVQtgddT1KbxyLQ+XP7+c35hzlDUjyeV0xtYn5ZNUP+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f26ECsIc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9805E60A5BE8;
	Tue,  8 Dec 2026 17:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9805E60A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=f26ECsIc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6FE271476;
	Tue,  8 Dec 2026 09:58:54 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7686F3F86F;
	Tue,  8 Dec 2026 09:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752737; bh=lDLhCiesa57PP6zPAu6PqgWvhsOmJf89TWslgCnl3kw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=f26ECsIcyKF83rU+pBf6EDBqv02iVdK679ZSpD+WbIfcA+f95Y5KkN3lCmztiI4Dv
	 c/SPmx0skcfWTr25ObJs2sCYOkl7sYNM4rkXdDJZcPNZfwpJoMlSKiOAxPfpCJqPVC
	 SOAmUc9yoSBYi4WMCokmlumXzgPWTwVxwhSIZNCc=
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
Subject: [PATCH v2 24/27] media: mali-vpu: handle firmware buffer parameters
Date: Tue,  8 Dec 2026 17:57:37 +0000
Message-ID: <20261208175752.2626037-25-charvi.mehta@arm.com>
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

Add protocol definitions and parsing for firmware buffer-parameter
messages. Recognize colour-description and DPB-held-frame
notifications, log and ignore them when no session action is required.

Signed-off-by: Shobhit Pandey <shobhit.pandey@arm.com>
Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-firmware.c | 32 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-firmware.h |  5 +++
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   | 19 +++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.c  |  9 ++++++
 4 files changed, 65 insertions(+)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
index a7c715244f0a7..671670f980b53 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
@@ -9,6 +9,7 @@
 #include <linux/errno.h>
 #include <linux/math.h>
 #include <linux/sizes.h>
+#include <linux/stddef.h>
 #include <linux/string.h>
 
 #include "mali-vpu-firmware.h"
@@ -833,6 +834,33 @@ mali_vpu_convert_buffer_bitstream(struct mali_vpu_fw *fw,
 	return 0;
 }
 
+static int mali_vpu_convert_buffer_param(struct mali_vpu_fw_msg *msg,
+					 struct mve_buffer_param *p,
+					 size_t size)
+{
+	if (size < sizeof(p->type))
+		return -EPROTO;
+
+	switch (p->type) {
+	case MVE_BUFFER_PARAM_TYPE_COLOUR_DESCRIPTION:
+		/* The colour-description payload is currently ignored. */
+		msg->code = MALI_VPU_FW_CODE_COLOR_DESC;
+		break;
+	case MVE_BUFFER_PARAM_TYPE_DPB_HELD_FRAMES:
+		if (size < offsetofend(struct mve_buffer_param, data.arg))
+			return -EPROTO;
+
+		msg->code = MALI_VPU_FW_CODE_DPB_HELD_FRAMES;
+		msg->data.dpb_held_frames = p->data.arg;
+		break;
+	default:
+		msg->code = MALI_VPU_FW_CODE_UNKNOWN;
+		break;
+	}
+
+	return 1;
+}
+
 static int mali_vpu_fw_get_buffer(struct mali_vpu_fw *fw,
 				  struct mali_vpu_fw_proto_page *buf_host_page,
 				  struct mali_vpu_fw_proto_page *buf_mve_page,
@@ -896,6 +924,7 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 		struct mve_response_state_change state_change;
 		struct mve_response_frame_alloc_parameters alloc_params;
 		struct mve_response_sequence_parameters seq_params;
+		struct mve_buffer_param buffer_param;
 		struct mve_response_error error;
 	} fw_msg = {};
 	size_t size = sizeof(fw_msg);
@@ -997,6 +1026,9 @@ int mali_vpu_fw_parse_msg(struct mali_vpu_fw *fw, struct mali_vpu_fw_msg *msg)
 
 		fw->pending_response_count--;
 		break;
+	case MVE_BUFFER_CODE_PARAM:
+		ret =  mali_vpu_convert_buffer_param(msg, &fw_msg.buffer_param, size);
+		break;
 	case MVE_RESPONSE_CODE_ERROR: {
 		size_t message_offset = offsetof(struct mve_response_error, message);
 		size_t message_size;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
index 43ab3e69266c1..7763dcf30f5d9 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
@@ -101,6 +101,8 @@ struct mali_vpu_fw_error {
  * @MALI_VPU_FW_CODE_OUTPUT_FLUSH: Firmware successfully completed a CAPTURE queue flush.
  * @MALI_VPU_FW_CODE_SEQUENCE_PARAMS: Firmware reported new sequence parameters.
  * @MALI_VPU_FW_CODE_ALLOC_PARAM: Firmware reported new frame allocation parameters.
+ * @MALI_VPU_FW_CODE_COLOR_DESC: Firmware reported colour-description metadata.
+ * @MALI_VPU_FW_CODE_DPB_HELD_FRAMES: Firmware reported the number of frames held in the DPB.
  * @MALI_VPU_FW_CODE_UNKNOWN: Unrecognized firmware message.
  * @MALI_VPU_FW_CODE_MAX: Sentinel marking the end of the message-code enum.
  */
@@ -119,6 +121,8 @@ enum mali_vpu_fw_code {
 	MALI_VPU_FW_CODE_OUTPUT_FLUSH,       /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_SEQUENCE_PARAMS,    /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_ALLOC_PARAM,        /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_COLOR_DESC,         /* Driver <- Firmware. */
+	MALI_VPU_FW_CODE_DPB_HELD_FRAMES,    /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_UNKNOWN,            /* Driver <- Firmware. */
 	MALI_VPU_FW_CODE_MAX
 };
@@ -137,6 +141,7 @@ struct mali_vpu_fw_msg {
 		struct mali_vpu_buffer *vpu_buf;
 		struct mali_vpu_fw_alloc_param alloc_params;
 		struct mali_vpu_fw_seq_param seq_params;
+		u32 dpb_held_frames;
 	} data;
 };
 
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
index dddc3f62b8784..67674b67d2d88 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
@@ -262,6 +262,8 @@ struct mve_msg_header {
 		#define MVE_BUFFER_CODE_FRAME                 (3001)
 		/* struct mve_buffer_bitstream */
 		#define MVE_BUFFER_CODE_BITSTREAM             (3002)
+		/* struct mve_buffer_param */
+		#define MVE_BUFFER_CODE_PARAM                 (3003)
 
 	u16 size; /* size in bytes of trailing data, 0 if none */
 };
@@ -539,4 +541,21 @@ struct mve_buffer_bitstream {
 	u32 reserved;
 };
 
+/* Parameters that are sent in the same communication channels
+ * as the buffers. A parameter applies to all subsequent buffers.
+ * Some types are only valid for decode, and some only for encode.
+ */
+struct mve_buffer_param {
+	u32 type;                                                   /* Extra data: */
+		#define MVE_BUFFER_PARAM_TYPE_COLOUR_DESCRIPTION        (15)
+		/* arg, number of output buffers that are complete and held by firmware in the
+		 * DPB for reordering purposes. Valid after the next frame is output.
+		 */
+		#define MVE_BUFFER_PARAM_TYPE_DPB_HELD_FRAMES           (19)
+
+	union {
+		u32                                        arg;
+	} data;
+};
+
 #endif /* __MALI_VPU_PROTOCOL_DEF_V3_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 9d4aada0f467e..a84a197096ff0 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -538,6 +538,15 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 		 * state update is required.
 		 */
 		return 0;
+	case MALI_VPU_FW_CODE_COLOR_DESC:
+		/* Colour metadata is currently not consumed by the driver. */
+		return 0;
+	case MALI_VPU_FW_CODE_DPB_HELD_FRAMES:
+		/* DPB occupancy is informational. */
+		dev_dbg(sess->vpu_dev->dev,
+			"firmware holds %u frames in the DPB\n",
+			fw_msg->data.dpb_held_frames);
+		return 0;
 	case MALI_VPU_FW_CODE_OUTPUT_FLUSH:
 		dev_dbg(sess->vpu_dev->dev, "fw rsp: Dst queue flushed\n");
 		if (sess->role == MALI_VPU_DECODER && sess->drc_pending)
-- 
2.43.0

