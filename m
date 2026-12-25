Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.76.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229501;
	b=WjbJwjk2xSjdgueUs0F5QQuzcleXA9XNNnbORHAGNhKN+a3cQDSlntwhW+SRInRZE1is
	 /7rQl4k476bBmq6BQ0uq7ZZMJUvfFbbzTGjc2J3HyWaHR0HZz2djafXh6Ico5bGxDl3xI
	 WrPKjS01vl9U8nvyeCvwQ+jIXzXLoEnEMclSkBAEq5eEwEypJW5EgEp2qzOlOeutxVehB
	 lGp1Y+UP/8iXmyL/ZPXuEEmGRajQzIettx8t0tGsCPGgjFb5fxVruihd72e614ldbjISM
	 URRVQTJXq0mNbR6ImmfQh/MIWH0+tjafIgNmzcmUgPL7i1FNu1hTwL7GSgtqD+ZvPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mHCp2imTbOK8euvwV+LBpaGD5UAcg3w2EZC+LcTE7ZU=;
	b=kP0BDZTLUXSRCoTEb0mxwm+3dwmGCgrnYqP3ADLzxSDa+kkYf+jv8jgrwk/ZhabVVLGg
	 5a7AW7lhFup34Y+4JNjStfrPq9Va/4Z9R1iKVopw4ZuBJhV3REPwFrzC6cYLYhdjCXpWr
	 xDwlluhNQfOIhWrdNMYg324RGj4ZX8eAecOiBm7Y+x4ujHZAPKaQN6UsaVrpGqe2QctLc
	 /hmWctlpExhDCZzJ5sJtqbbdRdZwk7aL46y2AG+09uxbNPGP2cJH6EClhpmwDWQwUf20p
	 /i1QjaFGO9PUboEe7ctO7eyei7CRv59hubuaaPC37VqPr8un1i5baXM6VTdTIuxSDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=kCPY3qp0;
	arc=none smtp.remote-ip=77.75.76.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.76.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC55606A31A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 20:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=kCPY3qp0
Received: from email.seznam.cz
	by smtpc-mxd-6d8fb8bb44-lmf29
	(smtpc-mxd-6d8fb8bb44-lmf29 [2a02:598:96:8a00::1200:713])
	id 2a929baf92fdb620286c0133;
	Fri, 25 Dec 2026 21:11:21 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1798229481; bh=mHCp2imTbOK8euvwV+LBpaGD5UAcg3w2EZC+LcTE7ZU=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=kCPY3qp00Z5cylVulVnTyPGIjmQ70zIF/WUWVIqYbICQ5X7I6wLh95L2Y/r4PwvaF
	 SNnm71UhfW27ppYZEfV02eePSstLGch355QO7cyRl9ptR8u0/r0ZoN3TOT1YHkKVwg
	 XQjx52vcrT2Vu9FF9jCooLQv9P7RVn6sW1hux0qiaVvxOheOl4MEP4bqKz9h4G7Usl
	 ct8zrgLbDl7Lf9s+SVM89HJ3hA24qCg1WpAisVwz/HoC55kV2WooSD0Oa3xk5Ej+x6
	 cU8Kkmdb2nPFrrceIX/rRz5B3HJ7xRzZjdrgpHA3RDvWB8qPZNEllpwEGeI/m7Jwex
	 wog3oSI2sgY6w==
Received: from archlinux.localdomain ([88.146.244.229])
	by smtpd-relay-5dfd47847-4q7c5 (szn-email-smtpd/2.1.9) with ESMTPSA
	id 737d0908-bedf-441a-a5c4-e0ae692d6e5d;
	Fri, 25 Dec 2026 21:11:19 +0100
From: =?UTF-8?q?Vojt=C4=9Bch=20Kr=C3=A1tk=C3=BD?= <vo.kratky@seznam.cz>
To: gregkh@linuxfoundation.org,
	sakari.ailus@linux.intel.com
Cc: mchehab@kernel.org,
	linux-staging@lists.linux.dev,
	linux-media@vger.kernel.org,
	=?UTF-8?q?Vojt=C4=9Bch=20Kr=C3=A1tk=C3=BD?= <vo.kratky@seznam.cz>
Subject: [PATCH] staging: media: ipu3: Use dev_err_probe() in imgu_pci_probe()
Date: Fri, 25 Dec 2026 21:11:12 +0100
Message-ID: <20261225201112.12795-1-vo.kratky@seznam.cz>
X-Mailer: git-send-email 2.56.1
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

Use dev_err_probe() instead of dev_err() for error reporting in
imgu_pci_probe() to simplify the error paths and standardize output.

In the dma_coerce_mask_and_coherent() failure path, preserve the
returned error code instead of overriding it with -ENODEV.

Signed-off-by: Vojtěch Krátký <vo.kratky@seznam.cz>
---
 drivers/staging/media/ipu3/ipu3.c | 41 ++++++++++++++-----------------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/drivers/staging/media/ipu3/ipu3.c b/drivers/staging/media/ipu3/ipu3.c
index 8f8817c83f15..f8ad1dfabbbe 100644
--- a/drivers/staging/media/ipu3/ipu3.c
+++ b/drivers/staging/media/ipu3/ipu3.c
@@ -629,10 +629,9 @@ static int imgu_pci_probe(struct pci_dev *pci_dev,
 	imgu->pci_dev = pci_dev;
 
 	r = pcim_enable_device(pci_dev);
-	if (r) {
-		dev_err(&pci_dev->dev, "failed to enable device (%d)\n", r);
-		return r;
-	}
+	if (r)
+		return dev_err_probe(&pci_dev->dev, r,
+				     "failed to enable device");
 
 	dev_info(&pci_dev->dev, "device 0x%x (rev: 0x%x)\n",
 		 pci_dev->device, pci_dev->revision);
@@ -641,10 +640,10 @@ static int imgu_pci_probe(struct pci_dev *pci_dev,
 	phys_len = pci_resource_len(pci_dev, IMGU_PCI_BAR);
 
 	r = pcim_iomap_regions(pci_dev, 1 << IMGU_PCI_BAR, pci_name(pci_dev));
-	if (r) {
-		dev_err(&pci_dev->dev, "failed to remap I/O memory (%d)\n", r);
-		return r;
-	}
+	if (r)
+		return dev_err_probe(&pci_dev->dev, r,
+				     "failed to remap I/O memory");
+
 	dev_info(&pci_dev->dev, "physical base address %pap, %lu bytes\n",
 		 &phys, phys_len);
 
@@ -661,10 +660,9 @@ static int imgu_pci_probe(struct pci_dev *pci_dev,
 	pci_set_master(pci_dev);
 
 	r = dma_coerce_mask_and_coherent(&pci_dev->dev, IMGU_DMA_MASK);
-	if (r) {
-		dev_err(&pci_dev->dev, "failed to set DMA mask (%d)\n", r);
-		return -ENODEV;
-	}
+	if (r)
+		return dev_err_probe(&pci_dev->dev, r,
+				     "failed to set DMA mask");
 
 	r = imgu_pci_config_setup(pci_dev);
 	if (r)
@@ -677,37 +675,36 @@ static int imgu_pci_probe(struct pci_dev *pci_dev,
 
 	r = imgu_css_set_powerup(&pci_dev->dev, imgu->base, 200);
 	if (r) {
-		dev_err(&pci_dev->dev,
-			"failed to power up CSS (%d)\n", r);
+		dev_err_probe(&pci_dev->dev, r,
+			      "failed to power up CSS");
 		goto out_mutex_destroy;
 	}
 
 	imgu->mmu = imgu_mmu_init(&pci_dev->dev, imgu->base);
 	if (IS_ERR(imgu->mmu)) {
-		r = PTR_ERR(imgu->mmu);
-		dev_err(&pci_dev->dev, "failed to initialize MMU (%d)\n", r);
+		r = dev_err_probe(&pci_dev->dev, PTR_ERR(imgu->mmu),
+				  "failed to initialize MMU");
 		goto out_css_powerdown;
 	}
 
 	r = imgu_dmamap_init(imgu);
 	if (r) {
-		dev_err(&pci_dev->dev,
-			"failed to initialize DMA mapping (%d)\n", r);
+		dev_err_probe(&pci_dev->dev, r,
+			      "failed to initialize DMA mapping");
 		goto out_mmu_exit;
 	}
 
 	/* ISP programming */
 	r = imgu_css_init(&pci_dev->dev, &imgu->css, imgu->base, phys_len);
 	if (r) {
-		dev_err(&pci_dev->dev, "failed to initialize CSS (%d)\n", r);
+		dev_err_probe(&pci_dev->dev, r, "failed to initialize CSS");
 		goto out_dmamap_exit;
 	}
 
 	/* v4l2 sub-device registration */
 	r = imgu_video_nodes_init(imgu);
 	if (r) {
-		dev_err(&pci_dev->dev, "failed to create V4L2 devices (%d)\n",
-			r);
+		dev_err_probe(&pci_dev->dev, r, "failed to create V4L2 devices");
 		goto out_css_cleanup;
 	}
 
@@ -715,7 +712,7 @@ static int imgu_pci_probe(struct pci_dev *pci_dev,
 				      imgu_isr, imgu_isr_threaded,
 				      IRQF_SHARED, IMGU_NAME, imgu);
 	if (r) {
-		dev_err(&pci_dev->dev, "failed to request IRQ (%d)\n", r);
+		dev_err_probe(&pci_dev->dev, r, "failed to request IRQ");
 		goto out_video_exit;
 	}
 
-- 
2.56.1

