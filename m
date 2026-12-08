Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752742;
	b=p/1XZ6AVeUFe9M2cDlAONR9w60qCdZzzSJ6T+TOqXOv/i1SN8pDKryYengoMVniNCwWv
	 ajLH27VyuaDFS21EjKW6QaegDvCRC7An1k8sr0La/f5asywuGlrSc3E7hZ4wGRBcNjEZ2
	 Q6GQMYVsJ7uxrqwuDKnnusdlgdVKPeNlTnEe/B4CsgVqErsp+DK8hCDQD11EgcJgI5OJ5
	 A6Y7Xv5TVBEC/LSBKLpcB3seMxae5uXHP6zgHyVuYLPM1053SGISyMcRCnoL33MUgxC36
	 nWfogGWrj0EBLRwn8OUt+xhyLCCTvtV+59zjspUChFbt4WdUX5t+zUYeQS1LOZdwuLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752742;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WW+pVQAwLFyLHsI+upLVv7HA2vv+e1Ex+em8Ihp+XJI=;
	b=kvHkJL6iZZcFHMM8SYfTTP+ngpMEx5ziK1SCKQYKgEhESxUL/zlW5QZtssmBSNK0BsIf
	 OEjdvlfplDZPBFHWijaAeH4gGy6ZaiQP3ndmS+2DvXARzpZWbTqoAmkRQwHxM8zWwba1m
	 Y4LAllzxsVQk/VAjO85lh1lmd6x41Pz/7fwffPX7QwgsZMvQ6S/iIxcm+giL9mKsylgrR
	 oEjSi2W1O5EkMWVnGUL0EBB1z98RibMXTtEfLbfeUcqeuy8oIjWNsxBMu7QnCqB3fGy+o
	 HQqkOPNCwHHhAfn93D3D4VicajthCZ+FZgUf1cLaF0z37807j02TzpnWN84ljH3E75w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZiO6Irhc;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99D1760A6F61;
	Tue,  8 Dec 2026 17:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D1760A6F61
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ZiO6Irhc
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 77AFC1575;
	Tue,  8 Dec 2026 09:58:58 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 80C533F86F;
	Tue,  8 Dec 2026 09:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752741; bh=Cl31vQxaAz0CoUjxf2DPIIsH3WaZbCKc6atiRmiFMFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=ZiO6IrhccaxQgRcEpEUulH8C3QeXpDIWy8EnImuLCkAOP3RMpKOxLqUqi4VMbP6qx
	 AC/RUMo+z/FbmwEmw1PTEqQymNKSjMXjKsez84yOqh5kfT8Kj1AInb6v5iizMlcgDY
	 52yiXLzNqSt09NJADEbr+DmU4seB+80t8Ey9vYSI=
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
Subject: [PATCH v2 26/27] media: mali-vpu: add stateful decoder state machine
Date: Tue,  8 Dec 2026 17:57:39 +0000
Message-ID: <20261208175752.2626037-27-charvi.mehta@arm.com>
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

Replace the decoder drc_pending flag with explicit session-state
tracking across firmware source changes, STREAMON/STREAMOFF, START/STOP
commands and EOS handling.

Validate decoder state transitions and update the state during queue
STREAMON/STREAMOFF, firmware responses and decoder commands. Require
both queues to be streaming before accepting START.

Distinguish initial picture-size discovery from runtime resolution
changes and delay the source-change event until firmware completes the
CAPTURE queue flush. Add a nested substate for DRC during drain, preserve
the pending drain across CAPTURE reconfiguration and suppress false EOS
at the DRC boundary.

Signed-off-by: Shobhit Pandey <shobhit.pandey@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   |   6 +-
 .../platform/arm/mali-vpu/mali-vpu-dec.c      | 176 +++++++++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-dec.h      |   9 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 120 +++++++++---
 .../platform/arm/mali-vpu/mali-vpu-session.h  |   6 +-
 .../platform/arm/mali-vpu/mali-vpu-state.h    | 164 ++++++++++++++++
 6 files changed, 452 insertions(+), 29 deletions(-)
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-state.h

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
index 643a217d632e9..e8b536a72eae4 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
@@ -209,12 +209,14 @@ int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf)
 							       &sess->dst_port;
 
 	/*
-	 * During DRC, curr_fmt already describes the new resolution while
+	 * During DRC and DRAIN_DRC, curr_fmt already describes the new resolution while
 	 * the active CAPTURE allocation still contains old-resolution buffers.
 	 * Accept requeued old buffers so session_qbuf() can return them without
 	 * submitting them to firmware.
 	 */
-	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
+	if ((sess->sess_state.state == MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE ||
+	     (sess->sess_state.state == MALI_VPU_STATE_DRAIN &&
+	      (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC))) &&
 	    mali_vpu_is_raw_q(sess, vb2_buf->type) &&
 	    port->stream_requested) {
 		return 0;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
index 2a77db023ce17..80009f6e205e5 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
@@ -8,6 +8,7 @@
 #include "mali-vpu-dec.h"
 #include "mali-vpu-session.h"
 #include "mali-vpu-variant.h"
+#include "mali-vpu-state.h"
 
 void mali_vpu_session_init_dec(struct mali_vpu_session *sess)
 {
@@ -17,12 +18,15 @@ void mali_vpu_session_init_dec(struct mali_vpu_session *sess)
 	sess->dst_port.supported_fmts = &variant_fmts->dec_dst_fmts;
 
 	sess->min_buffers_required = 3;	/* For CAPTURE/dst queue */
-	sess->drc_pending	= false;
+	sess->sess_state.state		= MALI_VPU_STATE_INITIALIZATION;
+	sess->sess_state.sub_state	= 0;
 }
 
 int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd *cmd)
 {
 	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(sess->m2m_ctx);
+	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
 	int ret;
 
 	ret = v4l2_m2m_ioctl_try_decoder_cmd(filp, priv, cmd);
@@ -34,11 +38,37 @@ int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd
 
 	switch (cmd->cmd) {
 	case V4L2_DEC_CMD_STOP:
-		ret = mali_vpu_session_fw_send_eos(sess);
+		if (sess->sess_state.state == MALI_VPU_STATE_DRAIN ||
+		    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
+			ret = -EBUSY;
+			break;
+		} else if (sess->sess_state.state == MALI_VPU_STATE_STREAMING) {
+			ret = mali_vpu_session_fw_send_eos(sess);
+			if (!ret)
+				ret = mali_vpu_dec_update_state(sess, MALI_VPU_STATE_DRAIN);
+		}
 		break;
 	case V4L2_DEC_CMD_START:
-		vb2_clear_last_buffer_dequeued(v4l2_m2m_get_dst_vq(sess->m2m_ctx));
-		ret = 0;
+		if (sess->sess_state.state == MALI_VPU_STATE_DRAIN ||
+		    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
+			ret = -EBUSY;
+			break;
+		}
+
+		if (!vb2_is_streaming(src_q) || !vb2_is_streaming(dst_q)) {
+			ret = -EINVAL;
+			break;
+		}
+
+		ret = mali_vpu_submit_deferred_bufs(sess);
+		if (ret)
+			break;
+
+		ret = mali_vpu_dec_update_state(sess, MALI_VPU_STATE_STREAMING);
+		if (ret)
+			break;
+
+		vb2_clear_last_buffer_dequeued(dst_q);
 		break;
 	default:
 		ret = -EINVAL;
@@ -49,3 +79,141 @@ int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd
 	mutex_unlock(&sess->vq_lock);
 	return ret;
 }
+
+static bool mali_vpu_dec_allow_state_change(struct mali_vpu_session *sess,
+					    enum mali_vpu_sess_state new_state)
+{
+	switch (sess->sess_state.state) {
+	case MALI_VPU_STATE_INITIALIZATION:
+		return (new_state == MALI_VPU_STATE_RESET ||
+			new_state == MALI_VPU_STATE_STOPPED);
+	case MALI_VPU_STATE_STREAMING:
+		return (new_state == MALI_VPU_STATE_RESET ||
+			new_state == MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE ||
+			new_state == MALI_VPU_STATE_DRAIN ||
+			new_state == MALI_VPU_STATE_STOPPED);
+	case MALI_VPU_STATE_RESET:
+		return (new_state == MALI_VPU_STATE_INITIALIZATION ||
+			new_state == MALI_VPU_STATE_STREAMING);
+	case MALI_VPU_STATE_DRAIN:
+		return (new_state == MALI_VPU_STATE_STOPPED ||
+			new_state == MALI_VPU_STATE_RESET);
+	case MALI_VPU_STATE_STOPPED:
+		return (new_state == MALI_VPU_STATE_INITIALIZATION ||
+			new_state == MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE ||
+			new_state == MALI_VPU_STATE_STREAMING ||
+			new_state == MALI_VPU_STATE_DRAIN ||
+			new_state == MALI_VPU_STATE_RESET);
+	case MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE:
+		return (new_state == MALI_VPU_STATE_STOPPED ||
+			new_state == MALI_VPU_STATE_STREAMING ||
+			new_state == MALI_VPU_STATE_RESET);
+	case MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE:
+		return (new_state == MALI_VPU_STATE_STREAMING ||
+			new_state == MALI_VPU_STATE_RESET);
+	default:
+		return false;
+	}
+}
+
+int mali_vpu_dec_update_state(struct mali_vpu_session *sess, u32 new_state)
+{
+	if (sess->role != MALI_VPU_DECODER)
+		return -EINVAL;
+
+	if (sess->sess_state.state == new_state)
+		return 0;
+
+	if (!mali_vpu_dec_allow_state_change(sess, new_state))
+		return -EINVAL;
+
+	sess->sess_state.state = new_state;
+	return 0;
+}
+
+int mali_vpu_dec_state_change_streamon(struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	enum mali_vpu_sess_state new_state;
+
+	switch (sess->sess_state.state) {
+	case MALI_VPU_STATE_INITIALIZATION:
+		new_state = V4L2_TYPE_IS_OUTPUT(type) ?
+			MALI_VPU_STATE_STOPPED : MALI_VPU_STATE_RESET;
+		break;
+	case MALI_VPU_STATE_STOPPED:
+		if (V4L2_TYPE_IS_OUTPUT(type))
+			return 0;
+
+		if ((sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC_MASK) ==
+		     MALI_VPU_DEC_SUB_DRAIN_DRC_MASK) {
+			new_state = MALI_VPU_STATE_DRAIN;
+		} else {
+			new_state = MALI_VPU_STATE_STREAMING;
+		}
+		break;
+	case MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE:
+		if (V4L2_TYPE_IS_OUTPUT(type))
+			return 0;
+		new_state = MALI_VPU_STATE_STREAMING;
+		break;
+	case MALI_VPU_STATE_RESET:
+		if (!V4L2_TYPE_IS_OUTPUT(type))
+			return 0;
+		new_state = MALI_VPU_STATE_STREAMING;
+		break;
+	default:
+		return 0;
+	}
+
+	return mali_vpu_dec_update_state(sess, new_state);
+}
+
+int mali_vpu_dec_state_change_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	enum mali_vpu_sess_state new_state;
+
+	if (V4L2_TYPE_IS_OUTPUT(type)) {
+		switch (sess->sess_state.state) {
+		case MALI_VPU_STATE_STOPPED:
+			new_state = MALI_VPU_STATE_INITIALIZATION;
+			break;
+		case MALI_VPU_STATE_STREAMING:
+		case MALI_VPU_STATE_DRAIN:
+			new_state = MALI_VPU_STATE_RESET;
+			break;
+		case MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE:
+		case MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE:
+			new_state = MALI_VPU_STATE_RESET;
+			break;
+		default:
+			return 0;
+		}
+	} else {
+		switch (sess->sess_state.state) {
+		case MALI_VPU_STATE_RESET:
+			new_state = MALI_VPU_STATE_INITIALIZATION;
+			break;
+		case MALI_VPU_STATE_STREAMING:
+		case MALI_VPU_STATE_DRAIN:
+			new_state = MALI_VPU_STATE_STOPPED;
+			break;
+		case MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE:
+			new_state = MALI_VPU_STATE_STOPPED;
+			break;
+		default:
+			return 0;
+		}
+	}
+
+	return mali_vpu_dec_update_state(sess, new_state);
+}
+
+void mali_vpu_dec_set_sub_state(struct mali_vpu_session *sess, u32 sub_state)
+{
+	sess->sess_state.sub_state |= sub_state;
+}
+
+void mali_vpu_dec_reset_sub_state(struct mali_vpu_session *sess)
+{
+	sess->sess_state.sub_state = 0;
+}
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
index 739380918d8bc..765fd4c9c0240 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
@@ -6,6 +6,9 @@
 #ifndef __MALI_VPU_DEC_H__
 #define __MALI_VPU_DEC_H__
 
+#include <linux/types.h>
+#include <linux/videodev2.h>
+
 struct file;
 struct mali_vpu_session;
 struct v4l2_decoder_cmd;
@@ -13,5 +16,11 @@ struct v4l2_decoder_cmd;
 void mali_vpu_session_init_dec(struct mali_vpu_session *sess);
 
 int mali_vpu_decoder_cmd(struct file *filp, void *priv, struct v4l2_decoder_cmd *cmd);
+int mali_vpu_dec_update_state(struct mali_vpu_session *sess, u32 new_state);
+int mali_vpu_dec_state_change_streamon(struct mali_vpu_session *sess, enum v4l2_buf_type type);
+int mali_vpu_dec_state_change_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type);
+
+void mali_vpu_dec_set_sub_state(struct mali_vpu_session *sess, u32 sub_state);
+void mali_vpu_dec_reset_sub_state(struct mali_vpu_session *sess);
 
 #endif /* __MALI_VPU_DEC_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 86f89e78bcf40..269c35059126a 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -317,7 +317,7 @@ static int mali_vpu_submit_deferred_bufs_for_queue(struct mali_vpu_session *sess
 	return 0;
 }
 
-static int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess)
+int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess)
 {
 	int ret;
 
@@ -435,10 +435,13 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 	else
 		v4l2_m2m_dst_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 
-	/* Queue EOS before making the final CAPTURE buffer readable. */
+	/* Check LAST before giving the buffer back to vb2. */
 	notify_eos = V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
 		     (vbuf->flags & V4L2_BUF_FLAG_LAST) &&
-		     !sess->drc_pending;
+		     sess->sess_state.state != MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE &&
+		     !(sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC);
+
+	v4l2_m2m_buf_done(vbuf, state);
 
 	if (notify_eos) {
 		const struct v4l2_event event = {
@@ -447,8 +450,6 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 
 		v4l2_event_queue_fh(&sess->fh, &event);
 	}
-
-	v4l2_m2m_buf_done(vbuf, state);
 }
 
 static void mali_vpu_session_set_error(struct mali_vpu_session *sess, int error)
@@ -462,6 +463,7 @@ static void mali_vpu_session_set_error(struct mali_vpu_session *sess, int error)
 		return;
 
 	sess->error = error;
+	mali_vpu_dec_reset_sub_state(sess);
 	sess->fw_requested_state = MALI_VPU_FW_STATE_STOPPED;
 	sess->fw_state = MALI_VPU_FW_STATE_STOPPED;
 
@@ -504,7 +506,20 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 		state = mali_vpu_buffer_update_info_to_v4l2(vpu_buf);
 
 		mali_vpu_session_buffer_done(sess, vpu_buf, state);
-
+		if (vpu_buf->flags & MALI_VPU_BUFFER_EOS) {
+			if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type) &&
+			    sess->sess_state.state == MALI_VPU_STATE_STREAMING) {
+				ret = mali_vpu_dec_update_state(sess, MALI_VPU_STATE_DRAIN);
+				if (ret)
+					return ret;
+			} else if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type) &&
+				   sess->sess_state.state == MALI_VPU_STATE_DRAIN &&
+				   !(sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC)) {
+				ret = mali_vpu_dec_update_state(sess, MALI_VPU_STATE_STOPPED);
+				if (ret)
+					return ret;
+			}
+		}
 		return 0;
 	}
 	case MALI_VPU_FW_CODE_PONG:
@@ -547,16 +562,41 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 			"firmware holds %u frames in the DPB\n",
 			fw_msg->data.dpb_held_frames);
 		return 0;
-	case MALI_VPU_FW_CODE_OUTPUT_FLUSH:
-		dev_dbg(sess->vpu_dev->dev, "fw rsp: Dst queue flushed\n");
-		if (sess->role == MALI_VPU_DECODER && sess->drc_pending)
+	case MALI_VPU_FW_CODE_OUTPUT_FLUSH: {
+		bool is_drain_drc = sess->sess_state.state == MALI_VPU_STATE_DRAIN &&
+					(sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC);
+		bool is_drc =
+			(sess->sess_state.state == MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE) ||
+			(sess->sess_state.state == MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE);
+		if (is_drain_drc || is_drc) {
+			if (is_drain_drc)
+				mali_vpu_dec_set_sub_state(sess, MALI_VPU_DEC_SUB_DRAIN_DRC_LAST);
 			return mali_vpu_session_send_drc_event(sess);
+		}
 
 		return 0;
+	}
 	case MALI_VPU_FW_CODE_ALLOC_PARAM:
 		ret = mali_vpu_session_update_capture_format(sess, fw_msg->data.alloc_params);
-		if (!ret)
-			sess->drc_pending = true;
+		if (ret)
+			return ret;
+
+		switch (sess->sess_state.state) {
+		case MALI_VPU_STATE_STREAMING:
+			ret =
+			mali_vpu_dec_update_state(sess,
+						  MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE);
+			break;
+		case MALI_VPU_STATE_STOPPED:
+			ret = mali_vpu_dec_update_state(sess,
+							MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE);
+			break;
+		case MALI_VPU_STATE_DRAIN:
+			mali_vpu_dec_set_sub_state(sess, MALI_VPU_DEC_SUB_DRAIN_DRC);
+			break;
+		default:
+			break;
+		}
 
 		return ret;
 	case MALI_VPU_FW_CODE_SEQUENCE_PARAMS: {
@@ -804,13 +844,15 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 		return sess->error;
 
 	/*
-	 * After SEQUENCE_PARAMS and DRC fw has flushed the destination queue,
+	 * After SEQUENCE_PARAMS and DRC/DRAIN_DRC fw has flushed the destination queue,
 	 * but userspace can briefly requeue one of the returned buffer before
 	 * it tears down the old destination buffer allocation with REQBUF(0).
 	 * Do not give the requeued buffer back to fw as it belongs to pre DRC
 	 * allocation which will be unmapped immediately afterwards.
 	 */
-	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
+	if ((sess->sess_state.state == MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE ||
+	     (sess->sess_state.state == MALI_VPU_STATE_DRAIN &&
+	      (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC))) &&
 	    mali_vpu_is_raw_q(sess, vb2_buf->type) &&
 	    port->stream_requested) {
 		v4l2_buf->flags |= V4L2_BUF_FLAG_LAST;
@@ -821,7 +863,9 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 
 	if (!port->stream_requested ||
 	    !mali_vpu_session_can_stream(sess) ||
-	    sess->fw_state != MALI_VPU_FW_STATE_RUNNING) {
+	    sess->fw_state != MALI_VPU_FW_STATE_RUNNING ||
+	    (V4L2_TYPE_IS_OUTPUT(vb2_buf->type) &&
+	    sess->sess_state.state == MALI_VPU_STATE_DRAIN)) {
 		vpu_buf->attr = MALI_VPU_BUF_ATTR_DEFERRED;
 
 		if (V4L2_TYPE_IS_OUTPUT(vb2_buf->type))
@@ -934,6 +978,7 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 				       enum v4l2_buf_type type)
 {
 	struct mali_vpu_port *port = mali_vpu_session_get_port(sess, type);
+	enum mali_vpu_sess_state old_state;
 	int ret;
 
 	lockdep_assert_held(&sess->lock);
@@ -946,6 +991,22 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 	    sess->fw_requested_state != MALI_VPU_FW_STATE_RUNNING)
 		return -EBUSY;
 
+	old_state = sess->sess_state.state;
+
+	ret = mali_vpu_dec_state_change_streamon(sess, type);
+	if (ret)
+		return ret;
+
+	/*
+	 * CAPTURE STREAMON after a drain-time DRC resumes the outstanding drain.
+	 * Clear the consumed DRC substate so the final CAPTURE EOS can complete
+	 * the DRAIN -> STOPPED transition.
+	 */
+	if (V4L2_TYPE_IS_CAPTURE(type) &&
+	    old_state == MALI_VPU_STATE_STOPPED &&
+	    sess->sess_state.state == MALI_VPU_STATE_DRAIN)
+		mali_vpu_dec_reset_sub_state(sess);
+
 	port->stream_requested = true;
 
 	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
@@ -957,15 +1018,14 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 		}
 	}
 
-	if (sess->role == MALI_VPU_DECODER && mali_vpu_is_raw_q(sess, type))
-		sess->drc_pending = false;
-
 	port->sequence = 0;
 
 	return 0;
 
 err_rollback:
+
 	port->stream_requested = false;
+	sess->sess_state.state = old_state;
 
 	return ret;
 }
@@ -973,6 +1033,8 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type)
 {
 	struct mali_vpu_port *port = mali_vpu_session_get_port(sess, type);
+	bool drain_drc_capture;
+	bool drc_capture;
 	int ret;
 
 	lockdep_assert_held(&sess->vq_lock);
@@ -986,16 +1048,30 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 	if (sess->error)
 		return 0;
 
+	drain_drc_capture = mali_vpu_is_raw_q(sess, type) &&
+			    sess->sess_state.state == MALI_VPU_STATE_DRAIN &&
+			    (sess->sess_state.sub_state & MALI_VPU_DEC_SUB_DRAIN_DRC_MASK) ==
+			     MALI_VPU_DEC_SUB_DRAIN_DRC_MASK;
+
+	drc_capture = ((sess->sess_state.state == MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE) ||
+			drain_drc_capture) && mali_vpu_is_raw_q(sess, type);
+
+	ret = mali_vpu_dec_state_change_streamoff(sess, type);
+	if (ret)
+		goto err_session;
+
 	if (sess->fw_bin_state != MALI_VPU_SESSION_FW_BIN_READY ||
-	    !sess->sched_sess.lsid)
+	    !sess->sched_sess.lsid) {
+		/* When STREAMOFF occurs but there is no active FW session to stop or flush */
+		if (!drc_capture)
+			mali_vpu_dec_reset_sub_state(sess);
 		return 0;
+	}
 
-	if (sess->drc_pending && sess->role == MALI_VPU_DECODER &&
-	    mali_vpu_is_raw_q(sess, type)) {
+	if (drc_capture) {
 		ret = mali_vpu_session_wait_pending(sess);
 		if (ret)
 			goto err_session;
-
 		return 0;
 	}
 
@@ -1011,6 +1087,8 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 	if (ret)
 		goto err_session;
 
+	mali_vpu_dec_reset_sub_state(sess);
+
 	return 0;
 
 err_session:
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index fb1142f6af50e..682f6777ffbaa 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -17,6 +17,7 @@
 #include "mali-vpu-firmware.h"
 #include "mali-vpu-formats.h"
 #include "mali-vpu-mmu.h"
+#include "mali-vpu-state.h"
 
 struct v4l2_m2m_ctx;
 struct mali_vpu_fw_bin;
@@ -125,7 +126,7 @@ enum mali_vpu_session_fw_bin_state {
  * @sched_sess: Scheduler state used to map this session to an LSID.
  * @ncores: Number of cores assigned to this session by scheduler.
  * @error: Fatal session error code.
- * @drc_pending: Dynamic resolution change is waiting for CAPTURE reconfigure.
+ * @sess_state: Session state.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
@@ -158,7 +159,7 @@ struct mali_vpu_session {
 	struct mali_vpu_sched_session	sched_sess;
 	u32				ncores;
 	int				error;
-	bool				drc_pending;
+	struct mali_vpu_session_state	sess_state;
 };
 
 int mali_vpu_session_init(struct mali_vpu_session *sess);
@@ -171,6 +172,7 @@ void mali_vpu_session_irq(struct mali_vpu_session *sess);
 int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_buf);
 void mali_vpu_session_reset_ts_metadata(struct mali_vpu_session *sess);
 int mali_vpu_session_fw_send_eos(struct mali_vpu_session *sess);
+int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
 {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-state.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-state.h
new file mode 100644
index 0000000000000..558256f13df88
--- /dev/null
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-state.h
@@ -0,0 +1,164 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 ARM Limited.
+ */
+
+#ifndef __MALI_VPU_STATE_H__
+#define __MALI_VPU_STATE_H__
+
+#include <linux/bits.h>
+#include <linux/types.h>
+
+/*
+ * Decoder session state machine
+ *
+ *            open
+ *              |
+ *              |
+ *              v
+ *      +----------------+   ->  ->   ->   StreamOff(Output)    ->   ->   ->      +------------+
+ *      | INITIALIZATION |<------------------------------------------------------>| RESET/SEEK |
+ *      +----------------+  <-  <-   StreamOff(Capture)                   <-  <-  +------------+
+ *              ^                                                                          ^
+ *              | capture format                                                           |
+ *              |  established                                            StreamOff(Output)|
+ *              |                                                                          |
+ *              |                      +---------------+                                   |
+ *              +--------------------->|               |-----------------------------------+
+ * +---------------------------------->| CAPTURE_SETUP/|                                   |
+ * |                                   |    STOPPED    |                                   |
+ * |            +--------------------->|               |                                   |
+ * |            |capture format        +---------------+                                   |
+ * |            | established            |           ^                                     |
+ * |  +-------------------+              |           |                                     |
+ * |  | RESOLUTION_CHANGE |              |           |                                     |
+ * |  +-------------------+              |           |                                     |
+ * |            ^                        |           |   StreamOff(Capture)  +-------+     |
+ * |            |                        |           +-----------------------| DRAIN |     |
+ * |            |                        |                                   +-------+     |
+ * |            |                        |                                      ^          |
+ * |            |                        |START_CMD/                            |          |
+ * |            |                        |StreamOn                              |          |
+ * |            |                        |(Capture)                             |          |
+ * |            |  Stream                |                                      |          |
+ * |            |Resolution              |                                      |          |
+ * |            |  Change                |                                      |          |
+ * |            |                        |                                      |          |
+ * |            |                        |                                      |          |
+ * |            |                        |                                      |STOP_CMD/ |
+ * |            |                        |                                      |EOS Mark  |
+ * |            |                        |                                      |          |
+ * |            |                        v                                      |          |
+ * |            |                      +---------------+                        |          |
+ * |            +----------------------|   STREAMING   |------------------------+          |
+ * |                                   +---------------+                                   |
+ * |                                      ^     ^                                          |
+ * |                                      |     |  ->  ->    StreamOff(Output)   ->   ->   |
+ * +--------------------------------------+     +------------------------------------------+
+ *                                                  <-  <-   StreamOn(Output)   <-  <-
+ */
+
+/*
+ * INITIALIZATION -> STOPPED			OUTPUT STREAMON happens first. Firmware may parse
+ *						source headers while CAPTURE is not configured.
+ *
+ * STOPPED -> INITIALIZATION			OUTPUT STREAMOFF while CAPTURE is stopped.
+ *						Now neither queue is streaming.
+ *
+ * INITIALIZATION -> RESET			CAPTURE STREAMON happens first, as exercised by the
+ *						compliance blocking test. Firmware should not start
+ *						decoding yet.
+ *
+ * RESET -> INITIALIZATION			CAPTURE STREAMOFF while OUTPUT is already stopped.
+ *						Now neither queue is streaming.
+ *
+ * RESET -> STREAMING				OUTPUT STREAMON after CAPTURE was started first.
+ *						Both queues are now streaming.
+ *
+ * STREAMING -> RESET				OUTPUT STREAMOFF first; CAPTURE remains streaming.
+ *
+ * STREAMING -> DYNAMIC_RESOLUTION_CHANGE	Firmware reports changed stream parameters while
+ *						actively decoding. The driver flushes CAPTURE and
+ *						sends V4L2_EVENT_SOURCE_CHANGE.
+ *
+ * DYNAMIC_RESOLUTION_CHANGE -> STOPPED		Userspace performs CAPTURE STREAMOFF following the
+ *						source-change event. OUTPUT remains streaming.
+ *
+ * STREAMING -> DRAIN				V4L2_DEC_CMD_STOP is received or implicit EOS is
+ *						detected on OUTPUT/source.
+ *
+ * DRAIN -> STOPPED				Firmware returns the final CAPTURE buffer with
+ *						LAST/EOS, completing the drain.
+ *
+ * DRAIN -> RESET				OUTPUT STREAMOFF occurs during draining;
+ *						CAPTURE remains streaming.
+ *
+ * STOPPED -> STREAMING				Userspace sends V4L2_DEC_CMD_START to continue
+ *						decoding while both queues remain streaming./
+ *						CAPTURE STREAMON after OUTPUT was started first.
+ *						Both queues are now streaming.
+ *
+ * STOPPED -> FIRST_SOURCE_CHANGE		Firmware reports first RESOLUTION CHANGE in sequence
+ *						occurs during before CAPTURE is configured; it is
+ *						not runtime DRC. The driver flushes CAPTURE and
+ *						sends V4L2_EVENT_SOURCE_CHANGE.
+ *
+ * FIRST_SOURCE_CHANGE -> STREAMING		Userspace on receiving V4L2_EVENT_SOURCE_CHANGE for
+ *						FIRST_SOURCE_CHANGE will allocate CAPTURE BUFFERS
+ *						and call streamOn which will move the state to
+ *						STREAMING as both queues are now streaming.
+ *
+ * STOPPED -> RESET				OUTPUT STREAMOFF after drain completion; CAPTURE
+ *						remains streaming.
+ */
+
+/**
+ * enum mali_vpu_sess_state - VPU session streaming states
+ *
+ * @MALI_VPU_STATE_INITIALIZATION: Session is initialized with no queues streaming.
+ * @MALI_VPU_STATE_STREAMING: Session both queues streaming.
+ * @MALI_VPU_STATE_STOPPED: For decoder session CAPTURE is not streaming.
+ * @MALI_VPU_STATE_DRAIN: For decoder session all CAPTURE buffers returned
+ * @MALI_VPU_STATE_RESET: For decoder session OUTPUT is not streaming.
+ * @MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE: Decoder only for mid stream resolution change
+ * @MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE: Decoder only for first source change when CAPTURE
+ * not streaming.
+ */
+enum mali_vpu_sess_state {
+	/* Common states for encoder and decoder */
+	MALI_VPU_STATE_INITIALIZATION = 0,
+	MALI_VPU_STATE_STREAMING,
+	MALI_VPU_STATE_STOPPED,
+	MALI_VPU_STATE_DRAIN,
+	MALI_VPU_STATE_RESET,
+	/* Decoder only states */
+	MALI_VPU_DEC_STATE_DYNAMIC_RESOLUTION_CHANGE,
+	MALI_VPU_DEC_STATE_FIRST_SOURCE_CHANGE,
+};
+
+/**
+ * enum mali_vpu_dec_sub_state - Operations nested within decoder DRAIN
+ *
+ * @MALI_VPU_DEC_SUB_DRAIN_DRC: Dynamic resolution change was reported while draining.
+ * @MALI_VPU_DEC_SUB_DRAIN_DRC_LAST: Firmware completed the DRC output flush while draining.
+ */
+enum mali_vpu_dec_sub_state {
+	MALI_VPU_DEC_SUB_DRAIN_DRC	= BIT(0),
+	MALI_VPU_DEC_SUB_DRAIN_DRC_LAST	= BIT(1),
+};
+
+/**
+ * struct mali_vpu_session_state - session state
+ *
+ * @state: Current main session state.
+ * @sub_state: Bitmask of decoder substates defined by enum mali_vpu_dec_sub_state
+ */
+struct mali_vpu_session_state {
+	enum mali_vpu_sess_state	state;
+	u32				sub_state;
+};
+
+#define MALI_VPU_DEC_SUB_DRAIN_DRC_MASK		(MALI_VPU_DEC_SUB_DRAIN_DRC |		\
+						 MALI_VPU_DEC_SUB_DRAIN_DRC_LAST)
+
+#endif /* __MALI_VPU_STATE_H__ */
-- 
2.43.0

