Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609380;
	b=bZ7TSHcXepWo+XbvlAsp/gPDBaJdIGNKRJyaLHvjv+QTN5iHrq5hcmoWYXxTWPOahV9s
	 IGOfH7NauHTUOhuKtfW5Xo0d//WqN19/+bx8WTsWdBYx8MMxPLxSPeOKcZ77AvvzTH0Sc
	 4JCOYg2KaTKtJ6IvlIGiuyBuhQgyrTTXVgBplZ1lcbj3PFzGMHZQe0+YmVcOaNLxC4/jH
	 PU6Tggp9vl6kpsILPo3quR/YTX7wnyvm3yYmilqPLgJFMsfqvHYUdSKZm9WR5ouVIdJDe
	 p759HDGNxa0XAfhEBGhCm1pZ/ClGOSQvkPYWiGRhFs1UlGZwljksXTnroFomaBK+hiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
	b=bEzU9Ev5hZruFqVAv7+pyfaw+Z2czY0ZAzZ3fJihC/m66kE3SofwlR30LL1Oj4kBljDn
	 n3qfXZu0AQ3pDf+xYArgdpf6pGt05VoHVwXxMSXbM/jnyc5LZvmZCTdhG5Ww7P2lry4Ct
	 hJ/8YwM+WNBrCpiq1RMpOe4TFvM89nlTfQlgoNFsLgh8ByTR5GDUKXafPDBCSr+uwZHpt
	 jw3uhywj9RrN2nYeDzllJjsZz8p8glMi7FGwXC4C8wZEJBP79vSLh0OPPVzskSEtFArYd
	 NEI2CkCbr9jI+aFFmrMCcOMAZHHADFPrF2qezEtRHiwKOX23slQV36rozksamFnQzCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pUwa/azD";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F38606A321
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 02:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F38606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUwa/azD
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-170135e43c7so7049253c88.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 18:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796609379; x=1797214179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=pUwa/azDsLpZmzsYSoILzMEbGbkL4H9J66WZlhzHWPQHiSh9FFaWU6q6oVXja9xcJo
         f8kXdP/Ri64tI2DTYDZwznjJXLFs6ZVmez2XTr2JO3QFowS9nbBgOao4cFkc4r1pqB2a
         pOxGkmbIPF/gh2PbdxC0hXgGfHjECUHmmuTgcmPt+RrEtJfHZxad/AW0nGA+gUbD8a/B
         XrM3cJvFnfykZSUz7/Aj+c8fLSiiakY2WLNL4q9fAMtZB1TABL9+VvI1KuU6a7VKesA8
         T/0qjoU9p/p7pN0nh5h4ZtdRMj6SmRLdypOoXGbzj+8cZfPiuGWmp+wXGeGqTwW+HhQq
         AwMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796609379; x=1797214179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wZesMm5kslCqfAinubjR1KEKgzaU2Fib70Mnz3HUA0c=;
        b=MxJQ53913Pqznu6mN+jELxlGiHUjyhVxuPbl+F8WWX6FjpdomFKwfnCAWWFjv0dFWj
         oB5qhMKLWcevxRoJ86KWm+sGCPNYUArmq+ReyjgNAdlp1EwZS/S8sVRwEFSiFTVSVONQ
         En7HaxqNdPsm12HMVmPtZgsqa2OohVJ/i65+RJvN9i8OZTY+3MWJpzBrBdWQIQiDTF8z
         1lPjrsIcQIgmb24CxdmIyIApsFq+6GJdEogwuPL1EfDjduNE3QKFlm9CDKQjtWJfZjrm
         Bfv9C6KlDGXt0NmSd81RX1viB11jsIougIsz2TbmWENez/uTB4YpPaRiaoXgGUCzef2k
         fg/g==
X-Gm-Message-State: APuU4Z9sw1wKuduWdpAjP+hCkZ+SEoecw7OFx9MPA+V1D9G/Spz7hW03
	5pySGWfajIVNfwxW/a51vYufpQQ2JG15HZrjTvc5LR5iv/smMSnLmPI/
X-Gm-Gg: AZFdTZeBWceMSpfE8wTmlciGm2s8IzjxyO5GHromMlfMM6d3VrAAfnwSEJFn4qZEt9c
	YKax9EQMCp07LiIQ+x4UGqtUWwHPahNa32npLYPWBt7G/ZXaf0nYNohFubdg+ETr9XHbOAKBtca
	t5Z9YHo/OqncE01g16l9NooS/9Uor//XQpw/mjMT5tURw1dNWvh9qB+kH9N+BHoEqhTzAV1UOk+
	zwleFR+B8Y8Ihop2sG4KwKIP0Tt5nnPigud1euZNlD0PS/+9ShdZOMnjMj4x6t9BRPul7TtW0Uj
	WNqqDYlgbGED/JJEDHtOT0LvIpEFU2+fwpIYHK6672YPm2vPUp79OfbXZPXfMjbt4DMTkIqsiTV
	IdVFAmZ+VZOo8SPA87RRS6z/WuMCX02FJUWotBYOIFKYDIOZtW0UJmwxnRSkfZIUBVZb5Sfdeqx
	Iq8mtoFt1uxwdbR4XtwsWJ7JZNFvA5i2haVvdHH4zT1PNdCbWoJZzA+SCZvtxIVZo8RCFXDCOsG
	eswQxxCCHIKHg0G1q2E/hwdKHGvc71vYTP8zmjbzCXxCWlfqst52ZFXBVJ8CLJ1GLBfDlrh6AKl
	pNNaVDRX9X5E83fIagSoaW/SA3/8oTVZLvFbJw8nXjzT4z3tdDU/HoBY0Tu1
X-Received: by 2002:a05:7023:e62:10b0:1b5:d170:5d37 with SMTP id a92af1059eb24-1b5d70e0832mr9631958c88.14.1796609378600;
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
Received: from dell (133-32-177-1.west.xps.vectant.ne.jp. [133.32.177.1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm30699357c88.1.2026.12.06.18.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:09:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo@jmondi.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: renesas: ceu: fix IRQ use-after-free in ceu_probe() and ceu_remove()
Date: Mon,  7 Dec 2026 10:09:31 +0800
Message-ID: <20261207020931.3094639-1-0xbeac@gmail.com>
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

ceu_probe() allocates struct ceu_device with kzalloc_obj() and registers
ceu_irq() via devm_request_irq() with dev_id pointing to ceudev.

Because device-managed IRQ resources are released by devres_release_all()
only after the driver probe() or remove() callback returns, freeing ceudev
before returning leaves ceu_irq() registered with a dangling pointer:

1. On probe failure after devm_request_irq() (for example missing OF/pdata
   endpoints or v4l2 registration failure), error_free_ceudev calls
   kfree(ceudev) before ceu_probe() returns.
2. In ceu_remove(), video_unregister_device(&ceudev->vdev) may drop the
   last reference (when the video device was registered after async
   notifier completion and no file handle is open) and synchronously
   free ceudev in ceu_vdev_release() before ceu_remove() returns.

Any interrupt arriving in that window triggers a use-after-free in
ceu_irq():

  BUG: KASAN: slab-use-after-free in ceu_irq
  Read of size 8
  Call Trace:
   ceu_irq
   __handle_irq_event_percpu
   handle_irq_event
   handle_simple_irq

Store the IRQ number in ceudev->irq, switch to request_irq(), and call
free_irq(ceudev->irq, ceudev) before kfree(ceudev) in ceu_probe()'s error
path and before video_unregister_device() in ceu_remove().

Fixes: 32e5a70dc8f4 ("media: platform: Add Renesas CEU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Found by code review; not tested on CEU hardware.
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with
CONFIG_KASAN=y firing a simulated IRQ on ceu_probe() error return:
pre-fix triggered slab-use-after-free in ceu_irq(); post-fix passed 10
iterations with 0 errors or warnings.
 drivers/media/platform/renesas/renesas-ceu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/renesas-ceu.c b/drivers/media/platform/renesas/renesas-ceu.c
index 28c2e6a01..8a7aba792 100644
--- a/drivers/media/platform/renesas/renesas-ceu.c
+++ b/drivers/media/platform/renesas/renesas-ceu.c
@@ -178,6 +178,7 @@ struct ceu_device {
 	struct ceu_subdev	*sd;
 	unsigned int		sd_index;
 	unsigned int		num_sd;
+	unsigned int		irq;
 
 	/* platform specific mask with all IRQ sources flagged */
 	u32			irq_mask;
@@ -1637,9 +1638,9 @@ static int ceu_probe(struct platform_device *pdev)
 	if (ret < 0)
 		goto error_free_ceudev;
 	irq = ret;
+	ceudev->irq = irq;
 
-	ret = devm_request_irq(dev, irq, ceu_irq,
-			       0, dev_name(dev), ceudev);
+	ret = request_irq(irq, ceu_irq, 0, dev_name(dev), ceudev);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to request CEU interrupt.\n");
 		goto error_free_ceudev;
@@ -1687,6 +1688,7 @@ static int ceu_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 error_pm_disable:
 	pm_runtime_disable(dev);
+	free_irq(ceudev->irq, ceudev);
 error_free_ceudev:
 	kfree(ceudev);
 
@@ -1705,6 +1707,8 @@ static void ceu_remove(struct platform_device *pdev)
 
 	v4l2_device_unregister(&ceudev->v4l2_dev);
 
+	free_irq(ceudev->irq, ceudev);
+
 	video_unregister_device(&ceudev->vdev);
 }
 
-- 
2.53.0

