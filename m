Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437146;
	b=YjwT0wHxuaZA4CYZkQ0YBRJPFS77htfaRzhucRW0Av2a9uyazubnv9wHC4po/et5tjLM
	 OujbUijGbE63g2Ed7nEv8DhaDhgy85FAplk7V+8QOZlqP/gej4L0cBOcgU9s+YE9yin6X
	 Qpes29DXb3q5ici1m0XxZnmHVMHtp/v7BCtt+VvW0WPmMMJbevop9ZZIeDwRUbWWEcwBH
	 a31Dixi8DHjT7cJMzeD98YoeF5d+5fIklB3ZxQLiMv/TDtPQObSpFQ7AXFi6PE2oKWERP
	 Iyc7oCmKX0VN47DCgzX7q3dwY+tXqDyjNciuPiRwd4Q1Xl6nVrNO/Nq9AXIa1pIIJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437146;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=efFBGhiig4M3yw4HAMNwG/GN24FgWSU2wFu20F178bs=;
	b=Ao8YFAVfCpo0kdzuB/UlKK7mktLVgePtpkXUQ1yV27OJ/Dg0NWLK4Iwx7qjv40sM+Hzw
	 e7j8t4SA0q3ko5L7BKkyEL5xp89HLeDk2Qy0hQwUPaqA5uypEVfw9x9yfSQA0QP98qy3s
	 nkv2HEBqjGLple9fOYAmK0Clh1V5Qe6mCF1ApdAPl4AE0kFCh8VFMmWE0WPsCUmgW6PLQ
	 9tmuvuuD4E28hpmiNwi8mTrEnXWosH8vXP5cUW8DkFr8pgoPzuf/nB1ngoQ+eK+tFztdN
	 eUcn3JD2gl35wSRjh+4Xhmi289mb6lfALANZzaZu8xTZxtLbkvS4z+aFFEcZa0Jmn6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=eg+1Fcg6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AqNwnncP;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B967606A32C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B967606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=eg+1Fcg6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AqNwnncP
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id D4EE11D00162
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:05:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 16 Dec 2026 11:05:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797437144;
	 x=1797523544; bh=efFBGhiig4M3yw4HAMNwG/GN24FgWSU2wFu20F178bs=; b=
	eg+1Fcg6xMrSQSMgEYja5GlRkEVaHYcSeS0KxEoATMaEjbFavilncoSC4ROtG8S2
	4JVof7+hgydm1PgW6idWFDHKJNYvk61eByNSaybcuplBJ5eyN0nW5xbaCYenDWVm
	EecGA5IkKXehgL2iQJGpbL6jfi18FTYvW150IUo2HnEbUZ1IDkHSrvXakc7SgH55
	CI6u0+4AqmbAGCsuPHCTmvIoXE6f8hjqMKXaeZltP02zG5WUWqB5lgtXuFUcYiTF
	W5XUpx9LwhJly76NXnFeH5rvewJcM4oYK9WtRGkp3ShTKL1esONurD8alvXRldlx
	EeEMtQAYWJhbe9HLKP+fNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797437144; x=
	1797523544; bh=efFBGhiig4M3yw4HAMNwG/GN24FgWSU2wFu20F178bs=; b=A
	qNwnncPOEskzr0KNx/S2kRUIO8HOYlfhqVL864B0aHwPxMBvzTn9Z4PciFQGYcyk
	XAiRXl6y+BGltAmK9APHbHvUp5avDMfbTJsSC1tjNyrjlJnE0ekN9tMOPXklwCYr
	E6q/p8agSmQsWyXsGoCKnRBkhMxvqwjUWfUV0C+3RcQn1wJJNSlPCTkoc3DA84fB
	5dP8pSuIUddhgdN1T72I0+zxP2Ub8GAUCCPW02pMXNG6tR2CdhLscPvuBZF+r1fJ
	BJfYpc5B2br7IRMDSEFrUmyH4ys6k4ES6JCuaJSkoOdPyLdQizAGE2/q0xaLdNWC
	w2CdZ/wo72gxvdFxE5w0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797437144; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:Xqx7Pbbv7hc7dkXiu8PZ3h5rweeOdtDQq35kfxfwsq9tBvb
	mlPI9Z+rwvfsAGz9LflMz9/NC9ZsqfiqdhlbHuWEt9YGpuLJRwet9cE+Bpx0/gv7
	AHr6XNJkyKdisbxhTsgprInvS64vRRFtKhhzxa6QXXqOzAQVbTaEn1+N4cHCkcMB
	uz6HliFEV8eGNxbbJvanocrGW9oJFKOG4hk1cba+c3f9V4lJiTfHOQzSdxRZCwrP
	vOLuBcppQQVhJFbrXQnYTwVJwikJZYQ2fKJc13PezWpLT4FbrTk52y8L14Thw20J
	gaGhmYdSNCw0dzBx75k/jtr3vFgplm6+1qJVZAg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TD+eEVeoj0u0ThRU3d04wJFyZC9ejFIN/R1hn56AomY=:AnFifaD68O29uO/I0Wscpwk3V4fv+6JLf0YwcsNxZ/Q=;
X-ME-Sender: <xms:2LYia92AC0ANbhlMQl5Nl4FMtCwDs4_oXNHoQgkWhhrzlj-XXcf-YQ>
    <xme:2LYiawfsSE2XtYUM6co_p9WMe8cK6-r4WDpIjJynUq-KmisfgwJlXk3obYQCmIE3E
    k0veEIbJ6kBJz4hESLeUjUrUcUkp2Bcw06F5qKMl6eHshLys4NFps1N>
X-ME-Received: <xmr:2LYiayVaSlelFH1wB6hWHzn9_6u5XRabxL4GRSre4XnvgOsBlkCPa5ql-sAzxSBDlHXHAQxdPzuFclAkhKjGNGVtKdLLeWU>
X-ME-Proxy-Cause: dmFkZTEa2AjA5A46m54Nk7k7lerhYe8IAekwkRhDW7KEqXuVX7/qSVBieWJKqV40U0CaWo
    ZPGU1sdndmhClKbat2kTgqLqvXkWTuPam5YO5Bxncg8pVD+Ifh9SAkJfpOOpaQg9MZ0TtL
    /qiPGR0j8QunY8HDe9aZfZfzerikiCVzXvUVs0JOiLURcvDj1b6c6tG0Olzx/3L5Z1j5YT
    vGXQThGUinsav9LGhASP9iAOx0MEe1qsNz5XZ4H/MnVnYT4TT6SqQty3UY2o2M0TuHTZVL
    5JfWy/0v4EDXVgyPSnF5HPbozAvUcrfyv/lWUjD+zeXxIz8Dv1eU7BPXGnBZOMzFXIRXKq
    bZlEGyarPpqxVbu6xEOzLB2KMa28IOpjOo8xAmtReEt65uwqz6KsqnAmnB3DFJE44xvIiM
    dbPCvylwZVRl4S8kH7/xAVzjdHoCaH6xmL5JsoUpt8EMmD2PlBnTIdzNNsPij/QiEfpC5x
    qT9BdBjhIcy8rdu/koUO2ZtPT6Y7VvGHX//3JHEgNUg13S/xr7mcROe4wNSNrQQf7hUd1J
    MqKHg/LWV+gii2NO86fN2iH232Gozdehp8tSycdN/0Q6Y1Ug5hhv4u+U41TvvXrk5+crjE
    Xxx8EPA0oXTqHFrQUsUhc0w3+0H1ZlnoM04fuOGR7T2jH/BR3eUfkWkgkrNA
X-ME-Proxy: <xmx:2LYia4-09q4PUJ-LKecrkrrok2hONDRmyxON8Z0XrpGK1x4jp2JbEA>
    <xmx:2LYia8j63UdnNrtLVtGfkxxozSMpwj83_fcs9W9OovzbyXPJFuL0Jg>
    <xmx:2LYia0ebmsReyMYNxBz0q8QAQD5cviHMIQrLB8Z-KkdTy28-t0LEHA>
    <xmx:2LYia1Ls9OioWLQCnEKKAvfOTIX4spE0NE7yo6XpbZpf_r9I0jlCjA>
    <xmx:2LYiaxyol1tShaTQJulK9850KVagFMKqQ4_IIt2Hh2gZ1drxEbmrqJOq>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 11:05:43 -0500 (EST)
From: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Date: Wed, 16 Dec 2026 17:04:57 +0100
Subject: [PATCH v3 4/4] media: rcar-isp: ispcore: Add NV12M support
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-v4l2-add-nv12-v3-4-cd8f71d9a192@ragnatech.se>
References: <20261216-v4l2-add-nv12-v3-0-cd8f71d9a192@ragnatech.se>
In-Reply-To: <20261216-v4l2-add-nv12-v3-0-cd8f71d9a192@ragnatech.se>
To: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
 Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 =?utf-8?q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze+renesas@ideasonboard.com>, 
 Yusuke Goda <yusuke.goda.sx@renesas.com>, 
 Yuya Hamamachi <yuya.hamamachi.sx@renesas.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6799;
 i=niklas.soderlund+renesas@ragnatech.se; h=from:subject:message-id;
 bh=AnFifaD68O29uO/I0Wscpwk3V4fv+6JLf0YwcsNxZ/Q=;
 b=owEBbQKS/ZANAwAKAQm0/3kE+U0kAcsmYgBrIrbCsLF+dyRtfOWuBqVRtky72zyUpC/z3HZlG
 NDny+HkF7KJAjMEAAEKAB0WIQRwy9J0OLNPX3a0+3gJtP95BPlNJAUCayK2wgAKCRAJtP95BPlN
 JPCJD/4nIT5oWaqbm24wKtPVzZdqAW5gfFoOAiLJ3pixgxC1wQXFEcG+KwDQrZ7X+/uRM4zvLUR
 wAQv1FtKsY0KmwZ27ZCsPgy/4p0pX2tlgs2tQESh19BboSMeSOA1A2O1hC1XkrXsfejCjK4yrIR
 RMet5ovDSzmEyCr+siFWejJHT+zEl2z9dG+IUeWtLW44X//15S6b/PzGNyMlcrXaur2JX5orJ2o
 l66bnynyAf3qMZ+RXe8CnvytsODXEaVfBltcmFziu7V8uUBYL6O4ct6yun2SdkyyXwapgVENzc8
 PNlBH/fJMt/L3ItjzLT4/0re0TylKSawMYJJTo+Sxosnd459CoGVr+idNNsx3UfeaxhHf30q/mF
 +YG37g6jiKxdNneCrPPKwdnjZ2SKxZpPhdctUHMhcD2Y+07nJng+3dNxN7+jaL3cl3XGNP6h7Bc
 GxGe3eM2eNUYEmINUs+M7KRxOeaPgYBmGFbCqyNKFCQ5Q6k6beT68x9YW61tkeVdoctNY0dLWIN
 xpunfTAiFoIY1AZ8w0hEpnFt6gpwUoB2x/5cxUJzGxV2dWO6riUuun27wi+IWs1LjIx0BL6/Voe
 dk8WIC4arhgmpmiQUTTjvlZQeacGJnMFtDFKIXPl/nCwz166oREvy/SYyPxCyaTqAhqoB+W6KOc
 hLwAsMfAhjMPKDA==
X-Developer-Key: i=niklas.soderlund+renesas@ragnatech.se; a=openpgp;
 fpr=9976695FE98693307BF360A2F1591ABD9588DA5F

It is possible to support NV12M output by only outputting the CbCr plane
from even or odd lines. Enabling support for it is straightforward but
one snag around how the DMA-engine works.

When the DMA-engine is configured to only output CbCr data from odd or
even lines it still outputs blanks pixels to the buffer for the line
where no data is taken.

To work around this and still produce valid NV12 frames the device needs
to be configured so all blank pixels written to the buffer are part of
the line padding. In addition to also keeping the same number of padding
bytes as the Y plane.

The DMA-engine is able to do this as we can set different strides for
the two planes and haw two DMA-engine lines (one with data + some
padding and one with only padding) make up a single correctly formatted
NV12 CbCr line.

For readers comparing the DMA configuration with the datasheet this
driver takes the CbCr data from even lines, compared to odd lines in the
datasheet example. The reason for this is that if odd lines are used the
first even line adds half a NV12 line of padding at the start of the
CbCr plane. To counter this the CbCr plane would need a padding line at
the start of the plane which is not supported, or we would need to set
the plane start address half a line before the buffer actually starts
and potentially corrupt memory as we write blank bytes outside our
buffer.

Signed-off-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>
---
* Changes since v2
- Adapt to only have flush out padding at end of file.
- Update comment about how NV12 is constructed.
---
 drivers/media/platform/renesas/rcar-isp/core-io.c | 39 +++++++++++++++++++++-
 drivers/media/platform/renesas/rcar-isp/core.c    | 40 +++++++++++++++++++++++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b476968c873f..9f6f6bec47bf 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -747,6 +747,39 @@ static void risp_io_capture_try_format(struct rcar_isp_core_io *io,
 	pix->xfer_func = V4L2_XFER_FUNC_SRGB;
 
 	switch (pix->pixelformat) {
+	case V4L2_PIX_FMT_NV12M:
+		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
+		pix->num_planes = 2;
+		/*
+		 * The DMA-engine still outputs pixels for the height lines of
+		 * the CrCb plane. To produce a NV12 frame we must ensure all
+		 * these blank pixels are in the padding area of the frame.
+		 *
+		 * To do this the stride of the CrCb plane need to be half that
+		 * of the Y plane. The first "DMA-engine line" will write the
+		 * CrCb data + some blank padding, while the second "DMA-engine
+		 * line" will only write blank padding bytes. Two "DMA-engine
+		 * lines" will then create one correct NV12 line in the CrCb
+		 * plane.
+		 *
+		 * See risp_core_config_output() for where the stride is
+		 * halfed when written to hardware.
+		 *
+		 * Finally the NV12 stride of the Y and CrCb plane must be the
+		 * same and the R-Car ISP needs the hardware stride to be 256
+		 * byte aligned. By align the Y plane lines to 512 bytes the
+		 * CrCb planes hardware stride is always aligned with 256 when
+		 * cut in half.
+		 */
+		pix->plane_fmt[0].bytesperline = ALIGN(pix->width, 512);
+		/* Add two lines for flush out */
+		pix->plane_fmt[0].sizeimage = pix->plane_fmt[0].bytesperline * (pix->height + 2);
+		/* Both planes must have the same length. */
+		pix->plane_fmt[1].bytesperline = pix->plane_fmt[0].bytesperline;
+		/* The CrCb plane is half height of the Y plane, but add two lines for flushout. */
+		pix->plane_fmt[1].sizeimage =
+			pix->plane_fmt[1].bytesperline * (pix->height + 4) / 2;
+		break;
 	case V4L2_PIX_FMT_NV16M:
 		pix->quantization = V4L2_QUANTIZATION_LIM_RANGE;
 		pix->num_planes = 2;
@@ -776,9 +809,12 @@ static int risp_io_capture_enum_fmt(struct file *file, void *priv,
 
 	switch (f->index) {
 	case 0:
-		f->pixelformat = V4L2_PIX_FMT_NV16M;
+		f->pixelformat = V4L2_PIX_FMT_NV12M;
 		break;
 	case 1:
+		f->pixelformat = V4L2_PIX_FMT_NV16M;
+		break;
+	case 2:
 		f->pixelformat = V4L2_PIX_FMT_XBGR32;
 		break;
 	default:
@@ -836,6 +872,7 @@ static int risp_io_capture_enum_framesizes(struct file *file, void *fh,
 		return -EINVAL;
 
 	switch (fsize->pixel_format) {
+	case V4L2_PIX_FMT_NV12M:
 	case V4L2_PIX_FMT_NV16M:
 	case V4L2_PIX_FMT_XBGR32:
 		break;
diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
index 5cd21134a2d7..76be90e78420 100644
--- a/drivers/media/platform/renesas/rcar-isp/core.c
+++ b/drivers/media/platform/renesas/rcar-isp/core.c
@@ -341,6 +341,45 @@ static int risp_core_config_output(struct rcar_isp_core *core,
 	/* For all frame capture slots. */
 	for (unsigned int frame = 0; frame < 4; frame++) {
 		switch (pix->pixelformat) {
+		case V4L2_PIX_FMT_NV12M:
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_MODE(index, frame),
+					1);
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_PIXEL_POSITION(index, frame),
+					0 << 24 | 0 << 16 | 4 << 8 | 16 << 0);
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_PIXEL_BITWIDTH_MINUS1(index, frame),
+					0 << 24 | 0 << 16 | 7 << 8 | 7 << 0);
+			/*
+			 * Pick CrCb data from even lines.
+			 *
+			 * The datasheet suggest taking the odd lines but that
+			 * would require padding at the start of the buffer to
+			 * create valid NV12 frame, or start writing outside the
+			 * buffer potentially corrupting memory.
+			 */
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_PIXEL_BPP(index, frame),
+					0 << 28 | 0 << 24 |
+					0 << 20 | 0 << 16 |
+					1 << 12 | 0 << 8 |
+					3 << 4  | 0 << 0);
+
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_STRIDE_COMP0(index, frame),
+					pix->plane_fmt[0].bytesperline);
+			/*
+			 * Stride of CrCb plane needs be cut in half as the
+			 * DMA-engine writes blank pixels for the lines not
+			 * processed.
+			 *
+			 * See risp_io_capture_try_format() for details.
+			 */
+			risp_core_write(core,
+					ISPCORE_DMA_IMAGE_FRAME_STRIDE_COMP1(index, frame),
+					pix->plane_fmt[1].bytesperline / 2);
+			break;
 		case V4L2_PIX_FMT_NV16M:
 			risp_core_write(core,
 					ISPCORE_DMA_IMAGE_FRAME_MODE(index, frame),
@@ -436,6 +475,7 @@ static u32 risp_core_pix2bus(const struct rcar_isp_core_io *io)
 		return MEDIA_BUS_FMT_SRGGB12_1X12;
 	case V4L2_PIX_FMT_XBGR32:
 		return MEDIA_BUS_FMT_RGB888_1X24;
+	case V4L2_PIX_FMT_NV12M:
 	case V4L2_PIX_FMT_NV16M:
 		return MEDIA_BUS_FMT_YUYV12_1X24;
 	default:

-- 
2.56.1

