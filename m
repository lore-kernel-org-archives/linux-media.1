Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299213;
	b=unne75GY/PYVA8vt8WeH2sBJvK/lhDL5TQZpflqJuo0w5gNSSWmuhX7ZdhNUs2/hdUZa
	 N73ITCdFNWXg/wPTEDa56pxTlVRkUoTFNDXo/pIIJsuFij89fhCgVtAmwGOIrJNtmFDdU
	 TM+6+tnBizVkPLcSndh1BiT6TxFlUGYfJSxOHhA4CvYj7p9TFGkB6IzGOS2g+H4KdLijT
	 cTPnJcXT0bsfcOq87kpBWH+VcXi/WaIs8Cy8rDLfPkpedYziV3e0K3TsTh9pIhTnMb0t5
	 A8W8psMi48XVbAe38gBND9//Cgqrvs3wDcCFF+1np7AbIh4ynQg/vLzX2ITEM2Cdl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299213;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=cEuDFNjVK22WaFhHE/C9iLSaPSmSBisaalGMJzlbWEc=;
	b=i2whE2h12YL0C26haLmE+Vat2mp4DBH7+08fFH7CT56lQv2ZclKd13oNORFdumqfcjLu
	 Y+Ge0zlHrRgojGO8cgZnTKNhQ7Lpk1dd/ECop3RdZ7He29ujCYN1BYaNBHq9cBjYFBEzV
	 64J9ZixHXe718jE1ng/IyqBNIO7XzrJEPy4xdWXHL1ovhIIN9oDn2f75KEnJH/Vx7h7IU
	 lAymRRpfBlTbua/nfI8zHsjk38jrTwRKZbYdxRqFS9Ees+EZ9rrV/sv35FQtK++pb3q6Q
	 d6yEY1i+ygkcxVbp+IXwNX/PFW2uO7RxwfW5av6jtMSUY+fzFcMlCFNhH5OpBJ13Vcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QbkaJCE2;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEB4606A32F
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QbkaJCE2
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe41c9;
	Thu, 3 Dec 2026 20:00:08 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: maintainers@bluecherrydvr.com,
	ismael@iodev.co.uk,
	mchehab@kernel.org
Cc: ribalda@chromium.org,
	hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	laurent.pinchart@ideasonboard.com,
	sakari.ailus@linux.intel.com
Subject: [PATCH 1/2] media: solo6x10: Fix potential use-after-free of IRQ data
Date: Thu,  3 Dec 2026 20:00:04 +0800
Message-ID: <20261203120005.2319481-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
References: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23bc6b5b503a1kunm3d636b225cf9af
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkIYVhgfTU5IH05PShpISFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QbkaJCE22Lbtoeyby1DhodOkDE1XF1eY/bHiZ3WXda31Wcjk8NRZUeEJW6RxJeiV1t2KBxKvFZ1hf4ck1teiGEW37lkECvoJVMj0BWbu/esZDqh3qnUgP9TyE7D6Y8FxRXmKNZLDXRM0pk+Pus2T3JnOtFt52Ux7VV7jpoEdItM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=cEuDFNjVK22WaFhHE/C9iLSaPSmSBisaalGMJzlbWEc=;
	h=date:mime-version:subject:message-id:from;

free_solo_dev() destroys the subdevices and frees solo_dev before
the managed shared IRQ is released. Another device on the IRQ line
can still invoke solo_isr() with that freed state.

Mask and release a successfully requested IRQ before destroying its
state. Track successful registration to keep early probe failures safe.

Fixes: cfe22d41ee6a ("media: solo6x10: Use devm functions")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/media/pci/solo6x10/solo6x10-core.c | 7 +++++++
 drivers/media/pci/solo6x10/solo6x10.h      | 1 +
 2 files changed, 8 insertions(+)

diff --git a/drivers/media/pci/solo6x10/solo6x10-core.c b/drivers/media/pci/solo6x10/solo6x10-core.c
index 282c2c87151f..c6ad214a3026 100644
--- a/drivers/media/pci/solo6x10/solo6x10-core.c
+++ b/drivers/media/pci/solo6x10/solo6x10-core.c
@@ -131,6 +131,11 @@ static void free_solo_dev(struct solo_dev *solo_dev)
 	if (solo_dev->dev.parent)
 		device_unregister(&solo_dev->dev);
 
+	if (solo_dev->irq_requested) {
+		solo_irq_off(solo_dev, ~0);
+		devm_free_irq(&pdev->dev, pdev->irq, solo_dev);
+	}
+
 	if (solo_dev->reg_base) {
 		/* Bring down the sub-devices first */
 		solo_g723_exit(solo_dev);
@@ -548,6 +553,8 @@ static int solo_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		goto fail_probe;
 
+	solo_dev->irq_requested = true;
+
 	/* Handle this from the start */
 	solo_irq_on(solo_dev, SOLO_IRQ_PCI_ERR);
 
diff --git a/drivers/media/pci/solo6x10/solo6x10.h b/drivers/media/pci/solo6x10/solo6x10.h
index 126f6fb7b755..17aca36651a7 100644
--- a/drivers/media/pci/solo6x10/solo6x10.h
+++ b/drivers/media/pci/solo6x10/solo6x10.h
@@ -189,6 +189,7 @@ struct solo_dev {
 	int			nr_chans;
 	int			nr_ext;
 	u32			irq_mask;
+	bool			irq_requested;
 	u32			motion_mask;
 	struct v4l2_device	v4l2_dev;
 #ifdef CONFIG_GPIOLIB
-- 
2.43.0

