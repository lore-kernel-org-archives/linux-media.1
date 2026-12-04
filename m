Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373106;
	b=kBNhv6I0qHS92Plzo/ttuMkaCgXblzZYESHUi5uafoKK0KMoCSKDhczMQiN+fvzu9e8u
	 ri9mcHEMKO2canyXkM2JZ0GMQ/I72+zGyjlF3jrsFqsq9JCwT2DOfKugF6OqrAts2RBlZ
	 mfFAavARbxlKJUKpQnjZvrd7cuyGuKT6Prn5ldIr7xIh2xG8K46CDpciITSem5BpWEpyi
	 yqxOUC3TR73qZS2iovsyVNyGTlo2mQx2AeMbctGNwRier50XzJOL+MchVDBv0E1q9UWjf
	 DKyd6UFT4eAKl3YXBCr6yfUA9H0BkOSe9cSBY8jubDK8QC/Gx/NP8wxZomkBao7zYCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
	b=1BxDWqlCM3wx9GFNHTVHGOWV+d3kehWoRYvG+TAOS5joDAK7f2zGXJnsPSjhBPClm85r
	 16B9SkQYrOIpT2q3sY3OET5V/f1YxUU80nr7EfaetHGpEchXhM0SMPCtQE1nun7mX9Nj7
	 +V1U5ZzRLFqsouItHZXB71H9lwk1bRHW4dyw3OOf3wyk4NA6czl4iyy+dAHWAIUuuGhxe
	 LWQrrxb1B3Q74FrbTd+Jm2iJItemD9JU4CUuNdyhJKEpe/BcrTp0qmIHnIOqjQA/yHr8q
	 Gewb9ITs8+UjwVHEqA9j1cggNMCZqPMjOTJ2n6MOOjapVJ0upVSPN5smhQcPhl+FVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUc66eYh;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF3A606A33A
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF3A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUc66eYh
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so4361265e9.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373103; x=1796977903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=gUc66eYh2FdY/1vnEMe75HbUvBjT1HA85vOxOK+QNsPoKAmvTmCMTiZtKH1Jeyvjpt
         mUNMmKpq7PmVEMzPtq+VQGx4MCKIEqqv6XM79UElCViaCWUQidZOKr1ff3Muz+egrrbJ
         VFlg+bjm45U9yNBnrZ8Mv+LE64IXXQSgxX+iWAFiEsUPR5+fWp0cp0j0Vnqd6wj5U30Q
         MKt2+zy8RaeOA7l5cJNoI+vd0XZW2sT5DGQJe9PKjV3ZWwbIo96+TPwDH3FSqqxNDUur
         gPjsB/TW8obP775Q52z7RL0VU+RvzXp+Uc4ZmGX+L2L6ID/tt1rK86gHbySlJ1yndAWA
         TiYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373103; x=1796977903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT62Km4Rh0keo8CRmcPinKznvlQ7fnZaHANnZaVueHw=;
        b=dJ6HduW2JxO3h2Qm2rkZ5miMmi0WcsG4w0+jZPOV0fQ75r3IvtAK+lwPQZv+oJVj1f
         mPxl2CgOll8qJwwYMaZscP+nWzsgZQ3PDZaXrBSkdaV5BoNRtbtGDPJjS/ipyDs0xI93
         zY4zl33qjXLwna4TxHvSAUo2sbWvbU2ALpagFJNSESnxCwv/u2sZeSLInI9JPsUByu4J
         mwgP3fRlj2C35ouFoDxDy3hCRm/HFVRL38yNbFvmUEZdHxOyG9dNZuyyJofUCza1VdGO
         z5Wi3vaMRAkZKj04+CqkW4yjb6+AXt6UUOLkPPWsMi/AGRAFayBfitC29dUcrRNYE5qC
         ZMAQ==
X-Forwarded-Encrypted: i=1; AL+hErFYGnIg/U+19jBXzaNlnNHeuZyBX/qgTsMeJwU1X6S/Z2yKa8nUlzBEkfS0p8gB3VcefBN3TtAMg+LaSg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nCyMOeuFZ+yePIvfKUzBCB5pO3sx77MEzuLCBW1SKSoYeUKCz
	Goa0bGjj9wCIAFDPLQHGbgbC+IqdiqL/LJfvr8Gp5wtaO6tIVy9r8ww=
X-Gm-Gg: AZFdTZeg2kI0ev9R+8ZbPBs/ffq1FywHDkIC74ZivfdPiEkjLpNXw8iSiK0U4xYUBDs
	NKN3uTKr/0ua+iOMPLlujb9qqC7PZPbLbwvKgmRQwdMilQtJhXlORwBgw91+adzRdjbSFTFSP6r
	+bzi/zHzChtAL7BbW/26aInQQPIvR51Hl065UY+/TZa8JsBiQxi8fHdAKSPgGQBiOnBjzzGAwoM
	v8875SvVHgHVlwVsk0YSOcChV0mngPXttqJ6wMpQYq48RLimss+xcWP72mq230m5rHHSB9PCejg
	rquEwt8qHqICmULlSmQ0ktcPknr9K0Cc6W8Sv8ma+Rey66jXsGl5aQGnSwhysxEwLZH+8TApV9N
	g2tjCiL031gp8dfjpzRMDzYsegxsFLboX1c0bTuZuJBFdmGSEU7yjfJrfAO8123WS6jx4kn1X+F
	pfRZtSbWCS15l7GEQRI1c0lRXRRbhgkYuxHWoxzuy7kpBkWXKDo66PVYVeNU60U8kEO21LOiu12
	paWZzY5cx08DkY0ngmergK8hp6E1VOxiQKj3XrozRyua19GJJb7kK8yLU5UUNnH3YxNzCIOOE7N
	dJKMHsM39+8KM+fC5lJPISdxM36bz+KLMtemaah76w7lR067h8B/8adxiZCktwQ8uu0lOtAsF2v
	BhlrCoAvOyG9Q69mR
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbeb8d48dcmr19806075e9.18.1796373103323;
        Fri, 04 Dec 2026 00:31:43 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:42 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Jonas Karlman <jonas@kwiboo.se>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/3] media: rkvdec: suspend the device in remove when a usage count is held
Date: Fri,  4 Dec 2026 09:31:22 +0100
Message-ID: <20261204083123.30740-4-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204083123.30740-1-pavone.lawyer@gmail.com>
References: <20261204083123.30740-1-pavone.lawyer@gmail.com>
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

rkvdec_remove() counts on pm_runtime_dont_use_autosuspend() to suspend
the device before runtime PM is disabled. That works only when the
usage count is zero. If something still holds a count, for example
power/control set to "on", the device stays active, the driver core
marks it suspended without calling the callback, and the clocks
enabled in rkvdec_runtime_resume() are never disabled. Each unbind in
that state leaves the enable count of the five clocks one higher.

Use pm_runtime_force_suspend() instead of pm_runtime_disable(). It
disables runtime PM and runs the suspend callback if the device is
still active.

The probe error path keeps pm_runtime_disable(): the driver has not
resumed the device at that point.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 8a0967f6f6895..476b545c89db2 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1908,7 +1908,7 @@ static void rkvdec_remove(struct platform_device *pdev)
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
 
-	pm_runtime_disable(&pdev->dev);
+	pm_runtime_force_suspend(&pdev->dev);
 	rkvdec_v4l2_release(rkvdec);
 }
 
-- 
2.54.0

