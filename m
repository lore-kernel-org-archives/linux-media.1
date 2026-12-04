Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373099;
	b=xcOnJN2muhMVGXxnU/jVmcfWl9sJINAlE5+YMgwFbRXsqoqHztL0LGNC6z9lm3VBIDZn
	 gVf+PuNdozIzvKK1rcV/QuZo8vn7FzYvjO0zU2gW0wDxuTbbqdVkiayD0/sLpcdf0+gAj
	 E3FoH0nrDWpmvV2x9dSFAzHQvaGVCwxPSeW7g3DkY1TAcLBSNfEd+wU+Czdb5LzAiTzhh
	 rphH7j14UsY6a6ho1SHSF7ubKxp5lknWGvV2IBhbF9MYXFVODoKLURvWPrIMb3qT+gGO4
	 ANCKDKC+U7x7DecRCNd6nm7MD24FVtEnriYoQ47nyIf8WFZmCMWKlu+ggU/5yNx38lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
	b=W+nO5QFxiHmajmisvfD/gFLzgDWOHf/3vROcsV/8M8RdJdsALVA5ZaNW7m3wdzN83pO/
	 dgk81o4VQUnBrB/GBB6m1B+rHZBWzDBCvF5aWD8kDVu5WDyatzliQdupT3IYDIsAqLczl
	 Ym6YCYFUfblWMvL0Z8kielwlsnUaqtAZURCWXRtn85t7zO4dGCCSmT+eo2F3OEAG4+XrI
	 AVFfMXBk9xBa3HfVHf68/NclRzZF8T84VikZf0lqBVA9uuCew0f9JcfwlNBU9w80czDEk
	 dUWukTg4z8VVAcuz/M5rfqio08THSPHk7OimV+5ow9BDWsz3N/VDs/pDLLm9VybwXRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esrL6P8Z;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A61606A32D
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esrL6P8Z
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so4360485e9.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373098; x=1796977898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=esrL6P8ZW0biStcuEhccBAndv0Bki+qAzr64ZHE0fF3/Cf26+aowpACtg127RBUOS+
         3VRjhEvQ2ZdnZLHtto2Zuw1ZJnQUrv4QgzJUZUC2KSEGLWCngtcBqHqqAM6RefI4ax8f
         pNbnR9R0CpaNMg7a8khVp2CAFt4l+6usyR/aIHCUtz00AY2BnN/DLVqTmV0ffBNhdFB/
         q0GQPnEpqJUOe1B6P1Grwsd8iSm2JfCt6VJ3hQdi+Cr2+9ZtXrG3/b55G9Dw42MmU07o
         ZOJu+wr8s0WEfUJxN0eMlxOq9d0niVHc3QJ9yq+b1u84vwt63CaxnhJdwJCpYE970akF
         tOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373098; x=1796977898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=piBhXCK2WWNyRvow38npysu02pV2BrQ77jjAKjoryj4=;
        b=Ce8mpmCRPjFEmGZ3aeR5Jlb9hep8dbIXLhECtVLLYuCISTc/dmPEU5KflVMEuEU36R
         YnUjCeNpquIZwZJO0ZTepTpmE9mPGlirMrdCwvuAZNUx5ECdXTpMIYQFynwRNTdeGghM
         K1KGmwDXGfxa31n2UfaGi64Yd44TJeXfq1z6oXW2PSjLak1SspPGeBJpzpUrvpPM/Lx4
         AwqBCIE+jzWWxZH0Tw5PNjjE0Z57SN8Zo+EBKx//JhaT4xFJuflspZUUrpL/0jFNILIN
         qCj765VT+DtvZSzsBjV/iEtGi7gPHWT+C5q2RwyHqYswzCjcz+sUslE8fjACIDK1DHUg
         F4yg==
X-Forwarded-Encrypted: i=1; AL+hErGzQ1ZQls2kGTKb+JPbUsgMiWWSRs7WcoakJHEb8DLT+zZsO7qKqbQkGKaKefjdQQR2Z0nsl7N2ouGs8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9PnXby+H9Nnvy27tFIC3b37t0clYuzAnEv26IKKZtQOaWkv9RR
	Ya/O06bQ6GvcMW1kWfmqcM8EeLqkUVMN+RZDSCIh0UBa38Zs1aag7M4=
X-Gm-Gg: AZFdTZfPoD0dvgXqdal+VZnhHl3q6YEPgORP3aePCa3/E+Bfla2RbCL4uoxX6YhTqHs
	BoOemesO4foyKAyL5y6b4t5CFto6YJkpmGRZMGrch+BqmwpClCWRX6y8Wb4zKnSxpBSSBtdGKR1
	iPm2ceBEB1UQER/W1ek5q3pDfr6pTIdi3bEAwQ2j4RpxKSPNFLPop4crmrHkESy0dklhmiT9ez5
	cEKAYYYm/Hn0zwpOM7/gBPIynOQ8XFTRPHoc/Vg2JNjR4zDIGI/4RdKFdJ5suO0oywFQscS2QLP
	1TlBg9bZr//CP+EjQL/UFmqcXuPWMeaYXf276I4JTCp7vr0tiUmuEU8auH2gIjyJelYczJ0HDR2
	q8IZpvSsV+Eh/m2k2OZnJqqpTpsZgZFxWjkJiN02cWWr4Th8PMlvRKPwhD4FJO1vtKJWrcXg5fx
	itS5XIfRGWfQP6FgWTSFivZ6dWDzAm9cm/wSacbykFqMYdjuenKtWetlETQ8GskDVyOeTwr1SBg
	dABy1ihNSg6qhGlPRAWQ4w/NMpZDhNV6PNDQbcChG7FcReUCmE3Vz0AuJ1gKLK/0ntpfWOzAeZk
	H7oy8kHRI1hvcZYv0+zSOHj5SblXn+f4e6tU6GqKXui88xb/tJ4TiB1DO8ohCQjk1WEelclfw9d
	ERogtQ35Zv1BHCKjg
X-Received: by 2002:a05:600c:2307:b0:4b7:6942:39bd with SMTP id 5b1f17b1804b1-4bbeb8eb2a0mr15010075e9.26.1796373097762;
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm144669115e9.3.2026.12.04.00.31.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 00:31:37 -0800 (PST)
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
Subject: [PATCH v5 1/3] media: rkvdec: split the V4L2 teardown and unregister the devices first
Date: Fri,  4 Dec 2026 09:31:20 +0100
Message-ID: <20261204083123.30740-2-pavone.lawyer@gmail.com>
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

rkvdec_remove() tears the whole V4L2 side down in one call, before
runtime PM is disabled and the empty IOMMU domain is freed.

The next patch lets the runtime suspend callback run during remove().
rkvdec_runtime_suspend() looks its state up with dev_get_drvdata(), and
v4l2_device_unregister() clears it: struct rkvdec_dev has v4l2_device
as its first member, so &rkvdec->v4l2_dev and rkvdec are the same
address and the check in v4l2_device_disconnect() matches. The V4L2
device therefore has to be released after the PM teardown.

Moving all of rkvdec_v4l2_cleanup() there would leave /dev/videoN
registered while the empty IOMMU domain is freed, and a job queued in
that window would reach rkvdec_iommu_restore() with a freed domain.

Split the teardown instead. Unregister the media and video devices
first, which stops new ioctls from queueing jobs, and release the m2m
and V4L2 devices last. The PM calls stay as they are.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..262ff6a407986 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1432,11 +1432,15 @@ static int rkvdec_v4l2_init(struct rkvdec_dev *rkvdec)
 	return ret;
 }
 
-static void rkvdec_v4l2_cleanup(struct rkvdec_dev *rkvdec)
+static void rkvdec_v4l2_unregister(struct rkvdec_dev *rkvdec)
 {
 	media_device_unregister(&rkvdec->mdev);
 	v4l2_m2m_unregister_media_controller(rkvdec->m2m_dev);
 	video_unregister_device(&rkvdec->vdev);
+}
+
+static void rkvdec_v4l2_release(struct rkvdec_dev *rkvdec)
+{
 	media_device_cleanup(&rkvdec->mdev);
 	v4l2_m2m_release(rkvdec->m2m_dev);
 	v4l2_device_unregister(&rkvdec->v4l2_dev);
@@ -1897,12 +1901,15 @@ static void rkvdec_remove(struct platform_device *pdev)
 
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
 
-	rkvdec_v4l2_cleanup(rkvdec);
+	rkvdec_v4l2_unregister(rkvdec);
+
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
-- 
2.54.0

