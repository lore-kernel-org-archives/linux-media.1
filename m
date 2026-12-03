Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287986;
	b=Vb/L49u5H+KFai9bUfNIklb03l7U73SC+wJDQJ9QWhXuHS3MMhogXxZ7LwmREFACJNyn
	 xfas8D/iae7r2F0usC3sp6czrH3IzU3FSui7MECAIDCQ0YJ6k4RwhSzJ3Jr7F0rDb4DMM
	 2wI/uZciBNlwLt/sfsbLEItukJifknYzuwzQY7ZYEitHPVMCcs8C6Iw+687uvlZ/i9HU1
	 jlAfExHxHYTCRqISPQJl3RqLc5R7XKYztSdsEB1TIe9CHJ8J2aI1mF8Bvmz6t3w5Kq/BR
	 NgM7kb4dvhzjsBvcYrvYm371k6av0x1xmYa1v8c4qHS5NuNRJ189rm9cVaKMqmBqT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
	b=Jo04c6oV1FNrxAev2FyC/PqjutddhyVyRGFOQ9W+9wVXquktP5HCzvIm+RWaTVPyguY1
	 1t5s0j4PnS1lkXiFv0Pcd4CdTTq0SLQN2u2hIMpdqr/PTbILUiQtKxsRUP/AU1qfydgov
	 rmZ4vWr8Um9XrpJz8jkUm/FoQJ1gmAkWJfy8lVGR1U74a0GxQkb/bOn+hDuotynThBJ3Z
	 EpIMD2CR4q9bisN6DeTDv+VUwUQWzewQYFB5ya5KY/aIxJQq9vXdBSLnemUIRRLbWwaFl
	 SKlRnjhWkDdF/y/oQaddKHxuJHwYmXWAHb7+BrUJJc0Zd+xmK2Gjeq3qLonhFbagznw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwrGOx1m;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA72F606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA72F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwrGOx1m
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04e3bf46dso106196015ad.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287985; x=1796892785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
        b=fwrGOx1mSWa9F0jvO0rWJDrFgCSMVJsrb/jVSpR0G0pjrOESvUzjJqAEpXLJxMG1V8
         pK8WRPvrR5trcDNicvqKZn/hgrfR11lPLXnebq5co701B6fx44oo3UA3KFD+XQEYVJuX
         IBL1neqV75dw4JVzyDDDS+gSmYswx9iwM1SAstgigkEwLwxEe07CN6PRF5Ofh0JhoDuV
         Pt5K1EfIXlox48lWZDNlfJczq6xVDGD1/1ylA4IvPvFmhwyHBcqMGXzZZzfFYcWFTIoa
         LvpxH4LXEy34xyF/tWSaWxDi2nc1pyVc7vqQ7Zue7zzJPrl6CcmytxT3QJ41ViiMntMQ
         Xcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287985; x=1796892785;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vKTs5PWfW10Sa6vz6kv3raz1js5ODrnxah8Z/wlmVfg=;
        b=kOiHrH8/m3ZswHaaaGIFmWUYyw28OZqY9hbKYFsCNDiysInCfwJvZVwtcdagEAux6P
         3Ly23ehgfFNu0ZNhBkq4vUDc0PvtlIpkTX45NF76TM4TDUCWaltoqBJssGnxypuEhQF6
         /Lo1lXcUVxlVB6h8SdmMyk1/bZJ9LMdkwWyVYelCklV0pQvINN1OeiXy75RycsP7D35u
         uu47YRZQFd8gQIC6QiVP+iwlIQeYI8Zcws96zPb+7+w7ijwjkvve7OcB+kEqPksYQGYA
         +Du6QPU/3tC1u4F3Xq4SVYOswP1AriyzDDcvG23rjsVEE8dEEwgzLvmVy8JGo6ivv9bN
         dYSg==
X-Gm-Message-State: APuU4Z+T1MJre1/TQTqhG6rEceGXWb8Z1IXgvf6/3KHmCK1f1vo5C8CC
	XC1GHuacGfyKB+BKvMoAGTTf2aIGI9+TqtPnKNNk9hfRymWiveDIpD9l
X-Gm-Gg: AZFdTZcbpk8gcQaUWHS70yzIa7h37NWG+Cf16xWBHdUAEj2TraOoWFUNdWWQluEzUBk
	1GCyfD7oqI2jdv/Ycgk8BKKAc44D8DhxBnS2C7jD6DGCyKwUJHrSUbFMqGPqk6+zNqc4CS7jmxy
	7MkWdrHA1XAWFrSmbLlLwyonLmN+5PvIPmGyPQYeMRVYtFReaOIviYRMurD37IN6d8UTUigrICL
	DMs/U3t7CntfxSA1SE1ZK+6bSUP+QViXJFdXQaP57X4NEv5IRJZgZJy2V5V55nP+Eqr4PGPTdgo
	ckW1xwY+S4L5wkJcGNsjXADMbCA4dibn/tZo9p7UCLynm+THjgxHUcgSh0BKzEZAwxCj/qmhw1F
	HTqtJv9CkZYWZuvG4pDV+QpCgq95yWrHq8CNdeh+BfIjk5yMrc6DEM+27EeVpuUySPYmZvRvQ8d
	qGBCKbMB4rXca3akJO6XRWu0Ah82rPNcFxICDHGZGt3kYCb72hPj3ux/63Vo7OpboM8myatP3q3
	N1jOU+LdyQ9w4muAfXqOanv7k9jr6S/rkqguhjdk1dmE2ooKtQGF1q/myICNlClSKuxXKzlv3bc
	2vXXVdRAfgzYz/HxT9CXBRcE6VpYxO1nWB6UDx5Rf++YVo0gW28222fKOsofPszgcCzfRYD9AJc
	DIOUOw8SRFd6PzJPW5en8uvUJCER0UwIImRSjv6iYjEEMjYA8pWQ3kDNjJ5ZBih5Zj5AacP64tb
	/Bpc98DDQ985dyQSnvwjCwH5U=
X-Received: by 2002:a17:902:cecb:b0:2f0:45a7:5d10 with SMTP id d9443c01a7336-2f045a76530mr475260605ad.8.1796287984933;
        Thu, 03 Dec 2026 00:53:04 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm221464395ad.1.2026.12.03.00.53.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:53:03 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: bttv: stop interrupt and timeout timer before freeing RISC memory
Date: Thu,  3 Dec 2026 16:52:57 +0800
Message-Id: <20261203085257.2392387-1-shunsheng1218@gmail.com>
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

In bttv_remove(), btcx_riscmem_free() frees the main RISC program buffer
and clears btv->main.cpu before free_irq() and timer teardown run.  If
btv->timeout expires (or a shared PCI interrupt enters bttv_irq()) during
that window, bttv_irq_timeout() calls bttv_buffer_activate_video() and
bttv_set_dma(), dereferencing btv->main.cpu after it has been cleared.

Commit bd5b50b329e8 ("media: bttv: fix use after free error due to
btv->timeout timer") added timer synchronization before the final kfree()
of btv, but left both free_irq() and timer teardown after the main RISC
buffer had already been freed.

Move free_irq() and timer_shutdown_sync(&btv->timeout) right after
bttv_unregister_video() so the interrupt handler and watchdog timer are
stopped and cannot rearm before freeing the control handlers and
btv->main.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on v7.4-rc5 (fe6ff8d5d675); applies cleanly on media-committers fixes
and next.

Note on scope: this patch only fixes the IRQ/timer vs btv->main RISC buffer
teardown order inside bttv_remove(); it does not change broader V4L2 open
file-handle lifetime across hot-unplug.

I don't have physical Bt848/Bt878 hardware, so I tested this in QEMU
(x86_64, KASAN + PROVE_LOCKING) with the in-tree bttv.ko bound to QEMU
pci-testdev and a virtual PCI interrupt.  Unbinding while btv->timeout is
armed triggers a NULL pointer dereference in bttv_buffer_activate_video()
from bttv_irq_timeout() on the unmodified driver; with this patch applied,
3 consecutive unbind/rebind cycles and module unload pass with 0 KASAN,
Oops, or lockdep warnings.  Also build-tested on x86_64 and arm64 with W=1
(0 warnings).

AI assistance: Claude and Gemini helped audit the timer/IRQ teardown path,
build the QEMU test harness, and draft the changelog.  I reviewed the driver
code, test logs, and final patch myself.

 drivers/media/pci/bt8xx/bttv-driver.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/bt8xx/bttv-driver.c b/drivers/media/pci/bt8xx/bttv-driver.c
index 8b9ca59f9434f..630dec58985c7 100644
--- a/drivers/media/pci/bt8xx/bttv-driver.c
+++ b/drivers/media/pci/bt8xx/bttv-driver.c
@@ -3484,14 +3484,16 @@ static void bttv_remove(struct pci_dev *pci_dev)
 	/* unregister video4linux */
 	bttv_unregister_video(btv);
 
+	/* stop interrupt and timeout timer before freeing RISC memory */
+	free_irq(btv->c.pci->irq, btv);
+	timer_shutdown_sync(&btv->timeout);
+
 	/* free allocated memory */
 	v4l2_ctrl_handler_free(&btv->ctrl_handler);
 	v4l2_ctrl_handler_free(&btv->radio_ctrl_handler);
 	btcx_riscmem_free(btv->c.pci,&btv->main);
 
 	/* free resources */
-	free_irq(btv->c.pci->irq,btv);
-	timer_delete_sync(&btv->timeout);
 	iounmap(btv->bt848_mmio);
 	release_mem_region(pci_resource_start(btv->c.pci,0),
 			   pci_resource_len(btv->c.pci,0));
-- 
2.34.1

