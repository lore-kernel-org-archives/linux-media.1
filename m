Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047638;
	b=n/9CIwY3d9sAHwAjDtLKZXYmxCj+FfFJ6AJgDeQGoHdAN5lPC4TGdHEvvNf6KbCsWJY4
	 srpWoJC8gMFUSGpgNzK+6b9rzUIZzDjxssIxpOYfoHANd7rIpRUrECnWN1UIHEsTxlrUq
	 4gjHZAQLiE2gd1Rll+wGTAahX6IVB8BEdztGdtqFVBc3n+CJnOUZgTwmBexuGlS1n+Od7
	 dSujwsOq8iVY0p0rOrMHkj09dFE46HJXZwgMd9o9tD4TVY2oBa9afc7bqoM+fWRYxF+fg
	 ND9y9GlPBUBESyASTNYGm2WM6bItxTwijJTLgPySLydHWbaFcIuhZgHW/OUWCjql5mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
	b=bbFJi4E33lI80GHcEw9dk4r/v9aPhl36Lm8+s7nhHS9Zs5qrF5yfUQ8ABNOZunbs4jVf
	 rayr1FiK3Wy4UiggePf4M0Tt8lkxMdWAJdQIslt1Ls74WL4qh1luvppRsxlmglObMOx1v
	 L3zLcIfECp0HjM/SoLeMM00HhIHZeJJMtzMWh8KRhGr/E+Cf8tVcKmGhakmWOUPBrEvzd
	 MMPxt8/2g5G70h1hkvWlo5ZUqGJEDA8gxADS7dbiINJq+srmwT+F/tA0+Nn4V7OfeakvL
	 itCsGKrpei1pXn9E0ix2ryU0PkWORuu2/R/lQ8y2rDVyhLNzYaGaG+k/aBkQ77Qh8lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C81606A32E
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C81606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoSr51Ja
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0918f9e6cso7878595ad.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047637; x=1797652437; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=BoSr51JaSFA+3zq3e3AcEnxRe5xS1UUIduO0+YAoOHW46/m9zBHmvCEQUT7sOEMHK0
         qn8tw65N603TUJ/5E5puSr7LCjQZuHiFUsKYG6V1vS3JpvjbUYIEPEoNClIZxHWMcB1q
         FonZVlPXxMMbt7TeQBnJKM3jm+MzGSTnwAfC9G+yYflWeWdukc7m5avCf2NSK/Ut2sD+
         amd9gw3Hrfq/YvCv7d68lRGrGR8Uo4qXyRJxv1uXuUslDBNcm5OGNa9XR45uQhnjSImX
         BFaMcm5GoU3hhdl0yrTJ+Z/kG5QVxCi4jGwE/XaFmxEixcJkCLA4niGbON+kG5trtz4L
         +Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047637; x=1797652437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B0vggwLvuOcKsQIPa5/GdGoRkuJ87ulA909sV4fspNU=;
        b=V5Q2ZWS6jQojYINbdw7fGjMu1EFvarlw7779c6NhFvIrQ6bly6tdvRlEDMhXseBAkW
         djGcRnVEtuzlOeUCM47942k5lmA1H59TY3fo23GYdWHy+Csw9lxmztnGBUPlW71sJ6Ti
         DGV8cMyJ6ldMATVQpZ0lvQDqGlkFcKCGgeMOFKzzRvOkciVu4vX+ODuzzmNbgohSPBLc
         XJZTZe6n5v3bkGU2/nZ7UZ6UpWnK80rogQ/EKePJX6TV6wUVDMlJ5Ty+23fReB6NOftb
         yrB7988Um+QTGCaVIk9AViQq2HoQplwSb9fY99Gb+BNCtIEztZHh8JbmsI/d1Pw9hV1g
         R6ew==
X-Forwarded-Encrypted: i=1; AL+hErGuXnnQ2q62PrrM+OeMz888RnfR+U9NdgKA2I9Irtdckii+VZHM0u/xwNr4cDNN4IriB0hBl+pC7fTVtg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUKks7OP5WcAsuGLvilZuSReyPYiDUMA1Ixwk2xbi3jOSxrgx3
	NNTaauI8EbY3eMzZmj3/OItQqHrEcp/WVHG2sSs3BojEAud69HC3Hd9x
X-Gm-Gg: AZFdTZdZtl+2KGcPYoU9h6ISKQEUbhW3mokcoQW8SvwSzivm7HG4LynqOMbJUYNTMoJ
	4gK3qWx9efb8zd5UqlSORgw11XjZ0MIiHihtCFDLx7HfSyQOcSElY4S5OSwH6Wrxcm42765bj1y
	CaU+q4OumuG3sZljuRYGEnofClLXLcXzZR/qy1oliDh6hdFczwY4k4VBO5UJATaWbJZ85OGknT5
	ImiWGWDseoO8EQWe4iultA8oSzB2VlLR02o7MT18sV5NyWpwafuRSqLr9moL6b+KiRpJ8hbgikc
	ZdgUrThCQhqMaixpSIWA6eGTSDgQLJlAWsz1w/N0UQU7g6vD4NbTaM/inmQFvNarG8LbdXDxBVi
	VK6bzzHmJj/I7tlCLis76p1MOiXFLy32ZBIvAJ/JWZaIpmdvffR3CHSLUO0d99Jk6OpA1agYB9j
	1WZVAH9DKT4619YwwOO0MEtYfLMvDHGpdjKscb6ZKoiHGKZLtNPPxYk1G8Eai4KObGjfB8+nYts
	D/1qEHzwFd3TebVwgv6l0EWhf2zYiYSLx/aY6xA1OhGHZbF46d8vPpWLMOnt4McKD0UiSkRdN81
	em02LmjIBgR+JVJP8CiJJ2M6h2JTHlaA+4P/gHn9NFY=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr5100895ad.2.1797047637139;
        Fri, 11 Dec 2026 19:53:57 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:53:56 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] media: exynos-gsc: reject the read-only selection targets
Date: Sat, 12 Dec 2026 12:53:22 +0900
Message-ID: <20261212035339.4046385-4-nirvanahyj@gmail.com>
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

gsc_m2m_s_selection() accepts the CROP_DEFAULT, CROP_BOUNDS,
COMPOSE_DEFAULT and COMPOSE_BOUNDS targets and stores the rectangle in
the frame crop like CROP and COMPOSE. These targets are read-only, and
with G_SELECTION working, v4l2-compliance reports it in testBasicCrop()
and testBasicCompose().

Accept only V4L2_SEL_TGT_CROP and V4L2_SEL_TGT_COMPOSE.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index d873ea53baf5..9ee5500c7f58 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -499,13 +499,10 @@ static int gsc_m2m_s_selection(struct file *file, void *fh,
 
 	s->r = sel.r;
 
+	/* the DEFAULT and BOUNDS targets are read-only */
 	switch (s->target) {
-	case V4L2_SEL_TGT_COMPOSE_BOUNDS:
-	case V4L2_SEL_TGT_COMPOSE_DEFAULT:
 	case V4L2_SEL_TGT_COMPOSE:
-	case V4L2_SEL_TGT_CROP_BOUNDS:
 	case V4L2_SEL_TGT_CROP:
-	case V4L2_SEL_TGT_CROP_DEFAULT:
 		break;
 
 	default:
-- 
2.47.3

