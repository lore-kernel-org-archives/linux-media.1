Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752711;
	b=LKAOj5fbkXz20TC+54U8pHBOcgLtB6J4XjYIx2Zv5ax8YHwo0DaSlNbZhLjqYBBjHGC/
	 55Hj7xhT46XCKgD4++C3x14W/s4PtS/0ThbKa6B5oa1f+OXfNmObOKRV1lNemwqY4OsAt
	 uYjiapxp+UNfz4lRf/FFDUAh0vAIhJnem+jHLyWt1wfVSfVbekTkE8MGm3tcchx/rlbBK
	 NRuQQkD7JH1pbnrHRHtRTUU3qOiD3KgoKFiEoek/oS1J0fHA1IRuCAO10Lq5YLyaXxiOo
	 5NGQDtx8AEQdwElmfdzJuC08mSYk4asxPK48b0/B9iDtdXl8b2XMVPLwZqgKoPc4IFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752711;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FvjR0Xs1jvYsa6G6BKhE8ywCeWVLtaiI9Df5WqdoC00=;
	b=JPcr1BIU2/uBSyFb7e4ekX+Hi47vpmzw/ZluQ2qglzJpBbKiTW0NTUZcr3ayo7HiEtAh
	 /UXLSlJo7IcQrHxwTnrfIV6EL28l70CCv+M2FbNaJeTZII22zvjJAhhvmVXwBCnhMx33u
	 iHOud8BsvUWuN/Xtyo93aOX6AhufbcseanuP3f4knJIj7WraaKyGVOT6gCsl/y+dKDYpB
	 fX75sq57ESs9f2T5s5GaHfP1AypfqNkr3pBywf9wr9TM7QLJYaWX1DM6n9yhPOIvcw6KY
	 Hu8w7fiUnpJypUDkbsh1VfmQ3RyMhKz924MgoETS15CERYBcDCHzSqdimTvFbTRK3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BoCEZgxj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4916060A2626;
	Tue,  8 Dec 2026 17:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4916060A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BoCEZgxj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2CAEB1476;
	Tue,  8 Dec 2026 09:58:28 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 336F73F86F;
	Tue,  8 Dec 2026 09:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752710; bh=AlSAa8B1p/KE/AxRtHEgjQciilQn1ya3LVmFnIKCAs0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BoCEZgxjwBkpotqTif+Nw0fDTrWmrkWo4xyhd/eXNKWIv5LHrsxYKREPsEtJmE5xs
	 hXCrQlYFJL/BxBIibFPJplZsFkfC3rYn6LvU2EV4MB3/VJ4BpdJl0tc1WrJvVWcQJi
	 5f0MF2DdTtdb1J5cCQp2Q4H18ooTaNhACgn6rric=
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
Subject: [PATCH v2 11/27] media: mali-vpu: load firmware for decoder sessions
Date: Tue,  8 Dec 2026 17:57:24 +0000
Message-ID: <20261208175752.2626037-12-charvi.mehta@arm.com>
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

Request the firmware binary during preparation of the decoder coded queue.
Build the cache key from the coded format and session role. Propagate
request submission errors through the VB2 prepare_streaming callback.

Track asynchronous firmware loading per session. Retain the cache
reference after a successful load and release failed or late results.

During the session teardown, wait for firmware loading with a timeout.
On timeout, cancel the pending cache waiter. If completion has already
claimed the waiter, wait for its callback before releasing session
resources.

This establishes firmware-binary loading and ownership only. Firmware
address-space construction and execution are added in subsequent
changes.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../arm/mali-vpu/mali-vpu-firmware-cache.c    |  45 +++++
 .../arm/mali-vpu/mali-vpu-firmware-cache.h    |   2 +
 .../platform/arm/mali-vpu/mali-vpu-formats.c  |   7 +
 .../platform/arm/mali-vpu/mali-vpu-formats.h  |   1 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 190 +++++++++++++++++-
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  45 ++++-
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |   5 +-
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      |  33 +++
 8 files changed, 322 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
index d8c1ba168a6a4..01f1b4d2fd8d8 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
@@ -393,6 +393,51 @@ void mali_vpu_fw_cache_put(struct mali_vpu_fw_bin *bin)
 	kref_put(&bin->refcount, mali_vpu_fw_bin_release);
 }
 
+bool mali_vpu_fw_cache_cancel_waiter(struct mali_vpu_fw_cache *cache,
+				     struct mali_vpu_fw_event *event)
+{
+	struct mali_vpu_fw_bin *cancelled_bin = NULL;
+	struct mali_vpu_fw_event *waiter;
+	struct mali_vpu_fw_bin *bin;
+
+	if (!cache || !event)
+		return false;
+
+	mutex_lock(&cache->lock);
+
+	list_for_each_entry(bin, &cache->fw_bins, cache_link) {
+		mutex_lock(&bin->lock);
+
+		list_for_each_entry(waiter, &bin->event_list, link) {
+			if (waiter != event)
+				continue;
+
+			list_del_init(&event->link);
+			cancelled_bin = bin;
+			break;
+		}
+
+		mutex_unlock(&bin->lock);
+
+		if (cancelled_bin)
+			break;
+	}
+
+	mutex_unlock(&cache->lock);
+
+	if (!cancelled_bin)
+		return false;
+
+	/*
+	 * Every successful cache_get() owns one caller reference. Since the
+	 * callback will no longer run for this waiter, release that reference
+	 * here.
+	 */
+	mali_vpu_fw_cache_put(cancelled_bin);
+
+	return true;
+}
+
 static void mali_vpu_fw_cache_prune(struct mali_vpu_fw_cache *cache)
 {
 	LIST_HEAD(prune_list);
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.h
index ef4e1d3fa5eaa..0bfb190c33a11 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.h
@@ -181,5 +181,7 @@ int mali_vpu_fw_cache_get(struct mali_vpu_fw_cache *cache,
 			  const struct mali_vpu_fw_key *key,
 			  struct mali_vpu_fw_event *event);
 void mali_vpu_fw_cache_put(struct mali_vpu_fw_bin *bin);
+bool mali_vpu_fw_cache_cancel_waiter(struct mali_vpu_fw_cache *cache,
+				     struct mali_vpu_fw_event *event);
 
 #endif /* __MALI_VPU_FIRMWARE_CACHE_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
index d20a8768c00d4..27c2654c184c4 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
@@ -11,6 +11,13 @@
 #include "mali-vpu-formats.h"
 #include "mali-vpu-session.h"
 
+bool mali_vpu_is_coded_q(const struct mali_vpu_session *sess, enum v4l2_buf_type type)
+{
+	if (sess->role == MALI_VPU_DECODER)
+		return V4L2_TYPE_IS_OUTPUT(type);
+	return V4L2_TYPE_IS_CAPTURE(type);
+}
+
 const struct mali_vpu_format_desc *
 mali_vpu_find_format(struct mali_vpu_session *sess, u32 pixfmt,
 		     enum v4l2_buf_type type)
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
index 5703142b93b46..37198325ee481 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
@@ -33,5 +33,6 @@ const struct mali_vpu_format_desc *mali_vpu_find_format(struct mali_vpu_session
 int mali_vpu_fill_pixmp_fmt(const struct mali_vpu_format_desc *fmt,
 			    u32 width, u32 height,
 			    struct v4l2_pix_format_mplane *pix_mp);
+bool mali_vpu_is_coded_q(const struct mali_vpu_session *sess, enum v4l2_buf_type type);
 
 #endif /* __MALI_VPU_FORMATS_H__ */
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
index e213b6d2a42c0..7676723f22f93 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
@@ -6,16 +6,20 @@
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 #include <media/v4l2-mem2mem.h>
 
 #include "mali-vpu-session.h"
 #include "mali-vpu-controls.h"
 #include "mali-vpu-dec.h"
+#include "mali-vpu-firmware-cache.h"
 #include "mali-vpu-formats.h"
 #include "mali-vpu-variant.h"
 #include "mali-vpu-vb2.h"
 
+static const unsigned int mali_vpu_fw_load_timeout_ms     = 10000;
+
 static int mali_vpu_set_default_port_fmt(struct mali_vpu_port *port,
 					 enum v4l2_buf_type type,
 					 u32 width, u32 height)
@@ -60,6 +64,13 @@ static int mali_vpu_set_port_defaults(struct mali_vpu_session *sess)
 					     fmsz->height_default);
 }
 
+static bool
+mali_vpu_both_ports_unrequested(struct mali_vpu_session *sess)
+{
+	return !sess->src_port.stream_requested &&
+	       !sess->dst_port.stream_requested;
+}
+
 int mali_vpu_session_init(struct mali_vpu_session *sess)
 {
 	int ret;
@@ -86,6 +97,8 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 		goto err_mutex_destroy;
 	}
 
+	sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+
 	ret = mali_vpu_ctrls_init(sess);
 	if (ret) {
 		dev_err(sess->vpu_dev->dev, "failed to initialise controls: %d\n", ret);
@@ -98,8 +111,22 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 		goto err_ctrls_cleanup;
 	}
 
+	sess->fw_event = kzalloc(sizeof(*sess->fw_event), GFP_KERNEL);
+	if (!sess->fw_event) {
+		ret = -ENOMEM;
+		goto err_mmu_cleanup;
+	}
+
+	sess->fw_bin = NULL;
+	sess->src_port.stream_requested = false;
+	sess->dst_port.stream_requested = false;
+	init_completion(&sess->fw_load_done);
+
 	return 0;
 
+err_mmu_cleanup:
+	mali_vpu_mmu_cleanup(&sess->mmu);
+
 err_ctrls_cleanup:
 	mali_vpu_ctrls_cleanup(sess);
 
@@ -112,10 +139,69 @@ int mali_vpu_session_init(struct mali_vpu_session *sess)
 	return ret;
 }
 
-void mali_vpu_session_cleanup(struct mali_vpu_session *sess)
+static void mali_vpu_session_release_fw_bin(struct mali_vpu_session *sess)
 {
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY) {
+		mali_vpu_fw_cache_put(sess->fw_bin);
+		sess->fw_bin = NULL;
+		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+		return;
+	}
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_FAILED)
+		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+}
+
+int mali_vpu_session_cleanup(struct mali_vpu_session *sess)
+{
+	struct mali_vpu_dev *vpu_dev = sess->vpu_dev;
+	int fw_load_ret = 0;
+	bool waiter_cancelled = false;
+
+	mutex_lock(&sess->lock);
+
+	sess->src_port.stream_requested = false;
+	sess->dst_port.stream_requested = false;
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_LOADING) {
+		mutex_unlock(&sess->lock);
+
+		if (!wait_for_completion_timeout(&sess->fw_load_done,
+						 msecs_to_jiffies(mali_vpu_fw_load_timeout_ms))) {
+			dev_warn(vpu_dev->dev,
+				 "firmware load timed out\n");
+			fw_load_ret = -ETIMEDOUT;
+
+			waiter_cancelled = mali_vpu_fw_cache_cancel_waiter(vpu_dev->fw_cache,
+									   sess->fw_event);
+
+			/*
+			 * The waiter was not found in the cache list, so
+			 * firmware completion may already have claimed it for
+			 * callback execution. Wait for the callback to finish
+			 * before freeing the session and its event.
+			 */
+			if (!waiter_cancelled)
+				wait_for_completion(&sess->fw_load_done);
+		}
+
+		mutex_lock(&sess->lock);
+
+		if (waiter_cancelled)
+			sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+	}
+
+	mutex_unlock(&sess->lock);
+
 	mutex_lock(&sess->vq_lock);
 
+	mutex_lock(&sess->lock);
+	mali_vpu_session_release_fw_bin(sess);
+	mutex_unlock(&sess->lock);
+
+	/* Queue release invokes callbacks that take sess->lock. */
 	if (sess->m2m_ctx) {
 		v4l2_m2m_ctx_release(sess->m2m_ctx);
 		sess->m2m_ctx = NULL;
@@ -124,8 +210,110 @@ void mali_vpu_session_cleanup(struct mali_vpu_session *sess)
 
 	mutex_unlock(&sess->vq_lock);
 
+	kfree(sess->fw_event);
 	mali_vpu_mmu_cleanup(&sess->mmu);
 	mali_vpu_ctrls_cleanup(sess);
 	mutex_destroy(&sess->lock);
 	mutex_destroy(&sess->vq_lock);
+
+	return fw_load_ret;
+}
+
+static void mali_vpu_session_fw_bin_ready(struct mali_vpu_fw_bin *vpu_fw_bin,
+					  void *arg,
+					  bool same_thread)
+{
+	struct mali_vpu_session *sess = arg;
+
+	/* A synchronous cache hit runs with both locks already held. */
+	if (!same_thread) {
+		mutex_lock(&sess->vq_lock);
+		mutex_lock(&sess->lock);
+	}
+
+	lockdep_assert_held(&sess->vq_lock);
+	lockdep_assert_held(&sess->lock);
+
+	/*
+	 * A synchronous cache hit precedes marking the port requested.
+	 * An asynchronous callback waits for vb2 to finish the queue operation.
+	 */
+	if (!same_thread && mali_vpu_both_ports_unrequested(sess)) {
+		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_UNINITIALIZED;
+		goto err_cache_put;
+	}
+
+	if (vpu_fw_bin->load_status) {
+		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+		goto err_cache_put;
+	}
+
+	sess->fw_bin = vpu_fw_bin;
+
+	sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_READY;
+
+	goto out_complete;
+
+err_cache_put:
+	mali_vpu_fw_cache_put(vpu_fw_bin);
+
+	sess->fw_bin = NULL;
+
+out_complete:
+	complete_all(&sess->fw_load_done);
+
+	if (!same_thread) {
+		mutex_unlock(&sess->lock);
+		mutex_unlock(&sess->vq_lock);
+	}
+}
+
+static u32 mali_vpu_coded_q_fourcc(const struct mali_vpu_session *sess)
+{
+	if (sess->role == MALI_VPU_DECODER)
+		return sess->src_port.curr_fmt.fmt.pix_mp.pixelformat;
+	return sess->dst_port.curr_fmt.fmt.pix_mp.pixelformat;
+}
+
+static int mali_vpu_session_build_fw_key(const struct mali_vpu_session *sess,
+					 u32 codec_fourcc,
+					 struct mali_vpu_fw_key *key)
+{
+	if (!key || !sess)
+		return -EINVAL;
+
+	key->codec_fourcc = codec_fourcc;
+	key->session_role = sess->role;
+
+	return 0;
+}
+
+int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess)
+{
+	struct mali_vpu_fw_key fw_key;
+	int ret;
+
+	lockdep_assert_held(&sess->lock);
+
+	if (sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_READY ||
+	    sess->fw_bin_state == MALI_VPU_SESSION_FW_BIN_LOADING)
+		return 0;
+
+	ret = mali_vpu_session_build_fw_key(sess, mali_vpu_coded_q_fourcc(sess), &fw_key);
+	if (ret)
+		return ret;
+
+	sess->fw_event->fw_bin_ready = mali_vpu_session_fw_bin_ready;
+	sess->fw_event->arg = sess;
+	sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_LOADING;
+	reinit_completion(&sess->fw_load_done);
+
+	ret = mali_vpu_fw_cache_get(sess->vpu_dev->fw_cache, &fw_key, sess->fw_event);
+	if (ret) {
+		sess->fw_bin_state = MALI_VPU_SESSION_FW_BIN_FAILED;
+		complete_all(&sess->fw_load_done);
+		return ret;
+	}
+
+	return 0;
 }
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
index 82b0407675691..053d284156fa2 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
@@ -6,6 +6,7 @@
 #ifndef __MALI_VPU_SESSION_H__
 #define __MALI_VPU_SESSION_H__
 
+#include <linux/completion.h>
 #include <linux/mutex.h>
 #include <linux/videodev2.h>
 #include <media/v4l2-ctrls.h>
@@ -16,15 +17,42 @@
 #include "mali-vpu-mmu.h"
 
 struct v4l2_m2m_ctx;
+struct mali_vpu_fw_bin;
+struct mali_vpu_fw_event;
 
 /**
  * struct mali_vpu_port - format state of a src/dst queue in a session.
  * @curr_fmt: V4L2 format currently configured for the port
  * @supported_fmts: Pointer to the immutable format list in the device variant.
+ * @stream_requested: The queue is being prepared for streaming or has
+ *                    completed preparation. Protected by session lock.
  */
 struct mali_vpu_port {
 	struct v4l2_format		curr_fmt;
 	const struct mali_vpu_format_list *supported_fmts;
+	bool				stream_requested;
+};
+
+/*
+ * Firmware binary load lifecycle
+ *
+ * Preparing the coded queue starts an asynchronous firmware request.
+ * The binary request does not require queued buffers and does not wait for
+ * loading to complete. READY and LOADING requests are reused.
+ *
+ * A cache hit may invoke the callback synchronously. An asynchronous callback
+ * discards its result if neither port requests streaming. A successfully
+ * loaded binary is retained until session cleanup.
+ *
+ * Session cleanup waits for an in-flight callback before releasing the
+ * session-owned binary reference and callback event. On timeout, it cancels
+ * the pending cache waiter or waits for an already claimed callback.
+ */
+enum mali_vpu_session_fw_bin_state {
+	MALI_VPU_SESSION_FW_BIN_UNINITIALIZED = 0,
+	MALI_VPU_SESSION_FW_BIN_LOADING,
+	MALI_VPU_SESSION_FW_BIN_READY,
+	MALI_VPU_SESSION_FW_BIN_FAILED,
 };
 
 /**
@@ -38,8 +66,9 @@ struct mali_vpu_port {
  * @vq_lock: Serializes per-session queue operations. Shared by both vb2
  *           queues. video_device::lock is unset so sessions can run
  *           independently. Queue ioctls acquire this mutex through the
- *           V4L2 core. S_FMT acquires it explicitly. Acquire this mutex
- *           before @lock when both are needed.
+ *           V4L2 core. S_FMT and the asynchronous firmware-load callback
+ *           acquire it explicitly. Acquire this mutex before @lock when
+ *           both are needed.
  * @lock: Protects session state, including formats.
  *        G_FMT and TRY_FMT acquire it explicitly.
  *        The control handler shares this mutex.
@@ -48,6 +77,10 @@ struct mali_vpu_port {
  * @ctrl_handler: V4L2 control handler bound to this session.
  * @fh: V4L2 file handle for this session.
  * @m2m_ctx: V4L2 mem2mem context for this session.
+ * @fw_bin: Pointer to firmware binary loaded for this session.
+ * @fw_event: Firmware binary load event callback structure for this session.
+ * @fw_bin_state: Session firmware binary status.
+ * @fw_load_done: Completion used to synchronize teardown with an in-flight firmware load.
  */
 struct mali_vpu_session {
 	struct mali_vpu_dev		*vpu_dev;
@@ -64,10 +97,16 @@ struct mali_vpu_session {
 
 	struct v4l2_fh		fh;
 	struct v4l2_m2m_ctx	*m2m_ctx;
+
+	struct mali_vpu_fw_bin			*fw_bin;
+	struct mali_vpu_fw_event		*fw_event;
+	enum mali_vpu_session_fw_bin_state	fw_bin_state;
+	struct completion			fw_load_done;
 };
 
 int mali_vpu_session_init(struct mali_vpu_session *sess);
-void mali_vpu_session_cleanup(struct mali_vpu_session *sess);
+int mali_vpu_session_cleanup(struct mali_vpu_session *sess);
+int mali_vpu_session_request_fw_load(struct mali_vpu_session *sess);
 
 static inline struct mali_vpu_session *mali_vpu_get_session(struct file *filp)
 {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
index 2f3f39c500218..fcc9df50a12b2 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
@@ -62,12 +62,13 @@ static int mali_vpu_open(struct file *filp)
 static int mali_vpu_release(struct file *filp)
 {
 	struct mali_vpu_session *sess = mali_vpu_get_session(filp);
+	int ret = 0;
 
-	mali_vpu_session_cleanup(sess);
+	ret = mali_vpu_session_cleanup(sess);
 	v4l2_fh_del(&sess->fh, filp);
 	v4l2_fh_exit(&sess->fh);
 	kfree(sess);
-	return 0;
+	return ret;
 }
 
 const struct v4l2_file_operations mali_vpu_fops = {
diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
index 1f44a2d73c97f..ae77fe68a50a1 100644
--- a/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
+++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
@@ -63,12 +63,45 @@ static void mali_vpu_vb2_buffer_queue(struct vb2_buffer *vb2_buf)
 	v4l2_m2m_buf_queue(sess->m2m_ctx, v4l2_buf);
 }
 
+static int mali_vpu_vb2_prepare_streaming(struct vb2_queue *q)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
+	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
+					&sess->src_port : &sess->dst_port;
+	int ret;
+
+	lockdep_assert_held(&sess->vq_lock);
+	guard(mutex)(&sess->lock);
+
+	if (mali_vpu_is_coded_q(sess, q->type)) {
+		ret = mali_vpu_session_request_fw_load(sess);
+		if (ret)
+			return ret;
+	}
+
+	port->stream_requested = true;
+	return 0;
+}
+
+static void mali_vpu_vb2_unprepare_streaming(struct vb2_queue *q)
+{
+	struct mali_vpu_session *sess = vb2_get_drv_priv(q);
+	struct mali_vpu_port *port = V4L2_TYPE_IS_OUTPUT(q->type) ?
+					&sess->src_port : &sess->dst_port;
+
+	guard(mutex)(&sess->lock);
+
+	port->stream_requested = false;
+}
+
 static const struct vb2_ops mali_vpu_vb2_ops = {
 	.queue_setup		= mali_vpu_vb2_queue_setup,
 	.buf_out_validate	= mali_vpu_vb2_buffer_out_validate,
 	.buf_init		= mali_vpu_vb2_buffer_init,
 	.buf_prepare		= mali_vpu_vb2_buffer_prepare,
 	.buf_queue		= mali_vpu_vb2_buffer_queue,
+	.prepare_streaming	= mali_vpu_vb2_prepare_streaming,
+	.unprepare_streaming	= mali_vpu_vb2_unprepare_streaming,
 };
 
 static void mali_vpu_queue_init_type(struct mali_vpu_session *sess,
-- 
2.43.0

