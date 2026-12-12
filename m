Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047634;
	b=4m+eu6GQFGJE8jcMb7jvAa3ekyK2hGazoMVuNqtj0IH2Vmgp2jAeMR/Oz5WUOUbKxuDS
	 XREOIMquuqGb25VkwSoLfLhA1E4zUniwaW6zY4Le2ASTdwR3qOgGCG4MjH3iJGUctTlsm
	 OE2ikhi17DojSo7kbFbRC2o3Of7id1TgcaD16fG7X+EPhdxvPXUoh9xfui2BFs5ztxwyq
	 ZDjrOHlArS10F8ULVerFJN+GtPz8faEOt2jAzfZpiQCQpowkXkQu1VJQrO5pjfw7zyL9d
	 A10c0UCTL/6AI1tbs/REf5C2azt4y/3itcpYjs+TJxM1akATe4uUVy1Ob+BO+jJ9d8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
	b=nt+DNssady2Vo8AISTFy9aA7kGsr0XGhS8oKXhC+hrY1n7SRweMAQ+PP7oBHBUSK8MUq
	 87u8c7seg9UJV+AUfKd/RG5wbjrbFqQdfIDoXzd3+bls1Ii6rpjcgeW8X9XJYu3gJQC0a
	 jAx5A4krX+DJFJXTiBMFm/ag6jKiInNS/i4ENeq7FrckNXD4qdUzrqedfVGzwxqWjidba
	 VmE3xHotQLvFBLgJXmn3xsFcvxD4VgIo5kCuasdpHObWQKlkebizbZedtKFSXAFyeR5Ri
	 +rZzvyxqydjLORKHmWwrEoES0kiLaVi5siInKzSCDXNL9H2liDBhXZ5f44WWiERJwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E32C606A32C
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E32C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqAJfoWd
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so9525445ad.0
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047633; x=1797652433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=QqAJfoWdp9jkG61EgNRX9lDakA+amqQp/j77f7Pc01gJDtUAnvTQ8OMvfUrsdFnubA
         drsRE2tojUJ9Kd+KxgKnZiWZERWFrDrlIoGhycNJn7cZkas3P3dZjL1HqqCRiq5FZER2
         ueXEGjcLrQ7Sg7AwPLfoYBSDVGIJwUlzCMvBjEnq93IV5HcDj+5RZDn6RmV2jmmrtbSW
         gkoDCjouak266wiO/swDfOqSsD8coTT6Wk/rv7j5FY/SegMJPIGvp4/uQqphBn8HvTpO
         Qn+ODE3M6Y2cnNS1JvSJV0g4KgST4bBbE/nlVOYnxccXE6IDBiv7eX2tIv/638AeTxtQ
         1NjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047633; x=1797652433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7ybIUWbFZIbQL5LU7KRz45KtaXJE7Q/Qkb7ZaBCzq0=;
        b=gcFkms/ODOUgFsD8+KNvLSXbC7D89epTU5+28i3k1NdeXxBJov8f494YA458sHgIPC
         eIkszvX7jkEPVy9zEkMJN6JuQ+NyTR0nwB2svUX56WcpQdSPJtcAd98CMkehTQTLGJJw
         bBw+bw4hbswm9raZ4aQg9gxTAlD3iRkt8ZibtYr5bEDTJAmRuT9W5BUsaF/doqmbh399
         Jc9XJL8s3+gVnzhy98EUNcLNfx/7bHKL5O6hPHkX4nv2HXtrkvgkZIxHZQwzbjBQPdBA
         16SO3oaPcv7InWiaqc8RCgDJ276TPDEQ+hgnZuPJhPh1/ssutRTujygfjDryKP25Cqe7
         7Xwg==
X-Forwarded-Encrypted: i=1; AL+hErE3GsifMlcxLM+U0+q/tZ0Oi/hsSbJvCMjRWvD7fxrS5qfaFbwC46B93NM44w1pwxY+ux7DZ0hBHqeV9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uELo7YXZT9+qDs1/JT59MszHaDwnKFYD6U9DQx/OuOzdJYn1ZKe
	0F44J8wi3fXGlRqrM3l+KmeyxyW7VFyqAnSp/3xB/ix+9ENKABkg+ubf
X-Gm-Gg: AZFdTZcP9Y7s00BnXB/Xx/aFA1AWYXDUOLRFEd8BAkWLiYKCE8dDULjKOXhlV0mcye6
	EM/EG5y15hDj5VO9n8sziJMqaL+dY//AgjdhzSGput0MmBaLs7YfJBnDenPUKd47j1T8luA4rTk
	1FhyGw5rT24xnafKqWXOo3OXCXRn1ggCZKmz511Aesx/cQKwQse9p+LBnX9X+I7un6HMa51W05v
	gx5D+dcn49/X0R2DhD2HHOLflebzqSNy1/meAR44lkAcrWbKRYxG7Cwdf+i2L5J6zLdHvKLXk6D
	7dnLDNa+jbaQeQ2Xnf7WYXfnvWVJVpyUwGdxIDQpJs/kW0oy8WQVRgIZIz6tp1rJvbTPRqc2A6W
	dH9m6dajO/z6fTTRNl+7R8sm/QRySE6qlh79VPgaAabUyh8XLzUaCXtJY1H6LLdSn9iDfIOBbp+
	KNrU6VL/8zBUV0T61exglgCwI+Ra7DB2XdRDLUb/jvXkHkwY2riUq3wFBZSmJBJC7KudEyEmooh
	xZyeillPxpKYrbguhSG9hQ+S6ifIJB3F9hiDxA2hqlREIxEqmrTJAonNN7cnakbmtqxwkTJNpds
	BSak/gpe5tA3B7pQrYCB4DsY/kRLCylGjweUVnqXTsU9Yb0ov4ERTtLt0t+b2o6j
X-Received: by 2002:a17:903:3c2b:b0:2f4:7991:9dbc with SMTP id d9443c01a7336-2f47ba013dfmr41844645ad.42.1797047632713;
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:52 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] media: exynos-gsc: use the single-planar selection types
Date: Sat, 12 Dec 2026 12:53:21 +0900
Message-ID: <20261212035339.4046385-3-nirvanahyj@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212035339.4046385-1-nirvanahyj@gmail.com>
References: <20261212035339.4046385-1-nirvanahyj@gmail.com>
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

From: Young-Jun Hong <nirvanah@nirvanahyj.com>

Since commit eaec420f530d ("[media] v4l2-ioctl/exynos: fix
G/S_SELECTION's type handling"), the selection ioctls pass the
single-planar buffer types to the driver. Two places in gsc-m2m.c
still expect the multi-planar ones:

- gsc_m2m_g_selection() looks the frame up with ctx_get_frame(), which
  only knows the _MPLANE types, so VIDIOC_G_SELECTION always fails with
  -EINVAL and logs "Wrong buffer/video queue type".
- gsc_m2m_s_selection() compares s->type with
  V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE to choose the direction of the
  scaler ratio check, so a source crop is checked as if it were the
  destination.

Pick the frame and the direction from the buffer type with
V4L2_TYPE_IS_OUTPUT().

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: eaec420f530d ("[media] v4l2-ioctl/exynos: fix G/S_SELECTION's type handling")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index e8bd4d82ba3c..d873ea53baf5 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -447,9 +447,7 @@ static int gsc_m2m_g_selection(struct file *file, void *fh,
 	    (s->type != V4L2_BUF_TYPE_VIDEO_OUTPUT))
 		return -EINVAL;
 
-	frame = ctx_get_frame(ctx, s->type);
-	if (IS_ERR(frame))
-		return PTR_ERR(frame);
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
 
 	switch (s->target) {
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
@@ -519,7 +517,7 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
-		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
+		if (V4L2_TYPE_IS_OUTPUT(s->type)) {
 			ret = gsc_check_scaler_ratio(variant, sel.r.width,
 				sel.r.height, ctx->d_frame.crop.width,
 				ctx->d_frame.crop.height,
-- 
2.47.3

