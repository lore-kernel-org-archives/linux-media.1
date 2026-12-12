Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047643;
	b=QVevHbUm/u3Mwvzkgseq25ZBZyXt/7jfmom+zgqestw6woa4jEhnc/MS4W3ytqRXIgI6
	 1lpooZBKK9o2LVQ5frFnJXeh0LJr9KsqsAixPPw6HyDZoT11KsRwx6oT0mahmOwQQ4fco
	 rn0nDJbLm2c6nQgLcTUAf3ENqGq9taD+3OJac4JuLRa7jEppZXZupqUx+ijB/vb1NSM6G
	 0+v735Kte4IjDtMZsgplKKEqsRZbEUlY2eKcShJFnwQWMQhOqbKvAn10tHiexoYeTEqF0
	 xvnio88iEAWZuod8q+e6w1F/uluchq8uccmftQI28tZLR2Spom7gXU2yxC2w9ekkwtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
	b=WKm7hRW5AQJa8ybVeOVLsRcwrlDPUk78xgm7rdjVj5wEvRbRuNCrwmhvYW2RfPVnXmP2
	 36ISyqKpbp3f+TytskvWl6cHJ7gRj7GOgpCu6aYUjVYhG47b5p55wH/pkjrJ6kuOmjReL
	 FSa9ak/tlaBgN07FvKyY4uukbxd0kwPJ9mHpH0E59lmFW6cW1i9C/K1nmZMknDegOsCIs
	 /f6wYKyWF8o60mzHC/9SM5ZpYGRhGY6SpDFSR4wKv83DcDAAFOubADEARYiiwC20OCtF7
	 a2SoEzY+0UCo64m4Wvg2LTyIWm/G3NWNq4AaHXkLSIej6M1kl6tRyrd7c9mBgRDCiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09DC606A32F
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 03:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AvGXPABJ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso922745ad.2
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047642; x=1797652442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=AvGXPABJrMMvKD0+LLijgR7N9bhsVd7c6tnF9MIOJ01XGoAytm2wcm11puAhC2v9G2
         dYHZtUPCKJonrZDuFLbj5Jg9x1k4cvNEfs6nN8T+LrKfVTJ8oCEbZ+y2ycDpSxftOCD/
         D1rXPkoBIAmewQJCNc4zdkYHr1k8DuiAxIVLgVSv9bLUuxOe5lmLWZPIdtQqyPDcxRZ5
         NHCB7aIg1pE6XMIRj60s3eNfTT4NaINQDFcdFpviYWxCII9K2SKIlKBHjbJ4Xi1IoQI0
         vU3RFwDTKDwyxNw4+PZXOwmuPNZ3OJ7nR4RnMFhcRCDWn3c2WFgg0omDrnf+VlcgTCCy
         1wpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047642; x=1797652442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xMsKoJlgN2RqNfuX+jRzR45pwF2ZOvI+ob9jObbH4fc=;
        b=guxzN84mf6fXYOdHpXNg0aYrcUB0x7paoSll6Etq4ADvAWkw+MLo2yvTxkelsbK1R3
         u4n3MSMpZukDmBUISS4FrhomJ9sEPOZ5XtTnYUDZFohXbzkO/+EeZMamCZXl4W7XGxfa
         NfT0lK01jPP2eQN2maDdmN8bqYuI8VkC+/Uk9U/13JjHYWfNOJ5WnH0QTnhRe6wZyT2N
         vPoWdUy8MwoXiggOVwBHqcK07l4Woz1j3AEFwU6TpEI85IGY32O18HblffUTAo1npkXZ
         jM44mS4iIcPyZWHfI5PgOvWXNM9eObYL3zWFQs21ukLU/y3ywIRcgCBW4P0lJTc2Al0P
         H18A==
X-Forwarded-Encrypted: i=1; AL+hErE3E44ZjuX/YSKxsLAIHmKiEL9GX8QdegdvuaHPVp0QcbSLUHFUSNy+tO51jRwu6BBT2WwdhkdY9jp5ZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF67koFVnPbTNlMV+wQg9qwuRWQ14hMwSypW4B1SVcon75gQOay
	vgdbMb39Zj3feTZF6w4iu7vD5HE39cLBYkXQlQqCJOBrk2j2t2md4PSJ
X-Gm-Gg: AZFdTZcZ++kj6j8noXSxwu1C1onOe1QM8AyLuhaKCl+1YzSqMsubg7M/EzoI6kz4eSA
	dhI2M0WmUUAFDueTuzhQHnwVkzYQyDX6xtZXU6o/K7YfkN+3qeqViH1z1cLcEQnivdJyx2ov6y/
	wQhu/QBPttbpHq7qbJ7Ix3TeeHQlAMqJVQVH/37oPAFKo195B+92YXUfefGPtAXY46BU/hvMyOu
	MydCRi+CP8aIgz+gLYJmyagoHr2JXgoPRLqbACFpCUk+OlWCaKvSf1E3wk3l9nR2spNdTPgl12y
	1uFXpOyCxavhyRdtFop5mu//G1SeJ7D6ByhtrFoqqgo2I6U+Fo7rqhu1G/oD167PFniLFfrkble
	Z/oEO9p2H0BmRcuSfRxKR6ztkNMntRCREJQr+8cknz6Hp1YSFI0LIYl4uEOCEMjSn+Hs+BpRvbv
	yomKM0dnjAuMYK5t2gOpSmWUryccFVPZ9HDLOPDLU8zDu7HXCsO/J97FMjdQ8wfpGYIW26wuSZh
	ncCR0KyQ89wM5e2dInjwfqQjt7sjAmwYDGniV4p7HLZaI6F0m0YW0nrds4WYtJV7bw1qZiFb3m6
	t2vAmuDWQHrkejC3h2+pOpnvEK2TddcsD02W1Ca31l/TvcuNK2WGtGVITEb223hX
X-Received: by 2002:a17:902:e944:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f49f5ab013mr5356015ad.35.1797047642017;
        Fri, 11 Dec 2026 19:54:02 -0800 (PST)
Received: from localhost.localdomain ([114.203.237.180])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm30459275ad.31.2026.12.11.19.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:54:01 -0800 (PST)
From: Young-Jun Hong <nirvanahyj@gmail.com>
To: 
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Sungchun Kang <sungchun.kang@samsung.com>,
	Shaik Ameer Basha <shaik.ameer@samsung.com>,
	Hynwoong Kim <khw0178.kim@samsung.com>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] media: exynos-gsc: refuse buffers before a size is set
Date: Sat, 12 Dec 2026 12:53:23 +0900
Message-ID: <20261212035339.4046385-5-nirvanahyj@gmail.com>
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

gsc_m2m_open() sets a default pixel format on both frames but no size,
so the plane payloads stay 0 until VIDIOC_S_FMT. A VIDIOC_REQBUFS
before that gets plane sizes of 0 from gsc_m2m_queue_setup(), which
trips the WARN_ON() for a zero plane size in vb2_core_reqbufs()
(v4l2-compliance does this).

Return -EINVAL from gsc_m2m_queue_setup() while a plane payload is 0,
as it already does when no format is set.

The code and this changelog were generated with Claude Code (Anthropic),
a coding assistant; I designed the experiments, reviewed the generated
changes, and verified the results on hardware.

Fixes: 5d71833804a1 ("[media] gscaler: Add m2m functionality for the G-Scaler driver")
Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
---
 drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
index 9ee5500c7f58..28beb38b180c 100644
--- a/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
+++ b/drivers/media/platform/samsung/exynos-gsc/gsc-m2m.c
@@ -238,8 +238,12 @@ static int gsc_m2m_queue_setup(struct vb2_queue *vq,
 		return -EINVAL;
 
 	*num_planes = frame->fmt->num_planes;
-	for (i = 0; i < frame->fmt->num_planes; i++)
+	for (i = 0; i < frame->fmt->num_planes; i++) {
+		/* no S_FMT yet: open() sets a format but no size */
+		if (!frame->payload[i])
+			return -EINVAL;
 		sizes[i] = frame->payload[i];
+	}
 	return 0;
 }
 
-- 
2.47.3

