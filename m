Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143843;
	b=B2eqHr8dfym76l+bJIH50T5XPwLiQsr6irJ7aCI9UHah1dJ5ikWFg0c8WRXXLa9/leTe
	 JEVDe5Eo58WBk5lAmcUqEizvEGIXtWXDCW5feAgwUOVFoC2s8fvSwZDLp48/GgObgGfz2
	 lAgsFZmoXrMh8bIsV5G6wfGwq9x9LbnEOKK8wpFSlxpqhQq8HvkReY5fgmy1VP25Fjk+v
	 OdqGELJvoPo+oVKob0F5zOq4Vg/cnyumFFoTnb0vf+tEzG+Toyksictci8c4WjdfgoNT5
	 qtmkdQYCkLzL5JCGTTfvCIn1YhRrpHrb4f+y+HCB2T8Soh5CN2cXe3K+kU8Fiaqll6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
	b=C86KLHcp/rffxhxuaJ5LsViMg4hX/E+owbUT4+5GZ+2NzjI7edT/gyI5JzoEAUd4YmKc
	 t1eS1ORi865llQA84k5CrPCdGK8uHMLc3gleOLkHEYIiecYEmhgF07aQCBCdiZIUnJHh0
	 0M/F3aDWsr1Vrl+aQkLA5sM3i57GwCJNrBKFBUS/LaTffhVR058p8O0T/ez/qVz0O//jv
	 2h4sFRKulS9jM17E9bOHF4w6tOL+TBeOFF3FHHQn8eLxWAwSEii6wrpYqnt872+aDgY7e
	 u+i2MpFtw+VkfWikredBjTNuYCk34EAq4rdcFuNmOCLhVRSI8fiCkhg/iuyDl4IdCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zYJ/En/O";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056D3606A332
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 16:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056D3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYJ/En/O
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso12072973eec.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 08:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143842; x=1796748642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
        b=zYJ/En/OxKC/yNvME5DjnQYMgHUEIA8XqtialbfcIwLRAwB90wZiha+Uf4nPMeroV4
         Ig++S5Fh5n/DFbEY4EJVgB7z0oRuXoYlEsrrOOUyjPsNbGa+Vogg+tvsaVsM2bffcR6L
         0BlrCCO7XQvcs/7IHrn5diD1Jx/0hG3kUGhLmMWVSWl9y0WhpJnAQwoV15FipN5A2/tw
         ZV1FTbmaHjzdq0HLa7O/n1LY8l53APG+4qx0gExLjEn6jplAcHmuKYR5NHVp5icchaJL
         Vh+vLrPd13/CRk13jGerV90viCZ8ymRw5hfFm5TpClCpW7c3wEWPeTOW3WFFRj22Ls5X
         w2uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143842; x=1796748642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQzLwVtmoSI1Gc6HmP9B0snbvyGsWwLRnJQjO5lxEwI=;
        b=xmkyMJ8tEZIUH8sNwYAkQ8+clRONtwQXM6lIbalVXS+4e+IgwBWY1+1h2YEBRozg54
         WKZXBDARjqik2KCw1vzAcFpfBhAoELv7M2oUgLOuVqut428tlMBx/9vw2IgnpstqyxqL
         t2ppLKIzqWy8zZO7cdL3+ppykwZTUJg1e+TFfpRDZDPz8prBcK6YFVGck0xOplbChtkC
         zwIh242Xad4hCF0IPTgY5d3Ps55r8Ip1DO4RefggVAV6w28PWWmP13nJDMzAO1VsxdQe
         bQcNYgw4zFz47KfG2eo8wOBWRaNEXnnwF+WpoRDlbmvqZ8yPZ2NFs5k8EwLooFwQTuSp
         qysg==
X-Forwarded-Encrypted: i=1; AL+hErGy1yeMEue6JYuyupPuQXgi7XlKXbtmCYOOMfxodBRcrU+60301/Ncs6LeaYtauSQsfSX4NGEOR6fXEDg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Bzls0KVLdGgIs7gpDXCyMdUearJOKHCUP46mkfRIQQA0ZAwbF
	c+TCV0JKSWpYLMMHDvXCL1U+m/a3Kc4tTAR4ANxtVakWcL9LeaNbplk=
X-Gm-Gg: AZFdTZcjATIfJ82SysBYOJ7svftKHoF42Ln27/oAmfFy4JI/BNSUvf1NjX7otobIsF/
	ZV1Yd3ivUOIz+fOPS7XZy6QZ2pOugHA4QKSHON6Af/lUqQ9JTpEG7UHX63jVuJ2ji0el2DgNBBf
	i5GKY6xxq9IpWxGQFPwP+baVtmOHpfTuP+xk1zrhne/wWM9TUKNWxYLEz7Kt/P2zdWZ+SVFfwUA
	PqSHs/BKBE1xrwPdyy5UX0Lz5rInH0gWIsu9m8UHkffsFRHJMVsZfdSCAILvuy4pdgOIGHmCyLu
	kyw7VmIjku0tbi7ON3iknC4BTwoHISkTB8ASrY5Qiy8RrBUewcfwDvrmF+E4qhHX4oAodrqQoPw
	36CjTNUKUHi2w6Y7LXE11EjfTSy2Et4KMsk5s77kgATZLvXcs2GwqITWzU7peqwZHqdR4IT/p3e
	ZoPVGiXggFmwOIC1B3HFhQ8+AfWCU0uiGIOW4P+zKsHZ8vUehxRUBd5vmq/DTA23Z616l5ysht/
	C6OujUEMqjN1LAFufjyCI1sy8gjTNlDW5DlalRBr7Eh1avldTYy1iC9lz6cxbHgG17JhTvvATBH
	q8/9K8lFPL/GfDHW+AMwsl3QHmfsv9Fp4g+bcHmFExzWH/DkDVfazJwysLP4NPtvvYcibQ==
X-Received: by 2002:a05:693c:8956:20b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38570846826mr34852356eec.32.1796143841883;
        Tue, 01 Dec 2026 08:50:41 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cdc7:5dd9:6daf:e8c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm100352936eec.20.2026.12.01.08.50.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 08:50:41 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mike Isely <isely@pobox.com>,
	linux-media@vger.kernel.org
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] media: pvrusb2: Save the class device after registration
Date: Wed,  2 Dec 2026 00:50:35 +0800
Message-ID: <20261201192850.b56218ce3236.pvrusb2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

class_dev_create() saves the new device in sfp->class_dev before
calling device_register(). On registration failure it drops the device
reference, but the saved pointer remains available to class_dev_destroy().

Assign sfp->class_dev after successful registration so that teardown
only acts on a registered device. Keep the existing puts on the error
path, including the one for the USB parent.

Fixes: 3117beec7e43 ("V4L/DVB (4316): Check __must_check warnings")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested on arm64 with GCC 14.2 and W=1 against v7.4-rc5.
No hardware or runtime test was performed for this revision.
Earlier parent-reference fix: 02421d7278e4 (already in mainline).

 drivers/media/usb/pvrusb2/pvrusb2-sysfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
index 678e069b4c92..76f6aef16161 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
@@ -627,7 +627,6 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 
 	class_dev->parent = get_device(&usb_dev->dev);
 
-	sfp->class_dev = class_dev;
 	dev_set_drvdata(class_dev, sfp);
 	ret = device_register(class_dev);
 	if (ret) {
@@ -638,6 +637,7 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 		return;
 	}
 
+	sfp->class_dev = class_dev;
 	sysfs_attr_init(&sfp->attr_v4l_minor_number.attr);
 	sfp->attr_v4l_minor_number.attr.name = "v4l_minor_number";
 	sfp->attr_v4l_minor_number.attr.mode = S_IRUGO;
