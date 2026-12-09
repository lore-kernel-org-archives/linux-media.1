Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835027;
	b=3oiklYQ/mjl3Zse4CqncHYx1l02ReJDjo6kRALgr24Lv7V+d5cYbyMbS1F4sQLbAJock
	 jR1MYeluB692xBKvduIHI20hh84nzXBZFTQB8lu6mPTVrb3DvCnig5DvrnlxDynAkw2gG
	 Ri3CyIa7Svg+6RrbzqGv7ZZcZ0n9ImAq2OCa1hPd0BosVNjypQw5cznWC2qLoKwmQO6yS
	 8IUVZ2HxcSywmJS0rG3lUc8ykl3iqK0YpvldcjbcjRgjuHfKzF/tUSe8w/DBlBR09gpYi
	 PIGFJOb4OnzN2FIP59cT+ad6j14IOlVTCUYCkWVKohWtfaC8KSXMO3rQjeJaT1e7WYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835027;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=unJ4d/5C/t75BxfwpCO4K5/Y0oexbuUEh3VTdY2r9LA=;
	b=5IRA9UmFknZUuZbZpoT7uC/WGmLYRA1TxnFWO8UOrXmoD1nB7O+bmY3XOgWGRd05cAmA
	 fDkHhcJPfNGWnciyIwC6IBP9L92LvlfW7r8QkDMC7pFLG503wsaGLrcLddsKvu7ZBei4h
	 O2mXDg4MdIbnonSda0YwmzRol5N09o3cubSnafxx34ER9k/E8Y3SYtDt1VZn53FDGaiBx
	 SKBJ9WGtY3DsAolcBbdNxcXHl2r6iGU9t9n/9FIqcvoEML2W6NUEBrD7f//hQeH9OP3Uv
	 qniDvEPjMljUfPWI1h36IcV9lQ8BCw3ymVqjku7OVX9+CPErvDoWU5hd1mQgqBnVBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BsZLHCy9;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9DB606A32F;
	Wed,  9 Dec 2026 16:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BsZLHCy9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835025;
	bh=S+oDMfIek1j3lrPf/ABNyFfP3xeQFihmprw6LQNGxR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BsZLHCy9KPQD6doXsl1Ms2t76WzD0o/gi/oijht6NnzarduEelHocfwmPt75ZpYuy
	 xekWW/DloEw6NSmk2jvI8wK0w5kip5uqi6dakCIdfahukOgHAscP7bmPXLN7bBfXBN
	 GdVhKhufpnPhW68sSEaZyMYgzEX87vUt6gvnckEUVIT0ON1WNGtsZs/KYI5I4QvLEm
	 o9eJl/pqjypg4ETTE3OXsC0JHFL0Nhlwz9w3i4LUbVl3KGFXe+q3ZJUSS3NeYmmeLQ
	 HHxJVRm2YaUdYrfkBar4EIzrFRhDqJYRLRs0vdtRyuIOwLYzPCkKbqTeZ9OiSBW4tB
	 yQJna1XOtDlLg==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8C9D317E021E;
	Wed, 09 Dec 2026 17:50:23 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:16 -0500
Subject: [PATCH v7 5/6] media: hantro: Add per-context fdinfo usage metrics
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-v4l2-add-fdinfo-v7-5-ae4a290985b7@collabora.com>
References: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
In-Reply-To: <20261209-v4l2-add-fdinfo-v7-0-ae4a290985b7@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2

From: Christopher Healy <healych@amazon.com>

Add hardware utilization metrics to the Hantro VPU stateless codec
driver, exposed via v4l2_metrics.

Enable metrics with v4l2_fh_metrics_init() when opening a context,
reporting a single core of the stateless decoder or encoder type.

Each time a job completes, update the v4l2_metrics instance with the
time it took in ns, for all Hantro decoders and encoders. Cycle count
metrics are only implemented for the VPU981, which reports the number
of cycles the hardware spent on each job.

This enables userspace monitoring tools to compute per-process decoder
and encoder utilization. The current and max frequency keys report the
same value today since the driver lacks devfreq support, but will
diverge once DVFS is added, allowing userspace to approximate true
capacity utilization without any fdinfo code changes.

Signed-off-by: Christopher Healy <healych@amazon.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h        |  7 ++++
 drivers/media/platform/verisilicon/hantro_drv.c    | 45 +++++++++++++++++++++-
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 +
 .../platform/verisilicon/rockchip_vpu981_regs.h    |  1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |  8 +++-
 5 files changed, 59 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 0353de154a1e..faffcd780d89 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -16,6 +16,7 @@
 #include <linux/videodev2.h>
 #include <linux/wait.h>
 #include <linux/clk.h>
+#include <linux/ktime.h>
 #include <linux/reset.h>
 
 #include <media/v4l2-ctrls.h>
@@ -72,6 +73,7 @@ struct hantro_irq {
  * @num_irqs:			number of irqs in the array
  * @clk_names:			array of clock names
  * @num_clocks:			number of clocks in the array
+ * @enc_clk_idx:		index in @clk_names of the encoder core clock
  * @reg_names:			array of register range names
  * @num_regs:			number of register range names in the array
  * @double_buffer:		core needs double buffering
@@ -97,6 +99,7 @@ struct hantro_variant {
 	int num_irqs;
 	const char * const *clk_names;
 	int num_clocks;
+	unsigned int enc_clk_idx;
 	const char * const *reg_names;
 	int num_regs;
 	unsigned int double_buffer : 1;
@@ -236,6 +239,8 @@ struct hantro_dev {
  * @bit_depth:		Bit depth of current frame
  * @need_postproc:	Set to true if the bitstream features require to
  *			use the post-processor.
+ * @start_time:		The time at which the hardware started processing the
+ *			running job.
  *
  * @codec_ops:		Set of operations related to codec mode.
  * @postproc:		Post-processing context.
@@ -268,6 +273,8 @@ struct hantro_ctx {
 	struct hantro_postproc_ctx postproc;
 	bool need_postproc;
 
+	ktime_t start_time;
+
 	/* Specific for particular codec modes. */
 	union {
 		struct hantro_h264_dec_hw_ctx h264_dec;
diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 3734ea701145..652a7c1dddba 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -21,6 +21,7 @@
 #include <linux/videodev2.h>
 #include <linux/workqueue.h>
 #include <media/v4l2-event.h>
+#include <media/v4l2-metrics.h>
 #include <media/v4l2-mem2mem.h>
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
@@ -94,8 +95,15 @@ static void hantro_job_finish(struct hantro_ctx *ctx,
 	hantro_job_finish_no_pm(ctx, result);
 }
 
-void hantro_irq_done(struct hantro_dev *vpu,
-		     enum vb2_buffer_state result)
+static void hantro_update_hw_time(struct hantro_ctx *ctx)
+{
+	v4l2_metrics_update_hw_time(&ctx->fh.metrics,
+				    ktime_to_ns(ktime_sub(ktime_get(), ctx->start_time)),
+				    0);
+}
+
+void hantro_irq_done_cycles(struct hantro_dev *vpu,
+			    enum vb2_buffer_state result, u32 cycles)
 {
 	struct hantro_ctx *ctx =
 		v4l2_m2m_get_curr_priv(vpu->m2m_dev);
@@ -106,12 +114,22 @@ void hantro_irq_done(struct hantro_dev *vpu,
 	 * and will take care of finishing the job.
 	 */
 	if (cancel_delayed_work(&vpu->watchdog_work)) {
+		hantro_update_hw_time(ctx);
+		if (cycles)
+			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
+						      cycles, 0);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
 	}
 }
 
+void hantro_irq_done(struct hantro_dev *vpu,
+		     enum vb2_buffer_state result)
+{
+	hantro_irq_done_cycles(vpu, result, 0);
+}
+
 void hantro_watchdog(struct work_struct *work)
 {
 	struct hantro_dev *vpu;
@@ -121,6 +139,7 @@ void hantro_watchdog(struct work_struct *work)
 			   struct hantro_dev, watchdog_work);
 	ctx = v4l2_m2m_get_curr_priv(vpu->m2m_dev);
 	if (ctx) {
+		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
@@ -162,6 +181,9 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
+
+	/* The caller starts the hardware right after this. */
+	ctx->start_time = ktime_get();
 }
 
 static void device_run(void *priv)
@@ -657,6 +679,13 @@ static int hantro_open(struct file *filp)
 	v4l2_fh_init(&ctx->fh, vdev);
 	v4l2_fh_add(&ctx->fh, filp);
 
+	ret = v4l2_fh_metrics_init(&ctx->fh,
+				   ctx->is_encoder ? V4L2_DRIVER_TYPE_STATELESS_ENCODER
+						   : V4L2_DRIVER_TYPE_STATELESS_DECODER,
+				   1);
+	if (ret)
+		goto err_fh_free;
+
 	hantro_reset_fmts(ctx);
 
 	ret = hantro_ctrls_setup(vpu, ctx, allowed_codecs);
@@ -693,10 +722,22 @@ static int hantro_release(struct file *filp)
 	return 0;
 }
 
+static void hantro_show_fdinfo(struct seq_file *m, struct file *f)
+{
+	struct hantro_ctx *ctx = file_to_ctx(f);
+	struct hantro_dev *vpu = ctx->dev;
+	unsigned int clk_idx = ctx->is_encoder ? vpu->variant->enc_clk_idx : 0;
+	unsigned long rate = clk_get_rate(vpu->clocks[clk_idx].clk);
+
+	// Clocks are not dynamic, so we can show the current and max frequency as the same value.
+	v4l2_metrics_show_cur_max_freq(m, rate, rate, 0);
+}
+
 static const struct v4l2_file_operations hantro_fops = {
 	.owner = THIS_MODULE,
 	.open = hantro_open,
 	.release = hantro_release,
+	.show_fdinfo = hantro_show_fdinfo,
 	.poll = v4l2_m2m_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = v4l2_m2m_fop_mmap,
diff --git a/drivers/media/platform/verisilicon/hantro_hw.h b/drivers/media/platform/verisilicon/hantro_hw.h
index 13e573f1f19d..921823d49168 100644
--- a/drivers/media/platform/verisilicon/hantro_hw.h
+++ b/drivers/media/platform/verisilicon/hantro_hw.h
@@ -429,6 +429,8 @@ extern const u32 hantro_vp8_dec_mc_filter[8][6];
 void hantro_watchdog(struct work_struct *work);
 void hantro_irq_done(struct hantro_dev *vpu,
 		     enum vb2_buffer_state result);
+void hantro_irq_done_cycles(struct hantro_dev *vpu,
+			    enum vb2_buffer_state result, u32 cycles);
 void hantro_start_prepare_run(struct hantro_ctx *ctx);
 void hantro_end_prepare_run(struct hantro_ctx *ctx);
 
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h b/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
index e4008da64f19..5a1d1e1e941e 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
+++ b/drivers/media/platform/verisilicon/rockchip_vpu981_regs.h
@@ -451,6 +451,7 @@
 #define av1_pp0_dup_ver			AV1_DEC_REG(394, 16, 0xff)
 #define av1_pp0_dup_hor			AV1_DEC_REG(394, 24, 0xff)
 
+#define AV1_CYCLE_COUNT                 (AV1_SWREG(63))
 #define AV1_TILE_OUT_LU			(AV1_SWREG(65))
 #define AV1_REFERENCE_Y(i)		(AV1_SWREG(67) + ((i) * 0x8))
 #define AV1_SEGMENTATION		(AV1_SWREG(81))
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 02673be9878e..eec03740c046 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -425,15 +425,18 @@ static irqreturn_t rk3588_vpu981_irq(int irq, void *dev_id)
 	struct hantro_dev *vpu = dev_id;
 	enum vb2_buffer_state state;
 	u32 status;
+	u32 cycles;
 
 	status = vdpu_read(vpu, AV1_REG_INTERRUPT);
 	state = (status & AV1_REG_INTERRUPT_DEC_RDY_INT) ?
 		VB2_BUF_STATE_DONE : VB2_BUF_STATE_ERROR;
 
+	cycles = vdpu_read(vpu, AV1_CYCLE_COUNT);
+
 	vdpu_write(vpu, 0, AV1_REG_INTERRUPT);
 	vdpu_write(vpu, AV1_REG_CONFIG_DEC_CLK_GATE_E, AV1_REG_CONFIG);
 
-	hantro_irq_done(vpu, state);
+	hantro_irq_done_cycles(vpu, state, cycles);
 
 	return IRQ_HANDLED;
 }
@@ -697,7 +700,8 @@ const struct hantro_variant rk3066_vpu_variant = {
 	.num_irqs = ARRAY_SIZE(rockchip_vpu1_irqs),
 	.init = rk3066_vpu_hw_init,
 	.clk_names = rk3066_vpu_clk_names,
-	.num_clocks = ARRAY_SIZE(rk3066_vpu_clk_names)
+	.num_clocks = ARRAY_SIZE(rk3066_vpu_clk_names),
+	.enc_clk_idx = 2,
 };
 
 const struct hantro_variant rk3288_vpu_variant = {

-- 
2.56.1

