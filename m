Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657887;
	b=UnhDjvBBM24RUcilFMY3n5Mu3GYRJO9MkBW8ERkoXNcir/qEsQvdL3+Ub0kjlalvLaj7
	 eltrV0DEV7HkNI4pB4T8TK6uy12tglRLV5rFXaIO3ZwyfRUx6FJcW3dwHP+oiG3+6vPFT
	 94m68riZprNo3bwg7qZi+ZQeGK/oTowPYMHiCafQLHTnPGxjrenJMFqg0coJW9hN1d9i6
	 H/MzbaE9oJLiR4e40E1BXgA5h9cyWXcVpUyBjJLN4sh6QrX2LNCZD8nQsUme7sQl2bq/Q
	 Ww4qEp44g5f6JEeE7js81TyEYneutIEU1Q/pjnwv61ePzTNXVnzIzxasrWMNAqVZI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657887;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=u2fKvxvlYvFLRxxNvD13mHtJfc7F9W67i7NgdsJvexA=;
	b=RTXyxO4ELTKYVfFGIWNcXJjDM2zxe0f/7J5NcEWRdg94S89s9AHZxggEtFMoX6yiJuQO
	 V6Iq46gN1npgP1PIWUTpoIOtmz9+7L2BbppXj/zdOzzJ2HA94MKx4zQC5YWAjhOCrfBJq
	 YHF3SaSAPF3n+SnwED7KCiq162ypfmP7YCqL8wFJ/Dd6JWvh84S4KJoHkq+7qxaITtZLp
	 PqVzgdmih0N7hmnYqWQxGBBsifcr6GrbRkpJp4At0LC0qL42UkDT7d7EatN6NbYZG3JbX
	 za+hu7UqO6BiYmV4qsp2dWGQ4o5HiEzf4w0IjhSrudQMHNR1ps0GQCqQgwXTGy1IAog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ci66ESGL;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90785606A339;
	Mon,  7 Dec 2026 15:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90785606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ci66ESGL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796657884;
	bh=+aE5LOYGuEPaWYdTYBRE+x7rhfjjg26t66EwhIA2Mso=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ci66ESGLi4GaQjZ5L9qALrWWohf+/5z/4iJBcAFPC6Bv2CHuC6WiBGolvFDE8XdlM
	 pQYOZTg/WtRqjdzFRT+gaunnoYpTvRK70PRRUOumn3iao4LBW+grOv6cobUH0x97ff
	 DVniq9ryHi1qyFeZpIRyKlfS0SuvlsyB9+g0wqfOhQTifD6SaqRMjaQerKh2jNf9ht
	 pyx8RDfkEk9/o9wRtnNTyqjM7Sj9pw+Fq1RClMMnW54G9OGldnI3A/1eloRvxQDA1o
	 2BL8sPfPmbJlbgBAhi1UfuOoSfrUXe4UzUSmE/NFtuvaV4UXimk1cQLS01yaknQ4SH
	 0iUKkU+mxk2ng==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 501E117E0967;
	Mon, 07 Dec 2026 16:38:03 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Mon, 07 Dec 2026 10:37:51 -0500
Subject: [PATCH v5 5/6] media: hantro: Add per-context fdinfo usage metrics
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
Message-Id: <20261207-v4l2-add-fdinfo-v5-5-635dab3d0e5b@collabora.com>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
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

Add VPU981 hardware utilization metrics to the Hantro VPU stateless
codec driver, exposed via v4l2_metrics.

Update the v4l2_metrics instance each time a job completes with the
time it took in ns and the nuber of cycles reported by the hardware.

This enables userspace monitoring tools to compute per-process decoder
and encoder utilization. The current and max frequency keys report the
same value today since the driver lacks devfreq support, but will
diverge once DVFS is added, allowing userspace to approximate true
capacity utilization without any fdinfo code changes.

Signed-off-by: Christopher Healy <healych@amazon.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro.h        |  4 +++
 drivers/media/platform/verisilicon/hantro_drv.c    | 36 ++++++++++++++++++++--
 drivers/media/platform/verisilicon/hantro_hw.h     |  2 ++
 .../platform/verisilicon/rockchip_vpu981_regs.h    |  1 +
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |  5 ++-
 5 files changed, 45 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro.h b/drivers/media/platform/verisilicon/hantro.h
index 0353de154a1e..2c136350d37a 100644
--- a/drivers/media/platform/verisilicon/hantro.h
+++ b/drivers/media/platform/verisilicon/hantro.h
@@ -16,6 +16,7 @@
 #include <linux/videodev2.h>
 #include <linux/wait.h>
 #include <linux/clk.h>
+#include <linux/ktime.h>
 #include <linux/reset.h>
 
 #include <media/v4l2-ctrls.h>
@@ -236,6 +237,7 @@ struct hantro_dev {
  * @bit_depth:		Bit depth of current frame
  * @need_postproc:	Set to true if the bitstream features require to
  *			use the post-processor.
+ * @start_time:		The time at which the running job has been started.
  *
  * @codec_ops:		Set of operations related to codec mode.
  * @postproc:		Post-processing context.
@@ -268,6 +270,8 @@ struct hantro_ctx {
 	struct hantro_postproc_ctx postproc;
 	bool need_postproc;
 
+	ktime_t start_time;
+
 	/* Specific for particular codec modes. */
 	union {
 		struct hantro_h264_dec_hw_ctx h264_dec;
diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 3734ea701145..103a782ef6d8 100644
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
@@ -90,12 +91,16 @@ static void hantro_job_finish(struct hantro_ctx *ctx,
 {
 	struct hantro_dev *vpu = ctx->dev;
 
+	v4l2_metrics_update_hw_time(&ctx->fh.metrics,
+				    ktime_to_ns(ktime_sub(ktime_get(), ctx->start_time)),
+				    0);
+
 	pm_runtime_put_autosuspend(vpu->dev);
 	hantro_job_finish_no_pm(ctx, result);
 }
 
-void hantro_irq_done(struct hantro_dev *vpu,
-		     enum vb2_buffer_state result)
+void hantro_irq_done_cycles(struct hantro_dev *vpu,
+			    enum vb2_buffer_state result, u32 cycles)
 {
 	struct hantro_ctx *ctx =
 		v4l2_m2m_get_curr_priv(vpu->m2m_dev);
@@ -106,12 +111,21 @@ void hantro_irq_done(struct hantro_dev *vpu,
 	 * and will take care of finishing the job.
 	 */
 	if (cancel_delayed_work(&vpu->watchdog_work)) {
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
@@ -182,6 +196,8 @@ static void device_run(void *priv)
 
 	v4l2_m2m_buf_copy_metadata(src, dst);
 
+	ctx->start_time = ktime_get();
+
 	ret = ctx->codec_ops->run(ctx);
 	if (ret)
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -656,6 +672,9 @@ static int hantro_open(struct file *filp)
 
 	v4l2_fh_init(&ctx->fh, vdev);
 	v4l2_fh_add(&ctx->fh, filp);
+	v4l2_metrics_set_driver_type(&ctx->fh.metrics,
+				     ctx->is_encoder ? V4L2_DRIVER_TYPE_STATELESS_ENCODER
+						     : V4L2_DRIVER_TYPE_STATELESS_DECODER);
 
 	hantro_reset_fmts(ctx);
 
@@ -693,10 +712,23 @@ static int hantro_release(struct file *filp)
 	return 0;
 }
 
+static void hantro_show_fdinfo(struct seq_file *m, struct file *f)
+{
+	struct hantro_ctx *ctx = file_to_ctx(f);
+	struct hantro_dev *vpu = ctx->dev;
+	unsigned long rate = clk_get_rate(vpu->clocks[0].clk);
+
+	v4l2_metrics_show(&ctx->fh.metrics, m);
+
+	// Clocks are not dynamic, so we can show the current and max frequency as the same value.
+	v4l2_metrics_show_max_cur_freq(m, rate, rate, 0);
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
index 02673be9878e..6371ce72e904 100644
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

-- 
2.56.1

