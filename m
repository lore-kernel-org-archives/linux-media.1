Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752734;
	b=iNe6Wu88/3QKrb+HsjsdlH/1LfI2RhrX+Dfs4vN3SIgAE/MUz073f7O67j5EedApuGIV
	 OWGCMCoH++auXIyZ0siJ+ycqp5Z6LNyPDZV3FzwVUEBS3Vl0G8d1V/azInZfxFdMPowI2
	 miPs2Ze064QKI4MLwTIx+OVal4eVwtJsR8NVCQsftBso9+JdmbzjUv1OquX3wVp3DL+Sq
	 vklsFSA/3NSFX84ZaQ5xbqeWHPYKso/FdwZGnCfxYoekVXlH6Uyjbv9Ev4KcKriY8Z/Fu
	 hYqhZfURd6jdrqJBg6vM6KCJLbB8RMQS90vCn6vWNBwURLYu26uhv+Ld3HjFYwd6XPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752734;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tP/EkEVLD4MkL6KQ7XY5dE0M6aSwn5n6Mqz2vjtDzVU=;
	b=0WweeaS9dNS4c5c5jDUPCcdJEsNbPnNRVCxboCvyDUEm36mIqflRCpUyQU3NtzbKIWtv
	 RmIZEoAR5/lky/NNlUYUPQn9rQi1aUPNXpcGoHpf95tqVOO1ZJV6aMjomQlwIsjhw4NFe
	 TBAfYq0WipO4L8/RsCxn0WtDQRMOqGGBylmMW5nSYpOrEEHq1Q98ONrbzJURLmn9ETePW
	 Z8CfwdJ9zQ1XvWxGfn8PJ9I4WU0eDOh10ZOK6lv5vUa432uoREr4xe/BNKuOGsnPxSDAr
	 pxOB0ezxXqj9KQbg5oHtFPa8yU6ENg1yn23w76j2LC5zH/tWa0Txaqr+prurYIPhrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U72E+Klk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A57A960A2626;
	Tue,  8 Dec 2026 17:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57A960A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=U72E+Klk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 62E291477;
	Tue,  8 Dec 2026 09:58:50 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C4DF3F871;
	Tue,  8 Dec 2026 09:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752733; bh=yRlDlYuetcRRyrddidMfVmrA3XArjeCV87PCdFEkfGU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U72E+KlkaTRo5YmPfwOGM5/N55QH4oJ4DB6ibiKOMwmtAVuEFQBEmqtC3yA9cYuGd
	 OeqE1VuOf8YZXz8+/OwiygUiRMI/BN9Tu7zEVrb/WNG1Oa3LGGUS/NwyFvOLe5g8DD
	 JAoG5lc+4SKozyTb0iM+cF9n0KtfQ3r2kZ86gb5Q=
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
Subject: [PATCH v2 22/27] media: mali-vpu: propagate buffer metadata
Date: Tue,  8 Dec 2026 17:57:35 +0000
Message-ID: <20261208175752.2626037-23-charvi.mehta@arm.com>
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

Firmware may return compressed buffers before producing their
corresponding decoded frames and may reorder decoded output. Preserve
timestamp-associated flags and timecodes across firmware processing and
restore them on the matching CAPTURE buffers.

Report the returned field layout and display order on CAPTURE buffers and
maintain independent sequence counters for the OUTPUT and CAPTURE queues.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 74 +++++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.h  | 21 ++++++
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      |  3 +
 3 files changed, 98 insertions(+)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 986f5300b8e85..71e560af88a52 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2026 ARM Limited.
  */
 
+#include <linux/array_size.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
@@ -19,6 +20,9 @@
 #include "mali-vpu-variant.h"
 #include "mali-vpu-vb2.h"
 
+#define MALI_VPU_TS_METADATA_FLAGS \
+	(V4L2_BUF_FLAG_TIMECODE | V4L2_BUF_FLAG_TSTAMP_SRC_MASK)
+
 static const unsigned int mali_vpu_fw_response_timeout_ms = 10000;
 static const unsigned int mali_vpu_fw_load_timeout_ms     = 10000;
 
@@ -277,12 +281,65 @@ static int mali_vpu_session_sched_activate(struct mali_vpu_session *sess)
 	return mali_vpu_sched_switch_in(&sess->sched_sess, &sess->vpu_dev->sched);
 }
 
+static void mali_vpu_session_store_ts_metadata(struct mali_vpu_session *sess,
+					       const struct vb2_v4l2_buffer *vbuf)
+{
+	struct mali_vpu_ts_metadata *metadata;
+
+	if (sess->ts_metadata_idx >= ARRAY_SIZE(sess->ts_metadata))
+		sess->ts_metadata_idx = 0;
+
+	metadata = &sess->ts_metadata[sess->ts_metadata_idx++];
+	metadata->timestamp = vbuf->vb2_buf.timestamp;
+	metadata->flags = vbuf->flags & MALI_VPU_TS_METADATA_FLAGS;
+	metadata->valid = true;
+	metadata->timecode = vbuf->timecode;
+}
+
+static void mali_vpu_session_restore_ts_metadata(struct mali_vpu_session *sess,
+						 struct vb2_v4l2_buffer *vbuf)
+{
+	u64 timestamp = vbuf->vb2_buf.timestamp;
+	u32 i;
+
+	/*
+	 * Matching the auxiliary metadata by timestamp is ambiguous when
+	 * OUTPUT buffers have duplicate timestamps: timecode and timestamp-
+	 * source flags may be restored from a different OUTPUT buffer.
+	 *
+	 * The timestamp itself is returned independently through firmware.
+	 * Unique association tags require reliable metadata lifetime tracking.
+	 */
+
+	vbuf->flags &= ~MALI_VPU_TS_METADATA_FLAGS;
+
+	for (i = 0; i < ARRAY_SIZE(sess->ts_metadata); i++) {
+		struct mali_vpu_ts_metadata *metadata = &sess->ts_metadata[i];
+
+		if (!metadata->valid || metadata->timestamp != timestamp)
+			continue;
+
+		vbuf->flags |= metadata->flags;
+		if (metadata->flags & V4L2_BUF_FLAG_TIMECODE)
+			vbuf->timecode = metadata->timecode;
+
+		return;
+	}
+}
+
+void mali_vpu_session_reset_ts_metadata(struct mali_vpu_session *sess)
+{
+	memset(sess->ts_metadata, 0, sizeof(sess->ts_metadata));
+	sess->ts_metadata_idx = 0;
+}
+
 static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 					 struct mali_vpu_buffer *vpu_buf,
 					 enum vb2_buffer_state state)
 {
 	struct vb2_v4l2_buffer *vbuf = &vpu_buf->m2m_buf.vb;
 	struct vb2_buffer *vb2_buf = &vbuf->vb2_buf;
+	struct mali_vpu_port *port;
 
 	if (vb2_buf->state != VB2_BUF_STATE_ACTIVE) {
 		dev_dbg(sess->vpu_dev->dev,
@@ -291,6 +348,14 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 		return;
 	}
 
+	port = V4L2_TYPE_IS_OUTPUT(vpu_buf->type) ? &sess->src_port : &sess->dst_port;
+
+	vbuf->sequence = port->sequence++;
+	if (V4L2_TYPE_IS_CAPTURE(vpu_buf->type)) {
+		vbuf->field = vpu_buf->field;
+		mali_vpu_session_restore_ts_metadata(sess, vbuf);
+	}
+
 	if (V4L2_TYPE_IS_OUTPUT(vpu_buf->type))
 		v4l2_m2m_src_buf_remove_by_buf(sess->m2m_ctx, vbuf);
 	else
@@ -580,6 +645,10 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 	    !mali_vpu_session_can_stream(sess) ||
 	    sess->fw_state != MALI_VPU_FW_STATE_RUNNING) {
 		vpu_buf->attr = MALI_VPU_BUF_ATTR_DEFERRED;
+
+		if (V4L2_TYPE_IS_OUTPUT(vb2_buf->type))
+			mali_vpu_session_store_ts_metadata(sess, v4l2_buf);
+
 		return 0;
 	}
 
@@ -589,6 +658,9 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 
 	vpu_buf->attr = MALI_VPU_BUF_ATTR_QUEUED;
 
+	if (V4L2_TYPE_IS_OUTPUT(vb2_buf->type))
+		mali_vpu_session_store_ts_metadata(sess, v4l2_buf);
+
 	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
 
 	return 0;
@@ -707,6 +779,8 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 		}
 	}
 
+	port->sequence = 0;
+
 	return 0;
 
 err_rollback:
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 2392f26837191..7cb59c3a61cae 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -29,11 +29,27 @@ struct mali_vpu_sched_session;
  * @supported_fmts: Pointer to the immutable format list in the device variant.
  * @stream_requested: The queue is being prepared for streaming or has
  *                    completed preparation. Protected by session lock.
+ * @sequence: Sequence number assigned to the next completed buffer.
  */
 struct mali_vpu_port {
 	struct v4l2_format		curr_fmt;
 	const struct mali_vpu_format_list *supported_fmts;
 	bool				stream_requested;
+	u32				sequence;
+};
+
+/**
+ * struct mali_vpu_ts_metadata - OUTPUT metadata propagated to CAPTURE.
+ * @timestamp: Timestamp used as the firmware association tag.
+ * @flags: Timestamp-source and timecode-presence flags.
+ * @valid: Whether this cache entry has been populated.
+ * @timecode: Timecode associated with @timestamp.
+ */
+struct mali_vpu_ts_metadata {
+	u64 timestamp;
+	u32 flags;
+	bool valid;
+	struct v4l2_timecode timecode;
 };
 
 /*
@@ -91,6 +107,8 @@ enum mali_vpu_session_fw_bin_state {
  *        can process replies.
  * @min_buffers_required: Latest CAPTURE buffer minimum, protected by
  *                        @lock.
+ * @ts_metadata: OUTPUT metadata indexed by timestamp for CAPTURE propagation.
+ * @ts_metadata_idx: Next timestamp metadata slot to use.
  * @ctrl_handler: V4L2 control handler bound to this session.
  * @fh: V4L2 file handle for this session.
  * @m2m_ctx: V4L2 mem2mem context for this session.
@@ -116,6 +134,8 @@ struct mali_vpu_session {
 	struct mutex			vq_lock;	/* Serialise queue ioctls */
 	struct mutex			lock;		/* Protects session state */
 	u32				min_buffers_required;
+	struct mali_vpu_ts_metadata	ts_metadata[VIDEO_MAX_FRAME];
+	u32				ts_metadata_idx;
 
 	struct v4l2_ctrl_handler	ctrl_handler;
 
@@ -144,6 +164,7 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type);
 void mali_vpu_session_irq(struct mali_vpu_session *sess);
 int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_buf);
+void mali_vpu_session_reset_ts_metadata(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
 {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
index 610da79f4ff45..935493e095170 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
@@ -152,6 +152,9 @@ static void mali_vpu_vb2_unprepare_streaming(struct vb2_queue *q)
 
 	if (!vb2_start_streaming_called(q))
 		v4l2_m2m_update_stop_streaming_state(sess->m2m_ctx, q);
+
+	if (!sess->src_port.stream_requested && !sess->dst_port.stream_requested)
+		mali_vpu_session_reset_ts_metadata(sess);
 }
 
 static const struct vb2_ops mali_vpu_vb2_ops = {
-- 
2.43.0

