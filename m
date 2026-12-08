Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723637;
	b=e6p7srRfsw6cK8bvTbFdCnNhy2rM2E56lwYnd1SDSRZTonrwdkdlBDygRGlO4eyvV57d
	 GXtHxf+a0wWcgfuGFBRQ6dwl1vKd70i9tuE3a2RYIVjk8HgYnrYTfqHL2sshj1JUPfSDd
	 2oOJYBgqRQsxgIv2O1jjwFMsHcLd0IHPGba1I/W190xbOu8lFwx/xLH5zMwixKtuViDJP
	 YRcTrDCxSLmTVyRXLyGdimccTNmcdGc3Z4/ULfimvL1TwZY/lWENy6+21D421HYDfhwqk
	 t6PpehX2fncewC9mRSWnK8Ntwr02xQolpv9vEcqQgsKWah7iorK9cLiY4d+SYGvyAww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
	b=aB9R5nyhIpQF/c27JxbJbxw7E62zniWjh8AbJaGvXLIgcj0A143jHiSXUEHF3UpuyV2E
	 hOtiNDralrH12GNad0M8Ct9cCyFCee2LdUx4kvU5QRoj/eBtp7QbmUvrpvNvp81pUB9tJ
	 IUIzAgIsyfHTeK7GRUD1d+IwFqdIM3BG92otIHdGYXP1z9Cw7qoYDyDQJjhmkfKlw/dZt
	 QYoIa5+DihAplP/1v8KeqgphE/UDuI+qzqRxNxUjMp1jyyH5WivQJ9miDnxZ0GwKEPmdI
	 sh3V8JIM1PnCdmAiKxjrHNNU8DS6dyJBOOCvG5jdBNFXfHkVFz3NQxOzoZpgfK//59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVYyv3Xx;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2C9606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 09:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVYyv3Xx
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso3021394f8f.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 01:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723635; x=1797328435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=ZVYyv3Xxd+CEIw23isyR/iTY+v/VJiAosN24yNjqCZaey1yfpSgcRPCiRfnAVo+cqp
         GOkrLAsZhy/gC3FTohyVeE1flckU5gtCcnaY4WPq64QU3AccndNBLrwTjMq9TSn8j36G
         0wF2qbplnPd+TyLzbQZ+YqJr7WG5+C9v6CqYG/T2g8SN+M/7WmHdpO9uMsDa9sQ3+sZu
         5Q2VpX7MjP0QB8TzfOgQWnRRQqjHLaxm+lRIL4sg3+rvfZz1YmKmNH0t9GQqK+xlepkj
         oiZwtTzGsP53XGhEzR+xiE0fX3o+3DBwzanX5oLHphPWD/1U+93Ql/LxDQYdHvwkoGPU
         Hl6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723635; x=1797328435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/yBxCNMu6Pbo42oIh8x4Aq2jvN2k9tAo33OU59KDEzc=;
        b=ZNIEIpTLkfwibLWNbw0pThfxrJR69YhJSdA/Q+ljWgIGGnnNhZvxkjMygj0/ViT3Gv
         Sa4LlaG8vyCqSFKHJnVWVPpNlkpzhHwzeKKthwFOnWXwWqXTx/zCp/pErmoGkYyEglwJ
         dJ+9Q4i1RWoi+7PnD5bJfhXeMVhdOIZjmjmZFfXwOG3hORsTL/qOFOTTmV3V6JV9k5Gy
         RDhY4jdtsSH3mb7M2Zg5f04JvDhjvICGrOExUczuM6/NXspOybvWO6comjYQzypexmWi
         U78C2KhbwKkNGAlUn0e9V04KlJJSumUFSRdulUEZ2UKSLK726pMzd5jyCZmA3GC6ZO6Z
         SsTg==
X-Forwarded-Encrypted: i=1; AL+hErEdEgZ9GglPy9OHL+PpAfBODLpTKF4jQh4OGU0xFYMvB9x3GrmXw047kkRdiKyKKc/4TxBP/ZINgbfIjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Qx8gZgP1sSQmTwFfhyvTVOwHplAVvzgW2KUzGSYyo2ljifQj+
	RgX/3BZ/BgX9zEfYcFQEJDK7xcaaPxe6DUEPHEpVeih2u9J63+qpNaI=
X-Gm-Gg: AZFdTZcOF65cVpdrFuy7TAt3EBhSS0pXXj3Q1S1IfpSksdWLKXqu15lsKINHeiONUVy
	ThFe/uIFUQ5cSiwVNR88qXoq/B52A0Hc7lWcFSY8RYt3GuqCszrFNGzkWLV/TbWj3gXLVoYQfl2
	aZZ237lWxQIfNv+urTrmeJTcRHg/Mr4/tmWQCcSKrlyFK5AP59mBlfGVSe2SUEnohIh1nFj8JI5
	sgw+DZAJ2+oRhUbDCVQ3j1aavGyHQdGsAdh/rXDQI5XG5Io/wqm1PjJcgeZOn0xlz3vUmi0LLpr
	iujEG/HWJ+9VUE6QK5xHoV36ixi8QXxmzpbmaG7nxADaEPfuQ+IIlnuQDDNkAqiAmDx6CDRJN/4
	xHNmIYu4q1Fztp5qEzLhi0TWITU47xbUdMzwCvpkR4EtHtQVA2E+TcLh4V9oCYpyn7WD2fQLpLI
	j4ibIV+zoCEBSZrCE0O9e1U+tEL1TUz09G4Kd8XD7sJAe1cMAWRRppyC9RqCOgROAcVSuHSvp/u
	emxJ3iQa1mNp3MWwu3EzT/ndAIWhPUjltOKJ4lDdRrCNPDCN/3PNtkZ9fdR3G4noYvWQCi67sFs
	5Q4HgcMiO4h30vG0evxPVJS6k50XjijYj4LtR0RwoAgahl7FplkpcSHswU3XQ5jHReH4nyf9P7Y
	dvUzS8m1+NK/eSerT
X-Received: by 2002:a05:600c:a49:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bbeb8bd8b3mr269927195e9.9.1796723635311;
        Tue, 08 Dec 2026 01:53:55 -0800 (PST)
Received: from localhost.localdomain ([151.43.59.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm57290255e9.9.2026.12.08.01.53.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 01:53:54 -0800 (PST)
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
Subject: [PATCH v6 1/3] media: rkvdec: stop V4L2 jobs before the PM and IOMMU teardown
Date: Tue,  8 Dec 2026 10:53:38 +0100
Message-ID: <20261208095342.67877-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208095342.67877-1-pavone.lawyer@gmail.com>
References: <20261208095342.67877-1-pavone.lawyer@gmail.com>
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
first, and release the m2m and V4L2 devices last. The PM calls stay as
they are.

Unregistering stops new ioctls on the video and media nodes, but not
on a request fd that is already open: MEDIA_REQUEST_IOC_QUEUE does not
check that the media device is registered, so a request that already
holds a buffer can still start a job. A job can also be running when
remove() starts, and remove() then frees the m2m device under it, which
has been the case since the driver was added.

So, after unregistering, call v4l2_m2m_suspend(), which stops new jobs
from running and waits for the current one. Nothing in the driver calls
v4l2_m2m_resume(). Once the run op is called, the job ends: the run
op either arms the watchdog, and then the IRQ or the watchdog finishes
the job, or it returns an error, and rkvdec_device_run() finishes the
job itself.

Cancel the watchdog only after that. remove() has cancelled it first
since commit 3228cec23b8b ("media: rkvdec: fix use after free bug in
rkvdec_remove"), and a job still running then was never finished,
because the IRQ handler finishes a job only if it cancels a pending
watchdog.

The finisher wakes the waiter before it returns, so also wait for the
watchdog with cancel_delayed_work_sync() and for the IRQ thread with
disable_irq(), which synchronizes with it. The IRQ number is now kept
in struct rkvdec_dev for that. The IRQ stays disabled for the rest of
remove(), so a late interrupt cannot run rkvdec_iommu_restore() on the
freed empty domain or touch the registers after the PM teardown.

v4l2_m2m_suspend() waits on the context of the running job without
holding a reference to it, and closing that file frees the context.
v4l2_release() calls the driver's release under req_queue_mutex, as
rkvdec supports requests, so hold that mutex across these waits.

This only covers remove() until it drops req_queue_mutex. A job_work
item that the m2m core queues while finishing the last job can still
be pending or running when the m2m device is freed. When the run op
fails, rkvdec_device_run() finishes the job from job_work or from the
caller of a buffer queue ioctl, and nothing waits for the rest of that
call after the wake-up. A file that is closed or still open after
remove() drops the mutex still uses freed memory.

Fixes: cd33c830448b ("media: rkvdec: Add the rkvdec driver")
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../media/platform/rockchip/rkvdec/rkvdec.c   | 24 +++++++++++++++++--
 .../media/platform/rockchip/rkvdec/rkvdec.h   |  1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 6cd7445b18c45..cf5e34f7d7793 100644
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
@@ -1853,6 +1857,7 @@ static int rkvdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	rkvdec->irq = irq;
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 					rkvdec_irq_handler, IRQF_ONESHOT,
@@ -1895,14 +1900,29 @@ static void rkvdec_remove(struct platform_device *pdev)
 {
 	struct rkvdec_dev *rkvdec = platform_get_drvdata(pdev);
 
+	rkvdec_v4l2_unregister(rkvdec);
+
+	/*
+	 * An open request fd can still queue a job. Stop the m2m scheduler
+	 * and wait for the running job, which the IRQ or the watchdog ends.
+	 * v4l2_release() frees a context under req_queue_mutex, so holding
+	 * it keeps the context being waited for allocated. The finisher
+	 * wakes the waiter before it returns, so also wait for the watchdog
+	 * and the IRQ thread, and keep the IRQ off for the rest of remove().
+	 */
+	mutex_lock(&rkvdec->mdev.req_queue_mutex);
+	v4l2_m2m_suspend(rkvdec->m2m_dev);
 	cancel_delayed_work_sync(&rkvdec->watchdog_work);
+	disable_irq(rkvdec->irq);
+	mutex_unlock(&rkvdec->mdev.req_queue_mutex);
 
-	rkvdec_v4l2_cleanup(rkvdec);
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 
 	if (rkvdec->empty_domain)
 		iommu_domain_free(rkvdec->empty_domain);
+
+	rkvdec_v4l2_release(rkvdec);
 }
 
 static int rkvdec_runtime_resume(struct device *dev)
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.h b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
index 42f33b12c2301..7797ff1037a10 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.h
@@ -141,6 +141,7 @@ struct rkvdec_dev {
 	void __iomem *cache;
 	struct mutex vdev_lock; /* serializes ioctls */
 	struct delayed_work watchdog_work;
+	int irq;
 	struct gen_pool *sram_pool;
 	struct iommu_domain *iommu_domain;
 	struct iommu_domain *empty_domain;
-- 
2.54.0

