Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755398;
	b=ZnSqYebRknIcPKDxXOZowcqwBpg1iaYmbviX3tU9k8F7X/rwNXjt4dxivXDUpVZh1daO
	 HdObMfy73wAO0lGBs7BD8ht7X8f6sZmq1l4ZoH/xj0fDKVpLN2uwETkyvdOMEJgDE5VhE
	 a1Pncn63o8uEI3y5EtcOf7SyhFNbH0h2hnwy+qKqYkZXzCj6v2LA+GOJy7Q6g3yfcnd0t
	 qHaQ1TRVyNLpBNCA8eVr7Eq6udfbkW1lo67GbsTUKAFDL4y+xI0vLvNuK+PmPnfrwtMEp
	 linT/DOFkB4Mbc5i/yxVab1FC8/nJw52rxM3co9M+s4P0LfhFhOKdXo2i2YIv/LXHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
	b=t+G3jGK19PcJ/BLJFTmNL9iY0sVM3aLImbGNzmAO9B/w7OxJTQlFfzytO+8rkDMKD1DF
	 iHKmYm+1eXypF21Dg+MSVGdlkZkff3LaTuiKs0rWRPz3d3Llb5pbB2PKq/kMtAmUtIc2A
	 ZO6OhZcqLNwHr16oapnmGJMki1MqXb6hgD2rdzIb7Z/INqTtxWb6aFLqhHIRz+mKzm6zd
	 DXU5m7lulJIWc5PP0T65/wvY0RqRG01CzZT+qmbm+/e1oa9WVOAJ+yXeojJSU5qHhQSRw
	 hqJkgyCuu7F9W9cbdCS2SCPBJPU6h3UbxmjBH6h9Gty86IJsfinu+1bm6qAzs9vcCsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2647D606A6BF
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2647D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso189226f8f.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755396; x=1797360196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=vMXrNVKsg4uARo57FxOJa5t0h29VzZaYh+FN+zFMSPljxkNFA5fskjzsgxAnI+Kn/b
         UxqrBKxsIqDLOjnxXV/Hcnqi7Qknw4c2UDqwp7xrwZgqqRmvxwJ6YcotMOwoFrw/pglQ
         wNhAnqu0ODz8Jta2zPgU8/tRTPVb6nkJ4YHA8ivwGB0fXfhMeehUgzoxtb6FQkBd1QdX
         I3kSXG+J39k1BBbsVSb21fvDkLIUYcKOqJcslo269Nslrv04UelbFOJiObTIeEUfnVS1
         8F+YdwqdLuSyPQDDZCLUclMS6uYw0HydipZDw/SIINIpiPc9R3CF5yzjkQz9yfTCarzt
         NlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755396; x=1797360196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=ai+G63bh5rtU8QJlDm+ajYYeVIwztqqMtTBM4J1JfBbUv0s0/INzrgGL0xcY9V1nqH
         gP7eAS1A5nKF6gLk0AEdM+86jg7pG/cNWinTlzpSpMhuQWGlLj8/MdAseXiIkztfuVmz
         7T1ByxlAbBObMSWG2vEgPaxlYppVkOUm9/0Z27BvuEojacDR5DHvjJc2rBBr/+aB/KRS
         3zbfxHmkZ/wvMevt2rwKYr4skDGwgHgaROQlJoWwy8/qmTnv40JLZj9mEHzD0nfzIURl
         JxHHkDZWuzpjA8CAIMO0mvHtABCTAJnJxNPPSF8e4Lq1vPRdEW8Y2tKmUMibUO1flSzz
         XhyQ==
X-Forwarded-Encrypted: i=1; AL+hErFZ4KcuJqcbVWUOlK/zW2i5CeHt1I7JWl6yh4L3/8rHRvPw/HH+Kt25g7lJqwPdqAvSlVP+UDdOxlQ75w==@vger.kernel.org
X-Gm-Message-State: AB4q+uERmP2dRFAksuGy1uT5WW+BNiihsR3YZcV5Y3RuliDUj39BFDps
	5hqw2j9gGou31TesWZCbxzz1+pBCSHbA/MMryJGjgxy9CtmssOdFp/qB
X-Gm-Gg: AZFdTZdB4miDgkJBzjd3a5x0GpXPeDtApF7HVWTGWOoFclE+FosmRZWZdbAndz4ydOB
	hVF+pmylSKXklUZ8+CDwDxw3PrdBrKt0mk9Xda8W+bi4m+e+PoaXCgU3qBmPeGymlU8AaFR7aBj
	QIJkQbGPklv71HDu7MF/kDKwBPEWZVkX8C4A/UJSW9pwMQZo0xb/lI7L6I86nVlpbYg+lVAabbJ
	ObDRHi1XiqzACEn+CHLeYtYfqXnhMCafqK5XJXzm0yt+ylu8kTivoq1v5QYU8+6cqAEz8+i8PdQ
	Z6klOUTXobyRDIixpesibNATEE4q8ZYjuq28obPAGTt0Lj6dMaJHSgZOauhwSA3gMWPHADxGF0N
	DKORgJlxVK6BKmwmu6Fmv4ffAgPvS2uVsH7NsMmCwy9KCiXU3j5LKB7J9bxzApEB6dF77k79qIv
	s+qk+QpoOC+1+bc84DvmRtZ8M5CUVfLAB68thOEdQ3ZWbvrZNDrV12jCfsa2cGSyhRnsGZMnQ2z
	rTM7IhL+wr623WrxI5FgHrgw1MVuJVw23beyl5mwlhyvvbJJY60WLpI8AKg3yogEDAjKVqyemXa
	UXZ2xGCPm372YTesRvZGpZij0l3Al7pW9Z960aIhrpD0Tm/3UCL6iq6Xidc+hsRGnOo6nfRnmbz
	7rHCKrU4cLWlAlPt7QydC1L3gbL0rkZWR4xyBieuaOLM=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr396176f8f.33.1796755396524;
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/7] media: iris: do not wait for the interrupt thread with core->lock held in runtime suspend
Date: Tue,  8 Dec 2026 18:42:50 +0000
Message-ID: <20261208184253.3579777-5-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

iris_pm_suspend() takes core->lock and calls iris_hfi_pm_suspend(), which
powers the VPU off through iris_vpu_power_off() and its disable_irq(). The
threaded handler, iris_hfi_isr_handler(), takes core->lock too, so an
interrupt handled while the device autosuspends deadlocks the same way as
iris_core_deinit() did on module removal.

Wait for the handler before taking the lock, as in iris_core_deinit().
The irq disable depth is unchanged: iris_vpu_power_off() still leaves the
interrupt disabled until iris_vpu_power_on() enables it again.

Not reproduced: found by reading the code after the same deadlock was hit
in iris_core_deinit(). Tested only that runtime suspend and resume still
work (see the cover letter).

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2b..4176adbe22ae 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -398,6 +398,13 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 
 	core = dev_get_drvdata(dev);
 
+	/*
+	 * As in iris_core_deinit(): iris_hfi_pm_suspend() powers the VPU off
+	 * and waits for the threaded interrupt handler in disable_irq(). The
+	 * handler takes core->lock, so let it finish before taking the lock.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_INIT)
 		goto exit;
@@ -408,6 +415,8 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 exit:
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	return ret;
 }
 
-- 
2.43.0

