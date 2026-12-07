Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626868;
	b=Vx3RrRbUf4XmtD+Q4teqXifWvVOws666xFcAYmWUYQkJVI+vgdL4PjBqkoZEo7x43eE4
	 LxORxUkk5dr7tTYA0Plu69ft68X6gRLofOoQpknBV6zgvCDTe5CYgQhiGm051LtUKLZQZ
	 p1sFZdc0TD4uxqJKT2W1yZptAlkrwQTOahm7kL0gRe1EwC0jgF+z9ah2faF6cEp8wke0I
	 99MBtqXyrIrsWiehJZLCmWWDlMNTmtTxvVR1V+qT9F7iROrIDVWCTXctx24KsXWyaZNDx
	 gKBz0tK2ni/0Lsy1qCKoPCQcWq+5ArsalGmSIP7CbYK4XESxrYsBozrvCFql+1qckUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uoDROxqt79IB95T/npT1tP7BjHQrtW1H3BwT+5FBQsA=;
	b=jNGiUv2Ce+lT3ilPliFz4P64Wo5Ok346qDkAtMjWzMCcEO5lO317VdfvjiFVGfYRqdUF
	 THSet36+yepU/tYaemKXZBLeh7B/Gt25vh0YLS1CfPd9j9HBMYHsmWHMIVFzhbWDAbed/
	 TKTpVSaqvWRjJACp3gMUAbdr9U6J1PoDMWZHY4FaNnj2+xctIeugE4ohO1hRPoolPZ1c7
	 aLYgkOcXwvYemDireg0dvBmHMB0uNHnr5HnUhaSougn+Hsbdfalmb0oFv4lrVWgJN5BsT
	 f6qor7clB5wXiXYj8J7OCyR0xIH3ylac0gw+A0zMajp7QhVHlJqHB93E4NZmepPlp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUF+cZsl;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BDE606A321
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BDE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vUF+cZsl
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso2034858a12.1
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626867; x=1797231667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uoDROxqt79IB95T/npT1tP7BjHQrtW1H3BwT+5FBQsA=;
        b=vUF+cZslx3B3x1WAXAwy2Jdsy1UHaP4On9VLbAxOaSOhKx0n+m0YkhiheVmcumz6Fb
         nMeG/ksSBX319ZlmqFlT0P0ylQ4bI+5UcOM4Ox/ai8Y7DIBR2CRMlyEBnQAePws36YjP
         sK2JyzaKBRAjlrS+k4Dygdy6Yhz0iGRJwEGW+zIDy2qQwjOko4JEO3uqPOeG6aC37wH3
         00qPGzrwAKIS4G56rOpr3h7qaB1QRZdh/o9C9aaaPYx5zvDxQa1OEEuGqiFaMNhaTtkR
         Kmjzrt5DkgBbEAr7OvFlb2YiJ/claLAe8jyHAQtdNG+CjOkjLKggkEiHsPSDgUfNlekL
         Qcww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626867; x=1797231667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uoDROxqt79IB95T/npT1tP7BjHQrtW1H3BwT+5FBQsA=;
        b=auWUujWWgb+U7sfMvVjv5dNZDbPMV+E87Hgmx15giP/VonICV/xS71becqNHguPO4D
         7DxM+JqSYqRCLJDmQylYezVufLLxpYZYbDnlicBs6au2H/RziB50GSom4/5dV6csNkyc
         3skiaeXTIAyNwGqxFkDVDo0QbHm9S8rIIFpafpp2wlJtx3DUOQExuIJmYfwl7UkjJWF0
         6i2qcNgipfYALOI4MxdZhWuHJZPO5mQrT7XgorGGSRcdxLZ7IWckwjb3TXzkFlh671IJ
         RSEQlNmVGqKQi0f74h+ESvhe7d4YpTKneIzcvFxivN8BQ635OctikTCBV7GEAuf6nrLJ
         nGdA==
X-Forwarded-Encrypted: i=1; AL+hErFLd8TXh9OEWowxGC+dcU0Dfe9/zNqOksV9E/Wg4E1dosta7APm8fRLQYFz8eH9XsM7HbXfY70Ww4LZyw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Jx8NEIGS60HaxyyHrgjlQ/LtEWy17vPLQv7wUVNriOb065Q2t
	AAbX4GOYf7Uxh5QTmQiwIt6us0AekfQ3GSPX6DGlAMnzdmLdJeachGag
X-Gm-Gg: AZFdTZejVlr/wUIEJcSxlmNcQSmusWG40e1NgI66sRg9b0tMfDZZpBilqAZh2MrPgKk
	PQpm+KlRM6BbNFkW9mRJnMluWMJYcIMHSDqrrVC7Ns1EOtnHxwNWXSFkNsn4amvq3vuEQwg17YA
	ubJUYa8lSR8stnO0fL1czbVs/W+gSERDJd3N6YRdaQ8BrzZTSViGDAOGD5/R1iIUNTvE9HKAJQw
	osRpf3cLEjwoj1DQBw2lWoUrg2nXhk1Rukk0noOJ7EFfZzvrcrgNN4IlIGpfgw1JhQS/2norTAG
	+Z5Wtp0KGWcwdIEZ1hoesKTuU9VSZODFMAVENtpeJ1u+909Cb4Fwn0H3oJXVU1/NZnmFJKo972Z
	Lf3oLt6a8ju9evAE2Q1pjCeiYlCcEQsZ3ipuIXeqBvDcIGcM/L4klWvecYsidNUedjXON7ASVKX
	K7bwzI2uQfB1zw9x0wIhQ/gx9F3tqAeHFqHrZ2CCJAjMWkWpIja/p7iEXD9l1+J23BiESyaIUgG
	QJc+XRdWUioYrQKasIa6aHyG7MXksJeNc89+lDtKCa4W39awjhv21PUOu8YfetWmJcwnWf+6mH6
	szup0Lymz0pSKSOnPIt0xXLobuOXKOeBSCWVCYTvoIY4D+OjsB3Um3V3iPXaqNMby0EgxeN6V20
	btSdpAimWM+XyaYSEaQmlyK/AG27xsg6yfj0d5/0PNR/tzg==
X-Received: by 2002:a05:6a21:9189:b0:3fa:3c72:3ec2 with SMTP id adf61e73a8af0-4155f01507cmr7261236637.2.1796626867222;
        Sun, 06 Dec 2026 23:01:07 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm1151172a12.29.2026.12.06.23.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:01:06 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: chips-media: wave5: protect instances insertion with irq locks
Date: Mon,  7 Dec 2026 15:01:00 +0800
Message-Id: <20261207070100.2593211-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

dev->instances is walked under dev->irq_spinlock in
wave5_vpu_handle_irq(), under dev->irq_lock in the IRQ and polling
threads, and unlinked under both dev->irq_lock and dev->irq_spinlock in
wave5_vpu_release_device().

wave5_vpu_open_dec() and wave5_vpu_open_enc() still hold dev->dev_lock
around list_add_tail(&inst->list, &dev->instances), leaving insertion
unprotected against concurrent IRQ walks and instance removal.

Take dev->irq_lock and dev->irq_spinlock around list_add_tail() in both
open paths to match wave5_vpu_release_device().

Fixes: e66ff2b08e4e ("media: chips-media: wave5: Fix Null reference while testing fluster")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Compile-tested with W=1 on x86_64 and arm64.  No physical Wave5 hardware
is available; tested in x86_64 QEMU (KASAN + DEBUG_LIST + lockdep) with
wave5-vpu-{dec,enc}.c and wave5-helper.c against in-kernel
videodev/v4l2-mem2mem under concurrent /dev/video{0,1} open/close and
IRQ list walks (unpatched hits list_add corruption; patched passes with
zero warnings).  Scope is limited to open-path list locking.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 8 +++++---
 drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 180aac74884e3..274e96dd6a143 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1894,6 +1894,7 @@ static const struct v4l2_m2m_ops wave5_vpu_dec_m2m_ops = {
 static int wave5_vpu_open_dec(struct file *filp)
 {
 	struct video_device *vdev = video_devdata(filp);
+	unsigned long flags;
 	struct vpu_device *dev = video_drvdata(filp);
 	struct vpu_instance *inst = NULL;
 	struct v4l2_m2m_ctx *m2m_ctx;
@@ -1987,13 +1988,14 @@ static int wave5_vpu_open_dec(struct file *filp)
 	if (inst->dev->product_code != WAVE515_CODE)
 		wave5_vdi_allocate_sram(inst->dev);
 
-	ret = mutex_lock_interruptible(&dev->dev_lock);
+	ret = mutex_lock_interruptible(&dev->irq_lock);
 	if (ret)
 		goto cleanup_inst;
 
+	spin_lock_irqsave(&dev->irq_spinlock, flags);
 	list_add_tail(&inst->list, &dev->instances);
-
-	mutex_unlock(&dev->dev_lock);
+	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
+	mutex_unlock(&dev->irq_lock);
 
 	return 0;
 
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
index 34ec681feb166..108fa61f7c830 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
@@ -1586,6 +1586,7 @@ static const struct v4l2_m2m_ops wave5_vpu_enc_m2m_ops = {
 static int wave5_vpu_open_enc(struct file *filp)
 {
 	struct video_device *vdev = video_devdata(filp);
+	unsigned long flags;
 	struct vpu_device *dev = video_drvdata(filp);
 	struct vpu_instance *inst = NULL;
 	struct v4l2_ctrl_handler *v4l2_ctrl_hdl;
@@ -1797,13 +1798,14 @@ static int wave5_vpu_open_enc(struct file *filp)
 
 	wave5_vdi_allocate_sram(inst->dev);
 
-	ret = mutex_lock_interruptible(&dev->dev_lock);
+	ret = mutex_lock_interruptible(&dev->irq_lock);
 	if (ret)
 		goto cleanup_inst;
 
+	spin_lock_irqsave(&dev->irq_spinlock, flags);
 	list_add_tail(&inst->list, &dev->instances);
-
-	mutex_unlock(&dev->dev_lock);
+	spin_unlock_irqrestore(&dev->irq_spinlock, flags);
+	mutex_unlock(&dev->irq_lock);
 
 	return 0;
 
-- 
2.34.1

