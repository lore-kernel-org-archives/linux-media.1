Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763361;
	b=024Uflpow9rwxEeOkXXhGCYlz0hhPFol3PxQezXUzdLNUiSnyXNZDV4Y0zBvcYBrocsG
	 SuFk4OmTqJ8acLmD9yIB6nJHhH6E79t/EipV9ZVQtRFykm74/l+cnFF9NBlD6KmEPhZLg
	 MOV5687aIPArZu8SNKhF26sTLKQDWWO5+1eKGS5toBaBPe1X1st9Jum656awLC/m2i6rQ
	 4OUFzdRPpbe+KnwxhnWqueZy1fYPFdzvzp7wf0RfQFdJVbjvEZpJFQyOnUpk9NU8lIzOc
	 zyV2MgpC9kCzkpBeIatjlCh4LYy/ULqZp45TtxVyDcoyqrJlg1tRxqq8nCPmQeA7zbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763361;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=rk+gObYIJleqxiP7C51WMgDRvtLE93FVsdguJ1BXVO4=;
	b=Dcy3Qnl+wJqLjaZ3Io2WiiR5IQO0QAsDdaoW0WmxX7yg6lOuZYWz2SXdKZMZGVj5BaKc
	 UrxL14KyfmSgWyJqB44E4MK8jMs4ODvDz0T+LLXskZJBVpBUkB1l8/EX+GXnaZQb2IGI3
	 Y3z8MPQHARhaUEMBU3apW0YZS7e/0t4TJE4HTiVPlIv5GskJ5UUTAEkFLXmqcvH8Q/5M1
	 mpixzcd0dDu/vTuiZQLdpBR0h9+oD33MfE0JoIMsG5NM1w+qKTtJjGcSNen585WkqfD7e
	 6J68GlxyGoZJBn9+wV8xRknSmQRScWNFFhLWOBZfdb99nw5yAAW7GYmzxTseNwO540A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VmAKCDJW;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB98606A6A7;
	Tue,  8 Dec 2026 20:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB98606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VmAKCDJW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763359;
	bh=U+6KF4DOnFfq3LvRzIZ817+5RX7iSVzX1VM+l7scNEc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VmAKCDJW39Q2xsjDhCRo2Gqe5gkXIh9yxhdW/Yne72/VZZUCjy7PEQrxvZvyCYQ3n
	 yC7GiWqUcRc0LXEb7kyJZVviQmy7qYlUYKZtu0Ict0yvZ/pnDjwWjfib2l1LCxRI1M
	 XQ7CrQS5+TcBk8V1fQQFMItUVSAe+xT7Uet/gUisjrYa8u/PtitSpHwWRF0xaBSU7k
	 UE8JFOvoAdDNjUEOrHgnvMFWDnZlfOJg7qR9YOP/lSpzsIW2FvIGDfyUdjTDTKnuIv
	 CwXy4fWna7xd1LNMO/eNktc7hfZCyz9H1M1p5IUStkeXPlrcIY92A/mh6D8TlzXSxP
	 7fC0FStxBl5Fw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8C25217E1315;
	Tue, 08 Dec 2026 21:55:57 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:35 -0500
Subject: [PATCH v6 6/6] media: rkvdec: Add per-context fdinfo usage metrics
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
Message-Id: <20261208-v4l2-add-fdinfo-v6-6-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Add hardware utilization tracking to the rkvdec stateless codec driver,
exposed via v4l2_metrics.

Update the v4l2_metrics instance each time a job completes with the
time it took in ns.

This enables userspace monitoring tools to compute per-process decoder
and encoder utilization. The current and max frequency keys report the
same value today since the driver lacks devfreq support, but will
diverge once DVFS is added, allowing userspace to approximate true
capacity utilization without any fdinfo code changes.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 26 +++++++++++++++++++++++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.h |  1 +
 2 files changed, 27 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 5250dd59df2e..ad9208ff98b8 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -25,6 +25,7 @@
 #include <linux/workqueue.h>
 #include <media/v4l2-event.h>
 #include <media/v4l2-mem2mem.h>
+#include <media/v4l2-metrics.h>
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
@@ -1094,6 +1095,10 @@ static void rkvdec_job_finish(struct rkvdec_ctx *ctx,
 {
 	struct rkvdec_dev *rkvdec = ctx->dev;
 
+	v4l2_metrics_update_hw_time(&ctx->fh.metrics,
+				    ktime_to_ns(ktime_sub(ktime_get(), ctx->start_time)),
+				    0);
+
 	pm_runtime_put_autosuspend(rkvdec->dev);
 	rkvdec_job_finish_no_pm(ctx, result);
 }
@@ -1174,6 +1179,8 @@ static void rkvdec_device_run(void *priv)
 		return;
 	}
 
+	ctx->start_time = ktime_get();
+
 	ret = desc->ops->run(ctx);
 	if (ret)
 		rkvdec_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -1304,6 +1311,8 @@ static int rkvdec_open(struct file *filp)
 
 	v4l2_fh_add(&ctx->fh, filp);
 
+	v4l2_metrics_set_driver_type(&ctx->fh.metrics, V4L2_DRIVER_TYPE_STATELESS_DECODER);
+
 	return 0;
 
 err_cleanup_m2m_ctx:
@@ -1327,10 +1336,23 @@ static int rkvdec_release(struct file *filp)
 	return 0;
 }
 
+static void rkvdec_show_fdinfo(struct seq_file *m, struct file *file)
+{
+	struct rkvdec_ctx *ctx = file_to_rkvdec_ctx(file);
+	struct rkvdec_dev *rkvdec = ctx->dev;
+	unsigned long rate = clk_get_rate(rkvdec->axi_clk);
+
+	v4l2_metrics_show(&ctx->fh.metrics, m);
+
+	// The current and max rate are the same as the DT node uses assigned clock rates.
+	v4l2_metrics_show_cur_max_freq(m, rate, rate, 0);
+}
+
 static const struct v4l2_file_operations rkvdec_fops = {
 	.owner = THIS_MODULE,
 	.open = rkvdec_open,
 	.release = rkvdec_release,
+	.show_fdinfo = rkvdec_show_fdinfo,
 	.poll = v4l2_m2m_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = v4l2_m2m_fop_mmap,
@@ -1794,6 +1816,10 @@ static int rkvdec_probe(struct platform_device *pdev)
 
 	rkvdec->num_clocks = ret;
 	rkvdec->axi_clk = devm_clk_get(&pdev->dev, "axi");
+	if (IS_ERR(rkvdec->axi_clk)) {
+		dev_dbg(&pdev->dev, "No axi clock not found\n");
+		rkvdec->axi_clk = NULL;
+	}
 
 	if (rkvdec->variant->has_single_reg_region) {
 		rkvdec->regs = devm_platform_ioremap_resource(pdev, 0);
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index a24be6638b6b..590e213bd800 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -157,6 +157,7 @@ struct rkvdec_ctx {
 	void *priv;
 	u8 has_sps_st_rps: 1;
 	u8 has_sps_lt_rps: 1;
+	ktime_t start_time;
 };
 
 static inline struct rkvdec_ctx *file_to_rkvdec_ctx(struct file *filp)

-- 
2.56.1

