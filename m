Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200123;
	b=wPjh+3LgDRu7ZYLAKnii6ugaeCHz2qNibHPaG6NmOGcpM3chvHhsyQpOIeryRnCSw4nx
	 KLcAoaxIKAutQ3SUVW6/1Yc+HdljOuzaVEdpM9TmRN2h2AFMNpdWV1v6C8YjpqvWq9GyZ
	 JaQ50kRd8FKCtGOjD6LeG+Ll+tueYHMmEvo5JT3IYDP7fN84Dpi3XaZ42G9jYEKOlkmpR
	 qZLBulg3tvFMazJBN8Ah4eEjYgbS0FD+pi5atWrQ7HrfgCtGa5VbcCp6SPnBnluUwiSEV
	 l/MedkKbknOWIMc64BTRBGq+YX3/7KbXB/uVf+xw+U4FodXdYflTxUkrT5/OEqq67+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
	b=VWToiOZXpavaNIMk5KmDXH3ZzRvPPYKtQ/+6+NTS6XwNr8eDNR8ymZmPvGKzM0TIv+Cj
	 dXYkVLHBFKHkvkDOgrLzq7eo4J2BF42zkJ6BdJOOjLUXnVBT0RGSr+VC07CG/G6NgFC54
	 rsjoiT881iqv2m8Bsa+fkxh0ODXLuBsD3HF3IHQ7w1uESh3Wj2aQdVGxrKW9L4JEOkNyX
	 MBLIW7KeZa+bgltxwfNIh7lIWoKoJTgZC2jGrNFgmEn7axnXQ4Hfe3fOS83jVjVZFgsnk
	 bnJfOwsfUIf0rV0+4nxOODUPSLOUxweNBGCpp60FaCWFd8x7z+q6asrVcDOEVWtiTnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2NoFX0V;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834E4606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 08:28:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R2NoFX0V
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-18818daa3e7so6376513c88.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 00:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200122; x=1796804922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
        b=R2NoFX0VjTvvcgOtvmulUY26f69ubw82YJTBjNbLxAjkieEu4kFCBZVJhTZNzaM5Pt
         /cFCYekP5N5HpQXkppn29ZvI95Db6Rta5RkmlwEImS99HW0kqTkf4gFeAkmkOoHP4mG3
         5JsIqSQcevKXIKzp+m7rN6mjcsMLLVY5gnIAKTw6Lp+5r9KYEpBq9UF18Xu82XZgMDVH
         kQ9Aus9DmZLwVoiLFP5UB9PhPGIKoNGr18wmCU4TrUfSgcxAxAcMIkXo67Zjf/J9QOeK
         0mi6EC0NpDcgTC4uEbvdv/KzFdo4vb5rYRHWsGtSSQI4n2ovid4JZMSESF1NfHaxpwIk
         dkQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200122; x=1796804922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0lOd/zXtmwxmXPIxqcom/LrJ1q7nngk5EaDwWrs/238=;
        b=u8ypDj3V7/8QNKRRy06Me4udwHRRoPv1SOepDXD5QqB0SP+pMT/+/h9wovy2Acvson
         3RGOswXjQSEbz+PN17cYySBRINeyZzIVa9rlqt1vuFmhiYXakVPOkO6a5nIcdkCZaqdv
         mqmBo8cORZFU6l5K9ktafjfP67+e2HEfRJJ6SHTXSB995dl+fItS/8AN1wPBfcSSkMor
         AuME0fTpFO0mgbovLjxcvax3Eibm0uJKf9KezNgbP3vODYzt600E0texjthQ2oscEc6s
         qNJSoZcVgNdpODDJ3nzhK75Ugyuk0CzKzeh+g00Mwr8os9Tfbo4kZC2kkeWs44n9SzdM
         BLmA==
X-Forwarded-Encrypted: i=1; AL+hErF2h0jqXG3ohV2EKe7ZxH0GdyE3vwR48QDoIvxePbwcta9XoyJGYzuo0ssF1rWhkoVjRXlRJYDwpcMhfA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+GnhozpSqsWCEL8VEvopDXbygsrRpT2I9TlVLmIq/9BPqvSils
	TepCVYWzj7nWgGlkJTvc6IZRaBj7WhXHhubWqyv6HD2MylsBrnfs5Kw2
X-Gm-Gg: AZFdTZew5m+z2K5FXynyuGpLtD/9+ee73Mm58MdwfGMQC57VwIDfV3CgVzd1WwKBEFM
	4oW4XDl9aXhpvrN3gTWbeb+D1Q18oifT0blkRr/ygAYG9/ay2ZeVTHMFxu94J6LdbBSp0Ut1XUE
	cJ5xH6EZmrXgvE9CLUOfMb/ehQARf9m66FAz3nUj8lZmfZ25HY0O+pdPOt8k4Oaiv6q8wiNVALW
	TZu3KMuy/WKZCRXzW89C9QTAOcGZdL29jQJqlR3p2D7Ulc5JMpWZZcBxNJwjBSxHf1tLARZFFIK
	U3JBgsw3XzDADCGjQA7lxlW/OLJEdOUx00JiR3fZTqX/deM/GwPpkVyL3i/imYxWwImj0yHStuW
	jk5rT/rhYZgzmUBP6QkJYVih7Q5MLzhLFjSaOJt411Wo/+2DkzzElwNyZ30CeuQyYjpEmU2xN8t
	s0H5VMQk+ZUfsfigqfiEHoToIvlhYQyYFhT4lz8J+FT6CCXYfRDVPskN6YiQJe41L8aMZ9xDVg+
	AJJA2ZwBAGWThVTwdj0klGqIioI3PVB0MkzHaMOwczm7FpTkdnRHBK8TfWFQkVNgnmSBupNkqzq
	4CvTr3MQ9raMwaF7anzliAXkS+4WAJZKbT3EcZQ2KltlDbul4v6C9+ij//5bCRo0
X-Received: by 2002:a05:701b:4503:10b0:1b5:1a15:5d18 with SMTP id a92af1059eb24-1b5524d74aamr37061262c88.14.1796200122331;
        Wed, 02 Dec 2026 00:28:42 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm83386882c88.11.2026.12.02.00.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:28:41 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Michael Tretter <m.tretter@pengutronix.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] media: coda: link to the VDOA to fix use-after-free on unbind
Date: Wed,  2 Dec 2026 17:28:34 +0900
Message-Id: <20261202082834.3764337-1-ragaprasanth@gmail.com>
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

coda keeps a pointer to the VDOA driver data from probe, but nothing
keeps the VDOA bound. After the VDOA is unbound, its devres data is
freed, and the next open of a coda video node uses it. On the i.MX6Q
SABRE-SD:

  echo 21e4000.vdoa > /sys/bus/platform/drivers/imx-vdoa/unbind
  : < /dev/video10

  BUG: KASAN: slab-use-after-free in vdoa_context_create+0x34/0xbc
  Read of size 4 at addr c9bd9448

Add a device link from coda to the VDOA, so unbinding the VDOA unbinds
coda first.

Fixes: e7f3c5481035 ("[media] coda: use VDOA for un-tiling custom macroblock format")

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
and coda binds again after the VDOA is bound again.
Suspend to RAM and resume still work.

I used an AI assistant (Claude) to find this and write the change.

 drivers/media/platform/chips-media/coda/coda-common.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/drivers/media/platform/chips-media/coda/coda-common.c
index be37ea568..48c18533e 100644
--- a/drivers/media/platform/chips-media/coda/coda-common.c
+++ b/drivers/media/platform/chips-media/coda/coda-common.c
@@ -396,7 +396,7 @@ const char *coda_product_name(int product)
 	}
 }
 
-static struct vdoa_data *coda_get_vdoa_data(void)
+static struct vdoa_data *coda_get_vdoa_data(struct device *dev)
 {
 	struct device_node *vdoa_node;
 	struct platform_device *vdoa_pdev;
@@ -411,8 +411,13 @@ static struct vdoa_data *coda_get_vdoa_data(void)
 		goto out;
 
 	vdoa_data = platform_get_drvdata(vdoa_pdev);
-	if (!vdoa_data)
+	if (!vdoa_data) {
 		vdoa_data = ERR_PTR(-EPROBE_DEFER);
+	} else if (!device_link_add(dev, &vdoa_pdev->dev,
+				    DL_FLAG_AUTOREMOVE_CONSUMER)) {
+		dev_warn(dev, "failed to link to VDOA, not using it\n");
+		vdoa_data = NULL;
+	}
 
 	put_device(&vdoa_pdev->dev);
 out:
@@ -3220,7 +3225,7 @@ static int coda_probe(struct platform_device *pdev)
 	dev->iram_pool = pool;
 
 	/* Get vdoa_data if supported by the platform */
-	dev->vdoa = coda_get_vdoa_data();
+	dev->vdoa = coda_get_vdoa_data(&pdev->dev);
 	if (PTR_ERR(dev->vdoa) == -EPROBE_DEFER)
 		return -EPROBE_DEFER;
 
-- 
2.34.1

