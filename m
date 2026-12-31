Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739022;
	b=d/pqgpwFVMQvvcooM/uJTYP+JavjF+n8aw+kicdC+GGcbov/YPe65p6Ak1Q9RHwV1ffE
	 dt/z+F/KEwwbYsrPpizFWcse/jsVb/0mD88ej/jwSqNYNh+ZeS+6cRp0E81s8orEkIUW1
	 mty+eAsDHaPg1PXtaA6ogq+9/JvPjekc+sDjG+XUv1ulKqlvMqZN988k7vLrUKjmMqFtT
	 6efgQBX05UFkzgesfNAYahUgekEXmCxZvg7k+ZsnsqHDSiGfiEPBeDrTfZgxTWC45Kb3V
	 eCc757iypismeRdw2neFO7tL+64d0SOdfVERj7qnkAmwVfJrGwe9znKTPbWihyrihUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
	b=NLHhY0gw+6KrqGj3d/iejpLFdHMI22K5H9sYZlRUdx8TClJvNdcmFxxVPQYxYrYb889g
	 GPu2PDgZMI+p8f0lr9YVvrIRnPgoU7yroP2grKy4Q9vBamJ6r/BnYVi9tS3Zt6bABEzRo
	 1l8dMYcqXjv5y+adCHsdmb3U1m1XhM+KpOyysSDYVdzHRvpS9R334cgwo48fLvtZ7BHfC
	 QFizb02VhA8yQycFQyHrILz/5cdiWxOa3zn5Yfsa0+gAudE7vgazMibwOQP8341BuIpW6
	 +BuRPpfBeQA7TprQM531tL2Ra8OF0we4MVzfAV/5z3W/hGQpAidzp/T2QYUD3p8l2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VaUz7Qo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282B4606A687
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 17:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282B4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0VaUz7Qo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso4520868f8f.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739020; x=1799343820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=0VaUz7QoZPTXNX7Tl2IGFvNM3bMMo5F0EOAVX3674p70dZDiCbs+Rzwoc9rYn16/q+
         5NGVrgueEXPH2QCE2vc04z3Gyo8LLbvGQ3VzoXyoFVfVZ287Vbs7jUxLQGDQrjoUjNXG
         8d56zlhdSoMi1f+SsL/zEZjWcWFo6fyekbVK047FZuuudElJGdnrr3yG5sAaWfW1uvj+
         aoSch+evGcPz4ad9TVqqPlFEBWD0RPnlcErUadbMNY6oY5mgowmyazdV+oiykFWpT0hj
         eJ/MyJ27vf4FmV/9fc55IBnpY3kPb6LXE7fThq3355FvVfS18ZAf4jvQ8dx3bfUYqszv
         FLEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739020; x=1799343820;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGA1boMpqP0NaClrTcbssstQvXzve+ebzKLcrAi0GhY=;
        b=0aae8ZYTMZcjGeR76CqQQM59m4VVdyv5D3D3AXKrIT0njSmzoQeMZTSqtHZBUzfZcj
         wc6WQgHcA/vAF/CxoBvlkL5abj8tr6qjO43votLQqYcifZPCL1KtcIc41A+7DV7oVkV8
         G88ScqpdK4KQEYvNivR2qnEg/zrQq4SD1/qt/g+DRJFSyOvSoHFQtwxmSQ93KShUE8Va
         ziJfNK0iVr5orsCx/7MaVrBtbpRZJU11SWJTJc3X/hPWROpBaOXaiXsbZFrbn6sqjpQK
         jc9i9Btnjjgp50Qb6tU0szzLp7utdyHF3aiWo2yO4CM3wvNr2VV8UxXsqWj43DSIqa9O
         Tqxg==
X-Gm-Message-State: AB4q+uGeB6f6xM64D0fjfFQanvYmk3/XbIa/yops1AbUjdRPSXrJQcm1
	zy/i5g3bQ3A1AO4BwZG1kUCfbxU3vmz2G31qBOHkHuRptYIELE0ruUNGOIbOshcpMns=
X-Gm-Gg: AZFdTZcTbSoz8e+jY/A1DhsvI0brGNbtO+he9oH8DgSsSehUZIUAwjTjDMQxg3HDBVO
	zRsD/LeEps0hi2SYZ0favROMc1ytZfxrp36PjVNWF7pBZ0MXteeZ6oSnsJo8x9hKLMImPko8uSz
	tVlcTwtP0iAv8iL84S1dLRUvmEOAED9ivYPEJ0HmwaO/FooQESaXGy2IWpQZAEWEBeh4QD8MAFL
	4Rjq/y4QRmPWFgqUbQHqAE7m8q9Ae89A+un3jRoD/xq7VX+/iNNhyTX3rRuI6VGCJoAEwgU0ulh
	aUoq1lRclqEZrIe1qcQ797Vzc+JrzrNki+hZjm6AqjHDbGTgq/bLbi410vLxe3ODVtV8c4em8Bj
	qNUpG6ptYGLyJwLs3wVxBDykwUB+QIuGrVG2LSnSGQ2I6zXZm2UZYWk1djLT7AAr5TJgijdMFmH
	QvACRrnLqjPYQVCun4qrapKW14bvnSeEId66t7O55J13drPCYsUn6DGoAKnL3twtMhu815SUNJa
	1ih1SxfiPk712ZijFuk2ZzToZBvJ2u4aWlNNFP3t9A9r5geLoc7cSeUh/NQaqdGICw1h7S4bJk/
	oBWIqTuNwsemHBwmycNYh8icppAu//sx7HCSl+kaWLn/5yUT33+ihj3OVYU7NTt29SZ+CINJ5MC
	d1iyZsF66dWGx9Yz+nfQ=
X-Received: by 2002:a05:600c:1d04:b0:4bf:41d3:7491 with SMTP id 5b1f17b1804b1-4bf41d37500mr122799675e9.11.1798739020417;
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4a7bb2dcsm13669065e9.2.2026.12.31.09.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:43:40 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: keep the IRQ off while a session is torn down
Date: Thu, 31 Dec 2026 18:43:19 +0100
Message-ID: <20261231174319.1579-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vdec_poweroff() waits for 50 ms without an IRQ, then the codec and its
buffers are freed. Nothing stops an IRQ from coming after that wait. Its
thread then works on a codec that is being freed: it can take a CAPTURE
buffer after the last drain and read sess->priv once it is NULL. With an
HEVC stream stopped right after a seek:

  videobuf2_common: driver bug: stop_streaming operation is leaving buffer 6 in active state
  Unable to handle kernel read from unreadable memory at virtual address 0000000000000490

0x490 is the offset of a list head in the private data of the codec.

Disable the IRQ after the wait, which also waits for a running thread, and
enable it again once there is no session. An IRQ raised in between is
delivered at that point: ignore it when there is no session.

The bug was found by a player stress test on a X96 Mini (Amlogic S905W).
The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---

Notes:
    The oops was seen once, after about 30 min of a stress run, on 6.12.122 with
    local meson-vdec patches: seek fixes and the HEVC codec, which is not in
    mainline. The teardown and the IRQ handlers are the same in mainline, and
    the VP9 codec uses its private data in the IRQ thread in the same way, but I
    have not seen this oops with a mainline codec.
    
    With the same change on 6.12.122, 92 HEVC streams (1080p and 2160p) stopped
    0 to 600 ms after a seek gave no oops. An added message showed that an IRQ
    was ignored for lack of a session 2 times. I did not reproduce the oops with
    this test before the change.
    
    On mainline (f69035c81d74), it was only built, for arm64 with W=1 and no
    warning. It was not run there.
    
    Patch 04/19 of Anand Moon's series covers the same race, but calls
    synchronize_irq() before vdec_poweroff(), so an IRQ can still come after it:
    https://lore.kernel.org/linux-media/20260713120840.17427-5-linux.amoon@gmail.com/
    This patch is independent of that series, and small enough to go in first.
    Anand, feel free to take it into your series instead.

 drivers/staging/media/meson/vdec/vdec.c | 16 ++++++++++++++++
 drivers/staging/media/meson/vdec/vdec.h |  2 ++
 2 files changed, 18 insertions(+)

diff --git a/drivers/staging/media/meson/vdec/vdec.c b/drivers/staging/media/meson/vdec/vdec.c
index c7c755ea9..1e0c71d4e 100644
--- a/drivers/staging/media/meson/vdec/vdec.c
+++ b/drivers/staging/media/meson/vdec/vdec.c
@@ -119,6 +119,13 @@ static void vdec_poweroff(struct amvdec_session *sess)
 
 	sess->should_stop = 1;
 	vdec_wait_inactive(sess);
+
+	/*
+	 * An IRQ can still come. Its thread would run on what is freed from
+	 * here on: wait for it, and keep the IRQ off until there is no session.
+	 */
+	disable_irq(sess->core->vdec_irq);
+
 	if (codec_ops->drain)
 		codec_ops->drain(sess);
 
@@ -417,6 +424,7 @@ static void vdec_stop_streaming(struct vb2_queue *q)
 		sess->priv = NULL;
 		core->cur_sess = NULL;
 		sess->status = STATUS_STOPPED;
+		enable_irq(core->vdec_irq);
 	}
 
 	if (q->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
@@ -953,6 +961,10 @@ static irqreturn_t vdec_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	/* Raised while the decoder was being stopped */
+	if (!sess)
+		return IRQ_HANDLED;
+
 	sess->last_irq_jiffies = get_jiffies_64();
 
 	return sess->fmt_out->codec_ops->isr(sess);
@@ -963,6 +975,9 @@ static irqreturn_t vdec_threaded_isr(int irq, void *data)
 	struct amvdec_core *core = data;
 	struct amvdec_session *sess = core->cur_sess;
 
+	if (!sess)
+		return IRQ_HANDLED;
+
 	return sess->fmt_out->codec_ops->threaded_isr(sess);
 }
 
@@ -1048,6 +1063,7 @@ static int vdec_probe(struct platform_device *pdev)
 	irq = platform_get_irq_byname(pdev, "vdec");
 	if (irq < 0)
 		return irq;
+	core->vdec_irq = irq;
 
 	ret = devm_request_threaded_irq(core->dev, irq, vdec_isr,
 					vdec_threaded_isr, IRQF_ONESHOT,
diff --git a/drivers/staging/media/meson/vdec/vdec.h b/drivers/staging/media/meson/vdec/vdec.h
index 7a5d8e871..0a00e7572 100644
--- a/drivers/staging/media/meson/vdec/vdec.h
+++ b/drivers/staging/media/meson/vdec/vdec.h
@@ -66,6 +66,7 @@ struct amvdec_session;
  * @v4l2_dev: v4l2 device
  * @cur_sess: current decoding session
  * @lock: video device lock
+ * @vdec_irq: decoder interrupt, off while a session is torn down
  */
 struct amvdec_core {
 	void __iomem *dos_base;
@@ -91,6 +92,7 @@ struct amvdec_core {
 
 	struct amvdec_session *cur_sess;
 	struct mutex lock;
+	int vdec_irq;
 };
 
 /**

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

