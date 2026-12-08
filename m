Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752726;
	b=R3J+MDTXexiRERqzrbPqemyaFZC50mS6OyvX3SzAXrMzEsu/u03Ki88HjSn/P8rR+JZ+
	 0qMaaHXRACwFZxaC0SE5aog89I7e8TnyZ3645lIPf+5x0crYgjHg2NW5Q6IwnrqV9k3fR
	 JzxtDwdd6KXuFn/tfQmPvLg76Fi51+fL60Daeg5W8CPfYleax97c0he/LrThh7ndv9B8I
	 d8lJaw3aXmDkmbrVLygb/m4fOhYUR/yCmDupI3Jha75BRna4CMkq3akqnmOdYD3JNdow/
	 NcGTv7T1kxUMCRSdRdezitKholpTtjf1jwTjITy9JQm2qLddGXr3b3iz7dZrWvSJvag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752726;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sm9ZaIrlkcbZiEU6XtG736DufCL6inZ76emPxFIsUZE=;
	b=U9QbzV6f+UPzVqhQ1mBSACfbxTX4n/85EQWuB9ViNwD2sd/XmD9VQZVEY/XYDM4PaSAR
	 4tyQLQosQlVlgov9B8WNaQ7qP7GjWSjkD+hvgX35kcIqh0rl8xrmeJnfGrqdcScxRU5zQ
	 Om/p6NXFgbS0b1SWhTks4XBwAejgxSs+/IYhU0+JWAyDjQptwIkdgPuBP17wXqqyq9B3n
	 KExSrDMEBuKw0g7KBQT8WGhZWx0imDHNwhfv8T4N9e6L/HkhN5pAzx1jTlEcdnbPlDjNl
	 +2Mgee/ipukoI0vUy7TfS4Nb9irLIAqpmFVLACY0LqphHmnqbR6AU2/76h+M4iOomAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lr69g4mG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8ACE4606A685;
	Tue,  8 Dec 2026 17:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACE4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Lr69g4mG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4E8E41477;
	Tue,  8 Dec 2026 09:58:42 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 56C5D3F86F;
	Tue,  8 Dec 2026 09:58:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752725; bh=NJzelWZHRaY3GLx7jYCdsFL4FqSgsz3OiOi3X0St68g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Lr69g4mGdyOs44UA+7DZRqkPYye4fGr4wpL859f8Zm2X7BMv3nFz16scVSZKHmAyz
	 HJ+QlYgo360wVL2EjAmEHERXYBZqLyloZKh1el52xfgaRbJu6sagEbxe1WYwpML0Aa
	 0V1XY4HHHy0QddtzA4BuH0R82Ss3uoJ1soR6Ja/8=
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
Subject: [PATCH v2 18/27] media: mali-vpu: start decoder firmware through LSID scheduling
Date: Tue,  8 Dec 2026 17:57:31 +0000
Message-ID: <20261208175752.2626037-19-charvi.mehta@arm.com>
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

Connect decoder firmware execution to queue preparation and asynchronous
firmware loading. Start the decoder when OUTPUT requests streaming,
without requiring CAPTURE to be streaming.

Activate the LSID and wait for pending firmware responses before requesting
the firmware running state. Track requested and confirmed firmware states
and coordinate shutdown with firmware responses and interrupt processing.

Keep the VB2 queue mutex held across firmware response waits in the
streaming callbacks. Release the session mutex while waiting so the
interrupt worker can process replies.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-formats.c  |   7 +
 .../platform/arm/mali-vpu/mali-vpu-formats.h  |   1 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 277 +++++++++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  15 +-
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |   2 +
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      |  48 ++-
 6 files changed, 341 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
index 27c2654c184c4..4f60eb4d1ae6b 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
@@ -18,6 +18,13 @@ bool mali_vpu_is_coded_q(const struct mali_vpu_session *sess, enum v4l2_buf_type
 	return V4L2_TYPE_IS_CAPTURE(type);
 }
 
+bool mali_vpu_is_raw_q(const struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	if (sess->role == MALI_VPU_DECODER)
+		return V4L2_TYPE_IS_CAPTURE(type);
+	return V4L2_TYPE_IS_OUTPUT(type);
+}
+
 const struct mali_vpu_format_desc *
 mali_vpu_find_format(struct mali_vpu_session *sess, u32 pixfmt,
 		     enum v4l2_buf_type type)
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
index 37198325ee481..6901e295d7c33 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
@@ -34,5 +34,6 @@ int mali_vpu_fill_pixmp_fmt(const struct mali_vpu_format_desc *fmt,
 			    u32 width, u32 height,
 			    struct v4l2_pix_format_mplane *pix_mp);
 bool mali_vpu_is_coded_q(const struct mali_vpu_session *sess, enum v4l2_buf_type type);
+bool mali_vpu_is_raw_q(const struct mali_vpu_session *sess, enum v4l2_buf_type type);
 
 #endif /* __MALI_VPU_FORMATS_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index 20da0db556624..2289b777016da 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -19,8 +19,15 @@
 #include "mali-vpu-variant.h"
 #include "mali-vpu-vb2.h"
 
+static const unsigned int mali_vpu_fw_response_timeout_ms = 10000;
 static const unsigned int mali_vpu_fw_load_timeout_ms     = 10000;
 
+static struct mali_vpu_port *
+mali_vpu_session_get_port(struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	return V4L2_TYPE_IS_OUTPUT(type) ? &sess->src_port : &sess->dst_port;
+}
+
 static int mali_vpu_set_default_port_fmt(struct mali_vpu_port *port,
 					 enum v4l2_buf_type type,
 					 u32 width, u32 height)
@@ -72,6 +79,80 @@ mali_vpu_both_ports_unrequested(struct mali_vpu_session *sess)
 	       !sess->dst_port.stream_requested;
 }
 
+static bool mali_vpu_session_can_stream(const struct mali_vpu_session *sess)
+{
+	/*
+	 * Start a decoder with OUTPUT/src port only, so firmware can
+	 * parse the bitstream and report its decoded format.
+	 * An encoder requires both ports.
+	 *
+	 * Use the driver's preparation state because VB2 sets its streaming
+	 * flag only after prepare_streaming() and initial buffer handoff.
+	 */
+	if (sess->role == MALI_VPU_DECODER)
+		return sess->src_port.stream_requested;
+
+	return sess->src_port.stream_requested &&
+	       sess->dst_port.stream_requested;
+}
+
+static int mali_vpu_session_fw_send_job(struct mali_vpu_session *sess, u16 frames)
+{
+	int ret;
+
+	ret = mali_vpu_fw_send_job(&sess->fw, sess->ncores, frames);
+	if (ret)
+		return ret;
+
+	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+	return 0;
+}
+
+static int mali_vpu_session_fw_send_ping(struct mali_vpu_session *sess)
+{
+	int ret;
+
+	ret = mali_vpu_fw_send_ping(&sess->fw);
+	if (ret)
+		return ret;
+
+	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+	return 0;
+}
+
+static int mali_vpu_session_fw_send_state(struct mali_vpu_session *sess,
+					  enum mali_vpu_fw_state new_state)
+{
+	int ret;
+
+	if (sess->fw_requested_state != sess->fw_state)
+		/* There is a pending request: is this one duplicate? */
+		return sess->fw_requested_state == new_state ? 0 : -EBUSY;
+
+	if (sess->fw_state == new_state)
+		return 0;
+
+	ret = mali_vpu_fw_send_state_change(&sess->fw, new_state);
+	if (ret)
+		return ret;
+
+	sess->fw_requested_state = new_state;
+	mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
+
+	return 0;
+}
+
+static int mali_vpu_session_sched_activate(struct mali_vpu_session *sess)
+{
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->sched_sess.lsid)
+		return 0;
+
+	/* This maps LSID 0 and makes any staged IRQHOST visible. */
+	return mali_vpu_sched_switch_in(&sess->sched_sess, &sess->vpu_dev->sched);
+}
+
 static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 					  const struct mali_vpu_fw_msg *fw_msg)
 {
@@ -110,6 +191,97 @@ static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 	}
 }
 
+static int mali_vpu_session_wait_pending(struct mali_vpu_session *sess)
+{
+	long timeout;
+
+	lockdep_assert_held(&sess->lock);
+
+	while (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
+	       sess->fw.pending_response_count) {
+		/*
+		 * Let IRQ work process responses and update pending_response_count.
+		 * Queue callers retain vq_lock while waiting.
+		 */
+		mutex_unlock(&sess->lock);
+
+		timeout = wait_event_timeout(sess->fw_waitq,
+					     READ_ONCE(sess->fw_bin_state) !=
+					     MALI_VPU_SESSION_FW_BIN_READY ||
+					     !READ_ONCE(sess->fw.pending_response_count),
+					     msecs_to_jiffies(mali_vpu_fw_response_timeout_ms));
+
+		mutex_lock(&sess->lock);
+
+		if (!timeout && sess->fw.pending_response_count)
+			return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int mali_vpu_session_fw_init(struct mali_vpu_session *sess)
+{
+	int ret;
+
+	lockdep_assert_held(&sess->vq_lock);
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->fw_requested_state != sess->fw_state) {
+		if (sess->fw_requested_state != MALI_VPU_FW_STATE_RUNNING)
+			return -EBUSY;
+
+		return mali_vpu_session_sched_activate(sess);
+	}
+
+	if (sess->fw_state == MALI_VPU_FW_STATE_RUNNING)
+		return 0;
+
+	ret = mali_vpu_session_fw_send_job(sess, 0);
+	if (ret)
+		return ret;
+
+	/* Map the LSID so the stopped firmware can process queued requests. */
+	ret = mali_vpu_session_sched_activate(sess);
+	if (ret)
+		return ret;
+
+	ret = mali_vpu_session_fw_send_ping(sess);
+	if (ret)
+		return ret;
+
+	/* Wait for pending firmware responses before requesting RUNNING. */
+	ret = mali_vpu_session_wait_pending(sess);
+	if (ret)
+		return ret;
+
+	/* File close can withdraw streaming while we wait with vq_lock held. */
+	if (!mali_vpu_session_can_stream(sess))
+		return 0;
+
+	return mali_vpu_session_fw_send_state(sess, MALI_VPU_FW_STATE_RUNNING);
+}
+
+static int mali_vpu_session_fw_stop(struct mali_vpu_session *sess)
+{
+	int ret;
+
+	lockdep_assert_held(&sess->lock);
+
+	ret = mali_vpu_session_wait_pending(sess);
+	if (ret)
+		return ret;
+
+	if (sess->fw_state == MALI_VPU_FW_STATE_STOPPED)
+		return 0;
+
+	ret = mali_vpu_session_fw_send_state(sess, MALI_VPU_FW_STATE_STOPPED);
+	if (ret)
+		return ret;
+
+	return mali_vpu_session_wait_pending(sess);
+}
+
 int mali_vpu_session_init(struct mali_vpu_session *sess)
 {
 	int ret;
@@ -160,7 +332,9 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 	sess->src_port.stream_requested = false;
 	sess->dst_port.stream_requested = false;
 	init_completion(&sess->fw_load_done);
+	init_waitqueue_head(&sess->fw_waitq);
 	sess->fw_state = MALI_VPU_FW_STATE_STOPPED;
+	sess->fw_requested_state = MALI_VPU_FW_STATE_STOPPED;
 
 	return 0;
 
@@ -199,6 +373,8 @@ int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 {
 	struct mali_vpu_dev *vpu_dev = sess->vpu_dev;
 	int fw_load_ret = 0;
+	int fw_stop_ret = 0;
+	int terminate_ret;
 	bool waiter_cancelled = false;
 
 	mutex_lock(&sess->lock);
@@ -206,7 +382,9 @@ int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 	sess->src_port.stream_requested = false;
 	sess->dst_port.stream_requested = false;
 
-	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_LOADING) {
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_LOADING ||
+	    (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
+	     !completion_done(&sess->fw_load_done))) {
 		mutex_unlock(&sess->lock);
 
 		if (!wait_for_completion_timeout(&sess->fw_load_done,
@@ -234,8 +412,19 @@ int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 			sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
 	}
 
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY)
+		fw_stop_ret = mali_vpu_session_fw_stop(sess);
+
+	terminate_ret = mali_vpu_sched_session_terminate(&sess->sched_sess,
+							 &vpu_dev->sched);
 	mutex_unlock(&sess->lock);
 
+	/*
+	 * The LSID is no longer routed to this session. Drain a worker that
+	 * may have resolved sess before it was detached.
+	 */
+	flush_work(&vpu_dev->irq_work);
+
 	mutex_lock(&sess->vq_lock);
 
 	mutex_lock(&sess->lock);
@@ -257,7 +446,70 @@ int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 	mutex_destroy(&sess->lock);
 	mutex_destroy(&sess->vq_lock);
 
-	return fw_load_ret;
+	if (fw_load_ret)
+		return fw_load_ret;
+
+	if (fw_stop_ret)
+		return fw_stop_ret;
+
+	return terminate_ret;
+}
+
+int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
+				       enum v4l2_buf_type type)
+{
+	struct mali_vpu_port *port = mali_vpu_session_get_port(sess, type);
+	int ret;
+
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
+	    sess->fw_requested_state != sess->fw_state &&
+	    sess->fw_requested_state != MALI_VPU_FW_STATE_RUNNING)
+		return -EBUSY;
+
+	port->stream_requested = true;
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
+	    mali_vpu_session_can_stream(sess)) {
+		ret = mali_vpu_session_fw_init(sess);
+		if (ret)
+			goto err_rollback;
+	}
+
+	return 0;
+
+err_rollback:
+	port->stream_requested = false;
+
+	return ret;
+}
+
+int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	struct mali_vpu_port *port = mali_vpu_session_get_port(sess, type);
+	int ret;
+
+	lockdep_assert_held(&sess->vq_lock);
+	lockdep_assert_held(&sess->lock);
+
+	if (!port->stream_requested)
+		return 0;
+
+	port->stream_requested = false;
+
+	if (sess->fw_bin_state != MALI_VPU_SESSION_FW_BIN_READY ||
+	    !sess->sched_sess.lsid)
+		return 0;
+
+	if (mali_vpu_is_raw_q(sess, type))
+		return mali_vpu_session_wait_pending(sess);
+
+	ret = mali_vpu_session_fw_stop(sess);
+	if (ret)
+		return ret;
+
+	return mali_vpu_session_wait_pending(sess);
 }
 
 static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
@@ -313,8 +565,27 @@ static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
 
 	sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_READY;
 
+	/*
+	 * A synchronous callback leaves startup to session preparation.
+	 * A delayed callback completes startup itself.
+	 */
+	if (!same_thread && mali_vpu_session_can_stream(sess)) {
+		ret = mali_vpu_session_fw_init(sess);
+		if (ret) {
+			dev_err(sess->vpu_dev->dev,
+				"failed to start streaming: %d\n", ret);
+			sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+			goto err_fw_cleanup;
+		}
+	}
+
 	goto out_complete;
 
+err_fw_cleanup:
+	mali_vpu_fw_cleanup(&sess->fw);
+	sess->fw_state = MALI_VPU_FW_STATE_STOPPED;
+	sess->fw_requested_state = MALI_VPU_FW_STATE_STOPPED;
+
 err_cache_put:
 	mali_vpu_fw_cache_put(vpu_fw_bin);
 
@@ -411,5 +682,7 @@ void mali_vpu_session_irq(struct mali_vpu_session *sess)
 	} while (ret >= 0);
 
 unlock_mutex:
+	wake_up(&sess->fw_waitq);
+
 	mutex_unlock(&sess->lock);
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 4043c447f9e15..5455731ecf598 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -47,6 +47,11 @@ struct mali_vpu_port {
  * construct the firmware address space before making the binary READY. The
  * session retains its binary reference until cleanup.
  *
+ * A synchronous callback leaves firmware startup to session preparation.
+ * An asynchronous callback starts firmware if the required ports still request
+ * streaming: OUTPUT for a decoder, both ports for an encoder.
+ * Binary READY and firmware RUNNING are separate states.
+ *
  * Session cleanup waits for an in-flight callback before releasing the
  * session-owned binary reference and callback event. On timeout, it cancels
  * the pending cache waiter or waits for an already claimed callback.
@@ -74,7 +79,8 @@ enum mali_vpu_session_fw_bin_state {
  *           both are needed.
  * @lock: Protects session state, including formats, shared with firmware
  *        IRQ work and the control handler. G_FMT and TRY_FMT acquire it
- *        explicitly.
+ *        explicitly. Firmware response waits release it so the IRQ worker
+ *        can process replies.
  * @min_buffers_required: Latest CAPTURE buffer minimum, protected by
  *                        @lock.
  * @ctrl_handler: V4L2 control handler bound to this session.
@@ -85,7 +91,9 @@ enum mali_vpu_session_fw_bin_state {
  * @fw_event: Firmware binary load event callback structure for this session.
  * @fw_bin_state: Session firmware binary status.
  * @fw_load_done: Completion used to synchronize teardown with an in-flight firmware load.
+ * @fw_waitq: Wait queue used while waiting for firmware responses.
  * @fw_state: Last state confirmed by the firmware.
+ * @fw_requested_state: Last firmware state requested by the driver.
  * @sched_sess: Scheduler state used to map this session to an LSID.
  * @ncores: Number of cores assigned to this session by scheduler.
  */
@@ -110,7 +118,9 @@ struct mali_vpu_session {
 	struct mali_vpu_fw_event		*fw_event;
 	enum mali_vpu_session_fw_bin_state	fw_bin_state;
 	struct completion			fw_load_done;
+	wait_queue_head_t			fw_waitq;
 	enum mali_vpu_fw_state			fw_state;
+	enum mali_vpu_fw_state			fw_requested_state;
 
 	struct mali_vpu_sched_session	sched_sess;
 	u32				ncores;
@@ -119,6 +129,9 @@ struct mali_vpu_session {
 int mali_vpu_session_init(struct mali_vpu_session *sess);
 int mali_vpu_session_cleanup(struct mali_vpu_session *sess);
 int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess);
+int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
+				       enum v4l2_buf_type type);
+int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type type);
 void mali_vpu_session_irq(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index fcc9df50a12b2..f69de33da799d 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -376,4 +376,6 @@ const struct v4l2_ioctl_ops mali_vpu_ioctl_ops_dec = {
 	.vidioc_enum_framesizes		= mali_vpu_enum_framesizes,
 	.vidioc_subscribe_event		= mali_vpu_subscribe_event,
 	.vidioc_unsubscribe_event	= v4l2_event_unsubscribe,
+	.vidioc_streamon		= v4l2_m2m_ioctl_streamon,
+	.vidioc_streamoff		= v4l2_m2m_ioctl_streamoff,
 };
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
index ae77fe68a50a1..252fb351aa4e7 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
@@ -66,8 +66,6 @@ static void mali_vpu_vb2_buffer_queue(struct vb2_buffer *vb2_buf)
 static int mali_vpu_vb2_prepare_streaming(struct vb2_queue *q)
 {
 	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
-	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
-					&sess->src_port : &sess->dst_port;
 	int ret;
 
 	lockdep_assert_held(&sess->vq_lock);
@@ -79,19 +77,55 @@ static int mali_vpu_vb2_prepare_streaming(struct vb2_queue *q)
 			return ret;
 	}
 
-	port->stream_requested = true;
+	return mali_vpu_session_prepare_streaming(sess, q->type);
+}
+
+static int mali_vpu_vb2_start_streaming(struct vb2_queue *q,
+					unsigned int count __always_unused)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
+
+	v4l2_m2m_update_start_streaming_state(sess->m2m_ctx, q);
 	return 0;
 }
 
+static void mali_vpu_vb2_stop_streaming(struct vb2_queue *q)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
+	struct vb2_v4l2_buffer *v4l2_buf;
+	int ret;
+
+	guard(mutex)(&sess->lock);
+
+	ret = mali_vpu_session_streamoff(sess, q->type);
+	if (ret)
+		dev_warn(sess->vpu_dev->dev, "failed to stop streaming: %d\n", ret);
+
+	if (V4L2_TYPE_IS_OUTPUT(q->type)) {
+		while ((v4l2_buf = v4l2_m2m_src_buf_remove(sess->m2m_ctx)))
+			v4l2_m2m_buf_done(v4l2_buf, VB2_BUF_STATE_ERROR);
+	} else {
+		while ((v4l2_buf = v4l2_m2m_dst_buf_remove(sess->m2m_ctx)))
+			v4l2_m2m_buf_done(v4l2_buf, VB2_BUF_STATE_ERROR);
+	}
+
+	v4l2_m2m_update_stop_streaming_state(sess->m2m_ctx, q);
+}
+
 static void mali_vpu_vb2_unprepare_streaming(struct vb2_queue *q)
 {
 	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
-	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
-					&sess->src_port : &sess->dst_port;
+	int ret;
 
 	guard(mutex)(&sess->lock);
 
-	port->stream_requested = false;
+	ret = mali_vpu_session_streamoff(sess, q->type);
+	if (ret)
+		dev_warn(sess->vpu_dev->dev,
+			 "failed to unprepare streaming: %d\n", ret);
+
+	if (!vb2_start_streaming_called(q))
+		v4l2_m2m_update_stop_streaming_state(sess->m2m_ctx, q);
 }
 
 static const struct vb2_ops mali_vpu_vb2_ops = {
@@ -101,6 +135,8 @@ static const struct vb2_ops mali_vpu_vb2_ops = {
 	.buf_prepare		= mali_vpu_vb2_buffer_prepare,
 	.buf_queue		= mali_vpu_vb2_buffer_queue,
 	.prepare_streaming	= mali_vpu_vb2_prepare_streaming,
+	.start_streaming	= mali_vpu_vb2_start_streaming,
+	.stop_streaming		= mali_vpu_vb2_stop_streaming,
 	.unprepare_streaming	= mali_vpu_vb2_unprepare_streaming,
 };
 
-- 
2.43.0

