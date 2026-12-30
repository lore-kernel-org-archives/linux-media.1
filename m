Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653120;
	b=2ntfOvCirJEFo0mu2DzoVDcUwLREaRqTLDLQTnxaB2/JM/QDpAowMFpQsYk/4egqkdts
	 Q+HBzLiN6itGivh4xpvYsg59350IltixcE3QFUeE0ITx+Epc0Y1fJwUe9depbkRmGUAvB
	 i1C5LdwAM0leTHN+gsAv8HWCLxSzmnxP+OpdsGcdirYGWyP75IROtqUnUo1OvX9AmRTFQ
	 akGzUtXZhbWEiLcKt1ghk2dnNla+PlvFg6tOScoLdmpvO0er3SP2WlXpUcdxgRCQgygww
	 WaOljD9qDmanmq0wldsiu+UgMqCyTdK95HQvm7JgsgDo0yyQFVtrX5OqcavSMdMXAMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
	b=WNkeuHXYi7A1BQneQ9R4YTHwL0XhGd3nd7FO39CVbYjW6GNLXSmLXMfeCb56tk4qNJYd
	 /nquw9rRSAKpOyui0gIA389NdBe8k4uReclAE140Vs1zPYLc3x9DvcOvy6cA6NB0AbQ2E
	 VgHBcow4EavZBc7ftDzyDIUbo2sGHn7mTT/xcKqeBBuDhfMaqpe3t2ar8t1C5OWkzbNlx
	 mGz8Oa+AJYPt7vLzvErEWJXEihwtLYSd1cClKhg7/WEft1IaA6JYjKez5gtEQM2L4dQIp
	 AKjB5VybymePUXOlNdZOpfj9Q4PVO/IA/MoG4M9yRHqhV/mxoFXOqpdWI7enPtXZZpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FSOZZsn;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE7A606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 17:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FSOZZsn
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76f7542edso52234365ad.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 09:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653119; x=1799257919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
        b=0FSOZZsn31kPaC/ZM6K6EKz8NgRdk5qTMA/H9f4aSuq14Y58BVuRxANH7PLX0jcCaf
         K/XX/kuFlzlrQH6R13KnqBTAc8Khl1qc96xjmctI6xbOFgh6vHYR6dqcgSKPQ23H/XHP
         kdVdUgp63OxPdnwxS0FVSEcUm6hydqoJS9k/ODNiCbFJv2hKUh1U1u2Z77aEQI6mpqvG
         A9vxwEhrfvzEFkK6yCtZXuKKk7Q5dCIh/7zID5rt6pcgRfLzDjD5b6m1ZIMIUon77fXx
         RcREgywMMuyboY5fA4RRqThutaE5JPz4aIH1i9oebQUQwMs3BycUomsiyXUthCnXhDbX
         4Zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653119; x=1799257919;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c9KBehUOpb23tRJwzoR5wD+XJaGwNMQO71gJXmDL3pY=;
        b=TC2/lnfN/MXBbGQP+7PRRfD3THuuDr48xoHTDx+LR8pNSI97kWsWq8CDrMO2XhM3aB
         Zj8GZl10jfhr4RVGTj0FLNxZnipCIeC1g7xlEseEALJ4myxwTYCubAZCUU4K7w9uj3mA
         jfroOv0qphXzSs13vtcLjyjIXiSRownSABsBaXAKSKQFID1tn3WvEWXBi1xvtRL1SLBF
         MJtRL7Dhcptx79VOEOsnQguamL43/5EXbGR+pYuJITwj/LU3QmYgsPhUtHwYq6f8NVpf
         jyyiEHw6xhniNdEUGqEnpEfYZcPheOpCRGdMBry7vvAHp9HHjzbHU93bcmLlTbtHPpfI
         pT8w==
X-Forwarded-Encrypted: i=1; AL+hErGYs4zpjGRPOz0OPMX7JlE3Kj7gYTxqtJLlqOHr8o2gBYTCfXsif3wyh+1fgANRYxw3k+ucNLyLKwfaMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGfHfAfuHF4XfvMosJ9+dY2oT8gxOVsgdn9KDIY+bqAUNYskU+a
	U7o7N+yrbe1p7QBR5kifIh+no3d6yQMv5GlBd7CieTaePscj5FpZuvMG
X-Gm-Gg: AZFdTZdBX7aBUOnN7cJUZj1IBTU4YcMovWswf7Fa0PMZ3TodC3FNDxgcdZxPMSoscby
	H37ZcksS0LNq5G59AjIEIoJYpmaHPl8WIBYAZ9GgEg7pv1EndvNlJvDNTiy82+JkSPB8RPXqR+4
	TYeTZ5vTnTIrJcPoQNQyiaaDA9s8xQ/5RBNcrpThjMmZ7mJAX1b6cShmg+sTWl/LO+py6LqXzIW
	4u7iNe2qcRJGfwqGsTf+CasBPOMTj/axe8ODuO319rCh7SjvI6JHUlq61KzY26DU7L+lLyhtNFu
	6L7EbfB+ZYDKf66UbZ7LkrZlyRzDArVhgT9Eabho66upBgxvEqWG91O0hn3fAoofkiLM7DlaleE
	X/uizyq1RVAk5UuPDNCLodFja/PKAN79Wxice4IK5H/rOfPYSATj5g15KNLqKrLUQPPnFGFLPZA
	wwWVtJwnvOhGLUpWTN64Yf2T/bwYwMMC2TkBznDoAltR2ttXRTjQICPNh7+BtQ0YTO74M6pVaML
	B9qTmcBqqH7Bm6ZYIHQNk5ME9onq8KIqIpDlC0oYvgZwEoWBDOxaAAmxRHHNvygdGa9iZqNlJuP
	GaYTT1XSA+MuuXPlNr6apSsbUBhu5pUUw2PrNV9Z34WCf200gFQYwhY9
X-Received: by 2002:a17:903:948:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f772320604mr214858185ad.28.1798653119509;
        Wed, 30 Dec 2026 09:51:59 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm236719025ad.73.2026.12.30.09.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:51:59 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Fan Wu <fanwu01@zju.edu.cn>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ti: vpe: unregister video device and free IRQ before freeing stream
Date: Thu, 31 Dec 2026 01:51:55 +0800
Message-ID: <20261230175155.1827064-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

free_stream() calls vip_quiesce_stream() before video_unregister_device()
without holding dev->mutex, and uses video_unregister_device() instead of
vb2_video_unregister_device(). While the video device is still
registered, a concurrent VIDIOC_STREAMON can enter vip_start_streaming(),
re-enabling recovery_work and stream interrupts right before
free_stream() frees the stream. An already active capture stream is also
not stopped by video_unregister_device().

In addition, vip_remove() tears down ports and streams and disables
runtime PM while the devm-managed vip_irq handler remains registered
until devres_release_all() runs after vip_remove() returns.

Free each slice's devm-managed IRQ in vip_remove() before tearing down
its ports, and call vb2_video_unregister_device() before
vip_quiesce_stream() in free_stream() so new opens and ioctls are
blocked and active streaming is stopped first.

This does not cover a file descriptor opened before unbind and closed
after remove returns: stream is freed directly in free_stream(), so
vip_release() can still access freed stream state until stream lifetime
is tied to video_device release.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_VIDEO_TI_VIP=y/m, make W=1, 0 warnings). Reproduced pre-fix
  KASAN slab-use-after-free in vip_overflow_recovery_work and verified
  10/10 clean iterations post-fix in QEMU with a DT-overlay harness;
  not tested on physical hardware.

 drivers/media/platform/ti/vpe/vip.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 4bac34e..c884374 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3165,9 +3165,10 @@ static void free_stream(struct vip_stream *stream)
 
 	dev = stream->port->dev;
 	/*
-	 * Quiesce the IRQ handler and recovery worker, then drop the stream
-	 * from cap_streams[], before releasing stream-owned resources.
+	 * Unregister the video device and stop any active streaming before
+	 * quiescing the stream and releasing stream-owned resources.
 	 */
+	vb2_video_unregister_device(stream->vfd);
 	vip_quiesce_stream(stream);
 	stream->port->cap_streams[stream->stream_id] = NULL;
 
@@ -3179,8 +3180,6 @@ static void free_stream(struct vip_stream *stream)
 		list_del(pos);
 		kfree(buf);
 	}
-
-	video_unregister_device(stream->vfd);
 	vpdma_hwlist_release(dev->shared->vpdma, stream->list_num);
 	kfree(stream);
 }
@@ -3667,6 +3666,7 @@ static void vip_remove(struct platform_device *pdev)
 		if (!dev)
 			continue;
 
+		devm_free_irq(&pdev->dev, dev->irq, dev);
 		free_port(dev->ports[VIP_PORTA]);
 		free_port(dev->ports[VIP_PORTB]);
 	}
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

