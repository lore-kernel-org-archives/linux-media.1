Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287974;
	b=CSZ57URnj3QUadZ83chUO8+nwypx1s7GO5xds/nbjf2//zZCWcv3M1Og237UeEeObXEW
	 zHnbOvukxyQ4syPpNcFs5V9GzM41Bu9kJR62TNZ6/B9+UBxOwIuhzTjPR63+Y2mtiGOCv
	 ZqM+HmqLb6JEubjsFIIaOEwxVTocglUbGak9m5Ul9a/On9SO3XsnncTacvMNMe2g9aAGq
	 PZHS5Xa0Zi8+PKj8qrzf7oqV4IiGtZMG78RXTMwrCd+DMwxqX3UA1ESk0CXcPI84F+fsj
	 qDJmeaorgiqQRRiXXgXmIvMYyodUOzfExI6VEooqD62sPdT8ACGNo3cbrpjzQg/TmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
	b=3J56PD+q3aRyP+KBPrKm9Tw7c8hm+fdX+H2Yf5P7PcdkBCUp0bv1tdcMfIuHYTj3TonZ
	 vJ/HK+uku5wb8F3XtlM8Qm2FrdsWCEj7TjHlV0e2oRWuj4iU1eH8gWQM9iJBDAyq6opXZ
	 xU8x65ybs4/0CbhpNkSMRf6sOMHiGp/OyQuuWYd16B12RgY4a/8XskRb+0EMWMC8m7Aty
	 o7xnU1d3aQqAeyrBlhMo98yLAz7tAhy3H2j2hXTWbc0OyqkHYtspHetm0haxE66JYTVFC
	 qHXqwxxpvoMFEAYnoTevq0kZIRNAhGNActiPfTmF44scUlvk+iLoMGc7sQTDuoY1L6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwN2oR1;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398FC606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 398FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGwN2oR1
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7982594a91.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287973; x=1796892773; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=cGwN2oR19F6lhCJAnwljgyMY9loZQIJ/Ix5BQhfBHPnpDo/bs5fOvAXT3QLxhEKsUB
         nogJo5gMybcjTyoX0iNifYX7Vndck+n4ToL3BpWqFuMF8gknCML9qO90/4bCQaefQicx
         Sb3A+mIOYL9LL3AX4+YS6C1KfYCsg8je7cvODNPAKI1jsoxYtYHINgpUg0b6461yv7hm
         v34Z7dJnfgZGXkZSNshbJS6jbwFPW9SzhvwMWH0cnUZTMXJGdj5AUOTcV2rdvE2j6BM3
         vOefTz7j3BXrGQzbbxTMXhh058eEFoPHFc8b5kGrhLdh048O3ycZTlkXwKomfbZRMzOA
         Il8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287973; x=1796892773;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTSnZ9x1OD8CnEsKPwtxiPRulZM9i9KoHOBQ6ckDNWo=;
        b=D8vdZfOW7LjWOTpqqLYTtGvQSo25lt/U0x4O/uStS76NhIVLHrcvu8oJhEdlpu/K6T
         7zGSoUlgCuKSP8nEYMyEvC4XfKIpNiqlaiXcS4GN8txZEx/yNQb2J8itxnvTUouuesoh
         W6/F9jIr9pbCWGfoditnTP1ShpRUzq/D92bvEkEuqDvqkC3jrAAsxXdQwta14HOKW9d2
         izsIBaVRc7/IEz3bIIne6FPUVoQIsQFmGcA7i0YP7LwCCNIIzgRHxp10xaNpMB7rlXeC
         GCywjZDyBCLvPqNpSLMRjLSCD3NFVF89DaopXjZgS17Q3NBmh0L9bnF47f26EugWkt1M
         67bQ==
X-Forwarded-Encrypted: i=1; AL+hErF5VE12BxG8yE45MuuC5fdZQE/UpZb6XZl0Pdx3QUP8daXgbpGqPmn5uJqBIRiTyYr6v+G/VmwIKAuOqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xtYps5hqpXmd5h3d/4YYG5jQfxylJ9vSM+aMciqCQoDLxY0dJ
	eiy0xIzQJaOAR8bcQWNOM0D2ngtBRSPkgF7VuSBdEh7tuPdWwHgAAOwN
X-Gm-Gg: AZFdTZegkF6D00unTcRmM/YX4jBD8p6CCd/P/lNrqgbUqYPj8sY+lfxYjx3wHRplSGj
	Qp7U0xddFk1hmqq3WLwrrw4H+L1VjMsy1Qu+4MBHf6ftX8HPdqJ3QqZyBx3LvF4CPnbkE+a4Gs2
	bhcUZBsDNfMA2obQ4u/IhvL2FKKEiWhdLduth1Sxr6letrgo3G1o+z7GvNcJuqsI3gWhNpAzcet
	KhzYBXG005CyKgSV2eHEz2ndT1rygeU94syl9YToEMr2OvNzmN+fP9nSZX9ow3v9/K7aJRMy8U/
	EvuWi9iflaG6EidyHD7IoTFEQ/W1tDzkw9ueXcp+8Jxb8xtzsnotpZtxv4nZY27CGCeYHcwgFMn
	Waf+S94WU+pb8CCx4KlN8Ld62psQA33nwY7rRgy9rdyXuDI0IJ7bc12d8inEblOu7sJ3b+DIego
	3DPYjksbFENIefotViv/Dtghrp0YVXUzHWK+xelzg7CyOg2V7aHKjWYVy55hlE31E4oumZdKZVI
	4NFuouWDCRY84nd0alNXcK2Op60XxvmN7yS23GB+urrpZgtjQOp0ptiuqUpGC/m5cgTmijzFuYl
	i/DbBF+3tBajpRjHbCU91Y+WVyotSPIAyQpdm2uY4W6fwxwU3M2SKG+AM/I6zgGFY8rSwtR1uaN
	Z9wTV8uYGOc2kEATaImiEAauA/hU/mwaKPxup3fsESNkWpYPHjrkcoI/7X384k0v/Aelk2HJUk0
	WEy5tBOSOHqK6JR04scOnyqWFGSRKjgoU3XgxDKqw8psJP
X-Received: by 2002:a17:90b:3c07:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b41c9b2529mr43746180a91.13.1796287973306;
        Thu, 03 Dec 2026 00:52:53 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4efb59622sm21046783a91.4.2026.12.03.00.52.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:52:52 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
	Sean Young <sean@mess.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rc: st_rc: stop IRQ and unregister rc_dev before disabling clock
Date: Thu,  3 Dec 2026 16:52:47 +0800
Message-Id: <20261203085247.2392209-1-shunsheng1218@gmail.com>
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

In the original driver from commit 80f93c7b0f45 ("[media] media: st-rc:
Add ST remote control driver"), st_rc_remove() disables rc_dev->sys_clock
before calling rc_unregister_device() and leaves the devm-managed
interrupt handler active until devres teardown runs after remove()
returns.  If userspace still has the RC device open on unbind,
rc_unregister_device() invokes st_rc_close(), which writes IRB_RX_EN and
IRB_RX_INT_EN after sys_clock has already been gated.

Commit dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq
callbacks") later split rc_unregister_device() and rc_free_device() so
drivers could stop their IRQ or URB callbacks before freeing rc_dev, but
only added rc_free_device() at the end of st_rc_remove() without stopping
rc_dev->irq first.  Because st_rc_rx_interrupt() polls the RX FIFO for up
to 10 ms while pushing events to rc_dev->rdev, it can race with both
clock disable and rc_free_device().

Unregister the RC device while sys_clock is still enabled, free and
synchronize rc_dev->irq with devm_free_irq(), disable sys_clock, and then
call rc_free_device(), matching the probe error path.

Fixes: 80f93c7b0f45 ("[media] media: st-rc: Add ST remote control driver")
Fixes: dccc0c3ddf8f ("media: rc: fix race between unregister and urb/irq callbacks")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on media-committers fixes
and next.

I don't have STi hardware, so I tested this in QEMU (x86_64, KASAN +
PROVE_LOCKING) with the in-tree st_rc.ko bound to a platform device using
reserved MMIO, a CCF clk_hw clock, and a virtual IRQ.  Unbinding with
/dev/lirc0 open and st_rc_rx_interrupt() active on another vCPU reproduces
sys_clock turning off while IRB_RX_EN is still set on the unmodified driver;
with this patch applied, concurrent unbind, system suspend/resume (wakeup
enabled and disabled), and rebind all complete with 0 KASAN or lockdep
warnings.  Also build-tested on x86_64 and arm64 with W=1 (0 warnings).

AI assistance: Claude and Gemini helped trace the teardown order, write the
QEMU test module, and draft the commit message.  I reviewed the driver code,
test logs, and final patch myself.

 drivers/media/rc/st_rc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/rc/st_rc.c b/drivers/media/rc/st_rc.c
index 211e06e744130..9274d28f23bcb 100644
--- a/drivers/media/rc/st_rc.c
+++ b/drivers/media/rc/st_rc.c
@@ -201,8 +201,9 @@ static void st_rc_remove(struct platform_device *pdev)
 
 	dev_pm_clear_wake_irq(&pdev->dev);
 	device_init_wakeup(&pdev->dev, false);
-	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_unregister_device(rc_dev->rdev);
+	devm_free_irq(&pdev->dev, rc_dev->irq, rc_dev);
+	clk_disable_unprepare(rc_dev->sys_clock);
 	rc_free_device(rc_dev->rdev);
 }
 
-- 
2.34.1

