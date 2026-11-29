Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969366;
	b=LS/8b4zHfPBhSl/uvcjbQ3tlWJtWmtY6ny92Q/qBSOY98fAA1wu2YZvhusxggX4u4cTX
	 K41B8jv5bKHGbnvLLfFrOkckr4gZeLQRDsq3Sp6biWhnhjEuM2aRWqk+6OkGhkFGM5Vpw
	 mDccrfDfWAg71nQU6WxKnfQCK6Br/7/zvwsEbs2JuXsA5aLs8qSZBj6IOu3fmN0phCczt
	 mUIVROMUs4KmuPnAbpskdSfK8twuNXbR/PEXV1nVNuxPsJcHAIJJNG+UekyBdD1ujTqdV
	 B2ZcbFi4Ml+heWaynhOhDlaYpJvRY/rdS91Zswir0mhg/IDmP0AE1e/xiuUmZSlUrMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
	b=IymFEa1QQcBeRchTIPR7aGXM4s8h+04kvflzuCRBOWQX6JJyWKpd/or7efCwCDCo1VYp
	 h8ZeSEZjMunB+5Pb7jYyaI3r9H0Ersxu5M21pxTtHkFwcY/P4WQ3qEDRGmJqU+NlUx4lJ
	 PHl/ee9NesMFkAboEMiOJLhWZNQtnWqVTg/7Up/HuaYN4fBOWo7yOA+SlTLPxycZUdsbP
	 JFSect9VV8EewqWSewnbjZE4tArrt44Kw2fAZFYPwvS3e6tgNETxmsY12hdI0p+H65Kcq
	 OON536yJy2zZPG/wQeRfDobXCzDhw7ShlslZXhd9ouEGcs8k4K+qSyMpAnJVM7lAeiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0jYuRPu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E28F606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 16:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E28F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0jYuRPu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso68390965e9.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 08:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969365; x=1796574165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
        b=e0jYuRPuC4NqEpjNk1tU7f4D4ywxQjgzRdCyUFVMJuMaV95X1N8QsfyDd0qBI4YpGO
         n05i40Ig1PhtLV7l0uR2oCuh3XKlH5LOdUEHv32tiiD9QS5O4H6dWx1j+70ApCFxLOdO
         /rGLmvyGAVNKbQZ7roj0ZIT34UTYZqAGE61zLnagoAw5iWQoDBUu2dyOi6ya0kJtGXb+
         I3KGH5DOVQqdqOuofFKI3z+Eho/umU5ZK5PBg9r0vdUOhd3sP9b1FhJd/xgiHMJIf2Fg
         ZBWcowBNF3awC+tFGDePpc2pO5Fq800Oomo2Sw1SfGYZyj0r5IctqeEQHodKxKga4JP7
         VDsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969365; x=1796574165;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxX/25VSIMtYNof1AtmrtuiyFS+v+GDGJC/ju6XjsOA=;
        b=gZMSycSnry17toN66Q2lVBPjGvXIVwyWxyjAVwSsr/5NvvKJW5KWQOjm5vj1FBwwjj
         6w+Netyh8r8whISDGkUbsP3RscjiUXOlJRN/h0YxGEiLj6J18W8acU3zWdKDC6ZGKyYS
         vMez34sTu1O2KRXkTxIRMC9gIS4hyRCnaWeldsIyT61kYKwbISBzlxJMIzxXNpJHBzd+
         7BuIYMkq0Kr2icy3FgI8rPO0rk+g09IcE007cal7F4oUIA5wI0XKk9J+evUsp6voEFrx
         taNx9n8aiShbu/Sp0u0l1fXJKzsxpTBi7bkxLDtcStRkWEAVVRJvbmTGYU0srMs88p0d
         eWdw==
X-Forwarded-Encrypted: i=1; AL+hErF9SAR2illBEtsvxpINi7liqiF7/Gpg39I0ZJiGbx4agQVvXcGPGfTuwGTty1wFj3UmJ9Toquv5FNRQcw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dMj+4vvKmy+CSzbwlg+yDYKT2eIteJpAyl0rwA98BEGAi6EST
	wzA089wTKNxMblUqETRdTk9DqzS67SfixZyVKnQpl6+Rjyx/La0Abssn
X-Gm-Gg: AZFdTZcsWiMdvYy0o7Rga4qh3l7dtawhy5tAgdGfoMXKHxb6SWZyZsgYYTrU62d4jph
	GzrEN7WVmX3HL7k+ryCcc+qX+UkCEt8//s3PFG3/rBOwi/gTP6NrLYO3+pAxqEHTsVUbDoHlJce
	/NcHjKN64Cjzl/EyCDwo9xMXyZ1oZevaGdoMgi40gOE+vMkBeCXJY1YdgQaiZ8UlFMQ/EHL/jp/
	8ms4wQ5FNPHL+QFD1A/SWixN5gANQ5SlgZi2Wmutq9oGxE902v74HOJ7gjGndhcXj//osKrCttT
	xFU2xghY3zN5FG5vFg6Teff72G5UJeYKwT+o4Lh3z+bmvH5k8Ic0Ms8cgOEf87T87fghQK4536s
	S1eiCEwnFEWp8UUzMFVnVJ1IL8xhyIhgfbElsMRp15KDix1XeGPVdgzjGynf9YEAgKlZnxdVSw6
	qztM/f46YVPm0i/+PBqS8pXCAaHzQzKE2ujDI1NiV1FV9fCKBj7UOYwfnL++iBQk41/pVGW2V8e
	hOvNr4gpakXmMExQUyCpy+ujH9TPI41ynj/j/9JdXe9ML2eoETAE3EdUz2w6mXFG3E2oIhTRjUW
	ro8Jw+mGX2RRQnZocg==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr590656805e9.33.1795969364627;
        Sun, 29 Nov 2026 08:22:44 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:6e25:bffc:afc7:a46b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm961918615e9.10.2026.11.29.08.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:22:44 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH] [media] gspca: sonixj: Add LED (illuminator) control to the webcam 06f8:3008
Date: Sun, 29 Nov 2026 17:21:18 +0100
Message-ID: <20261129162204.167312-1-ryarnyah@gmail.com>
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

Signed-off-by: Pierre MORVAN <ryarnyah@gmail.com>
---
 drivers/media/usb/gspca/sonixj.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/gspca/sonixj.c b/drivers/media/usb/gspca/sonixj.c
index 2e1bd2df8304..83dd99114ab8 100644
--- a/drivers/media/usb/gspca/sonixj.c
+++ b/drivers/media/usb/gspca/sonixj.c
@@ -2057,6 +2057,7 @@ static void setillum(struct gspca_dev *gspca_dev)
 		reg_w1(gspca_dev, 0x02,				/* gpio */
 			sd->illum->val ? 0x64 : 0x60);
 		break;
+	case SENSOR_OV7660:
 	case SENSOR_MT9V111:
 		reg_w1(gspca_dev, 0x02,
 			sd->illum->val ? 0x77 : 0x74);
@@ -2903,7 +2904,7 @@ static const struct usb_device_id device_table[] = {
 	{USB_DEVICE(0x0471, 0x0328), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x0471, 0x0330), BS(SN9C105, MI0360)},
 	{USB_DEVICE(0x06f8, 0x3004), BS(SN9C105, OV7660)},
-	{USB_DEVICE(0x06f8, 0x3008), BS(SN9C105, OV7660)},
+	{USB_DEVICE(0x06f8, 0x3008), BSF(SN9C105, OV7660, F_ILLUM)},
 /*	{USB_DEVICE(0x0c45, 0x603a), BS(SN9C102P, OV7648)}, */
 	{USB_DEVICE(0x0c45, 0x6040), BS(SN9C102P, HV7131R)},
 /*	{USB_DEVICE(0x0c45, 0x607a), BS(SN9C102P, OV7648)}, */
-- 
2.53.0

