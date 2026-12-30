Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608185;
	b=ROhALS29azgbzWIFfJSmKqw0LkDmSz6xavD5q+fIsQnhkLIwPtxspgGoH4XIpbOzdhuA
	 oslRXdEjyUNooiE9WGPkoE50u/R8xVs+XY/wW89OpZrvA011tOBP+LFvnApH9uOc7or6r
	 8s3nbkRmEgV1jWeHOcSQqWdquIllryeL3S140SPUSJjXUfBGHRiEPUvhA5qqwpY4X+VFV
	 bVX3DhysdDGFD3jccRWJJnZpPKCzHibDY/jTQWTwg+iSqVe/nwUYPCLLVG09tGzI4qdB5
	 +UpXburPQEB44acVc+P5m1P1sqde7Iaf5gAiXulvKMy2Kyauy2VoLg2LRH0SZh71jxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
	b=VHNU9L/HR83UjcQNGnIFovDywnM+W+/58fyr61iL6xgEVdu0nH4f2ski7m6Zha5YpVps
	 ZgACTb7yPnptKh+tVXC05Y9J+43bv1PtAWyoSXD9PuRIy7ZOkPbDoejGj3vzNMLLYBH9F
	 9Iv/9XadPr34q7X25L8DN2MErzVR0WUQq3H7ziZU28byqrGQV2BTRdMTcASG0w9BQ44SZ
	 HcfAhjZxeux5yJIso0N+YO2DNW28tfrwGmaOGgEgaCuU5XUNX0UKpQnYgcj6Nj0lZIofI
	 cGRhQsR1NQCA5C2IiCrSsZaE49QmXkvAzU0tDdCFkzsMLob15ym4i5/s7bs+kYu7J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykP2HO3E;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E58606A69C
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 05:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E58606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykP2HO3E
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7215fde316dso3727062eaf.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 21:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608184; x=1799212984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=ykP2HO3Ed8fcmBPbO3Q/5woeeIRmeU/eC6m6fSyg7E8FWfOe7pcal/yVpsiVwBZhal
         e1r2H5OhvgbqWP/Icd6iImpro9ADEs5fzEjzHj25yQyxtNQa32/p5P5oyS9tjo6UBL75
         qkNGqFNMkBRp2A8VKYMgweGXS//0ovHlIogBhhAcFAdkK8TmFLPDrYrPKXVfy4K005IW
         Yl/abx0Nhsz01+JO4M499nzxSr3ufMa+JD5lL1M39ppahGrxFtQgQ0cwAtl6b24NsoFo
         3+6qZ0csfTgei5pon/29TK0ilhmBw+Ix24VwOkEiZNW8P5AfWu2xNir/vXQHa0Gixv4a
         Ouiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608184; x=1799212984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=i6zVinsSa1YKaysKfumQWBGPjUiNxV5+8Z6t2nAEq2eps0ia8IM3bPgk2k0AAYLpJc
         qwMhJdc5kKGClAGGRgP84XNckbAbDRXI16JNc84gK+5H8KnuKb+pdMSElywoXbYptJSA
         AaYy6yPemF4r7AfLm3IuXxMVKVMGvDYROF0dcSMvOUGhzXUzOTo53i1mQZOJulm56YnP
         6UeMbnuiimi0F+p3dyugDK7q8pNjzR7BsylTgMrMzDI2y2Swsp9cpf8XNOfwXWOqjtCO
         s+tkSbye3nSuqDbwkA8LoNFcVkwEblc9oHCr2OIOozU63W0ZJ42lc6u42F8N9ebE0CKW
         eowg==
X-Forwarded-Encrypted: i=1; AL+hErGqDa0yQupZaK043+vJropfmsUOxsdSmZMNTUOr8xZVMToaMkESEoNuv95QWI02cgZ14iELHyl8rzNCxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+6QB2ThlGYdSw36mRxd9EiCLWIw2yT9jSIpt5MKJImoy1Bstw
	/mUQ3sorPnhKoP7nK4XmmxtBxKRWb6rOTy2D2TGjlZT3MMn3dcaV6Byo
X-Gm-Gg: AZFdTZcPDxEdGbJMZwj/uEcDNkmoRvUDcoS3SFKBjM5y+pkuTTMmR/9nwRzsZtWcK9j
	RGp+64YB0JPX/HA3vJdOm3dR70m4nZVQ19F0SJ53YE5peDPGzetOUJL7WFcX5ZqqOnZpboFCPP2
	loa/wWq1rLuw8TMbtA5VVgV7FdH42Yn+qkYp1xlJSQJFgPhV7wAOR+N4OfyRmmJadBp//aha6cd
	uvoobL08uNGhrHke+2Ih1tc1h7Z9V/c0tnJPz/csVuPgcWb0Au88mQ2/k34QxRrsuR1AhczswS7
	0XXP8hrWCpOVi++ihiTCYj2dcizwlgjMssH/U31E9sEABY7L2IuCPa39qUvsLyIXchBbV/wZzRk
	e/wlW8m9/WxL86m8pCH5x4GH/bTk3Qlg4dxUARxZ/FmmJSMFrztukuLjED8yHhLZCVKwEtVBZwX
	B3e9Y63nTOh0YLtCxnh58Kv7/7jqnWPRCleFa6LMIcsWtUlZclU4hXq4KvmewtUJABjtXgj52oq
	qk2iW2I2VO0Mg/nmRVEtgjjEInIMQcrdjFNscCJnsF7nbBkCHJyHzmWVTdnw/S0pZe43nmFaAyc
	hbo09LqoUNPXJlWG6zXOc8XwjwU2W2sqOqfC3hql8fgAjM1e0MX2IHTvbvP8DUd8ILGQJu+he4d
	A8Q/b1nk1aPugaohqfKGE0v9mAlLY5ihGAVYQYOU1rYFKv/MlGlJTjMuP3eK2j6CMb+1NxoYJuH
	N0ALp8SlSH2MV0
X-Received: by 2002:a05:6820:a182:b0:72d:4107:ca7d with SMTP id 006d021491bc7-73ac696146cmr18712112eaf.53.1798608184044;
        Tue, 29 Dec 2026 21:23:04 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:03 -0800 (PST)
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
Subject: [PATCH 4/4] media: gpio-ir-recv: Disable runtime PM when the IRQ request fails
Date: Wed, 30 Dec 2026 05:22:47 +0000
Message-ID: <20261230052254.667640-10-oss.patchbox@gmail.com>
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

With "linux,autosuspend-period" set, gpio_ir_recv_probe() enables runtime
PM and then requests the interrupt. When this fails, it returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: ff1c9223b7b8 ("media: rc: gpio-ir-recv: add QoS support for cpuidle system")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/rc/gpio-ir-recv.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/rc/gpio-ir-recv.c b/drivers/media/rc/gpio-ir-recv.c
index eaa117304563..2a87fca4562e 100644
--- a/drivers/media/rc/gpio-ir-recv.c
+++ b/drivers/media/rc/gpio-ir-recv.c
@@ -120,9 +120,13 @@ static int gpio_ir_recv_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, gpio_dev);
 
-	return devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
-				IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
-				"gpio-ir-recv-irq", gpio_dev);
+	rc = devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
+			      IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
+			      "gpio-ir-recv-irq", gpio_dev);
+	if (rc && period)
+		pm_runtime_disable(dev);
+
+	return rc;
 }
 
 static void gpio_ir_recv_remove(struct platform_device *pdev)
-- 
2.56.1

