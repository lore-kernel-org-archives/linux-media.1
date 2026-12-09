Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801328;
	b=XrmbPjp+XASTthTA0WKItQ7KTFRwujXt7bSF6kpaGnlZJS6fhD3mHiUo9g2WreB8mF1h
	 TqD5+Ouhszrg1jKJr3DB+ywXfstMYq21oH57ZZIGs8rFdGKX+7hTNoyCShwDBmPYfsfOB
	 2l+LgiApOeRgffNaX7q6Ogq6VF1AFnCA2lFuGOTmjJl037XUMZLrAztXKJoITxqg+f1hm
	 jz2zud8zxXJ1T84x+7o+8EWTDJCs9Yu4bZu7Ytlde8Col1L0712lzma2wHUDK25fT54YP
	 WVb6JAkEPSLtQTLY6xepUmv4FOn5AFLlqZPMDFgbz/CFsRCvU09pAMGB5fMy8fB+mww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
	b=ikA0gVP8agNjbXd6M76xGZh3go4wJ5EJANbJzxiyUWIe2kjKbet4z5S1SaKiGiN7vBJF
	 YZRbyHeZbFh0rvXtCV79otBqrXJ5oTbI0MfcGlvEEC5DhuzEQ1fzA1ayeNFsx1DyOjmY8
	 ZOlF4ZgxuACTZzgsISs75c6ElRdeVnhleaGe3+cFnum2j9wuVLR6O87vL7B+W4PuULlAH
	 1+kzowe9hMZlP6hvqv6xRtp+7Z4+RRiShYCo52xumasOMJ7kPf9u8E6+fJiyyDImVixn1
	 kKnwrqHUWnYPrtsmMDcsPToaJGZ1V6hiBpPMMJ9lHAWt3yR2JXgDzQmwCGIYwbA1ArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IVkvKhi/";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4592F606A687
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 07:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4592F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IVkvKhi/
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so324561b3a.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 23:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801328; x=1797406128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=IVkvKhi/g0+TMQlA8kX0EUHNpOOWGuAvfqZFa4WIEQp5FXQcGuY3vauqEfJvwb3yB2
         qA5b1j2QKipywV3iJlirXXp7bDpMrbnEhl92Cb1uQFwhv313GvO49t5tkwnrFYMmZnck
         IlmzcISxwRT8btD6eFuPnT9+hj338ILggp/ma4Q0mgsMsMm33/6xx9UmVi1lFN4Bb9A8
         4iWwZPW8W+1Hr42I0yyvAV8GHstgWw3ITxnRnEGPxQkn0kQxir/EXuhtvuw6yr4ZAwgM
         Py6N5IDzu7CEcfFLVZwzriqpe8w1/q6pXF4mYW36+6ulXjVwqgbfhrP7fTBwdLSYaOsZ
         5/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801328; x=1797406128;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6hmSMc/zAozjfZqubU6xEGRYAVdOwnacRoqyHnRVnlo=;
        b=VQXKxx5J52ZuQTnhElWDfe5iMZp8vdMGSfa00KQWvlwuXy8fh9ObyXtIFLVFFOFvQb
         AG2pu8uFF1Q3+dq+YjUvJROBCOMVFZ7fFHm+YCDk+KM4TMYi/WHqhg6Q80UnRLaD0sut
         C11VlzhBooPZ+0ZNsl/W3dzeSWEtb+8kCQrW9rtLMlD4ogS3SzyPD0Z7fe0UN37hpWNk
         NKdq1P4CpoA4c/4JtMYWHJMsSioEYI0tlGMErh16lo62AUPXXqLSE7Ar3i4GruTlXwfz
         ptdNvkcRGwz/pgLbhhcDB4M+dCsRk/r3MBe4B1grPUsf+uZDXaa0FCji4lJKl5hAO58N
         sDHA==
X-Forwarded-Encrypted: i=1; AL+hErEmWzLTBmGXGcwW/IJ7hfw3/IJF5rBW+OZ73LlMwgkZsC5yRx+Hw5F5O6zqr+5ORlBhaDmp4cEhsu/XJw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRXZbK0hKtuLObELpNkZ+M4qCBWWeh+bTj3pdtxZmaYlITT4L2
	hHCpe1SD05204yB+ugO2I9RRLySq/UrLuUxc2G7gNmLK2pYgOXetw9Y=
X-Gm-Gg: AZFdTZdmUKC/Qr8eko9zPE2WO8Gs9GZ8J5oCdQHSA/TV0wHYjkDVQ+DqtE0sjJJqcU6
	E5AFen8fK9eDambdhSm/vZpHx42wcjQlOmM9Iq36qbVI5VWBDIL7HB/vN3y1Ppxwb6TMx4doNlb
	9aNSvyAXfLFy6pGjdH+D3oqxVdnmKwueYawW+OtlVMwF/rhMaN78iyah+rb2aH+GXgp0PZ/q9RH
	nQugpF7OdLYdoqE8Uh7RvD18Ti0DwJ/U6f8tQ9vBU/HEfX4q985SQRJUs7uVKTJhOwRPrEWwimu
	iCKbAbO4WySUtTLWlYSI+TsGXDiyjz6WjCL9ZM4hd7FufU3oE6EsMz0Q9VaSyLtIOx+8iaxov/t
	b9ef/YCFoC7uM6XMBp++JrJlk9taiDScsfCihQFDsgXiQ/nh38DPueIDS4bDh5Plk6ZBs3Zd4Q5
	bHOYogxNCLwJFmQZmLlPFSpMHf5zkb3pw3hGa/yNrWFhUpiqnbMLp5j+lgvbbty3YPI9EmgaPQh
	+UD0clgSRS+WhicrNOZf4XKYjT5X+MaBXhDwSFvbDhjz+G4MAOanwzCyVBQtlGfsp9PZNPZSzht
	JB687zb4xtAVh7OPbM62dIqxO8mY/nBUDiUz+PTPdH7EStLHLyoJsBDmE5l00myWU55BSTDea+U
	9LsG92yydhEwLjA==
X-Received: by 2002:a05:6a00:2885:b0:8e1:8f12:314d with SMTP id d2e1a72fcca58-8e4fb2cc83emr1874534b3a.20.1796801327456;
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm1150168b3a.1.2026.12.08.23.28.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 23:28:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Ralph Metzler <rjkm@metzlerbros.de>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: ngene: delete I2C adapters and free IRQ on buffer config failure
Date: Wed,  9 Dec 2026 15:28:42 +0800
Message-ID: <rc-900-20261201-vc-459-d0712707e067@gmail.com>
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

When ngene_buffer_config() fails in ngene_probe(), the code jumps to
fail1, where ngene_release_buffers() vfree()s the struct ngene, without
calling ngene_stop(). Both I2C adapters added by
ngene_start() stay registered with their struct device embedded in the
freed memory, the interrupt handler stays installed with the freed
struct as its cookie, and the CXD2099AR client and module reference
taken by cxd_attach() are never released. Later accesses to the
adapters, such as reading their sysfs name attribute or registering
any I2C driver, then use freed memory. The path is taken when the card
loads its firmware but does not answer the buffer configuration
command in time.

Add a fail3 label for this failure that releases the CXD2099AR client
with dvb_module_release() and then falls through to ngene_stop().
cxd_detach() cannot be used here because dvb_ca_en50221_init() has not
run yet. The client is released before ngene_stop() because
i2c_del_adapter() would otherwise unregister it first.

Fixes: dae52d009fc9 ("V4L/DVB: ngene: Initial check-in")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_DVB_NGENE=m (object only, no new warnings).
Not runtime-tested.
Trigger: the nGene card accepts its firmware but does not answer CMD_CONFIGURE_BUFFER/CMD_CONFIGURE_FREE_BUFFER within 2 s; the device controls this, and any local user can then read the stale adapters' sysfs name.
Found with static refcount analysis and LLM-assisted code review; the patch was drafted with LLM assistance.

Guangshuo Li's November 16 patch, "media: ngene: Fix potential stale
I2C adapter on initialization failure", handles a failure inside
ngene_start(). This patch handles buffer configuration failure in
ngene_probe() after ngene_start() has succeeded.
https://lore.kernel.org/r/20261116-c29ba55625-media-ngene@mail.sdu.edu.cn

 drivers/media/pci/ngene/ngene-core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/ngene/ngene-core.c b/drivers/media/pci/ngene/ngene-core.c
index db6796240bce..2bd261db5ee1 100644
--- a/drivers/media/pci/ngene/ngene-core.c
+++ b/drivers/media/pci/ngene/ngene-core.c
@@ -1691,7 +1691,7 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	stat = ngene_buffer_config(dev);
 	if (stat < 0)
-		goto fail1;
+		goto fail3;
 
 
 	dev->i2c_current_bus = -1;
@@ -1703,6 +1703,8 @@ int ngene_probe(struct pci_dev *pci_dev, const struct pci_device_id *id)
 
 	return 0;
 
+fail3:
+	dvb_module_release(dev->channel[0].i2c_client[0]);
 fail2:
 	ngene_stop(dev);
 fail1:

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
