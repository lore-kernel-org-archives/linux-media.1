Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786075;
	b=jwKZWDtUepF2/n/THbOhC5GdaCoa1PebP9qwnOIKw7EcpLk1eZYih2QNFJvlEUnehbGk
	 iPzAVGWHsP4PcMPUM5hnzGOY6AIk3EByoJ5j/jjpwAKYpFMZ+G2y+r8bDNkzzeJb12EO2
	 vuxJcjYe7T6fV94e8rRZdbEvbpSSnbOUIYkhA3FrpiPxVUfRK+WXaUBXPLQ0BRPrO2K5X
	 DOp4aBIXMknjPmvf7wXH2EkLBX6Q6PCwPImLUhoTimAKXGV80p0Pap4YX8aFBs8Au0pCU
	 0oLFigJKfBiV8fKsbVjEZRjD7wKpA2ZLjVF45xXn2YfU6paaVMAriywXt3Ba/mlvwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
	b=o77hIyN3AuoIMd8AKczBjTgEjBbZfZ82KOY3g0YWbjsJYMkbIEEBP/0TeoieO2XaxBMu
	 D/BjzbivnnSyxNQo5DOzq8eIy9UrquVxoG9bQtV1QTcjm8wKDvaywILTN04uyQEGWTm3z
	 fPdj8z2e7v5/AdJvylAZCwv1/MNtfI+7QxnCb5lCABgDzxMeXzk83w2gr1CuPgd6WbrTG
	 aw65KxVtue4zqWb1hPlB9uBH5gi5FpqWWDrutNgfJhRTCrwIgOX8gmUqjcbwxq2z6bbX/
	 ivT3FclYszXC92rADKe58rUG8K7u6p1rcoAlIn6Cf7sdSAOXwgp8bMzM7Kj1ahsuBJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Np/9bSDT";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAFD606A320
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 03:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAFD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Np/9bSDT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so738340eec.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796786074; x=1797390874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
        b=Np/9bSDTU4XhGrfs2fhBmCBo1DdKM0/T99RqE4Xuxmer4ODV5G4Q3TViOvjwik7xec
         0M4nXrk0qXeJRU+UPOyDfEv+kohS0kCyJE1gN8a2kJO5kji05dqxwQ57QPHFNFZjGIH+
         n5ooxk9JMEQUL2Qfmb0Eeo1jgtiPETVQ6M/oeJhjt2Z4wtNwIiom0z0C4cGZ8mKMVMhm
         vKSnfqSJFZs0Sa5h/81k5xL8343lV4apq5MnhVXPmUSNvpZrzQ4fzE4WNCNkSo03UO6D
         YBYWrDzFeNAiKYIUomIQh/uYyONIfxJOOaw80tXmSVRZAexqcG7o5JNFEqCJo+N5t9cH
         COmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786074; x=1797390874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsYIuPJnVOn+w6BGC/DVQ1gMKV93AA3bYRHZWGA+iWs=;
        b=ReeclJQu8Tl2IeGnDyYdNCBXSofumBsTOhvYR08nZNsGJM1b9t45DyzOL5hQAYniU5
         8NBOuhEmQZxCTJF9wmd66EEqYrjULYVJ826iutensF6nvnzNKG/owFARCZuBYdO/dgad
         tkaW3JI/4k9N4LVcLzY1e13OPUTGzeEyHUDnd1hT3HVxzHRHghDGckY3W4kmXExplNxN
         9sxNxFEfAHiANa2H5QS50/Rcya4JWr+LDn193i2PYe2KvvVkzopBV/Bmz/MtogR+9iND
         g73pQ8wvPIVMHSf6m8XA9p3C+Bq/9CxSpegL20OExpLC4h41HayKuveDmO/5V/vkf4C+
         XW4w==
X-Forwarded-Encrypted: i=1; AL+hErE+GllzraDKJpgfu1PusXOrAO9+WV/kaizJo+wt/EZta0iqu0OTN/ze+WhwrPy1UK7JO+uSQBmMbBdc+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrvHTix6yUMW+gTh5/53QUsrTFxqK6l1zhVOnMtixG0+7foy6g
	zrSO9K+4p7neShavOhM817a/aehzTIALmPVWp+OO+1chG8N82z7AtekN
X-Gm-Gg: AZFdTZcGvwHJJwwr312/g98B381XeTUGEdPmYUjKuF2QKjlzrfjnsXPDBYSyZC7/zMf
	ENPGJNUeIE+Ub7lwyNKhGJkZqxOMsEa7qSCCOLcEvBwEymNOS3JHSmqn1n29CV+Ow1nQ/ClZDDH
	x2AS7nDdZEGUovGROxz8vT7ZmOLVwc0FNkw5Zi9GRrX3/1pulgEqIRDPVUorSaN3XfpQoSd7Vgq
	PCjuHdFRUfT7No22/NPdRT9gKmkCGfDkAdx90VnMerQMm2jnsiq/Vup+7sHvhVeQCy4xNl8110m
	k4a45yWvfGRZ2rNf5dbXKzkP7onkrRhHWiCw7CVm4jSJx0udRdWJbyb3XhY8VwUViIIvPJWxQ5o
	fXH4pf5ecJfZzxjbdmFX8Yis9p1XUk1f6te2XXkAjr3I4QD8FV5Ygk9ielzLRL7iHfir0lC5a4N
	NpLMsqRoxPILG/qCgsbbSs7bMx9FjFesF6vbtMoSQIEr48arktuI5xSA6gsIrm3OqysavA945o+
	ksux7AB+d6kFcLvcnEfjo/ILt2nniYN9Mnk6oJ3h/yUfVfKHhENYgT4WzWegqz0T39sHwusOvsj
	KLZxVW4lSSG2lY66gQzLanL2uLTwq5+9G8RSY08iWMgFHeufnVLy2v4ZN8XWWeW8fR+jGC+XuOW
	x1yNYycGIQ1iS/zW1f6uOGMP731GTz8nXUko/b3oi9hfo9nU=
X-Received: by 2002:a05:7301:460d:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-389bc5484e3mr1316328eec.13.1796786073745;
        Tue, 08 Dec 2026 19:14:33 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm2523451eec.19.2026.12.08.19.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:14:33 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] media: chips-media: wave5: protect instances insertion with irq locks
Date: Wed,  9 Dec 2026 11:14:28 +0800
Message-Id: <20261209031428.1322797-1-shunsheng1218@gmail.com>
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
Tested-by: Nas Chung <nas.chung@chipsnmedia.com>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Move unsigned long flags to the end of local variable declarations in
  wave5_vpu_open_dec() and wave5_vpu_open_enc() per Nas Chung's review.
- Add Tested-by from Nas Chung for TI J721S2 (Wave521C).
- Link to v1: https://lore.kernel.org/all/20261207070100.2593211-1-shunsheng1218@gmail.com/

Compile-tested with W=1 on x86_64 and arm64; applies cleanly to
media-committers fixes and next.  Tested on TI J721S2 (Wave521C)
hardware by Nas Chung, and previously verified in x86_64 QEMU (KASAN +
DEBUG_LIST + lockdep) against in-kernel videodev/v4l2-mem2mem under
concurrent /dev/video{0,1} open/close and IRQ list walks.
Assisted by AI (Claude/Gemini); all code and testing reviewed by the author.

 drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c | 8 +++++---
 drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c | 8 +++++---
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 180aac74884e3..f207ab3651a9e 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1898,6 +1898,7 @@ static int wave5_vpu_open_dec(struct file *filp)
 	struct vpu_instance *inst = NULL;
 	struct v4l2_m2m_ctx *m2m_ctx;
 	int ret = 0;
+	unsigned long flags;
 
 	inst = kzalloc_obj(*inst);
 	if (!inst)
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
index 34ec681feb166..3ddb58e9f2245 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
@@ -1590,6 +1590,7 @@ static int wave5_vpu_open_enc(struct file *filp)
 	struct vpu_instance *inst = NULL;
 	struct v4l2_ctrl_handler *v4l2_ctrl_hdl;
 	int ret = 0;
+	unsigned long flags;
 
 	inst = kzalloc_obj(*inst);
 	if (!inst)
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

