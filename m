Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826289;
	b=dWaoJ3mLH7MDSg+nKZ2CrMVgxp39QBD3kAJnLuLKyZ7MYXQuN9jszIWooitJXPsGbUXG
	 cds7gowOWwkLyd40+ENekDToLfdr/Ok5BE85h6Nce1dNich8R8nhK16nTKIhxZx/CxmSu
	 nfZ3t0kvIDADLWs24RrSC288/lm8TOYBEM/oX6zFDK7dtw0HH5l2eivKir8m24tcAr5sw
	 ecgMJ1GXpNgWXloI48VOxNctN6FmLxDkIDAW8PK6Gr9tXE+oCv+CPoZusSnQsqVOt5XBT
	 UQ9xFcBHJj95wIObsA52O55JepTmKy9Bb0lmA7gE/z0rp7xo/PJJObF4RRhpQXGBmQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826289;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=G8w8nAhCG+1RtH0376cfuAJOqDKeyls1M86UBBtKluM=;
	b=slbP0FjKuZUesCQvyvjr0HJIzB9aW7tH1QwMFRya9/BsFzYbQOZDpixMQRbuMRme5Jkb
	 7cmeqmqsx6y05yeRLhX4Tio2ynY172EBGU4r0B1eQ2NOqa/Tzff8l9hrnLEIDkc8mnBND
	 YuMM3sS08a0ekbod2eIqPUVWAId6tGF7Y21sRpRp6w3qymUm/CGihWa0yDlG9TpJDTDzk
	 0OkzF6U/kB5NdthVAI/FG9rbwQh4j9a5CEpvMdTKYSZel1CGRglTDPiefQfW6/WH3rzZ2
	 VGbOfOpfs0PlXPesQWCRWJBw5wix2lu07vcX4WYK/jDAvAifHJY48ZKjejTF5S+adpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=vYACrlyG;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70059606A31F;
	Fri,  1 Jan 2027 17:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70059606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=vYACrlyG
Received: from 192.168.0.102 (unknown [183.34.200.217])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f6d14f1;
	Sat, 2 Jan 2027 01:58:03 +0800 (GMT+08:00)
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
Subject: [PATCH v2 1/2] media: mediatek: vcodec: decoder: harden IPI instance validation and lifetime
Date: Sat,  2 Jan 2027 01:58:01 +0800
Message-ID: <20270101175802.59107-2-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa2d266d25003a1kunmd4854064129333
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkgZVkgYS05DSRhJQkxDT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKQ0hVSE9VSUtLVUlKTFlXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=vYACrlyGKpssMxI1Ambwrrdi0L+xEWR/bM7/vCUCuq5JDAOVwdr4Nxitkt0XV8Uf6Nyh+HkrQrbPk9I64zDTNqpiGHgSm3gRSCmrzx8R2zTDLamfWwXpKnC9LTkIDOSmT0Y+LtGV/ggI5UpCIieXC1FHpaslZ25bPl1ud0qGfZI=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=G8w8nAhCG+1RtH0376cfuAJOqDKeyls1M86UBBtKluM=;
	h=date:mime-version:subject:message-id:from;

vpu_dec_ipi_handler() reads msg->ap_inst_addr before validating priv,
data, or the incoming message length, and combines vpu_dec_check_ap_inst()
with the msg_id range check in a single branch. When
vpu_dec_check_ap_inst() fails, the error path still dereferences the
invalid vpu pointer via mtk_v4l2_vdec_err(vpu->ctx, ...), writes
vpu->failure = -EINVAL, and sets vpu->signaled = 1.

This does not require corrupted firmware to trigger: a late ACK arriving
for a decoder instance that has already been torn down after a timeout or
interrupted wait is sufficient to fail vpu_dec_check_ap_inst() and crash
in vpu_dec_ipi_handler().

Two related instance-lifetime gaps also remain during init failure and
teardown:

1. vpu_dec_init() publishes vpu->ctx->vpu_inst early and never clears it
   on error paths or in vpu_dec_deinit(), leaving a dangling pointer on
   dec_dev->ctx_list after the codec driver frees the containing instance.
2. vpu_dec_check_ap_inst() drops dec_dev->dev_ctx_lock before returning,
   allowing concurrent teardown to free the instance while
   vpu_dec_ipi_handler() is still accessing it.

Validate priv, data, and the common header length up front, and validate
per-msg_id payload lengths using offsetofend() so legacy MT8173 VPU and
SCP ABI v1/v2 init ACKs continue to work. Hold dec_dev->dev_ctx_lock via
guard(spinlock_irqsave) across vpu_dec_check_ap_inst() and the rest of
vpu_dec_ipi_handler() (all callees, including mtk_vcodec_fw_map_dm_addr(),
are non-sleeping), returning immediately with ratelimited logging and no
vpu dereference on lookup failure. Publish and clear vpu->ctx->vpu_inst
under dec_dev->dev_ctx_lock in vpu_dec_init() (including all error paths)
and vpu_dec_deinit() so any in-flight IPI handler finishes before the
instance can be freed.

Fixes: 655b86e52eac ("media: mediatek: vcodec: Fix possible invalid memory access for decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
Changes in v2:
- Note that a late ACK after teardown can trigger the crash without
  corrupted firmware (Lewis Lakerink).
- Hold dec_dev->dev_ctx_lock via guard(spinlock_irqsave) across
  vpu_dec_check_ap_inst() and the rest of vpu_dec_ipi_handler(), and
  publish/clear ctx->vpu_inst under dec_dev->dev_ctx_lock in
  vpu_dec_init() (including all error paths) and vpu_dec_deinit()
  (Yaohan Li).
- Add ABI-aware offsetofend() payload length checks for INIT_ACK and
  GET_PARAM_ACK, and switch invalid-length/unknown-instance IRQ logs to
  ratelimited helpers without printing raw pointers (Yaohan Li).
- Link to v1: https://lore.kernel.org/linux-media/20261209192802.65789-2-hujt25@mail2.sysu.edu.cn/

 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 147 +++++++++++++-----
 1 file changed, 108 insertions(+), 39 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index b35759a0b..d171fbfb9 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -4,15 +4,27 @@
  * Author: PC Chen <pc.chen@mediatek.com>
  */
 
+#include <linux/cleanup.h>
+#include <linux/dev_printk.h>
+#include <linux/lockdep.h>
+#include <linux/printk.h>
+#include <linux/stddef.h>
+
 #include "mtk_vcodec_dec_drv.h"
 #include "vdec_drv_if.h"
 #include "vdec_ipi_msg.h"
 #include "vdec_vpu_if.h"
 
-static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
+static void handle_init_ack_msg(struct vdec_vpu_inst *vpu, const void *data,
+				unsigned int len)
 {
-	struct vdec_vpu_inst *vpu = (struct vdec_vpu_inst *)
-					(unsigned long)msg->ap_inst_addr;
+	const struct vdec_vpu_ipi_init_ack *msg = data;
+
+	if (len < offsetofend(typeof(*msg), vpu_inst_addr)) {
+		mtk_vdec_err(vpu->ctx, "invalid init ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
 
 	mtk_vdec_debug(vpu->ctx, "+ ap_inst_addr = 0x%llx", msg->ap_inst_addr);
 
@@ -36,6 +48,12 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	if (mtk_vcodec_fw_get_type(vpu->ctx->dev->fw_handler) == VPU)
 		return;
 
+	if (len < offsetofend(typeof(*msg), vdec_abi_version)) {
+		mtk_vdec_err(vpu->ctx, "invalid init ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	/* Check firmware version. */
 	vpu->fw_abi_version = msg->vdec_abi_version;
 	mtk_vdec_debug(vpu->ctx, "firmware version 0x%x\n", vpu->fw_abi_version);
@@ -43,6 +61,11 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	case 1:
 		break;
 	case 2:
+		if (len < offsetofend(typeof(*msg), inst_id)) {
+			mtk_vdec_err(vpu->ctx, "invalid init ack len=%u", len);
+			vpu->failure = -EINVAL;
+			return;
+		}
 		vpu->inst_id = msg->inst_id;
 		break;
 	default:
@@ -52,10 +75,16 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	}
 }
 
-static void handle_get_param_msg_ack(const struct vdec_vpu_ipi_get_param_ack *msg)
+static void handle_get_param_msg_ack(struct vdec_vpu_inst *vpu,
+				     const void *data, unsigned int len)
 {
-	struct vdec_vpu_inst *vpu = (struct vdec_vpu_inst *)
-					(unsigned long)msg->ap_inst_addr;
+	const struct vdec_vpu_ipi_get_param_ack *msg = data;
+
+	if (len < offsetofend(typeof(*msg), param_type)) {
+		mtk_vdec_err(vpu->ctx, "invalid get param ack len=%u", len);
+		vpu->failure = -EINVAL;
+		return;
+	}
 
 	mtk_vdec_debug(vpu->ctx, "+ ap_inst_addr = 0x%llx", msg->ap_inst_addr);
 
@@ -72,22 +101,19 @@ static void handle_get_param_msg_ack(const struct vdec_vpu_ipi_get_param_ack *ms
 	}
 }
 
-static bool vpu_dec_check_ap_inst(struct mtk_vcodec_dec_dev *dec_dev, struct vdec_vpu_inst *vpu)
+static bool vpu_dec_check_ap_inst(struct mtk_vcodec_dec_dev *dec_dev,
+				  struct vdec_vpu_inst *vpu)
 {
 	struct mtk_vcodec_dec_ctx *ctx;
-	unsigned long flags;
-	int ret = false;
 
-	spin_lock_irqsave(&dec_dev->dev_ctx_lock, flags);
+	lockdep_assert_held(&dec_dev->dev_ctx_lock);
+
 	list_for_each_entry(ctx, &dec_dev->ctx_list, list) {
-		if (!IS_ERR_OR_NULL(ctx) && ctx->vpu_inst == vpu) {
-			ret = true;
-			break;
-		}
+		if (!IS_ERR_OR_NULL(ctx) && ctx->vpu_inst == vpu)
+			return true;
 	}
-	spin_unlock_irqrestore(&dec_dev->dev_ctx_lock, flags);
 
-	return ret;
+	return false;
 }
 
 /*
@@ -102,31 +128,54 @@ static bool vpu_dec_check_ap_inst(struct mtk_vcodec_dec_dev *dec_dev, struct vde
  */
 static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 {
-	struct mtk_vcodec_dec_dev *dec_dev;
 	const struct vdec_vpu_ipi_ack *msg = data;
+	struct mtk_vcodec_dec_dev *dec_dev;
 	struct vdec_vpu_inst *vpu;
+	struct device *dev;
+
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err_ratelimited(MTK_DBG_V4L2_STR
+				   "invalid decoder IPI message (len=%u)\n",
+				   len);
+		return;
+	}
 
-	dec_dev = (struct mtk_vcodec_dec_dev *)priv;
+	dec_dev = priv;
+	dev = &dec_dev->plat_dev->dev;
 	vpu = (struct vdec_vpu_inst *)(unsigned long)msg->ap_inst_addr;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		dev_err_ratelimited(dev,
+				    "ap_inst_addr is NULL, did the SCP hang or crash?\n");
+		return;
+	}
+
+	guard(spinlock_irqsave)(&dec_dev->dev_ctx_lock);
+
+	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
+		dev_err_ratelimited(dev,
+				    "invalid decoder instance for msg_id 0x%x\n",
+				    msg->msg_id);
 		return;
 	}
 
-	if (!vpu_dec_check_ap_inst(dec_dev, vpu) || msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
+	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
 	    msg->msg_id > VPU_IPIMSG_DEC_GET_PARAM_ACK) {
-		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x", msg->msg_id);
+		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x",
+				  msg->msg_id);
 		vpu->failure = -EINVAL;
-		goto error;
+		vpu->signaled = 1;
+		return;
 	}
 
 	vpu->failure = msg->status;
-	if (msg->status != 0)
-		goto error;
+	if (msg->status != 0) {
+		vpu->signaled = 1;
+		return;
+	}
 
 	switch (msg->msg_id) {
 	case VPU_IPIMSG_DEC_INIT_ACK:
-		handle_init_ack_msg(data);
+		handle_init_ack_msg(vpu, data, len);
 		break;
 
 	case VPU_IPIMSG_DEC_START_ACK:
@@ -138,14 +187,13 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 		break;
 
 	case VPU_IPIMSG_DEC_GET_PARAM_ACK:
-		handle_get_param_msg_ack(data);
+		handle_get_param_msg_ack(vpu, data, len);
 		break;
 	default:
 		mtk_vdec_err(vpu->ctx, "invalid msg=%X", msg->msg_id);
 		break;
 	}
 
-error:
 	vpu->signaled = 1;
 }
 
@@ -201,27 +249,31 @@ static int vcodec_send_ap_ipi(struct vdec_vpu_inst *vpu, unsigned int msg_id)
 
 int vpu_dec_init(struct vdec_vpu_inst *vpu)
 {
+	struct mtk_vcodec_dec_dev *dec_dev = vpu->ctx->dev;
 	struct vdec_ap_ipi_init msg = { };
 	int err;
 
 	init_waitqueue_head(&vpu->wq);
 	vpu->handler = vpu_dec_ipi_handler;
-	vpu->ctx->vpu_inst = vpu;
+	scoped_guard(spinlock_irqsave, &dec_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = vpu;
 
-	err = mtk_vcodec_fw_ipi_register(vpu->ctx->dev->fw_handler, vpu->id,
-					 vpu->handler, "vdec", vpu->ctx->dev);
+	err = mtk_vcodec_fw_ipi_register(dec_dev->fw_handler, vpu->id,
+					 vpu->handler, "vdec", dec_dev);
 	if (err) {
 		mtk_vdec_err(vpu->ctx, "vpu_ipi_register fail status=%d", err);
-		return err;
+		goto err_clear_inst;
 	}
 
-	if (vpu->ctx->dev->vdec_pdata->hw_arch == MTK_VDEC_LAT_SINGLE_CORE) {
-		err = mtk_vcodec_fw_ipi_register(vpu->ctx->dev->fw_handler,
+	if (dec_dev->vdec_pdata->hw_arch == MTK_VDEC_LAT_SINGLE_CORE) {
+		err = mtk_vcodec_fw_ipi_register(dec_dev->fw_handler,
 						 vpu->core_id, vpu->handler,
-						 "vdec", vpu->ctx->dev);
+						 "vdec", dec_dev);
 		if (err) {
-			mtk_vdec_err(vpu->ctx, "vpu_ipi_register core fail status=%d", err);
-			return err;
+			mtk_vdec_err(vpu->ctx,
+				     "vpu_ipi_register core fail status=%d",
+				     err);
+			goto err_clear_inst;
 		}
 	}
 
@@ -235,10 +287,19 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 
 	if (IS_ERR_OR_NULL(vpu->vsi)) {
 		mtk_vdec_err(vpu->ctx, "invalid vdec vsi, status=%d", err);
-		return -EINVAL;
+		err = -EINVAL;
+		goto err_clear_inst;
 	}
 
+	if (err)
+		goto err_clear_inst;
+
 	mtk_vdec_debug(vpu->ctx, "- ret=%d", err);
+	return 0;
+
+err_clear_inst:
+	scoped_guard(spinlock_irqsave, &dec_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = NULL;
 	return err;
 }
 
@@ -307,7 +368,15 @@ int vpu_dec_core_end(struct vdec_vpu_inst *vpu)
 
 int vpu_dec_deinit(struct vdec_vpu_inst *vpu)
 {
-	return vcodec_send_ap_ipi(vpu, AP_IPIMSG_DEC_DEINIT);
+	struct mtk_vcodec_dec_dev *dec_dev = vpu->ctx->dev;
+	int err;
+
+	err = vcodec_send_ap_ipi(vpu, AP_IPIMSG_DEC_DEINIT);
+
+	scoped_guard(spinlock_irqsave, &dec_dev->dev_ctx_lock)
+		vpu->ctx->vpu_inst = NULL;
+
+	return err;
 }
 
 int vpu_dec_reset(struct vdec_vpu_inst *vpu)
-- 
2.34.1

