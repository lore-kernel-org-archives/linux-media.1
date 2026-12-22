Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927924;
	b=I/vFdvrYY1FlC/5pF1ElLpjaEEdLU/gHH4U/EpTc2Fmus83gcVr+ZT4+1bI2Cu6lw2nk
	 pgodQDLh48Wop3P2zwPPLfJsSfhwgqRR0SweXFcOP4PTn5oXnD8NXKfDvsFSJGGt/X4ZZ
	 G4Sn+Lh8wNeB0g4oQSd5tFn0arxCwuILWePWkrQwIVTf3JVhf7zgwNXP4+SvzIgqOcN9B
	 dexjbbLbF4b74ufLa8LeWYzqzHrPuKSO1Vj4uQidUSxXE4qvO9LitFjHMzmZ9REP9YpsM
	 mEE6VT3+O1q5kvAVij3hWo4sq4jpHpc7QFZHAEWV99S48mPvyrc9RSf9lBEzwNYHI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927924;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eqss6ClOEuWKp9p8pphlT+RZDHiK3nf6VrsyDVwkGVo=;
	b=S7f0DkCqKcLJC35ZG/Tiygssr10JPhaCDayFMZdRxE/t0gvE+RF/tD1i1V2W2tIbBqCK
	 BHz6ZMce7zkNkSJsU0/qeRDy94c6RVO3azt3DSu5nUVjla7b8bc7XTycWbKUrvI4KZ4lM
	 e/70anOa0DuX6z3m5jnyBpNkyy9pcie2Ywq51AZ4O2XuMDfqCioYBkd6F8+UU1jUDXjec
	 ITKUef9TRW+oewnjfo3SuIJPVKpAHoAe2AngJYczTvkHgWV9y+GSwXXfarlMyL7w14ehV
	 l08Hz7fNR1gxd3UrMMpjLFZMxBPfoP7LcZVo1E8bubT4V1SzUkXP8r61tSaN5N8lgTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06356606A337;
	Tue, 22 Dec 2026 08:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06356606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 38277f6cfde111f19a56ed5b684f684d-20261222
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:0302042c-3f15-406b-8f98-a4ecda765592,IP:0,U
	RL:0,TC:0,Content:0,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:94438ed0b825235cbb42f358d7cf6b30,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:5,IP
	:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,
	LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 38277f6cfde111f19a56ed5b684f684d-20261222
X-User: chenchangcheng@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <chenchangcheng@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 755882543; Tue, 22 Dec 2026 16:25:17 +0800
From: Chen Changcheng <chenchangcheng@kylinos.cn>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel <linux-kernel@vger.kernel.org>,
	ccc194101@163.com,
	Chen Changcheng <chenchangcheng@kylinos.cn>
Subject: [PATCH] media: uvcvideo: Serve cached control values without waking the device
Date: Tue, 22 Dec 2026 16:25:13 +0800
Message-Id: <20261222082513.96138-1-chenchangcheng@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

VIDIOC_G_CTRL and VIDIOC_G_EXT_CTRLS acquire a PM reference on every
call, even when the requested values are already cached and no USB
transfer is needed.  For userspace polling control values at intervals
shorter than the autosuspend delay, this prevents the device from ever
suspending.

Add uvc_ctrl_all_cached() to check whether all controls in a request
can be served from the cache.  When it returns true, skip uvc_pm_get()
entirely and leave the device suspended.  Auto-update controls are
excluded since their values can change on the device without the host
knowing, and without PM the status URB is not running to deliver
change events.

Remove VIDIOC_G_CTRL and VIDIOC_G_EXT_CTRLS from the PM whitelist in
uvc_v4l2_unlocked_ioctl(); the handler now manages PM on its own, only
acquiring a reference on cache miss.

Signed-off-by: Chen Changcheng <chenchangcheng@kylinos.cn>
---
 drivers/media/usb/uvc/uvc_ctrl.c | 52 ++++++++++++++++++++++++++++++++
 drivers/media/usb/uvc/uvc_v4l2.c | 27 ++++++++++++-----
 drivers/media/usb/uvc/uvcvideo.h |  2 ++
 3 files changed, 73 insertions(+), 8 deletions(-)

diff --git a/drivers/media/usb/uvc/uvc_ctrl.c b/drivers/media/usb/uvc/uvc_ctrl.c
index d2f722bc3459..a10dae319cc1 100644
--- a/drivers/media/usb/uvc/uvc_ctrl.c
+++ b/drivers/media/usb/uvc/uvc_ctrl.c
@@ -2656,6 +2656,58 @@ int uvc_ctrl_get(struct uvc_video_chain *chain, u32 which,
 	return uvc_mapping_get_xctrl(chain, ctrl, mapping, which, xctrl);
 }
 
+/*
+ * Check whether all controls in ctrls can be served from cached values
+ * without any USB control transfer. Must be called with ctrl_mutex held.
+ *
+ * Returns true only when every control has its value already cached, so
+ * the caller can skip uvc_pm_get() and leave the device suspended.
+ */
+bool uvc_ctrl_all_cached(struct uvc_video_chain *chain, u32 which,
+			 struct v4l2_ext_controls *ctrls)
+{
+	struct v4l2_ext_control *xctrl = ctrls->controls;
+	unsigned int i;
+
+	for (i = 0; i < ctrls->count; ++xctrl, ++i) {
+		struct uvc_control_mapping *mapping;
+		struct uvc_control *ctrl;
+
+		ctrl = uvc_find_control(chain, xctrl->id, &mapping);
+		if (!ctrl)
+			return false;
+
+		/* Compound controls may allocate memory; keep on PM path. */
+		if (uvc_ctrl_mapping_is_compound(mapping))
+			return false;
+
+		switch (which) {
+		case V4L2_CTRL_WHICH_CUR_VAL:
+			/*
+			 * Auto-update controls can change on the device at any
+			 * time.  Without a PM reference the status URB is not
+			 * running, so no status event can refresh the cache.
+			 * Keep them on the PM path, matching the conservative
+			 * invalidation in uvc_ctrl_commit_entity().
+			 */
+			if (!ctrl->loaded ||
+			    (ctrl->info.flags & UVC_CTRL_FLAG_AUTO_UPDATE))
+				return false;
+			break;
+		case V4L2_CTRL_WHICH_DEF_VAL:
+		case V4L2_CTRL_WHICH_MIN_VAL:
+		case V4L2_CTRL_WHICH_MAX_VAL:
+			if (!ctrl->cached)
+				return false;
+			break;
+		default:
+			return false;
+		}
+	}
+
+	return true;
+}
+
 static int uvc_ctrl_clamp(struct uvc_video_chain *chain,
 			  struct uvc_control *ctrl,
 			  u32 v4l2_id,
diff --git a/drivers/media/usb/uvc/uvc_v4l2.c b/drivers/media/usb/uvc/uvc_v4l2.c
index 644c2f1cd8e6..f88991828ffc 100644
--- a/drivers/media/usb/uvc/uvc_v4l2.c
+++ b/drivers/media/usb/uvc/uvc_v4l2.c
@@ -798,9 +798,9 @@ static int uvc_ioctl_g_ext_ctrls(struct file *file, void *priv,
 {
 	struct uvc_fh *handle = to_uvc_fh(file);
 	struct uvc_video_chain *chain = handle->chain;
-	struct v4l2_ext_control *ctrl = ctrls->controls;
-	unsigned int i;
+	struct uvc_device *pm_dev = NULL;
 	u32 which;
+	unsigned int i;
 	int ret;
 
 	if (!ctrls->count)
@@ -825,18 +825,31 @@ static int uvc_ioctl_g_ext_ctrls(struct file *file, void *priv,
 	if (ret < 0)
 		return ret;
 
-	for (i = 0; i < ctrls->count; ++ctrl, ++i) {
-		ret = uvc_ctrl_get(chain, which, ctrl);
+	if (!uvc_ctrl_all_cached(chain, which, ctrls)) {
+		ret = uvc_pm_get(handle->stream->dev);
+		if (ret) {
+			uvc_ctrl_rollback(handle);
+			return ret;
+		}
+		pm_dev = handle->stream->dev;
+	}
+
+	for (i = 0; i < ctrls->count; i++) {
+		ret = uvc_ctrl_get(chain, which, &ctrls->controls[i]);
 		if (ret < 0) {
 			uvc_ctrl_rollback(handle);
 			ctrls->error_idx = i;
-			return ret;
+			goto out;
 		}
 	}
 
 	ctrls->error_idx = 0;
+	ret = uvc_ctrl_rollback(handle);
 
-	return uvc_ctrl_rollback(handle);
+out:
+	if (pm_dev)
+		uvc_pm_put(pm_dev);
+	return ret;
 }
 
 static int uvc_ioctl_s_try_ext_ctrls(struct uvc_fh *handle,
@@ -1219,8 +1232,6 @@ static long uvc_v4l2_unlocked_ioctl(struct file *file,
 	switch (converted_cmd) {
 	case UVCIOC_CTRL_MAP:
 	case UVCIOC_CTRL_QUERY:
-	case VIDIOC_G_CTRL:
-	case VIDIOC_G_EXT_CTRLS:
 	case VIDIOC_G_INPUT:
 	case VIDIOC_QUERYCTRL:
 	case VIDIOC_QUERYMENU:
diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
index af8cef94ffff..496b92020db8 100644
--- a/drivers/media/usb/uvc/uvcvideo.h
+++ b/drivers/media/usb/uvc/uvcvideo.h
@@ -770,6 +770,8 @@ void uvc_ctrl_status_event(struct uvc_video_chain *chain,
 			   struct uvc_control *ctrl, const u8 *data);
 
 int uvc_ctrl_begin(struct uvc_video_chain *chain);
+bool uvc_ctrl_all_cached(struct uvc_video_chain *chain, u32 which,
+			 struct v4l2_ext_controls *ctrls);
 int __uvc_ctrl_commit(struct uvc_fh *handle, int rollback,
 		      struct v4l2_ext_controls *ctrls);
 static inline int uvc_ctrl_commit(struct uvc_fh *handle,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.25.1

