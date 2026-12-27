Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798382563;
	b=vjy3CKunGCYa/mhdWPGZkvON2OEfy9WzLdWXHs/0d1dLA9Sw5VYo4f8e7Wg70psTWBLw
	 Fmlc1FwtgQQNUMv4wYPFLyK/z/jUOqm0rqOB2lz8mbVWoorj+JxlXWVt5y+9JgJaqW98b
	 M9se4bCAZpq8SKnHWA9PtmQ3jscB+m91LjkNgbeV7gwtbbjj2Xsvndsi6Ydf4ViBNhXO4
	 WlCQgDdwWu5znhtQ09iAFL+jY/4rrQ4XCDVuPOk9wqwdRnUQEYAlp06C/dOPCULpNKW5f
	 9+0XcEqjbINtuSYNFQZcx1b/xM+Fdm2nMjxRnHVBddAF6k4QZQjeIzZewmLSC52pUlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798382563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2fpg3hkblIRenKxXb+wLi/rnzgRCC+RlxSf6a4z6S0s=;
	b=WtvA0al9r9KP0tCVgCTtrShhya+xQIpWJ3/szBDy3lPn29hWsf8F2AN4cmspc+mZ1mva
	 DwDC3uQ6KklJWjJkjQqi09xIDl0AH3DyHHJgj/dP33/+9tuNrYuEoOPM8NIWs5dZFL/TC
	 1OwmGKBQu6933ey+Pi3vwEjz1+ylUwKweKFckKjozgAeNa5xZP7JsU6oxu0xvuO1EnWM+
	 QDbDn7vaqqZtg3eIWceLWA/25dXryNULFLQ9Kyedr67ZKmOemulJp03ZxAQ0HKW0ol3p1
	 aGcbH9QRZdjZAXSeunCrqVVTHpdh2dDHcYlkgZ9uXNB/VLRk5R37IXazH5giWVXqFxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLLA7s1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.139
Received: from mail-qv2-f11.google.com (mail-qv2-f11.google.com [74.125.230.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB96606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 14:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLLA7s1T
Received: by mail-qv2-f11.google.com with SMTP id 6a1803df08f44-926501a4555so27394066d6.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 06:42:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798382561; cv=none;
        d=google.com; s=arc-20260327;
        b=PCOKESayYrmPkMrWaizPknOczDkNgEdYhig10J+9n1fbktL/B4Bkj7v4uPi/Kqqhpj
         QXsnUIfZC9Bg7MizMvJDqfL6tDnJzVr6Z72kOI7dn0VZAr/YnJKvAAgTARmNkMgunV/c
         A7qODkQQ11M4F1hoqj1hjX/IMqNTSTOHYMq67/ItplqYXZQQFBRlUuZx3lFuuoNWn8TP
         XYKpFeKUKlcD+THVq07OgKmpaup9z8u3adEkDNn/AtG5rD0oos9lAqItQ4ZvCxe1t4im
         ObzO9Jkw2sik+2K/1g1VB8XD5y0wri4k8k7/GaGKV4rU7FkIw3Gucix85pGUsprE1KTe
         t8bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2fpg3hkblIRenKxXb+wLi/rnzgRCC+RlxSf6a4z6S0s=;
        fh=sb63l8vD2rm9khx1eOQP785f2m9iAa3pT5NLnLS+txc=;
        b=DWyl826nHsvxiBsJ2VL3jaamFZk6XddsLlfHJMxDLWlzN9JI45jW4SsKvzLC9MduKB
         nUMSMqUb0GfSG1uHWEUS8AT7d3TO2JwqKUQv1df0QZAxAu1FblwjfI02pA18KVGSuYZn
         1y8DDPDvmuKufZJz0bHVmO5bffRYwuSHE5bNP7HIsogIPCKEtxa5VHI3nL3Nso4520qc
         R6sntWk3xxba1uLlEbIoCDVQ566CC2t8ueXj0/9lDSEjFKQSjXx3PWbxfCCpRHenSe9t
         aCyH2aZy7JWbwPrh25h7JhJU/A9/LW0JsZGpEjV6p+6g86AJnjYBKZDSMBTT7Vhzrpds
         vPiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798382561; x=1798987361; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2fpg3hkblIRenKxXb+wLi/rnzgRCC+RlxSf6a4z6S0s=;
        b=oLLA7s1TSDzzyldD+QBI4Vru0hYo9QbvlHtlbK117icAKqnwKSusaIjmQaN2AO3wtj
         Eayjy/s7vugWZt63NIpaJvLuutYskSLDpZj8BKKcK04UpTkjBiSdd19Z/j3jY4l3l12k
         oaFmH07nttpsY7Rv33zSorjqYRWPeZR2SCWm0GYIUGLPht+7U4O3hphv/e3OkB+9QBWv
         3h/eB0AvCtI0pXX/h89tLFU9LvEMdNJdxGdgzd3bIiev+aVRmO/CZsD7feOYZUnJO+6m
         ORYqDZhyF/Ch5+IYaCDwCBVm6DF5vsFYaNKdfeTCeOab4Nrb8JHkRUkQCvoO82KyKPKW
         jgag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798382561; x=1798987361;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2fpg3hkblIRenKxXb+wLi/rnzgRCC+RlxSf6a4z6S0s=;
        b=R9b4t+UpIzGZgsPP+XyqATwGw7Shv+Va9Wq/catKbS4XkztEFl4qY+fCD02ykZUPGy
         vVZN19KMHKlCLb3NVBO5bzji8dqdtT0wIiLOmxV2OyLVY6aoKhPEW3wXQuTvBCdUdwJt
         9i2NKpJdnN9jbMlYW/+5FMTV8VwPeLHYA6T1enN5/MAFOZnoOGG8LEbFxdLqBOa/QzHH
         m9ArowU8WonB4IeXgr2Zt9dVHWcXi1fkZxSyE9nsXsSzzg+YhgCLcF7BBWMsTwZvsula
         WlC+j+aDX0gsfdHWHWKb+sbH3YU2MsuyXuVbp114QPQiKvskThHAEUDXeJ4qFdzpC2NT
         6wkg==
X-Forwarded-Encrypted: i=1; AL+hErFfD9WThD2jKRBX/9a6iYoBio7X5mGL1umRFpci+8JcBnhkzW+/JUuHDnRlv2aIedWfXLqk+8f5w+RWjg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHh8AVel0IHwdPeS5w9pThmXlOQxj2VBY+AEsRN9BfZgtaAQx0n
	FuIYRnQ1/g7fNueWgLPlceqElfxmy8EcPNOne8txg7uLzZXoKJgRc3cXHmQNa7IJfXQFVar3iGx
	BU0roPDfOwntaz0hjxWZfB+2Iz+zVwRQ=
X-Gm-Gg: AZFdTZdq4rjxNbKDgUJWMB1Fn7o4qb2Y/MkYzwUEYsrOan/dHJUty+tI4OG2q/98u+f
	EJnMXf1zVdQEdUTW8WF9jnX3fTq861gXrC+3LHbzD0P8kHxZc7Z4on3bwBEicBrIdz10LVPoPoH
	yGVrR7PFuIsDclr0S1JmeC6IPGneJ12dafjWGbw03lGssXNr/9UErdlK3264eK7BPhdeX7tigJR
	qiHki8yEdwTv6nDjuUxdZggfSc6f8j/0JOJOa8LwBWw/vuszkeBKSKR59t4ajbZGnZS+phdqx9a
	rr1NWbL2r/h9Erb6EtlgWjGfVPkaGNibjlGrac9DPX2WpnkyI3RiTslOa+hZc6Wilvj75uCo5mK
	L4ELtFfiPnXOPvUWOfkfbzNHeAAXTF4XCCkDeUhuG/zXM2GOm72wkgbkv
X-Received: by 2002:a05:6214:880e:20b0:926:4acf:8139 with SMTP id
 6a1803df08f44-9264acf81bbmr192879326d6.56.1798382561362; Sun, 27 Dec 2026
 06:42:41 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Sun, 27 Dec 2026 22:42:30 +0800
X-Gm-Features: Aa3M54oU403gsL1pridP3vHLvw_wfT0druohrPYV1rrBHKO9ypZMRxqxGu3CtXw
Message-ID: <CAKW5h4WiVBN7dk=dryBhSSg94mVRGpoPTO8EobAdanAg_Mh1mA@mail.gmail.com>
Subject: [PATCH] media: as102: drop the device reference on probe errors
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: hverkuil@kernel.org, aha310510@gmail.com, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The stream allocation and DVB registration error paths unregister the
USB minor but leave the initial AS102 reference outstanding. The
reference keeps both the private allocation and the USB device alive.

Drop the initial reference after unregistering the minor so the existing
release callback handles both resources.

Fixes: 8bd29dbe03fc ("media: as102: fix to not free memory after the
device is registered in as102_usb_probe()")
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
---

Testing: Applied this patch alone and built the affected x86-64 object
with W=1 and sparse.
Hardware behavior was not tested.

 drivers/media/usb/as102/as102_usb_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/as102/as102_usb_drv.c
b/drivers/media/usb/as102/as102_usb_drv.c
index be2f8be56..4d8706413 100644
--- a/drivers/media/usb/as102/as102_usb_drv.c
+++ b/drivers/media/usb/as102/as102_usb_drv.c
@@ -392,6 +392,7 @@ static int as102_usb_probe(struct usb_interface *intf,
 failed_stream:
  usb_set_intfdata(intf, NULL);
  usb_deregister_dev(intf, &as102_usb_class_driver);
+ kref_put(&as102_dev->kref, as102_usb_release);
  return ret;
 failed:
  usb_put_dev(as102_dev->bus_adap.usb_dev);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0
