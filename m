Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608184;
	b=oiftPvutp40p1Dt3ujUY6dW4hjKYOZfowdORsZUl0g4RkqMWv86JviHa7hHcLzNBCS+X
	 4QlX1vvFthX2MZ8WTp2OS2uIzlAi/pW+Ou2wqJIMZocdPcmX1GVpL0esYmvXXIlllleF+
	 D0F6HnuwPmEkGqM1PP/URHJLZRxLtZc7x3oJ4cbUh5kyd4jgRxSEivGvXYDS67A1ahoEI
	 D8qFqoTjIwzFRpWvYF9wYBOpS3l2AmAHrReiGfa3DhpT+xOtZbRl6bgX2vHMmsvUlOqTg
	 wcsYxrjJDvj3mK53FbHYwDFzZOhz6ZFo4RRiNZRdiA5BnqKrKK9uClTgPO8HaR+Iogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
	b=L1uu9NFEoJsxLLjsmY4pwpZaBpeRNeBKuUDHopLDpIB1WEoe8821jtFkDfMBOUb0uUgX
	 nRr248zl9MSmJMpNuxhXON5EvmGmL2H7zxFLDEL3KoEuy3ZnHGofPCz1iuXzQxCXWkEC7
	 nqN6w92Rtw6yEAcj3jdREeFqUcpZbMRssMLj+k4Edc6TqJgFdGRg2mkYQ+YWaIwC6YKdx
	 3/jxdhV0ymBLrl1iJj2lbdXP85UWqOrmqf047ohPtSwXGNnO5aKCfAmyOJDVhn6F4dgwt
	 X9Q0+xJBKnbQbhirEkaFPKxrIklYTP5p117taAO0vzI5r2uu8xxrBn+g/nwUPKyenGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEwXOkyG;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DCB606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 05:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEwXOkyG
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86667bee4d4so3857774a34.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 21:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608183; x=1799212983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=gEwXOkyGw+EeQ9ghg/ehS84Mn6hlWl2ZkbgH87TPhNBmknF+P8ZOsjgEBtWromHmL4
         6W5aCQLrzb/tTxTd0UFhz4vZzquO/dmzKJVsZV1HssffiSy1GD9JXoIWkqGmSySad2mX
         Wqb+YtSx+CtKqs3UqUzeHvre5QrV+SkgBNzbKc/LvAYukNr6PxiQSANWKXnGdoazU1Ml
         B5u0FRjoloZkuT3c4+CzS3GWTmE3o1sLxVRsZRY2OxBcUYL1HC/wocTDuZ2jf1W+xvaY
         Dx27tIrdHNNgg4w6uCot0l4xcAd/CDUbtO82L58ueBQyrFJFOZ5smCPqy974W6AiZce7
         ElJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608183; x=1799212983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e4uzmZyWdtDq1sr0BJtbs8XIOGoQXCeYdxk5wKLZVaU=;
        b=pj1XZ2eO9naV9BQ+GIZLT39sVu7qdfL6DzWQehocqJBuJWWLQSsYXtoYj1C1WmCA3A
         T7kSV/7ALqSa3h/xzC6mEVs0HpAReJajD9LEEu8NwwvWRK+Zs/b43ZCvezl/n1U6PG/3
         vSdaxbHyxD705FOXm3UoRP+MDrTpoIZD/uzKDfrf8nhnT/0dsvm6Ywf9weyEhRPZXmqW
         nsGzuLZn6eybePPAfZ2iJ4tdONx3DqwuOwaQCfqpXWS22MvZjI5zHcHEI6ImaCEUQToY
         B8tMR575oh1zJ8kXr6i1V+VWm1zAuNqxm8Y0562hhkSsFp6UPGwyQuViqF86Fq+AT4Kf
         A6uQ==
X-Forwarded-Encrypted: i=1; AL+hErG7SoLNBtBmfUzEDFWThkq/f9NwBaAaTT5H9P7+7ifW9g/zt1oZ4l+RPbqi2bEW62Z4SqF0E5hfUKWTAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF74i2P6ZRcj3XH9xNz10goBIKLUqNdOzH1Nnpo8j/K4msaSdyz
	B2yi6/68srMKtZlusop744PRDKwDupioB+n67sSjaP4tnPfFkHjaSnBW
X-Gm-Gg: AZFdTZcDCCE6b+dnuF+REmnXXe8q+5TFQAw4z3AVBY4gxAsxTv9M44mH7VevROGZ4Ov
	yFWH4X7vo8ahXVvhq6d4C4PWiL8IXKcYXQ/sc9KkPxEvtpq92ZcdbZU42K2as5j8F/URJCeC07G
	+dRYnbGJzAG8hKnlbL7DhJQ50/fvK0MGii+LhKoWMaFvoHiJGM50ePVMictD8XuoKyRN1+FkhA6
	X7niFnaKbFQ5OjM3IRna7fT0qsJtqBhB/5R5w0uQz3Ru4uccT0H4XI3MdNBroVRBVTYde/FxpIs
	1hSoqRhgMo3ZJjbWII0Ip3kx4yHoqWOJdxBuelQcmagvHkmLIDN+BZQxeN2yjW4MOcDHqx9zVn9
	zbx7DZot8e/TI7kwoEpJaBxyvUH8EYMzcriEDrUSwSQ/khmm8XJ9zIGRGPDl61BcRh8xPzaFHjL
	oUjZIosMAHLilcWsupILt+dAEyeHcFQwna2E5Uy2EDp41Iusglc7j3ybGDU0PXUcHpJgBV1y0vd
	cKdiv8pZK92mV9FyQmTkzbQNOdKqjXUl5npTTNtOWnH6A8vsIiPpd8pihCbvwGbsoaIrM6Ro89C
	2D8ANWy+we3xBkC/vgfZs0tNr3zMQ1OgNsixfLbCr5/PZ8d2JV5S4Hj8H5gCtxrQXLlApQFbi5G
	ZHAvEoS3hoAHhD5gvrTBQoXGjFTuSnX934S1rM5fW/IiIrTOuo0/6LLz1NmRqItM2hR7R1RXDMM
	DzPTGTO8AX89bb
X-Received: by 2002:a05:6830:2642:b0:865:f391:4f3b with SMTP id 46e09a7af769-86683ff3a14mr23655081a34.5.1798608182769;
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:02 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] media: am437x-vpfe: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:46 +0000
Message-ID: <20261230052254.667640-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

When a step after pm_runtime_enable() fails, vpfe_probe() returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on these paths.

Fixes: 417d2e507edc ("[media] media: platform: add VPFE capture driver support for AM437X")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/platform/ti/am437x/am437x-vpfe.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/ti/am437x/am437x-vpfe.c b/drivers/media/platform/ti/am437x/am437x-vpfe.c
index 83450f1588b7..bded694af0f1 100644
--- a/drivers/media/platform/ti/am437x/am437x-vpfe.c
+++ b/drivers/media/platform/ti/am437x/am437x-vpfe.c
@@ -2440,7 +2440,7 @@ static int vpfe_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0) {
 		vpfe_err(vpfe, "Unable to resume device.\n");
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe_ccdc_config_defaults(ccdc);
@@ -2451,7 +2451,7 @@ static int vpfe_probe(struct platform_device *pdev)
 				     ARRAY_SIZE(vpfe->cfg->asd));
 	if (!vpfe->sd) {
 		ret = -ENOMEM;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	vpfe->notifier.ops = &vpfe_async_ops;
@@ -2459,11 +2459,13 @@ static int vpfe_probe(struct platform_device *pdev)
 	if (ret) {
 		vpfe_err(vpfe, "Error registering async notifier\n");
 		ret = -EINVAL;
-		goto probe_out_cleanup;
+		goto probe_out_pm_disable;
 	}
 
 	return 0;
 
+probe_out_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 probe_out_cleanup:
 	v4l2_async_nf_cleanup(&vpfe->notifier);
 	v4l2_device_unregister(&vpfe->v4l2_dev);
-- 
2.56.1

