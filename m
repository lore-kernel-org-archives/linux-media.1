Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354323;
	b=mzuCCB5toJDcRkpQH/RpSMrCJir/QTtNoIFSuQjn75Ynl8EGx7GHZfVRNuxkFO86lAbp
	 HyZLGl0DGSrp+ICHVpQ+ocFW9Rv/0RmvK8sc5Tt86UfGS/HD3yZyaY85ki6XIYmUasbSK
	 mBKF84cTQKTjamDd9XWbgzHmma/VNWdWjQIJ5pHF4MOTevCqVZ9Fxw668z/e56gDalxIn
	 ITEQfB/d+5UMG9LXDvqg7FgqslzWByj8CgBcieR1aVlyVzd8YJU3xD3BiycUydAWKLfWk
	 gPM+wpAHFvE9DNLSpKg5ysxvnetdWV/E23SsH64da6tlhcN8odnCOhuACcsWEO+QfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354323;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1VrU9Lv8uHCkU4SjmYfzBj0Ozd+hNPzqr3ZSxZ8kIu8=;
	b=3tEtmvi67bMVGbFScOHj04M3vGQaF6ppTnCGmMP+oGljjsCANOsOwRrKSZQKFZhpIUFz
	 bBHzfKxyCjMchQghc+K31jJLXHzWfeu1gljIxousVglBPCk2jbRP5VxxAB80t0TcqSn0m
	 cC2lzDR7oJbkfCrskIC+tCzDott4x7bJbyMsFtcsp8hXFsrQKj/KzcVYnTbQ71ZT+XOru
	 EMZDCtGd686tWBQyIRE5GBW6EozR4OoQTW6j6ovz5k+gz8N5ZYFsTm6E/wnoeLDytvmvv
	 vFpbGkLfQvxyLYj/St4OgZaIGhZLSjQHTqlf2z+Nz9BFuc/k4qA7tqz9HTwxv0bX6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKTJZJUN;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBDE606A333
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 03:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBDE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OKTJZJUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1V
	rU9Lv8uHCkU4SjmYfzBj0Ozd+hNPzqr3ZSxZ8kIu8=; b=OKTJZJUNNB+xriHfSu
	NdGZclQtfj3MpW0Jo4wAhayS+M5GadxtHHtG7k/LyOr7PXeSW86jKBkN8BBrR6Tx
	fS1cOxnxutjGbQciK4EED+u5KgbEDVw3D9I0dws7bi3AAtvksvwW00IfnFi/sDKA
	Cl952iH0sn8O5spp1asluz7T0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3_1T1MBJrmECdJw--.9919S2;
	Fri, 04 Dec 2026 11:18:14 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: mchehab@kernel.org,
	mkrufky@linuxtv.org,
	brad@nextdimension.cc
Cc: linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: em28xx: Fix secondary device resource leaks on probe failure
Date: Fri,  4 Dec 2026 11:18:12 +0800
Message-Id: <20261204031812.1386328-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PigvCgD3_1T1MBJrmECdJw--.9919S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtFyrGrWUGw1kZF4fuFW8Crg_yoWDKFX_Cw
	4Du39rXr18A3s5AwnxWryFvrWSkrn2qrn7XF1ftas5JryUuFW29a1DZr4SgwsrXayUZw15
	WryDtFnrWrn3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRWUDJUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7RaoF2sSMPbkswAA3s

em28xx_duplicate_dev() allocates a secondary device and reserves
a device number. If the subsequent em28xx_init_dev() call fails,
the probe error path releases only the primary device, leaking
the secondary device. Fix this by releasing the secondary device
and its device number on error path.

Fixes: be7fd3c3a8c5 ("media: em28xx: Hauppauge DualHD second tuner functionality")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/usb/em28xx/em28xx-cards.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
index 1d4f30cba8de..f6c86690be9c 100644
--- a/drivers/media/usb/em28xx/em28xx-cards.c
+++ b/drivers/media/usb/em28xx/em28xx-cards.c
@@ -4447,6 +4447,10 @@ static int em28xx_usb_probe(struct usb_interface *intf,
 	return 0;
 
 err_free:
+	if (dev->dev_next) {
+		clear_bit(dev->dev_next->devno, em28xx_devused);
+		kfree(dev->dev_next);
+	}
 	kfree(dev->alt_max_pkt_size_isoc);
 	kfree(dev);
 
-- 
2.25.1

