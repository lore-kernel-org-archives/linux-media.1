Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344119;
	b=bcz3lNqQ6x8WQEu/n+RV4el5Qfx+ZEdzgAgNG5rsmRgMuUCZl4cjN0nNp460vu0+U5t6
	 rserUtE0NvEJiEJS2hTGYS5sXF8gs2DIehC4mYufbYTxn/hcMZCz92DHSJufDTKXTBxgU
	 PnjgN/EEfSDDOxBaZ0TJMC7lqdqh0ari63DzfMPLnhzh5x3CMtHN/Md1JaY1Axy7xCnIA
	 lcIEqncl3VRO3yoqnylSrrsWM8gpcNJ1Xbl17R/j9++DjNVlL4sZPow2PpBn6KFWaoboA
	 3eJxQ3J8fETEsOlBi5mrDlR9DjRlUA4odQGQewJom6PGUHTYI7A82Hzo5p3szLY8hEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
	b=Sxmhn4zlqO8RncBYZ41R9nBMXRRahV2DOTmyUwEh6XNpZU3seT+oZmzbxN6ZknzSvHPl
	 FMiMIGKqc85NBMAb9qixRagc1cAhHilNIYi6IRxR3l4wuTyxQDJdwpagYQwsuQ9altVT5
	 Mnh2rzwACySD31vJmrI7QW6Gt62pagUcLYOsiT2Uvv0Vf1JCGKhwtlh4yJi1Mu88set7J
	 mZoNqjvdY/41PxkaByfFixhpbAGYbe9Y06YR2AmiJTiLmPv24T7GVkggLp5W49O56MlX/
	 +giX+yPNKnGfWtvfgARIHzDZtotjsR1SnuYbhgiuVEGluFHPeGDkD26eg5SRIIYF4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695DB606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 00:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695DB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAFtJQFK
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso506695c88.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796344118; x=1796948918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=wAFtJQFKlsDop3BMu8k6QShL4wnTnhP9f6LkG2tXTHQdiZ/E6dahzhMtT1osGNNr5C
         m4OOTh8hTu8wmwmxjsNWJom7F52yVSHWxbyAdW7JTtBP+Hb1F5XZz4faYRDe3K/SVMza
         Z1QL/hsPGUQEYGE3C7A7TvWtszvggs/xQ+Z7LaRyIWOJv1QUp1JLnO1Rqk5eOZBaZQeA
         whpelw8oi81z8flWGtq96r0SzDr/PYb2XBBVo/csK3JSk7bzs1jFNBHk+CIZ1WPvYzFH
         7eiHbER0hUYL65r8ew5MPcyI+z94923eSTgokARAy6cQ1JuSxQVP0J6kqJ4I4qQOU2sQ
         fiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344118; x=1796948918;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rgk/Dhsi0mUZe1qiJqTxxEiCpt11YXR8x0csxhKEs2o=;
        b=YncU+nttnlfXVEZAvo9ABebof1Ln7HVRNd7DA/bU7yxpu9loen70FutRKyNUn4yu6f
         rNZlBypfsP1P5Py+LkXxk6wtpaCjTFZvnMVm+C0EBjgcbskQs95Pzr5ojhXR9nYdXW9S
         VuAIeDMpcSqwl5crFrp4T2Yz6oslWqWsMhkwgfjBN7nmUKy00PmxNTgkyXAKlbryXJTp
         YdMln2c9RwPQLz7OYrhW7PILRwFH2QVmDUUm8JCnV8ZPlxlSyC77DosiwJgbuUhO01Zw
         JPJz7qhyDRz+mFpdPbohfgQIJ+TnlzwWqIIYlk9M/e6+6a4uKcPYbQeMoqIcRzfrCvai
         Ymfg==
X-Forwarded-Encrypted: i=1; AL+hErHB+Jhj0t6/Ih1at91moe4PCS7nJszQbUQs1RVR4atG5MztzKY40Y8iEwbCHl49FbnKsD62QWQ44/6XCA==@vger.kernel.org
X-Gm-Message-State: APuU4Z99ozSlpR9n0EzxA4k10Uhb19uSmFv4vkKMVfBvZ6EdDr+G881P
	2GnmgcknhV0BkQx88HCqqGfdSIhGiu7e1iIeAgFgEfsqubbkSNAQx/nH
X-Gm-Gg: AZFdTZfNyX6XO6y8TIlHFzdjnwwi/SnWHCEoSEZ2/fTFCT4jXA/8ynhhiqDl1wJQW/X
	nz/DlGDngWaScC4P+Px1yjlQjVnHZvod1YegoELJKkZNMKrb5UJdLw0Wvw8ar/cM92SCO0teQMn
	DHhODfqZVGsVlfVwIsWx+TdqqcijUFCVb6N3kBlxSWItXCzgRrBAS8/7+axNLh6GMHcxIf6VdSs
	wYoW2nhUSI+ERmlONMmohm1BIZ6+PgzyIX7g8PInBlt0gWfErypTwgUuf3dNrzRX6K/4m9csAfv
	psMqQTET/MwSZ5M/8q9tSlsk/1NcolHCjhS0XQIG4GXfb/uA2wKzP89WMoXGvXWBCJjpv5aK+76
	oEEVttWzrjSS0FmQzAkcPP2II/Mo3P19ccwtJ7qAHzV73K9IrGDkAYCQIC+43kXEHLwN+4StfSk
	7etVJCqbC6bjHYGvJP2UHk0sjiAnNeatIF8yNGWjZyYv2JYPxtn5/kI1WXkNBurQKTSbDBhqE3b
	A8wpTAE2ajHPWI717fCurJdDgWY7LV4LtjWebNXJSXpaeBt8b0fJQVFuJOKqNPHF4kA/VNdnZO5
	611cwdnEaIfr5xevLCtRNs/xoJMkJvHuKDRyGHHdtE7CK1AsDFPs9E0o2nAV/k2f
X-Received: by 2002:a05:701a:844e:20b0:149:1b5b:1f25 with SMTP id a92af1059eb24-1b5d711253amr443034c88.15.1796344118442;
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm1887134c88.4.2026.12.03.16.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:28:38 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: p.zabel@pengutronix.de,
	mchehab@kernel.org
Cc: m.tretter@pengutronix.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prasanth R <ragaprasanth@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: coda: link to the VDOA to fix use-after-free on unbind
Date: Fri,  4 Dec 2026 09:28:22 +0900
Message-Id: <20261204002822.4067915-1-ragaprasanth@gmail.com>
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
Cc: stable@vger.kernel.org
Signed-off-by: Prasanth R <ragaprasanth@gmail.com>
---
v2:
- Signed-off-by now matches the author
- Cc stable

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

