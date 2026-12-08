Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755397;
	b=wYmYNLIAlL8wSRNTrLhGDQCj1uG/Ct5HUYiH0JP/+d5Ou+XWNMo9fm8CaJEWHIZwfLJ+
	 0TsqdVhZOCRkuDQYbd9UGuORUlF5kxPXxEh6yYmAmH///hjenwyq6CgvmLw3pQxEoL69t
	 NabSAf49gWBvMbUrxkCteneq6ZNXEdSJGH7aD+7CHtxjwdNis6ByssZnS9B0jstva63um
	 GVDQitQd3FMjqWbg5HwsamvyGNO0epDAZYP0VAN5XjGlZDh1Vu+W83klmR8Hn3ZKWLT4D
	 48ZOu3S+q/HUcETiHkoMIQ1WeDwuzurUwWFdm0+uzyo2Ok7hxEirhsxuIEOCFbKFj6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
	b=eJtYcy81I8zbqk3P3Gi2h68TjXQbMWsRc3WPiy27Db3/TA25Ztbz5blJxQFlsO4inpJy
	 Sh9EbLewhZvRxCW2SoPBt38eZUCSChR0XN97ivY/2D8htO4916iEZobQPd5o25NPbg4An
	 zv/bIPtoi93oggjs5NjErbp34cBoDm9XWsmTL8ZHBUggn6yLz5wSoEyCHYRcF14HgHcH+
	 gQaPYF6R8upZMuIaKmf4A3odovYOkaYQfzIuAhZCe/IntNsffnP4gUaSaQjiEug/KuFqW
	 UbQ8pd6lUALGCAxmanLMIPyMR6P4DxKpUFC3BxYi87ZAK86QT9uXKXoLg6lFroC3Lew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55128606A6A7
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 18:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55128606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso189189f8f.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 10:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755395; x=1797360195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=S9NXOXDWjBUR5mwSvpAS5IYWmsk4gWzwRQI7DJjw3oUFSRL5HWpDfPQaRGM+FHDK0x
         9e4bFhzqZeaZv8Er2WAGUEN0rlHekiQnP9Z8XJLnSHo+HKO6kf8lpV7TG4wqfM825n6K
         SzZeZrUS8DeXalC5LsCC4FYkEDtFw3irDlKl2Lxq8clEUiwz1Ny1/BznIpUGLTKlsQh5
         MgVf6+gPZq9xsH9BH8qgjW/fhXFisLliuoTDItV29Ul7HYFMbDBB8ZwnDOooAIv/jTK1
         LC85g368pK8MtJj3Ak0uNhgD1e54kqKkWQRzpXFXx5a7srrHYItukT8xW2XwuKa84nX3
         Y+lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755395; x=1797360195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=mVbVzAh2b2cYG88RsKcWs74Ezb9FeX3vo1nNTsKHAGOgmdP2TTYSH5Z0aa70MzsX8+
         D/5WpDcreR1x50VMRpXIs1NRKx+TTVtvc5pLuFafc8XaOa80ABAjYPGeApx6AIVDK1ho
         Dp/WlLT57g6UUW/v7/GaG1agfTJmmuZSqrJvMPDNwpYIgLHvqGhfkEpqZutfmICIe6SD
         wvkkFWdQvbUk30cruh80lyets5ChTY+JpOczlhsyetWIzRhHYBfD6Vklnyoh7LmWtMnw
         Prh4e/ScIexccL+oLeUmoE1wbn/0SC7fIrvZXJ6MzjR4SGbLnAib2+MrMIxahx7MKBUJ
         x/tA==
X-Forwarded-Encrypted: i=1; AL+hErF89/JtyaB8XV8njFp6TGPFk9xQgRYv2lvIyHYgTq/2Pcvd25O0Esz0A+BPjcfsizU/vqsIRM3zwu4LyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNMJuuaTdano6p23YN+dJiLMwpVudRaqMmg5haQj0pfDHTtynd
	GWS8yI7ohcj+tpPk+CfeuY/wea2+JQCMhevuND7U6o+VeFo2emceFAc8
X-Gm-Gg: AZFdTZe3hb/PJIiGFKsN3JfR/kWNnoj9EKGJ9Kt7rE6ghWjZqTkaMLm98CmsS/BtW/N
	mMPM9HDL9dfmakj56RMuQj/YdK+elQn0Uj7izSQ7nSF+IJ6xRdp1Fp4GHEaNJzeF0UqUjN785xi
	jk6j7FQjTalTmYFxh2J+TPmeb643JqNqe06EdnTTfYzaHbQGNfaGR88+SnTiGbbEmbIn57ezjkt
	wflj2aQriPPy7+mEajL57SihKTheDAYi5j0EZByyAZbYUpb56T8XhKppuktGm03Q1JOQmcz3cM1
	EcQp0RW8k5Nn6Oa1cLRRIvfejr0n/esCVc+XGqV8EP07MeUTZOupgPuxgNdau8zd7GO8c+tRg18
	g7gSqJamRCsxfeqlLuGWdbJ6ayq2XD1oS2pQw+C83zCqGrPSbTxY9Tj5o+xea4AOSXRAw4KIkb3
	u8rAif+u6JFtYqPu4r+2NyYoe/QeUYkK/dW8BI26webukwNBRCR9zyJDhjJym4EXqojosgLAZg2
	rfWgykWbiOZYwB3WHktFbLH4qblCESaxIcDI1mqJsJqrmI1ZJdNEaO5Wb7wfjx9fVWV0Jpgufh/
	uhgZzH37mOv6oqVlZp6j8mp/BTrkxPu8OIKtccw6m1KwR28XlBq/4pToxrZH6ulZQZ+WZ5kIsxA
	yJPDL4h1kN1umBjQKfVDOZJoWmnmv6wHW7bDTUa3T6vg=
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr406369f8f.31.1796755394655;
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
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
Subject: [PATCH 3/7] media: iris: do not wait for the interrupt thread with core->lock held
Date: Tue,  8 Dec 2026 18:42:49 +0000
Message-ID: <20261208184253.3579777-4-ramonjesusmiranda@gmail.com>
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

iris_core_deinit() takes core->lock and calls iris_vpu_power_off(), which
ends in disable_irq(). The threaded handler, iris_hfi_isr_handler(), takes
core->lock as well, so if an interrupt is being handled at that moment
disable_irq() waits for the thread and the thread waits for the lock.

Seen on a Surface Pro 11 (X1E80100) unloading the module after a session
had been left in the error state, with the firmware still raising session
errors:

  rmmod:        __synchronize_irq <- disable_irq <- iris_vpu_power_off <-
                iris_core_deinit <- iris_remove
  irq/236-iris: iris_hfi_isr_handler (mutex_lock)

rmmod never returns and, as core->lock stays held, every later open of the
video devices blocks in an uninterruptible sleep.

Wait for the handler before taking the lock.

With this change the same sequence (session left in error, then rmmod)
unloads the module three times out of three.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..f026ad4e71c1 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -17,6 +17,13 @@ void iris_core_deinit(struct iris_core *core)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 
+	/*
+	 * The threaded interrupt handler takes core->lock. Let it finish before
+	 * the lock is taken: iris_vpu_power_off() waits for it in disable_irq()
+	 * and would wait forever with the lock held.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_DEINIT) {
 		iris_fw_unload(core);
@@ -29,6 +36,8 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
-- 
2.43.0

