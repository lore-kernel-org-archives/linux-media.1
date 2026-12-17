Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543720;
	b=0bO/UTrf559TAsN3hvi43ojxZelF6Qupj0mYcwbAvuBAvlYcYwkDl7crjsTc1QiqCA3m
	 JgouTchWRnNutRYUyuySkmruCtdVovtnqBWz/I4RIoPnZEOFyc0bixjsORFhit6iCeSfZ
	 kK9NR5mIHa+hsIwuOXDe3WiJqe3J9V9J85Rij9qC/srOmMnblyPhoJ4mG3Sg7u09+FU9J
	 YqcOweMyditukUBHGM6bEDAR7R4k0HSB0d/ZRix01zezCZGfhhF+b0g1DHxy7dyfSfb34
	 prRQYVsgOpfsQh6YdpkV4GfqKP6WK0505CptC/zZEhmCXBGXn628VEnNxRP8Mn4kn6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543720;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=B3Q0sDSnP9mYjBDl+heSlW7/YaRxnHAcb5Xj3KcdClU=;
	b=U8fu7hft/1JxI4vPprqeYijjR2Ug62yWyfqhfaG8oq3c28ElKz3Be1oRieEQivFtCFiM
	 ugcreU54yMG0DoVnc2hM0AqyduNujcblk4uNggcb+met8A2PKwYMUinhihANHEB5TIZAb
	 CFVbokWAXeJhG9Y8AJIdvbiXfSKg/8xDnt5quRth3GYF4fbiBdJi4+1pY+wvrJKbNEUBx
	 QT5tIYLrdug6wy8bide1pYNvhEMe1DEjRuPB1ZC0HuyMABDkQ9zvPHi1gt6Vtnc0txPJi
	 /ylQQuBnaGygIdPm9Zmx705NmiQsk0OfgK3A0PCVADfc0fi2kUoFHWSjUkS2cgC+IRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=mAgi9wkg;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23F7D606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23F7D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=mAgi9wkg
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9D4C2C6A;
	Thu, 17 Dec 2026 22:38:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543539;
	bh=+hlUajlGsnfReiq956Ga1WmS18Pyc3vL9DpLGfXbOCc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mAgi9wkge0+8G4VZaA+1j24MdoY2PTX/zegy1E/Ug1wxj7Zpab7X9Vl2hCHvcYG/D
	 uMW71tAxQbhyBSh3mxAuyIB+E1n7FIs36djcqsAIjikV/JoXXE7F8MJtOsP2rSpzqJ
	 qbvm+kVMFoU3j3zaD78T8ek1PAdfTljk+hvjir1M=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:40 +0000
Subject: [PATCH v2 16/16] media: rkisp1: Allow a live stream to suspend and
 resume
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-16-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5762;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=+hlUajlGsnfReiq956Ga1WmS18Pyc3vL9DpLGfXbOCc=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcTlIX1NncoWzW5yADZtZALCTZzjdhJIgsgv
 3CUP8JJ9O+JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEwAKCRDISVd6bEV1
 MnFgD/96AOS+sROon+OkaN2AgSCst9nirUIJIusBMKsCdQymTsIOS7cLkl2CQBwkLFhvHTo/niH
 +dIglB3rhAjgwPMtcx7/bfIP2EvzLDjTaYnWoJJVAsR9SAqO91tLlnxC7yHSP+PceGPpkb3LQML
 6vQYKXKeejFQZ26lsF/ab/zzykV4lj5CaEnB2lc1jpEG6U6QJTYqOm7ewl/fW6F6+pG81U/KJ4V
 lyDruB8zJB24W0dkTlgAYHwueShsyWQ4uKj+ccZlxriDqvGq8s1pZVsLAWlsO1ABJ41bfrE2Av7
 wB9TQd1ebKdMQCqwEiUpy89Y2heWYSoKLd9eQg1d6W7r07G2eepCX/ZLIe5qi4yqRz2QXhl7+g0
 VfyJ9NAmQ4S9oqry2Nkt3x1o17KflubsEpbbbwCQBXwZeazJ6XFLMuNrFijGkVFt2Q/XTltopnT
 qUP3tDz/o0geQzFzec26WOzE53jdCt6kNJclhyG5555mtu79nfFPF3KU9ijJXqYnwHzYPQ3G6Tk
 2LIU4POSLX4A7QDBDJGjpct2BB3WL6fXe0r3AQly4IKBN0G5dT7g41wGcEWYiRowtu35ApdIURv
 TK/xVnW+eQftW81McdkXCAoNWZmmmpcCY69comeObfncHscHLyX2UimkpAMSiQm/7ZJ8LwtkaIx
 gMrzkVyr0Zl2jSQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

At present the rkisp1 driver makes no provision in its suspend and
resume operations for a live stream. The effect of this is that if
userspace is streaming images through the ISP and suspends to RAM,
upon resuming the system that stream has died, but userspace has no
visibility of that.

To resolve the problem check if a VB2 queue is streaming in runtime
suspend and if so, tell connected subdevices to stop streaming and
mark all buffers as returned to userspace. On runtime resume, check
again if a VB2 queue is streaming and if so set tell the connected
subdevices to stream again. Userspace will - when unfrozen - process
the returned buffers and requeue them ready to receive images.

Because the hardware will have been power-cycled and therefore lost
its configuration, reapply the parameters buffer to restore as much
of that as possible.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
This patch re-applies the last-applied params buffer.

The driver can use the extensible parameters format, in which case
the majority of frames will not have the full configuration. Most of
them will only contain rapidly changing settings like AWB gains, and
in that case unless the scene has not changed at all (which does not
seem very likely) then they will be out of date anyway. If userspace
has configured the extensible format then at this stage the
reapplication of parameters is probably not that useful, but I have a
follow-up series which will handle that more fully.
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-common.h |  1 +
 .../media/platform/rockchip/rkisp1/rkisp1-dev.c    | 28 ++++++++++++++++++++++
 .../media/platform/rockchip/rkisp1/rkisp1-params.c | 18 ++++++++++++++
 3 files changed, 47 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
index 8f379a783da1fa97a330a7ec547354eb936cfadd..94f03310e92f110062313bf2a34afb0692d9122c 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
@@ -697,6 +697,7 @@ void rkisp1_stats_vb2_return_all_buffers(struct rkisp1_stats *stats);
 void rkisp1_params_vb2_return_buffers(struct rkisp1_params *params);
 void rkisp1_return_all_buffers(struct rkisp1_capture *cap,
 			       enum vb2_buffer_state state);
+void rkisp1_params_reapply_config(struct rkisp1_params *params);
 int rkisp1_pipeline_stream_enable(struct rkisp1_capture *cap);
 void rkisp1_pipeline_stream_disable(struct rkisp1_capture *cap);
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
index 2b1430d057bb17fa34167034ae0cea6e008837de..2b461b6a24a9a49f39f3e7c0e8af75786c330f1c 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
@@ -307,6 +307,22 @@ static int rkisp1_subdev_notifier_register(struct rkisp1_device *rkisp1)
 static int rkisp1_runtime_suspend(struct device *dev)
 {
 	struct rkisp1_device *rkisp1 = dev_get_drvdata(dev);
+	bool active_stream = false;
+
+	for (unsigned int i = 0; i < rkisp1_path_count(rkisp1); i++) {
+		struct rkisp1_capture *cap = &rkisp1->capture_devs[i];
+
+		if (rkisp1_vb2_is_streaming(cap)) {
+			active_stream = true;
+			rkisp1_pipeline_stream_disable(cap);
+			rkisp1_return_all_buffers(cap, VB2_BUF_STATE_ERROR);
+		}
+	}
+
+	if (active_stream) {
+		rkisp1_stats_vb2_return_all_buffers(&rkisp1->stats);
+		rkisp1_params_vb2_return_buffers(&rkisp1->params);
+	}
 
 	rkisp1->irqs_enabled = false;
 	/* Make sure the IRQ handler will see the above */
@@ -333,6 +349,7 @@ static int rkisp1_runtime_suspend(struct device *dev)
 static int rkisp1_runtime_resume(struct device *dev)
 {
 	struct rkisp1_device *rkisp1 = dev_get_drvdata(dev);
+	unsigned int sequence;
 	int ret;
 
 	ret = pinctrl_pm_select_default_state(dev);
@@ -346,6 +363,17 @@ static int rkisp1_runtime_resume(struct device *dev)
 	/* Make sure the IRQ handler will see the above */
 	mb();
 
+	for (unsigned int i = 0; i < rkisp1_path_count(rkisp1); i++) {
+		struct rkisp1_capture *cap = &rkisp1->capture_devs[i];
+
+		if (rkisp1_vb2_is_streaming(cap)) {
+			sequence = rkisp1->isp.frame_sequence;
+			rkisp1_pipeline_stream_enable(cap);
+			rkisp1_params_reapply_config(&rkisp1->params);
+			rkisp1->isp.frame_sequence = sequence;
+		}
+	}
+
 	return 0;
 }
 
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 1f08b57e616159a389411e13f9217c4f4fcddd57..f440e15afc74c029510e0777a9ec2f6ea4d5be88 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2326,6 +2326,24 @@ static void rkisp1_ext_params_config(struct rkisp1_params *params,
 	}
 }
 
+void rkisp1_params_reapply_config(struct rkisp1_params *params)
+{
+	guard(spinlock)(&params->buf.lock);
+
+	if (!params->buf.curr)
+		return;
+
+	if (params->metafmt->dataformat == V4L2_META_FMT_RK_ISP1_PARAMS) {
+		rkisp1_isp_isr_other_config(params, params->buf.curr->cfg);
+		rkisp1_isp_isr_lsc_config(params, params->buf.curr->cfg);
+		rkisp1_isp_isr_meas_config(params, params->buf.curr->cfg);
+	} else {
+		rkisp1_ext_params_config(params, params->buf.curr->cfg,
+					 RKISP1_EXT_PARAMS_BLOCK_GROUP_OTHERS |
+					 RKISP1_EXT_PARAMS_BLOCK_GROUP_LSC);
+	}
+}
+
 static void rkisp1_params_complete_buffer(struct rkisp1_params *params,
 					  struct rkisp1_params_buffer *buf,
 					  unsigned int frame_sequence)

-- 
2.43.0

