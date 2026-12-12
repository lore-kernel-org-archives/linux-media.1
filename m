Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047629;
	b=pjca5L7NAx9hrljctLAeJSmuUv09zPYXw3N9xW8uKR4soA/01GAr7V8em7Lx4NQ0ki+V
	 TWnBKvRTVeq+2kKmY5aSUczNkC79EhdtUNDiWazMdU9bqdVcv7XVlKbA+TUWK6OcjlDBi
	 sz00LmBgC5GP78sEFGjsb3fySzvGkADbdIqIQB9x+TiqqEKfqJj08vSzbVy8KlZ443h9R
	 Bi95PXElMUung6iDZSsYEMw1n49sUTaYvFq8UCikbIEe9gR01hpb8uvKTZgjPLlfgpu1G
	 GlY9bW9XbLyBDSonZxgBXKItfu0bou8xlsqHY9BSPvLJRWAwU++BqXFxakl0ueJWQuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
	b=VWcY4iCf3msV7gvZdvvcxLaTKG9hE5KIn7NqWvpU9tNKk6YwJBq7ID+VWQuxKaM9Qhs1
	 5jgkGTAhK7H15kymI64Vv17M3PrN9YKgHy8N6BvrdJgfhLEtA9kX6YEZOvr+LGS1AX4nB
	 dmdR2cM24b6iMNrDbgPzDndtcZnfkgqhNKeBFciiMfCvBLEoq1PH0ZeiOjfnoi1duVHF0
	 QAg8BJfdOoGGxZbLRKnzn49Rc5lRiuMFY5ddHUqZOBoGTAIA6TubvuBVdH4goEL3ktgwx
	 AQcFeURk52/gDG3YueS8poAhLlcdrxLL6Op0WvjrJ7UxaNyRJvlURMXK5v5lDCprU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C54C606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C54C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q68Qyvj6
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so696446b3a.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047629; x=1797652429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=Q68Qyvj6V1AIiGrPjeX26qK3drV/1Q997Z02a4fYmMmQfr4Gw6n+wI5D9CFkt2MkKM
         yXPpRGoDAIOM/ZP2GdnGXNb0p5i15HU/aJd4maiIaVVDaO9ml5JwPFczq3ATSqDwmE8o
         umZKlkQgV6V+iDpaziJAe+P4QUtNcmT4d6p2uStkGGs1Z7UwQe2tY8Q3aDrccJz+xWlf
         mjR+y1mb1VTiZAB2Rkq6PuzLxLj4U4aD01z2Z1Hb7zYVTvZTH6+tstRtiu9mgriKKQoP
         Id9rVNhkN+ov5jYTg9NWQITVjlowJmaspHNw7e9AFAzhsIHW7F1OLbkVZBoPS6hWH0wM
         RO3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047629; x=1797652429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErONX/xympDkqAB9SUP+Udidvvvx6oLpyTNeALX7dn4=;
        b=lh3PzmnULMD4HO3YCpgBE7TggCa4fiKJZ7G6eulVZqaf5BoClioq5wk1GKQZejvuVL
         5sFwU/G1JPs1fKH2xNaZ/d7wWy61TA9cPiaQ/0OeMRNw4aLbGulHeEXtHn9K45lm6Uvk
         ja7fhSDtykEAE1l6AUImY4/mIfyIMiokRHob01GiR+1dwdq+qfnYJUadDHatAm/3g/yE
         DgS7zSQVEZzmu7SlO0zkfi0YEKQmDY05hTGKhoAV+Zez1VPMqdUuZt0SuZzCu6PTG+QX
         2l6On/+jjvgxWuJzQy1I59XF3+/vTp5AFYPhvaYuUBIMaiLnbLH7QfC7d6HcVw15Vh56
         /1pg==
X-Forwarded-Encrypted: i=1; AL+hErHsuTOC8p8/tn/gDk3eQeSb5yqtQy3ycR5Uz1Q2ague3fA4YLvhRGb6qUCsg4i19kqrGlH2LHPL1N5LiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgSnTnLv7asKwFVtAZSnVS8qcMjV6DDT6oKORAwtZmKAciI5cm
	/iPx1pl3D+1GHRNVqjdJvUEcLspjd7frIyMsez6fgAHiwnVCv3z2r83X
X-Gm-Gg: AZFdTZdZ+aNqyxp0qG3BcU1eln7T+BSPDCHlBHL9Nt3tipE6OeENEcch8Txi7AOSevt
	sPEjeGoz0Zn5tWX7b/69pBAhXJXLbBLnAqF82i7oehBWFzCsN6kVnXfIGTm84R0metqaLJ8USt+
	ymA+IpUmZ1sItIXa1IaNMxmPZlCoBtsoER8Zqfp0MroXHXlXCBrO0SE/yA2tT8Z1DyWGMOtM0kw
	wlA7VCXXtFRTJQ0FHR82k2y9HMPSjKUnCU3WJXZMxGKTrKUbskGlK6ztM0+MdOzpLvirqAa6p+p
	L3sNbwFTB7HyzxtJnYsmeKtRejZjQYUTalYnumuv8oRKb1GdJPqb89ilsjeqXVBM+2MbYs0yAEp
	55tIRTFgN2f2sCuzPybOqdAbv1oOQc+jbEU6Fad52tUFMciW1o/JW4fupOMa+r4Dww58ZqPmIql
	Ql8m+9jS3tEgGVfj1RT7SRwaOVZeh+Q5PrC9v2A7Qe1J2rn/NJ/yMYIdT2iuLGa3dM/7e7C+tfX
	A/IouJilwQR85LanSXhwK5qj5bo7J64h+a8hhePV0uh7TS/0egZ2OpQVckBUiGSdpkelcYPioAi
	HJ9cguiXIYBqYfRQwt1PqpXlVqaG1+mXDPknyn6zaaA=
X-Received: by 2002:a17:90b:258f:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b8e0624c83mr538792a91.13.1797047628782;
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:48 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] media: exynos-gsc: update the frame the selection was validated for
Date: Sat, 12 Dec 2026 12:53:20 +0900
Message-ID: <20261212035339.4046385-2-nirvanahyj@gmail.com>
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

gsc_m2m_s_selection() checks the rectangle with gsc_try_selection(),
which bounds it by the frame of the queue in s->type (OUTPUT: source
frame, CAPTURE: destination frame), but then picks the frame to update
by s->target: COMPOSE targets update the source frame and CROP targets
the destination frame.

For OUTPUT + CROP and CAPTURE + COMPOSE, the rectangle that was checked
against one frame is written into the other one. GStreamer's
v4l2convert sets a 1920x1080 crop on the OUTPUT queue for a 1920x1088
NV12 source; it ends up as the crop of a 1280x720 destination, the
scaler accesses memory past the end of the destination buffer and, as
exynos-iommu panics on a fault that no driver handles, the system goes
down:

  exynos-sysmmu 13e90000.sysmmu: 13e10000.video-scaler: [READ] PAGE FAULT occurred at 0x171000
  Kernel panic - not syncing: Unrecoverable System MMU Fault!

Update the frame of s->type, the one gsc_try_selection() checked. The
two other combinations (OUTPUT + COMPOSE, CAPTURE + CROP) already
updated that frame and do not change.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 3c7cc00c9803..e8bd4d82ba3c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -505,19 +505,18 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
 	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-		frame = &ctx->s_frame;
-		break;
-
 	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
 	case V4L2_SEL_TGT_CROP_DEFAULT:
-		frame = &ctx->d_frame;
 		break;
 
 	default:
 		return -EINVAL;
 	}
 
+	/* gsc_try_selection() checked the rectangle against this frame */
+	frame = V4L2_TYPE_IS_OUTPUT(s->type) ? &ctx->s_frame : &ctx->d_frame;
+
 	/* Check to see if scaling ratio is within supported range */
 	if (gsc_ctx_state_is_set(GSC_DST_FMT | GSC_SRC_FMT, ctx)) {
 		if (s->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
-- 
2.47.3

