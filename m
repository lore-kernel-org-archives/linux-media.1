Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050787;
	b=WJmXGitRo7Ygob1WW6SsnZIM9qt8HHAvBFi7qaLGebc+UxXRHCeE0/Of8Gq/JXLA9oMK
	 VFilX7sikk55kQSzjZXuabwhYOX9X/TmRzv2OhFcLAmlMuXQgR9ucmBrrAhD3tnJwzRqv
	 RP/M7kO1nivcD8KDk1hQKqZDwlfs/CtKdqVM3fWu8liRWF5APJSVDKkJ1BMNXIWEJi1jN
	 iRzcJAupX7r8GcVzoM3gZ5wrYc0TWWS3vssRJqwbcrusWefnu2x8N+K05WsSjTy+nRCZu
	 7C5KHDtC70J0fnYxlBcOIFD2vYltug0gxtKhVUQjulAoenZM+9VwV0/mjkg10fT19Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
	b=lc6CWxbPV8yuFStTH2O1Mucucxh0dFRlYgi3qsUydmncwxA/+5AeObV/p5UshIR2zBRX
	 6iISuei+G04pf18UCNBUj+7As2eGp59HXEh7YreXFGYirPMka2908B8BXassQyuOdhnp/
	 PHHyr73I1YqFOPPH67tdM6Uf9IrlWIdpKn4dJIYThF8AoeDhhTwOeTuB+uWxfh2dlR/79
	 6JXHLcIfYucAoAIyErmBMn33Ph37t1tk8eDvFpIRcN0mikXzaZUPugaqDa3sS27yvhlEh
	 mBZ4zn8RZ5V8c94dyDqBC/FF7akDSZX03zPePtJZ/RBee1l6OXk+Vhqoyv3OYUJfiFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PB69ANE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8663606A325
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8663606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PB69ANE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so14914683eec.0
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796050786; x=1796655586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
        b=0PB69ANEvpqZ5MucQ9sDQ4/Q6H9YJqKy0cez+mVC1GQhR9OOCdOUyOFEIePk1jkruP
         BVWuhCKeFCBWNkVSYefrYHAAGdiDfSxdMTWyULaLAI8bCvLjcQDaR/Bv6o3NDmQoxCAv
         6/Y3EuZF4bqWEKgiE+vLzSNjHBh3Rl1NASU9bbaaFO59S2tV/EacIcmRbZiLAbA5/UES
         oKTaFg+eRJU1BcpRcqG4rD6Y0jiZZBKCQU2c1Cjz9z49pt2iC3aaGWjZstkPdE0m4TGU
         CHJqY99c3ei6S27OZvyxvXzGbJVtB2uMng5FKuthPfogwWA/mD70dN/LC3BVxewuSQiA
         ub8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050786; x=1796655586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu8HgV1X+wnD0os1PkNq+ds3V43B78rAOOZoQdSo+F8=;
        b=hmeVOfYaO9D9YfCrttf2IWSw4E0TC68KXOZxJ3VBQLpAaCkz05gF47k4eilBPy04zV
         2vqxXAa/oOJ6Kkm6s1WlMR10dR/9ilP3H1iACJEpGkY+E8VpsrsF94q23D0cQB60dB9P
         Mv0P0KOpreLW07R/fgjnuHEQY5JhrW+j35D51xv4i8+RHXEANBsNNw1FDzH0MUaqmi3O
         9MXgL2BmiUY/Q//yvnYLEY7SLTqSnR9CzS/y522rk8rm6ndYs8K2ssfbdSGXP5O39PjT
         N0aAmYvyp97+xlSs22euITS7BJxXBUsVfCREj57cUrqFqhohVpQmzApWgRH0sWZSDnNi
         cM/g==
X-Gm-Message-State: APuU4Z9Pkz3Y0Rn3Lp4FIccbUrji8jdrVOK1xm+AsHiM1f832ipWdHp8
	4iU9lDzwlUzjn8ptjlt9uK9gJ9G/BwbhNli1hn1whLITKXd4dKSta7+nSbUhHMOO4W4=
X-Gm-Gg: AZFdTZdNDPD0SR5optpxO0LHvrBjur6XvGyRZPLKmiUCZj1LXqIicCwFTc67KeZkfe+
	jrSOHPSl/sJNVQyfBPKG2pjB6rZDTynyBWpDfZnSWWsJQIUdBFNw8dfeiTeEbx58K5KdMKNEjQR
	maIZlkyRAH7Qtq+IF+JsrqYyozSvbeQndC6E/W1mEPx9IMojOwGAFB54le2n90gb+2saDQZCe/m
	h/AnjA25YQTnf4c48S+8XKZzDb1Zzut+Oh71FmKNeKm0hfVUcVQn5AvKediossyBlAsod0Slzon
	OGsVb6QqSvLC6CRw8WkIN2bYhNVKPc05Oz/5ODL2FmL7tHeY3DgVeYcdZjZ0vBDOhxqdLxTVtz9
	asPDjZk6+BQkaf8rDJtkiZ/XyHwS6WzIh/AkG5/efgxYuQtTAkb7N1Qj/dN9SPEgnS/I813C8UK
	F/Zsq2eJFzjCdt/tr9ov3GqL+pdiDFwk3VYF9vMbAcRdHDivfvwYk9te1h2mEM8xep3n5P/onro
	RazvCjVDSmiOBDKGbbnZynKLw2wpbfshmqkICehzTEjK350Anvbr6wJ5XPd+Qx/cA/K91plXD/N
	BLjzKVjmkw3nxkq6TO0tyBCoWDLp4fjos8D01eMFSNv7IduA4ZjQcUuh7DG5QPg4Nf9/IUW39JX
	Aam3mVr3+UTJDXWsNG8Kexw==
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr35825048eec.23.1796050785740;
        Mon, 30 Nov 2026 06:59:45 -0800 (PST)
Received: from acemagic-m1 ([2401:7400:c804:b668:201b:f838:b7fe:aaf7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm64832988eec.0.2026.11.30.06.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:59:45 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: linux-media@vger.kernel.org
Cc: stable@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sean Young <sean@mess.org>
Subject: [PATCH v2] media: dvb-usb: do not clear the raw IR change_protocol
Date: Mon, 30 Nov 2026 22:59:22 +0800
Message-ID: <20261130145937.933260-1-hjf3108@gmail.com>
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

Since commit ec7cb49871e5 ("media: rc: Fix race condition during
rc_register_device()"), rc_allocate_device() prepares raw IR handling,
which sets dev->change_protocol for RC_DRIVER_IR_RAW devices.

dvb-usb and dvb-usb-v2 then overwrite dev->change_protocol with the
callback from the device properties, which is NULL for raw IR devices
such as rtl28xxu. Without it, rc-core enables no protocol decoder
when the device is registered, so keys are no longer decoded.

Only set change_protocol when the device provides one.

Tested with a rtl28xxu device.

Fixes: ec7cb49871e5 ("media: rc: Fix race condition during rc_register_device()")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
v2:
- Correct the signed off by line.

 drivers/media/usb/dvb-usb-v2/dvb_usb_core.c | 3 ++-
 drivers/media/usb/dvb-usb/dvb-usb-remote.c  | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
index bd86d25043..218397cc68 100644
--- a/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
+++ b/drivers/media/usb/dvb-usb-v2/dvb_usb_core.c
@@ -149,7 +149,8 @@ static int dvb_usbv2_remote_init(struct dvb_usb_device *d)
 	dev->driver_name = d->props->driver_name;
 	dev->map_name = d->rc.map_name;
 	dev->allowed_protocols = d->rc.allowed_protos;
-	dev->change_protocol = d->rc.change_protocol;
+	if (d->rc.change_protocol)
+		dev->change_protocol = d->rc.change_protocol;
 	dev->timeout = d->rc.timeout;
 	dev->priv = d;
 
diff --git a/drivers/media/usb/dvb-usb/dvb-usb-remote.c b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
index 6dc11718df..f5f30d714e 100644
--- a/drivers/media/usb/dvb-usb/dvb-usb-remote.c
+++ b/drivers/media/usb/dvb-usb/dvb-usb-remote.c
@@ -277,7 +277,8 @@ static int rc_core_dvb_usb_remote_init(struct dvb_usb_device *d)
 
 	dev->driver_name = d->props.rc.core.module_name;
 	dev->map_name = d->props.rc.core.rc_codes;
-	dev->change_protocol = d->props.rc.core.change_protocol;
+	if (d->props.rc.core.change_protocol)
+		dev->change_protocol = d->props.rc.core.change_protocol;
 	dev->allowed_protocols = d->props.rc.core.allowed_protos;
 	usb_to_input_id(d->udev, &dev->input_id);
 	dev->device_name = d->desc->name;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

