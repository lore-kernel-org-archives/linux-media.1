Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148187;
	b=lyyKkGITAolnBrWJ9YhBHQwiwG7lrKCT+zCU3JVg8EP4cKfW06WgbRF1QhdgO5ETo+RR
	 caRAiXMLG0afMcdpPmFxw9qeSF0o0SRiKyQnh45WyfE2889QhI7sxgXs/dKbOLpKCeLFq
	 vcKHmgrJHDT6qNgMbdSQ51XslzS/b0PrgGAfyK/F+cJy6eZmROQLfL9eZt4J9tIhkKAIi
	 zZlIbFYpecgE0eFcVQEDy5laLNItEM03kTRWDny9FoTPND/PrWnEOeQtp2IkjjHIDwpJf
	 GffXZkQWYGskt03ROi2r2R6/fzcbwNHiE7Y9rg7q97cgwTdf1hDXW5qrQwh5nvzYrfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
	b=DMJ3reot7QR2pjWnxRpUt8zDbsJR0jL/ATZL9PebcfFnCyhl0lGUlMc+NDLcOkL5oaEn
	 noHNMxqscNSLRZaJuoLFbhngHw12hvB82FfTCeRaz1bkTBP7KvMd2w9NborEuove4YnlM
	 ar+rmT/s3Osc5s1BcFIFEdrwqVimOsB0aDaYGOpfU7o7+Izwjp7lN7iBtc9i7rbgIqOLv
	 m5Sdjvpspz7Kz+BemWq+S0QHsQHDUWQMIkCCZg7YJqu1rZCXBRUguRgl3qGiK0Yp9Gqkh
	 gIzvJe26W4+6VhiD2GZWZyTFxQpfGMsEGaWRIB8r/esdLBFAfGavnyIyS3wCPd21R9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAPLUj1G;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46943606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 21:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46943606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAPLUj1G
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso2410723e87.3
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 13:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148185; x=1798752985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
        b=kAPLUj1G8NhvfuQ2RTMjPZV1p4X/OD/Ey9WS3K7H2mPMrrbKhpcVqjpP0MwQaC+WUo
         b1D5YGc8TFiq7tOdZFa4JMBYUCSuKcCQoKITF3HIeb67qjXfKaM+jGn043MOhz+CT7ZR
         IutBsfVKZi7tMX8C8v2Rg9u8uWYJFYHe+pW2uW/fBJAzATmSX6zOQWGN2sqe0/RfkEye
         K+cRuUMU29GWWhCqT0JHgXFXnpmPeClU3nhToK4d1TNe+KjTt5jYHv0PsDQlM74lyXCC
         ucvVc6/UlblwQESiDaK7SkSNByiJozohMSoDEsrh4ZYUyZCiUhR4VZ/3+Q4evyd/7fGm
         9Jjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148185; x=1798752985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
        b=VAZ/p6DG0l9cA0XIoew/Fb3MuAThsdyY/+bgQOtWU26hAQ+quk/VZIod3AASGYaA7V
         z15qKTuEdbZOSVO5vAKopq+kHrCYp4RSekGNW+1JH1H4Z99w//YI8Z/9MgEFKo1VQW+i
         ZTqnueGV1VRsTeomhX4uVaOg7lRUB61GiWA+ilQWVlMhOUH/Icq09c6HQmmA6AatMaOz
         MiKjN3u0PXkeEL9SlSxU8YngIcjIdN4yQunRTQ5wkaNEXwITUaGBExZhDUJKt2tCj6ib
         2MblFNbc1jvJpMcu9+sfc/oswV++fB2nijAQcnATXAk0Z8500fGzc3C/7CedEm2FJ7h1
         zGIg==
X-Forwarded-Encrypted: i=1; AL+hErGwb6qC63IGrru2hKPScpxEGS7MJmtCYbol9atjatbKVhsU7N2eLwJ7BvSIjNnR8It5oOBnPm66YA9Liw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYOhngxU5gkfVBmEdxkd/MXFQSf4SG3R8IqYxsEPjumRv3idOS
	22E2WKGOpMxSp6Cmlg8tmzrGgmHuOJmfIVvwmU2nv4X30oQ178K/n7Fw
X-Gm-Gg: AZFdTZcDicBhvsCBVlpN5lWAMSI8iTB8xo7Zw1QC+MSDScFDGQfzJJE7rZ1oUodUwyK
	YI2kK+fK3HOTgG8+XVGysFE5uiDyUZ0s49Gn5lwm6DY5RW01tlV1mmev5oKPHk+FxG1qXkKxfC/
	SuFgR0ofsOg6v1m7p+62aIeZgtqYppzL0sgNqoMVrB7MHdVboGRDG4tfPW5v0emlsz0z2Mz1eQG
	aQPubeg0csN5EHcy2kWGM9Vorw6cgCkxVMgdBWubphDweTPerVxXGl+d1s6d9Is7Az8H8NmQX05
	LRJfx/DYbtG7Nyl6j0O2m7bLHGLRfBot+SRDATRttIGjDL0IMW1T9iPIqUJoBAUF4ixzjgzaJaI
	8OMpKmrzUjKJAZX2xPFKNifGOWk4C9M3jCkDXdiYEn2syAyH0syUUO82OE/3/gF4/I10rz22s5C
	gBCwfWgBcLzzuOBvweqAG6VPNYz2GtgaeMuCGZJtPW2/1xhzbpKnIssp7ihXGLwnDP8qTEkw3Q/
	CD/bvQjgUclVkfpU60q7sJ4TTHVMqMkctMAMU+0Mfrk38iKrK8kCvWDWIZWqnZLQQbomHOuaw/5
	Uom0YqPCr1LEUa1/lNa3gcSuVabRxm01HUNB+7yT5Bcfz3UAvkRA3svaXAP/EH4a5jj+5bljbwc
	eurxXsf2kLSAxQw==
X-Received: by 2002:ac2:4c51:0:b0:5c5:4ed4:20c4 with SMTP id 2adb3069b0e04-5c5a3ae5c35mr2294346e87.8.1798148185192;
        Thu, 24 Dec 2026 13:36:25 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5a8ac11f8sm1552277e87.47.2026.12.24.13.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:36:24 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: lvc-patches@linuxtesting.org,
	linux-media@vger.kernel.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.12] media: saa7134: Specify rc type at rc_allocate_type()
Date: Fri, 25 Dec 2026 00:36:20 +0300
Message-ID: <20261224213622.12310-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Sean Young <sean@mess.org>

Changing the type of the rc device after allocation is ugly and
this will also break in a future commit. Ensure that the allocation
happens with the correct type in the first place.

Signed-off-by: Sean Young <sean@mess.org>
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/media/pci/saa7134/saa7134-input.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-input.c b/drivers/media/pci/saa7134/saa7134-input.c
index 8a0f26d94d1d..037c8e274180 100644
--- a/drivers/media/pci/saa7134/saa7134-input.c
+++ b/drivers/media/pci/saa7134/saa7134-input.c
@@ -768,8 +768,9 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 		return -ENODEV;
 	}
 
-	ir = kzalloc(sizeof(*ir), GFP_KERNEL);
-	rc = rc_allocate_device(RC_DRIVER_SCANCODE);
+	ir = kzalloc_obj(*ir);
+	rc = rc_allocate_device(raw_decode ?
+				RC_DRIVER_IR_RAW : RC_DRIVER_SCANCODE);
 	if (!ir || !rc) {
 		err = -ENOMEM;
 		goto err_out_free;
@@ -792,10 +793,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	rc->priv = dev;
 	rc->open = saa7134_ir_open;
 	rc->close = saa7134_ir_close;
-	if (raw_decode) {
-		rc->driver_type = RC_DRIVER_IR_RAW;
+	if (raw_decode)
 		rc->allowed_protocols = RC_PROTO_BIT_ALL_IR_DECODER;
-	}
 
 	rc->device_name = saa7134_boards[dev->board].name;
 	rc->input_phys = ir->phys;
-- 
2.54.0

