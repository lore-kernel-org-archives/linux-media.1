Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835028;
	b=ywJDNx8M2YpwWDZhWya0B/E8Cy1gifd9LPf+3dbhgeNr12WLw6OTeLzfRTDnZtSo4aJ/
	 /OJZ79Of+O2ynUUD3GXuJFCYET9+tPN9gco7lDc3YUeuXicoQij6n9wrmDoxepGksL4Jr
	 dy2Je+BL4BMKrxZoDEwOZ3AHtpgjWZCEkwekjZlAaB4kbLBvXmc5FM1qUYqi0ThFWBS7v
	 oz3wI+wdTDnFsXFVjMcXWTulHz4fORagCn4uH8Lzn28czduYTLM2clQ2u0ybRhW04AFo4
	 SB+ArgBIP6u3PU3Kp6Enu9KNTE220qkCQAc4BL8o5lDBU18urbGHNk0oGOXQHyYk3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835028;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=7p6KSNghaD9/kC9acAXHafNyQY7q7YUIjkGXLrUUSlo=;
	b=oCoRQRjYrJVCU1BmJX7FzTawRIX7we3mkscIC9KfhumMMoImIJtLcUCKMXk8OwAm3zPD
	 J8Y6J49Wic40cUgtqTCp1NpN4rjr1qw17skstAdhdqBz2yoLsgNgK6pyaUBXfi/V59wWI
	 7FkVRRMDT03hhqE5tfIoNnXrjxlB3KX87OKkuuL4N2va0aUWvv5y82FpDBGLXvVs4Ul0I
	 sEqvBm5e8etd2/BINLx7YgytWazOGfdmYvqpLgU36AEaEhUiIVgzPXZzf30pwh+dNnp62
	 283iYJo/f+qhg50NRhqTdDdd+v0eyaRJzqtTlU0XM1Tb+tnx2i77RoxzEB3GkM2caLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="CfIt6/Co";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EEFD60A2605;
	Wed,  9 Dec 2026 16:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EEFD60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=CfIt6/Co
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796835026;
	bh=VOlJ02f6wqRbTVLpjOb1VQ0H3VuZ+CRvSgjHYyEI/x8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CfIt6/Coim4ZbSvopphRATmMxuYKheEPpiGeA2Crtyq/CY6laL/xAAmDBf/xttFup
	 lIZg/jmwXM58QYQgzwOqzIAJZ4e871VqAPV6THHyLJV2U9RKc8LGHZLORg6J/EA62R
	 3kMcSTh92568UrL2l9hQECFoySwNNmyTSjQAlTsTcG9iQG6QJIkgRSZbku4vwsGb0T
	 lohuAgqxGMEy+Xgy5zkrcJE8cU9C0UyCq9uB0XkOHIKx5DD7SwKjNEOXnw8tVDAjIe
	 +rrJ8AiB1M+u3zCHFUMkpsvBetgiM2mbVDHmy3L8Cqru/2I2BvoEskD0DneygtFgfB
	 voVicpLTyA91Q==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7397C17E0035;
	Wed, 09 Dec 2026 17:50:25 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Wed, 09 Dec 2026 11:50:17 -0500
Subject: [PATCH v7 6/6] media: rkvdec: Add per-context fdinfo usage metrics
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
Message-Id: <20261209-v4l2-add-fdinfo-v7-6-ae4a290985b7@collabora.com>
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
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Add hardware utilization tracking to the rkvdec stateless codec driver,
exposed via v4l2_metrics.

Enable metrics with v4l2_fh_metrics_init() when opening a context,
reporting a single core of the stateless decoder type. As this
allocates the per-core counters, call v4l2_fh_exit() on the open error
paths to release them.

Update the v4l2_metrics instance each time a job completes with the
time it took in ns.

This enables userspace monitoring tools to compute per-process decoder
utilization. The current and max frequency keys report the same value
today since the driver lacks devfreq support, but will diverge once
DVFS is added, allowing userspace to approximate true capacity
utilization without any fdinfo code changes.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 31 +++++++++++++++++++++++--
 drivers/media/platform/rockchip/rkvdec/rkvdec.h |  1 +
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 5250dd59df2e..5b58d72c7495 100644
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
@@ -1291,11 +1298,15 @@ static int rkvdec_open(struct file *filp)
 	rkvdec_reset_decoded_fmt(ctx);
 	v4l2_fh_init(&ctx->fh, video_devdata(filp));
 
+	ret = v4l2_fh_metrics_init(&ctx->fh, V4L2_DRIVER_TYPE_STATELESS_DECODER, 1);
+	if (ret)
+		goto err_fh_exit;
+
 	ctx->fh.m2m_ctx = v4l2_m2m_ctx_init(rkvdec->m2m_dev, ctx,
 					    rkvdec_queue_init);
 	if (IS_ERR(ctx->fh.m2m_ctx)) {
 		ret = PTR_ERR(ctx->fh.m2m_ctx);
-		goto err_free_ctx;
+		goto err_fh_exit;
 	}
 
 	ret = rkvdec_init_ctrls(ctx);
@@ -1309,7 +1320,8 @@ static int rkvdec_open(struct file *filp)
 err_cleanup_m2m_ctx:
 	v4l2_m2m_ctx_release(ctx->fh.m2m_ctx);
 
-err_free_ctx:
+err_fh_exit:
+	v4l2_fh_exit(&ctx->fh);
 	kfree(ctx);
 	return ret;
 }
@@ -1327,10 +1339,21 @@ static int rkvdec_release(struct file *filp)
 	return 0;
 }
 
+static void rkvdec_show_fdinfo(struct seq_file *m, struct file *file)
+{
+	struct rkvdec_ctx *ctx = file_to_rkvdec_ctx(file);
+	struct rkvdec_dev *rkvdec = ctx->dev;
+	unsigned long rate = clk_get_rate(rkvdec->axi_clk);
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
@@ -1794,6 +1817,10 @@ static int rkvdec_probe(struct platform_device *pdev)
 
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

