Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752732;
	b=TgFw6Yd/YVWT7+74MJwjzkYTwFl3+mI2+X13RCyyBwsXUxG+RHLE3P8IyldnI4Y6UQKv
	 lwMX/nd/tx4xUUiRz3KELc3sGWBB+pKQ/+XUvW2D8xUF9nBxEOfefdAtJIUKFzm0Px5Yr
	 kiOfE/IUuo3PLIKEpFAW99Nr2C4LCEldnOWvCjkI6/Q0JNW6BN32TKSOJq9MRgsTzdU0j
	 lvezgZqoQqeaCJgj2rSn8k0Y7hR6spDqD/OHJJkbiTbqBu9NzLeYSIexaFwTwwOeBp6jH
	 lh5uJ9MTp+uycfRxcksDmElaOo4A79dYy17PrK8KdFaHADnYQaB2KPzLuMo1B6cZN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752732;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TW7Vj3uvYNJl90711/WLGbnu0m/julFtIYSUGKRW080=;
	b=J8h1sBAz1+HT6jIjRvNb30709uIxJpEEXZr3KwmjEzqUGQeYpyBPs902iv65XwjJuVzm
	 f6hM4CNw3Ty0uoI1c8OUBkyV+TMihzFDL5gCp/rdfCoU0B2U+8e5KEtyAx7RNwizEt4Pz
	 snL7I65O+cgbNS/HWC/+65Io6uWsxMlfzk2eSREWt+ty0GyuFL8nx2Q/Gd+PICypgKdbs
	 q/ycpnCp/CYEtgQNk/4pAfiT8h4bLXkA3BrT8/cJ4MD5llbVYNxGu1sr1yl24cIocZpWc
	 quNXHSd6GmhOkPY8Vem8Zqqs5GJd8O+a9HZ7nQWa5lcrDLgbgWgao8FE0c7eUNBZZPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Akt49yI+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82721606A6A2;
	Tue,  8 Dec 2026 17:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82721606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Akt49yI+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 611AA1576;
	Tue,  8 Dec 2026 09:58:48 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 66E2F3F871;
	Tue,  8 Dec 2026 09:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752731; bh=BpYxWDvcQE9uas1PgUq4D/uEVvhBNfepjilyBhVxC9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Akt49yI+AS2z161Y1QTaZRaahpWq4GrL94Uhlsa4Y36Va0eNP71+dO83SzrR4Z88F
	 ky761LCF5ZiFOxHEtICBG3d6g0BTIIqcKRcCjJyhDf5UmWoQDIMC0BhR0zT9+c5ELf
	 cp3d0BbOZjr50BhDUS8+gOFcMXOsNM0pdY8G135c=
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
Subject: [PATCH v2 21/27] media: mali-vpu: handle fatal firmware error
Date: Tue,  8 Dec 2026 17:57:34 +0000
Message-ID: <20261208175752.2626037-22-charvi.mehta@arm.com>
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

Record the first fatal error encountered by a session so that failures
are propagated consistently instead of allowing firmware operations to
continue on an unusable session.

On firmware loading, initialization, message handling or response timeout
errors, stop the firmware state machine, terminate the scheduled session,
mark both vb2 queues as failed and wake any firmware waiters. Reject
subsequent buffer and streaming operations with the recorded error.

Signed-off-by: Rath Sankaralingam <rath.sankaralingam@arm.com>
---
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   |   3 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 105 +++++++++++++++---
 .../platform/arm/mali-vpu/mali-vpu-session.h  |   5 +
 3 files changed, 100 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
index 15298e5a933b7..767a5d59b7f10 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
@@ -202,6 +202,9 @@ int mali_vpu_vb2_buffer_prepare(struct vb2_buffer *vb2_buf)
 
 	guard(mutex)(&sess->lock);
 
+	if (sess->error)
+		return sess->error;
+
 	port = V4L2_TYPE_IS_OUTPUT(vb2_buf->vb2_queue->type) ? &sess->src_port :
 							       &sess->dst_port;
 	pix_mp = &port->curr_fmt.fmt.pix_mp;
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index b0516a5e37cba..986f5300b8e85 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -22,6 +22,8 @@
 static const unsigned int mali_vpu_fw_response_timeout_ms = 10000;
 static const unsigned int mali_vpu_fw_load_timeout_ms     = 10000;
 
+static void mali_vpu_session_set_error(struct mali_vpu_session *sess, int error);
+
 static struct mali_vpu_port *
 mali_vpu_session_get_port(struct mali_vpu_session *sess, enum v4l2_buf_type type)
 {
@@ -223,7 +225,10 @@ static int mali_vpu_submit_deferred_bufs_for_queue(struct mali_vpu_session *sess
 			continue;
 		}
 
-		/* Propagate an invalid firmware ring index. */
+		/*
+		 * Firmware ring index invalid. Caller triggers set_error on return
+		 * which marks error on both queues.
+		 */
 		if (ret == -EPROTO)
 			return ret;
 
@@ -254,6 +259,10 @@ static int mali_vpu_submit_deferred_bufs(struct mali_vpu_session *sess)
 
 err_submit:
 	dev_err(sess->vpu_dev->dev, "failed to queue deferred buffers\n");
+
+	if (ret == -EPROTO)
+		mali_vpu_session_set_error(sess, ret);
+
 	return ret;
 }
 
@@ -290,6 +299,31 @@ static void mali_vpu_session_buffer_done(struct mali_vpu_session *sess,
 	v4l2_m2m_buf_done(vbuf, state);
 }
 
+static void mali_vpu_session_set_error(struct mali_vpu_session *sess, int error)
+{
+	struct vb2_queue *src_q;
+	struct vb2_queue *dst_q;
+
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->error)
+		return;
+
+	sess->error = error;
+	sess->fw_requested_state = MALI_VPU_FW_STATE_STOPPED;
+	sess->fw_state = MALI_VPU_FW_STATE_STOPPED;
+
+	mali_vpu_sched_session_terminate(&sess->sched_sess, &sess->vpu_dev->sched);
+
+	src_q = v4l2_m2m_get_src_vq(sess->m2m_ctx);
+	dst_q = v4l2_m2m_get_dst_vq(sess->m2m_ctx);
+
+	vb2_queue_error(src_q);
+	vb2_queue_error(dst_q);
+
+	wake_up(&sess->fw_waitq);
+}
+
 static int mali_vpu_session_handle_fw_msg(struct mali_vpu_session *sess,
 					  const struct mali_vpu_fw_msg *fw_msg)
 {
@@ -353,7 +387,8 @@ static int mali_vpu_session_wait_pending(struct mali_vpu_session *sess)
 
 	lockdep_assert_held(&sess->lock);
 
-	while (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
+	while (!sess->error &&
+	       sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
 	       sess->fw.pending_response_count) {
 		/*
 		 * Let IRQ work process responses and update pending_response_count.
@@ -362,6 +397,7 @@ static int mali_vpu_session_wait_pending(struct mali_vpu_session *sess)
 		mutex_unlock(&sess->lock);
 
 		timeout = wait_event_timeout(sess->fw_waitq,
+					     READ_ONCE(sess->error) ||
 					     READ_ONCE(sess->fw_bin_state) !=
 					     MALI_VPU_SESSION_FW_BIN_READY ||
 					     !READ_ONCE(sess->fw.pending_response_count),
@@ -369,11 +405,14 @@ static int mali_vpu_session_wait_pending(struct mali_vpu_session *sess)
 
 		mutex_lock(&sess->lock);
 
+		if (sess->error)
+			return sess->error;
+
 		if (!timeout && sess->fw.pending_response_count)
-			return -ETIMEDOUT;
+			mali_vpu_session_set_error(sess, -ETIMEDOUT);
 	}
 
-	return 0;
+	return sess->error;
 }
 
 static int mali_vpu_session_fw_init(struct mali_vpu_session *sess)
@@ -484,6 +523,7 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 		goto err_mmu_cleanup;
 	}
 
+	sess->error = 0;
 	sess->fw_bin = NULL;
 	sess->src_port.stream_requested = false;
 	sess->dst_port.stream_requested = false;
@@ -533,6 +573,9 @@ int mali_vpu_session_qbuf(struct mali_vpu_session *sess, struct vb2_buffer *vb2_
 			mali_vpu_session_get_port(sess, vb2_buf->type);
 	int ret;
 
+	if (sess->error)
+		return sess->error;
+
 	if (!port->stream_requested ||
 	    !mali_vpu_session_can_stream(sess) ||
 	    sess->fw_state != MALI_VPU_FW_STATE_RUNNING) {
@@ -645,6 +688,9 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 
 	lockdep_assert_held(&sess->lock);
 
+	if (sess->error)
+		return sess->error;
+
 	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
 	    sess->fw_requested_state != sess->fw_state &&
 	    sess->fw_requested_state != MALI_VPU_FW_STATE_RUNNING)
@@ -655,8 +701,10 @@ int mali_vpu_session_prepare_streaming(struct mali_vpu_session *sess,
 	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY &&
 	    mali_vpu_session_can_stream(sess)) {
 		ret = mali_vpu_session_fw_init(sess);
-		if (ret)
+		if (ret) {
+			mali_vpu_session_set_error(sess, ret);
 			goto err_rollback;
+		}
 	}
 
 	return 0;
@@ -680,18 +728,31 @@ int mali_vpu_session_streamoff(struct mali_vpu_session *sess, enum v4l2_buf_type
 
 	port->stream_requested = false;
 
+	if (sess->error)
+		return 0;
+
 	if (sess->fw_bin_state != MALI_VPU_SESSION_FW_BIN_READY ||
 	    !sess->sched_sess.lsid)
 		return 0;
 
-	if (mali_vpu_is_raw_q(sess, type))
-		return mali_vpu_session_wait_pending(sess);
+	if (mali_vpu_is_raw_q(sess, type)) {
+		ret = mali_vpu_session_wait_pending(sess);
+		if (ret)
+			goto err_session;
+
+		return 0;
+	}
 
 	ret = mali_vpu_session_fw_stop(sess);
 	if (ret)
-		return ret;
+		goto err_session;
 
 	return mali_vpu_session_wait_pending(sess);
+
+err_session:
+	mali_vpu_session_set_error(sess, ret);
+
+	return ret;
 }
 
 static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
@@ -714,13 +775,15 @@ static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
 	 * A synchronous cache hit precedes marking the port requested.
 	 * An asynchronous callback waits for vb2 to finish the queue operation.
 	 */
-	if (!same_thread && mali_vpu_both_ports_unrequested(sess)) {
+	if (sess->error ||
+	    (!same_thread && mali_vpu_both_ports_unrequested(sess))) {
 		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
 		goto err_cache_put;
 	}
 
 	if (vpu_fw_bin->load_status) {
 		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+		mali_vpu_session_set_error(sess, vpu_fw_bin->load_status);
 		goto err_cache_put;
 	}
 
@@ -733,6 +796,7 @@ static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
 	ret = mali_vpu_sched_session_prepare(&sess->sched_sess, sess);
 	if (ret) {
 		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+		mali_vpu_session_set_error(sess, ret);
 		goto err_cache_put;
 	}
 
@@ -742,6 +806,7 @@ static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
 		dev_err(sess->vpu_dev->dev,
 			"failed to initialise firmware: %d\n", ret);
 		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+		mali_vpu_session_set_error(sess, ret);
 		goto err_cache_put;
 	}
 
@@ -757,6 +822,7 @@ static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
 			dev_err(sess->vpu_dev->dev,
 				"failed to start streaming: %d\n", ret);
 			sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+			mali_vpu_session_set_error(sess, ret);
 			goto err_fw_cleanup;
 		}
 	}
@@ -809,6 +875,9 @@ int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess)
 
 	lockdep_assert_held(&sess->lock);
 
+	if (sess->error)
+		return sess->error;
+
 	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY ||
 	    sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_LOADING)
 		return 0;
@@ -825,6 +894,7 @@ int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess)
 	ret = mali_vpu_fw_cache_get(sess->vpu_dev->fw_cache, &fw_key, sess->fw_event);
 	if (ret) {
 		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+		mali_vpu_session_set_error(sess, ret);
 		complete_all(&sess->fw_load_done);
 		return ret;
 	}
@@ -840,31 +910,40 @@ void mali_vpu_session_irq(struct mali_vpu_session *sess)
 
 	mutex_lock(&sess->lock);
 
+	if (sess->error)
+		goto unlock_mutex;
+
 	ret = mali_vpu_fw_handle_rpc(&sess->fw, &flush_mmu);
 	if (ret) {
 		if (flush_mmu)
 			mali_vpu_sched_flush_mmu(&sess->sched_sess, &sess->vpu_dev->sched);
 		mali_vpu_sched_send_irq(&sess->sched_sess, &sess->vpu_dev->sched);
 
-		if (ret < 0)
+		if (ret < 0) {
+			mali_vpu_session_set_error(sess, ret);
 			goto unlock_mutex;
+		}
 	}
 
 	do {
 		ret = mali_vpu_fw_parse_msg(&sess->fw, &msg);
-		if (ret < 0)
+		if (ret < 0) {
+			mali_vpu_session_set_error(sess, ret);
 			goto unlock_mutex;
+		}
 
 		if (!ret)
 			break;
 
 		ret = mali_vpu_session_handle_fw_msg(sess, &msg);
-		if (ret)
+		if (ret < 0) {
+			mali_vpu_session_set_error(sess, ret);
 			goto unlock_mutex;
+		}
 	} while (ret >= 0);
 
-unlock_mutex:
 	wake_up(&sess->fw_waitq);
 
+unlock_mutex:
 	mutex_unlock(&sess->lock);
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 6788191ab0f23..2392f26837191 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -60,6 +60,9 @@ struct mali_vpu_port {
  * Session cleanup waits for an in-flight callback before releasing the
  * session-owned binary reference and callback event. On timeout, it cancels
  * the pending cache waiter or waits for an already claimed callback.
+ *
+ * Errors follow the session error-handling policy. A FAILED binary state alone
+ * does not imply that another STREAMON can recover the session.
  */
 enum mali_vpu_session_fw_bin_state {
 	MALI_VPU_SESSION_FW_BIN_UNINITIALIZED = 0,
@@ -101,6 +104,7 @@ enum mali_vpu_session_fw_bin_state {
  * @fw_requested_state: Last firmware state requested by the driver.
  * @sched_sess: Scheduler state used to map this session to an LSID.
  * @ncores: Number of cores assigned to this session by scheduler.
+ * @error: Fatal session error code.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
@@ -129,6 +133,7 @@ struct mali_vpu_session {
 
 	struct mali_vpu_sched_session	sched_sess;
 	u32				ncores;
+	int				error;
 };
 
 int mali_vpu_session_init(struct mali_vpu_session *sess);
-- 
2.43.0

