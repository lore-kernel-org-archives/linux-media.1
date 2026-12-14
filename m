Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220612;
	b=4A0DJXg99p34qItHR/O7S1o9u0hOeR2BigZsDSoz48t9Plnaqc551c21AMHi5eK3QV7F
	 ey1K8ALPoIrFRaq7zol3wg2UVkAHXbFFwcwJdH0Vymj5T0QJBO0G/4OGL0SA8VskRnBeZ
	 qQvuNe6aznj0DGGrXFlIjm43rPhaGv/OORlj6BjxEINlDd0E3wD9+ggAnyoJdsOvx2zQL
	 fLEeuhLLUo6DEVULEXdwSixLEX+0HgmxCN6gtFaYMAUbBhSigybIPGcTYacVuWAq8+R2v
	 e4Gb3tJSGPqCcpDYisoAJfTERZVOHFIr3foX8HywmShuaZNu3Mffy5VKFdhFRh0ENqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YxSVq2oCdwnQuaPrgsdel/VDGqD9C/GmL2Q86I05LFY=;
	b=uRi7ijja4EHeN9eMUERgXvvLBUMOOdczXH4vXbowOzZHzKLilKJQdSnBG0waad1jDzXQ
	 4ckf9dXMCBowYXaYVZg36iLQ7a6uD1+e1PmKSBj+eD7uXZxYWvXMwmTM+MrsovYdQpVIZ
	 6NG/8+oz9s33mdQWmFtIxMD0BiO1nlQhgLJHCE3FaiwE/f1o88qSbAl9E+uoxbOE43DOT
	 +QPJ7Unb/KvrxpvwtW381mdGaFscJlOWMK8JGpyGwEc32DASRLg6+kh0pw4TAGbz+yDdT
	 x0Sxr0zu1yOQ5vdTtd1y4urTmQ/IV+MBpg1+x2dS4rdsV6khNJfopQ/Z2d8P2B8LNCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qm9WMbOy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A54606A339;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qm9WMbOy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220612;
	b=Q3JK8GxsUqIxuA7bmQ6dTsXzejXGhbILqbJvJqXKVNa71TU1y66zl9RY0JBHjmNsR4XO
	 yr53evuXGvN1N8jpy4Hu7AxApRPo801y0yvUh3Ayf6sLTGtvH8tyCICgwPUsck6T01UNe
	 UWBWxT8q7dJAT/T5/EuojhtSWWlkdmnq0WKpprUTcPoshrEfVDvG6rc8bQndXenvKrGIH
	 9a9tbRoTqfa6AS0Z9SJUWkFnq7Qv3KNhM/mJEe0HGi3FBOnfddjyjIR+1zsxoqwj7EPds
	 N1f3ZdKxxk3wXQFL2kwyTp/TDttntC/xlu2WILvOBJoEsikjcffGjGRbzcPlGtiXaLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YxSVq2oCdwnQuaPrgsdel/VDGqD9C/GmL2Q86I05LFY=;
	b=yarodF+M394spT+Vee2Om4SpS74/tT1OjrH8NhaIBSuqrhVbqbgXrNN4xcpTlormo0ez
	 P6BGSy1TBzXOt2yhJoaL/pavjuDOWqtPDo605RXjyyOjfxKIcNtLpmVwMYM0qRza9AuA6
	 RW/EVmg3k5rUe5QxQvjcnehGF0aGgrJdr59iV29iL1Cfvf59tvI46XjazbUIcPLAkijFY
	 1btVMIHeHVxcApxC8xKJ5tjb/iK6buL0snCbnl0TxuiGfaP5l0++Rg8VE+juZbhLwHvry
	 ENPAKipsfkyE9SQHS7QAU1Y5TMMvhrMOSxWAvhi21F+1Tsp66iRTiQys8wPAu0t7t2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D4CE1F01564;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220612;
	bh=YxSVq2oCdwnQuaPrgsdel/VDGqD9C/GmL2Q86I05LFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qm9WMbOyu1ev9nDpXhyeFuqcHCfOyq9eimix9oszqU2HCoDRQrhnSZRkqepEsO0Z3
	 mgDgquHXGhNsxLnBWziBHOisQ4JfChMmgIhxoJuX7uKmJFswyFAKK21yS48w0o2V2S
	 FUo4UIw5TrNu2DunBNzYmypaPlV3CThNf0iSRp9hlTi/QuY5AgCGosdbYDlTYDLtlh
	 Vo+WV4GpBoTDielgq4gn68sJHqkNetxv+Lhl3uju783WaXzlSeN71UvaRptyllJ5HR
	 y2V/1ImPkH3dzmAZDASPL8SSo1i/xwYh5UZNvT4BHx5bvKoCEzm3x0jMs3Zt0tv3nf
	 Snl2KKv+M0WPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDCB453916;
	Mon, 14 Dec 2026 03:56:50 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Mon, 14 Dec 2026 11:56:46 +0800
Subject: [PATCH v2 2/6] media: i2c: it6625: add a pixel rate control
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
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-2-0054c464554d@ite.com.tw>
References: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
In-Reply-To: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=3425;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=PPYeXzzV0boV2/ce0a2US/bYUMRgGRZ0frrawDnSXfo=;
 b=EWA5Z/c15PWSAAgb9xCsu+a2aA5PtIyFDi5Yx40xNRpDnHOzDKNegwWO11+zBBXmpON9Jy1bM
 DiixjOcmvCsDejFbYO/gqgzLa/GPhudbWQtchO2OPZBjmFcWZQWB3JN
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

Some CSI-2 receivers, such as rkisp1, sun6i-mipi-csi2 and qcom-camss,
read V4L2_CID_PIXEL_RATE from the transmitter directly instead of using
v4l2_get_link_freq(). The driver has no such control, so it can't be
used with them.

Add a read-only V4L2_CID_PIXEL_RATE control that follows the pixel clock
the firmware reports for the HDMI input. In split mode each output port
carries half of the image, so the control reports half of that rate.
Input-change updates clear the control when no stable input is
observed.

Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 62bb8bd91077cf032f8c00ab4459c35329c3866d..34d3c44d1b30e39f9870e9da63658e2c4666a35e 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -336,6 +336,7 @@ struct it6625 {
 	struct v4l2_ctrl *ctrl_audio_sampling_rate;
 	struct v4l2_ctrl *ctrl_audio_present;
 	struct v4l2_ctrl *ctrl_audio_type;
+	struct v4l2_ctrl *ctrl_pixel_rate;
 
 	struct delayed_work hpd_delayed_work;
 
@@ -1169,6 +1170,25 @@ static int it6625_audio_event(struct it6625 *it6625)
 	return ret;
 }
 
+/*
+ * Pixel rate on each output port: the pixel clock the firmware measures
+ * on the HDMI input, halved in split mode where each port carries half
+ * of the image; 0 without a stable input.
+ */
+static int it6625_s_ctrl_pixel_rate(struct v4l2_subdev *sd)
+{
+	struct it6625 *it6625 = sd_to_6625(sd);
+	u64 pclk = 0;
+
+	if (!no_signal(it6625)) {
+		scoped_guard(mutex, &it6625->it6625_lock)
+			pclk = it6625_get_pclk(it6625);
+	}
+
+	return v4l2_ctrl_s_ctrl_int64(it6625->ctrl_pixel_rate,
+				      div_u64(pclk, it6625->port_num));
+}
+
 static int it6625_v4l2_sd_ctrl_update(struct v4l2_subdev *sd)
 {
 	int ret;
@@ -1177,7 +1197,11 @@ static int it6625_v4l2_sd_ctrl_update(struct v4l2_subdev *sd)
 	if (ret)
 		return ret;
 
-	return it6625_audio_event(sd_to_6625(sd));
+	ret = it6625_audio_event(sd_to_6625(sd));
+	if (ret)
+		return ret;
+
+	return it6625_s_ctrl_pixel_rate(sd);
 }
 
 static int it6625_enable_stream_locked(struct it6625 *it6625, bool enable)
@@ -1410,6 +1434,10 @@ static void it6625_irq_format_change(struct it6625 *it6625)
 	};
 	int ret;
 
+	ret = it6625_s_ctrl_pixel_rate(sd);
+	if (ret)
+		v4l2_dbg(1, debug, sd, "Failed to update the pixel rate");
+
 	/* the audio rate is only valid while the video is stable */
 	it6625_audio_event(it6625);
 
@@ -2169,7 +2197,7 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 	struct it6625 *it6625 = sd_to_6625(sd);
 	struct v4l2_ctrl_handler *hdl = &it6625->hdl;
 
-	v4l2_ctrl_handler_init(hdl, 4);
+	v4l2_ctrl_handler_init(hdl, 5);
 
 	it6625->ctrl_5v_detect =
 		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_DV_RX_POWER_PRESENT,
@@ -2185,6 +2213,9 @@ static int it6625_v4l2_init_controls(struct v4l2_subdev *sd)
 		v4l2_ctrl_new_std_menu(hdl, NULL, V4L2_CID_DV_RX_AUDIO_TYPE,
 				       V4L2_DV_RX_AUDIO_TYPE_ONE_BIT, 0,
 				       V4L2_DV_RX_AUDIO_TYPE_LPCM);
+	it6625->ctrl_pixel_rate =
+		v4l2_ctrl_new_std(hdl, NULL, V4L2_CID_PIXEL_RATE, 0, INT_MAX, 1,
+				  0);
 	if (hdl->error) {
 		v4l2_err(sd, "Failed to initialize controls");
 		v4l2_ctrl_handler_free(hdl);

-- 
2.34.1


