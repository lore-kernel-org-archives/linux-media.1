Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826289;
	b=q5lYDqIE0+AmfHwFvanmv5Gcb+i4xn1numFTVpVQaYPNTEh7BeSdt6ho7ENCeVItUGEK
	 pBLr7hgpxNjSdktP6/an+YYOxfX0941z26LAAqWYlvSC+xg98z2kYDjUCzS0As110RgBr
	 EmfLmrOPy2fYlfNUxDnBv2bEf31WTKAXIcVLWsZxGayn0RoiQ1uRJ0kMN2LXwYtkZ+fAF
	 mFc29vnxLnAuryO/Dy/KLKtoX8APzeChH7Y1nK1tQ1GiYwaqdp5z4rQumt9Dkj+XLXXht
	 8IjgG7RUpp74E4nq9Kfi0pDLvLrxkEOZcmxOaJpqytDALiRbMo1hDH5RjAtiMfFbbDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826289;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=K5woMXosv4FEF/KyfERmvHE9B7CrYlYoi7nu0N2XNko=;
	b=eff8sg574fCtQCyr1BotVdYcy3rzximG4ForCuPWtiGfXfmE9NSWMflEgt8pZ4GHQKDS
	 kTqRVU3CEzAZ1Rjm5xZtdBKH54ydb3NsfthCTp72Ep+hq4sDwSFvFIf+11rQDgSzhFPJM
	 9a3B9IXdLYpq5PJY0bTp1e65AT3mqg+ptSv4KBxeBV4PwuugW0F22yMmP4v/D5+YSlKlj
	 mg2NgNKMgSkjH2O0ynOQmNt9gYysjr+CJceX3mLvEO7vg50p3un9ThRWz2dtw2JjxBS8k
	 RKWLC2EWZi6V/cQU/RyIHJYlBwYcjExsSmL2wOXMUUHo/9noLIZdQIgWTfImvJl8kww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=aGrD0OIA;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA25C606A684;
	Fri,  1 Jan 2027 17:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA25C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=aGrD0OIA
Received: from 192.168.0.102 (unknown [183.34.200.217])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f6d14f4;
	Sat, 2 Jan 2027 01:58:04 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>
Cc: Lewis Lakerink <lewis@retsim.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Kyrie Wu <kyrie.wu@mediatek.com>,
	Irui Wang <irui.wang@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 2/2] media: mediatek: vcodec: encoder: harden IPI instance validation and lifetime
Date: Sat,  2 Jan 2027 01:58:02 +0800
Message-ID: <20270101175802.59107-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101175802.59107-1-hujt25@mail2.sysu.edu.cn>
References: <20270101175802.59107-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2d266d61303a1kunmd4854064129336
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUNPVhhJS05KGRgfQkpIQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKQ0hVSE9VSUtLVUlKTFlXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=aGrD0OIADbJfTXzm2UaZxt9H+CNiJl0nO85iwPQA67vv/yZFHt8vW/SIwC73aSflffs+cKtsAwOICD1dPN5rdeF4PUErnUTW+re5v8NhRj+KLQhEIskeYZIG6QaMRyKkaISQ0RCXWdFvJ7TWwQ1wYCx5Qtx3DhnAJ0/4uq/K1I0=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=K5woMXosv4FEF/KyfERmvHE9B7CrYlYoi7nu0N2XNko=;
	h=date:mime-version:subject:message-id:from;

vpu_enc_ipi_handler() reads msg->venc_inst before validating priv, data,
or the incoming message length, dereferences vpu->ctx in mtk_venc_debug()
before calling vpu_enc_check_ap_inst(), and when vpu_enc_check_ap_inst()
fails its combined error branch still dereferences vpu->ctx in
mtk_v4l2_venc_err(), writes vpu->failure = -EINVAL, and sets
vpu->signaled = 1.

This does not require corrupted firmware to trigger: a late
VPU_IPIMSG_ENC_DEINIT_DONE ACK arriving for an encoder instance that was
already freed (for example, after killing ffmpeg while encoding on an
MT8196 Chromebook once the driver stops waiting for the ACK) fails
vpu_enc_check_ap_inst() and crashes dereferencing vpu->ctx->dev in
vpu_enc_ipi_handler().

Two related instance-lifetime gaps also remain during init failure and
teardown:

1. vpu_enc_init() publishes vpu->ctx->vpu_inst early and never clears it
   on error paths or in vpu_enc_deinit(), leaving a dangling pointer on
   enc_dev->ctx_list after the codec driver frees the containing instance.
2. vpu_enc_check_ap_inst() drops enc_dev->dev_ctx_lock before returning,
   allowing concurrent teardown to free the instance while
   vpu_enc_ipi_handler() is still accessing it.

Validate priv, data, and the common header length up front, and validate
per-msg_id payload lengths using offsetofend() so legacy MT8173 VPU and
SCP init ACKs continue to work. Hold enc_dev->dev_ctx_lock via
guard(spinlock_irqsave) across vpu_enc_check_ap_inst() and the rest of
vpu_enc_ipi_handler() (all callees, including mtk_vcodec_fw_map_dm_addr(),
are non-sleeping), moving mtk_venc_debug() after validation and returning
immediately with ratelimited logging and no vpu dereference on lookup
failure. Publish and clear vpu->ctx->vpu_inst under enc_dev->dev_ctx_lock
in vpu_enc_init() (including all error paths) and vpu_enc_deinit() so any
in-flight IPI handler finishes before the instance can be freed.

Fixes: 1972e32431ed ("media: mediatek: vcodec: Fix possible invalid memory access for encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v2:
- Document the MT8196 late VPU_IPIMSG_ENC_DEINIT_DONE ACK crash
  observed after killing ffmpeg while encoding (Lewis Lakerink).
- Hold enc_dev->dev_ctx_lock via guard(spinlock_irqsave) across
  vpu_enc_check_ap_inst() and the rest of vpu_enc_ipi_handler(), and
  publish/clear ctx->vpu_inst under enc_dev->dev_ctx_lock in
  vpu_enc_init() (including all error paths) and vpu_enc_deinit()
  (Yaohan Li).
- Add ABI-aware offsetofend() payload length checks for INIT_DONE and
  ENCODE_DONE, and switch invalid-length/unknown-instance IRQ logs to
  ratelimited helpers without printing raw pointers (Yaohan Li).
- Link to v1: https://lore.kernel.org/linux-media/20261209192802.65789-3-hujt25@mail2.sysu.edu.cn/
- Link to report: https://lore.kernel.org/linux-media/010101a2cf93d0e7-90a77d1e-8213-4be2-8893-c97dd3351db7-000000@us-west-2.amazonses.com/

 .../mediatek/vcodec/encoder/venc_vpu_if.c     | 127 +++++++++++++-----
 1 file changed, 92 insertions(+), 35 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
index 0c825aa72..5defbdbf0 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
@@ -4,14 +4,27 @@
  * Author: PoChun Lin <pochun.lin@mediatek.com>
  */
 
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/lockdep.h>
+#include <linux/printk.h>
+#include <linux/stddef.h>
+
 #include "mtk_vcodec_enc_drv.h"
 #include "venc_ipi_msg.h"
 #include "venc_vpu_if.h"
 
-static void handle_enc_init_msg(struct venc_vpu_inst *vpu, const void *data)
+static void handle_enc_init_msg(struct venc_vpu_inst *vpu, const void *data,
+				unsigned int len)
 {
 	const struct venc_vpu_ipi_msg_init *msg = data;
 
+	if (len < offsetofend(typeof(*msg), vpu_inst_addr)) {
+		mtk_venc_err(vpu->ctx, "invalid init ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	vpu->inst_addr = msg->vpu_inst_addr;
 	vpu->vsi = mtk_vcodec_fw_map_dm_addr(vpu->ctx->dev->fw_handler,
 					     msg->vpu_inst_addr);
@@ -20,6 +33,12 @@ static void handle_enc_init_msg(struct venc_vpu_inst *vpu, const void *data)
 	if (mtk_vcodec_fw_get_type(vpu->ctx->dev->fw_handler) == VPU)
 		return;
 
+	if (len < offsetofend(typeof(*msg), venc_abi_version)) {
+		mtk_venc_err(vpu->ctx, "invalid init ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	/* Check firmware version. */
 	mtk_venc_debug(vpu->ctx, "firmware version: 0x%x\n", msg->venc_abi_version);
 	switch (msg->venc_abi_version) {
@@ -33,68 +52,96 @@ static void handle_enc_init_msg(struct venc_vpu_inst *vpu, const void *data)
 	}
 }
 
-static void handle_enc_encode_msg(struct venc_vpu_inst *vpu, const void *data)
+static void handle_enc_encode_msg(struct venc_vpu_inst *vpu, const void *data,
+				  unsigned int len)
 {
 	const struct venc_vpu_ipi_msg_enc *msg = data;
 
+	if (len < offsetofend(typeof(*msg), bs_size)) {
+		mtk_venc_err(vpu->ctx, "invalid encode ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	vpu->state = msg->state;
 	vpu->bs_size = msg->bs_size;
 	vpu->is_key_frm = msg->is_key_frm;
 }
 
-static bool vpu_enc_check_ap_inst(struct mtk_vcodec_enc_dev *enc_dev, struct venc_vpu_inst *vpu)
+static bool vpu_enc_check_ap_inst(struct mtk_vcodec_enc_dev *enc_dev,
+				  struct venc_vpu_inst *vpu)
 {
 	struct mtk_vcodec_enc_ctx *ctx;
-	unsigned long flags;
-	int ret = false;
 
-	spin_lock_irqsave(&enc_dev->dev_ctx_lock, flags);
+	lockdep_assert_held(&enc_dev->dev_ctx_lock);
+
 	list_for_each_entry(ctx, &enc_dev->ctx_list, list) {
-		if (!IS_ERR_OR_NULL(ctx) && ctx->vpu_inst == vpu) {
-			ret = true;
-			break;
-		}
+		if (!IS_ERR_OR_NULL(ctx) && ctx->vpu_inst == vpu)
+			return true;
 	}
-	spin_unlock_irqrestore(&enc_dev->dev_ctx_lock, flags);
 
-	return ret;
+	return false;
 }
 
 static void vpu_enc_ipi_handler(void *data, unsigned int len, void *priv)
 {
-	struct mtk_vcodec_enc_dev *enc_dev;
 	const struct venc_vpu_ipi_msg_common *msg = data;
+	struct mtk_vcodec_enc_dev *enc_dev;
 	struct venc_vpu_inst *vpu;
+	struct device *dev;
+
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err_ratelimited(MTK_DBG_V4L2_STR
+				   "invalid encoder IPI message (len=%u)\n",
+				   len);
+		return;
+	}
 
-	enc_dev = (struct mtk_vcodec_enc_dev *)priv;
+	enc_dev = priv;
+	dev = &enc_dev->plat_dev->dev;
 	vpu = (struct venc_vpu_inst *)(unsigned long)msg->venc_inst;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "venc_inst is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		dev_err_ratelimited(dev,
+				    "venc_inst is NULL, did the SCP hang or crash?\n");
+		return;
+	}
+
+	guard(spinlock_irqsave)(&enc_dev->dev_ctx_lock);
+
+	if (!vpu_enc_check_ap_inst(enc_dev, vpu)) {
+		dev_err_ratelimited(dev,
+				    "invalid encoder instance for msg_id 0x%x\n",
+				    msg->msg_id);
 		return;
 	}
 
-	mtk_venc_debug(vpu->ctx, "msg_id %x inst %p status %d", msg->msg_id, vpu, msg->status);
-	if (!vpu_enc_check_ap_inst(enc_dev, vpu) || msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
+	mtk_venc_debug(vpu->ctx, "msg_id %x inst %p status %d",
+		       msg->msg_id, vpu, msg->status);
+	if (msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
 	    msg->msg_id > VPU_IPIMSG_ENC_DEINIT_DONE) {
-		mtk_v4l2_venc_err(vpu->ctx, "venc msg id not correctly => 0x%x", msg->msg_id);
+		mtk_v4l2_venc_err(vpu->ctx, "venc msg id not correctly => 0x%x",
+				  msg->msg_id);
 		vpu->failure = -EINVAL;
-		goto error;
+		vpu->signaled = 1;
+		return;
 	}
 
 	vpu->failure = (msg->status != VENC_IPI_MSG_STATUS_OK);
 	if (vpu->failure) {
-		mtk_venc_err(vpu->ctx, "vpu enc status failure %d", vpu->failure);
-		goto error;
+		mtk_venc_err(vpu->ctx, "vpu enc status failure %d",
+			     vpu->failure);
+		vpu->signaled = 1;
+		return;
 	}
 
 	switch (msg->msg_id) {
 	case VPU_IPIMSG_ENC_INIT_DONE:
-		handle_enc_init_msg(vpu, data);
+		handle_enc_init_msg(vpu, data, len);
 		break;
 	case VPU_IPIMSG_ENC_SET_PARAM_DONE:
 		break;
 	case VPU_IPIMSG_ENC_ENCODE_DONE:
-		handle_enc_encode_msg(vpu, data);
+		handle_enc_encode_msg(vpu, data, len);
 		break;
 	case VPU_IPIMSG_ENC_DEINIT_DONE:
 		break;
@@ -103,7 +150,6 @@ static void vpu_enc_ipi_handler(void *data, unsigned int len, void *priv)
 		break;
 	}
 
-error:
 	vpu->signaled = 1;
 }
 
@@ -132,36 +178,42 @@ static int vpu_enc_send_msg(struct venc_vpu_inst *vpu, void *msg,
 
 int vpu_enc_init(struct venc_vpu_inst *vpu)
 {
-	int status;
+	struct mtk_vcodec_enc_dev *enc_dev = vpu->ctx->dev;
 	struct venc_ap_ipi_msg_init out = { };
+	int status;
 
 	init_waitqueue_head(&vpu->wq_hd);
 	vpu->signaled = 0;
 	vpu->failure = 0;
-	vpu->ctx->vpu_inst = vpu;
+	scoped_guard(spinlock_irqsave, &enc_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = vpu;
 
-	status = mtk_vcodec_fw_ipi_register(vpu->ctx->dev->fw_handler, vpu->id,
+	status = mtk_vcodec_fw_ipi_register(enc_dev->fw_handler, vpu->id,
 					    vpu_enc_ipi_handler, "venc",
-					    vpu->ctx->dev);
-
+					    enc_dev);
 	if (status) {
 		mtk_venc_err(vpu->ctx, "vpu_ipi_register fail %d", status);
-		return -EINVAL;
+		goto err_clear_inst;
 	}
 
 	out.msg_id = AP_IPIMSG_ENC_INIT;
 	out.venc_inst = (unsigned long)vpu;
 	if (vpu_enc_send_msg(vpu, &out, sizeof(out))) {
 		mtk_venc_err(vpu->ctx, "AP_IPIMSG_ENC_INIT fail");
-		return -EINVAL;
+		goto err_clear_inst;
 	}
 
 	if (IS_ERR_OR_NULL(vpu->vsi)) {
 		mtk_venc_err(vpu->ctx, "invalid venc vsi");
-		return -EINVAL;
+		goto err_clear_inst;
 	}
 
 	return 0;
+
+err_clear_inst:
+	scoped_guard(spinlock_irqsave, &enc_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = NULL;
+	return -EINVAL;
 }
 
 static unsigned int venc_enc_param_crop_right(struct venc_vpu_inst *vpu,
@@ -364,14 +416,19 @@ int vpu_enc_encode(struct venc_vpu_inst *vpu, unsigned int bs_mode,
 
 int vpu_enc_deinit(struct venc_vpu_inst *vpu)
 {
+	struct mtk_vcodec_enc_dev *enc_dev = vpu->ctx->dev;
 	struct venc_ap_ipi_msg_deinit out = { };
+	int ret = 0;
 
 	out.msg_id = AP_IPIMSG_ENC_DEINIT;
 	out.vpu_inst_addr = vpu->inst_addr;
 	if (vpu_enc_send_msg(vpu, &out, sizeof(out))) {
 		mtk_venc_err(vpu->ctx, "AP_IPIMSG_ENC_DEINIT fail");
-		return -EINVAL;
+		ret = -EINVAL;
 	}
 
-	return 0;
+	scoped_guard(spinlock_irqsave, &enc_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = NULL;
+
+	return ret;
 }
-- 
2.34.1

