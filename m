Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982054;
	b=B6X7z823hvOCQVZ1zmdy1bnbUcPK2bEXmbvZ15ZBhovIF6iDhKYdnB2iygYXQKd/3fUP
	 Bc7xxKnQc8mV1gP9CCHZwkotkcwh71k3kyEXZOxzx/s343PhwVysdt5c8cybC2vvT9xPq
	 BaZrqMwyKGJcvTMYUxrB+ya6ncXGrHUNr2MEbA4gUi8wmjimUt3WNDFXrR6mwz99aCluB
	 WyUklxktFV410ZQ5Akd2zpDaAkJ2VaQiPKHVOdaGM1hTKJEdk1AU0P2vAZEwOMeVDOAg3
	 CYsQqeA1ewADJVUSljuqT156hkdLpxjbx0q4m9H9ffuSsh+/m7+o8XV5pmkSrHxia0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
	b=iHvNB0WSc9/bMl5/BtSotVOijX60Ornhg1QfTcFZsbPmG09NyMrw5nVk8Xmy05kOzy1v
	 mnG0U6BSfBHEvWo2ZoYIxVZa+lH6Pr9IFGagh88cnCETS5BRNCo5clRZ9WVddPUzfkgHo
	 Xk8Im7emF09SHfeeC7GEe7QAOYVQr9oaKCYRg9ebiZUVAyi9rYXfBJt3luIlsTclm6E69
	 o2tNjJyALbNwY0TS84hQ9MBj04dANtn7h4pwuXtoo/TVhMF7N0yA8jDuqex6GAjYyBmLB
	 Ox6kH7CAwnJ5bj2grPqmou0okRZXbBbLjwp0Uu+y5SubL8DzFJCY7/xla8HuWYKdl0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUlQubUW;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF8606A327
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 19:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUlQubUW
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so6123000f8f.2
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982052; x=1796586852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=lUlQubUWjXmxVavVOeeUhC65VEQyCDNb0sGgmOaXjrVY6M2ZeKxth28sRTzIU5fPbm
         FYEW0x0mitMLRNjxW9PG3lkNVnHycBXVT1sSMqm5lHocaYCapA6Hi8bhSQRGNA7i0Xrh
         I+dURsScQIpAtlIrcs2opmZABRuFVIsOfdkiEke88DTV4tjdRNzp5S65KisIjHC2H9rI
         lR8DyJd8CjGyBALJSCH4bG75K6Lv1Xw7i06dCYtcQHczE/GrUZ1KE3SN34kB0r/Y7hvx
         ZXphIH2qciBc1RVYImCLwVntdUoTnbRKLriF5pcG8/RH7PEyTlnavf2PNOgigrPo2nng
         e2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982052; x=1796586852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ntm5TDBxpW5OJX+NWfbmlz7vOs769k0j+areQHO6ODE=;
        b=xhx/vv+xDjShZ8F5JgBI63BMHP5obSv5E3vhjZX3ojsqxuPuDPhlfOliJmyutWeXty
         5LTxmxnIfk75T0Bh2aR304eflC5WPz93cSK/y29cictnOwdLOk1GGbLqvv8/I8nVswMP
         8m7W8LAbH84mu2s4WXlr7BA0fkMratcHiFvUKSdqvXzSyb7BsRtLafMFQlbXMrIL/28n
         oJOijrh2TQmRw98xCcM+HeEyW2NprvHck6zeCb1WHccYHrRcGDeSbtAc2UQ4n8LHHUrl
         z0eMGFLsxhKUO6QX5haUExNrKvOy8G33EiA0caqW0ywvva9vJsufZ8BfVZxNJOzOYq4U
         KbvA==
X-Forwarded-Encrypted: i=1; AL+hErE8FW7vxkvKylVKYfYk28b01zH8cqOgZvWYHE585j/QlR7YJmx/tlQ4eKXU/SqVH6oFt65trt63xyWw3g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vo44rcwNwcUOz6U/LYfjkQIjfOQbXjcsNaTgFQJV2OJgIbXDa
	8HeKJ/r1PI1ylBr6f7pBva8M8/17GIieeu9OKgxqU84z7KMXUTs1k8PR
X-Gm-Gg: AZFdTZcWuCuhByuPzq9azBUJ7R/GRADOLtd1s1M6VkeejOBXv+FpF28zUwK48NskYpR
	9WdU/NdsxLrmz1fnRod3RO6w15nA9EUExS+AQoMSflmOc4mRiHkI8rpO4jjIWqjnVhq0O7M+D13
	ceFKVT2/YZKkyoodCHhnEUle91Va0jx568R7OzD2LQqHcdCtRMHW3Y21likikBGaRlH9/jEgwf+
	7nPWCqBnpaDW99RpTCMgVRnwAlx8+nTLNX4WB+nmS3uEHxLq5cPOyyAuiElNez+oa1alruhMGb5
	0p/t9lkbTpIuBMJBI9g7W93new3cg51Sb73ytX+VelbD5MSO2D4JXkimbr4yEED3BaoeHBpZE12
	PT7SLIG9YBM/Ip4aW7g00TQ7t80chHWPeDJ3Oh0O2TadSIHYlRoncsjRTCLDgvp/X/Rv8KepQ6p
	ZKAGXb+Fv5viPQzDEIcfj4WQDpSpt3x0HE9CWE8h3Z++Vo+wqDpHd9ac+u2h/R7nr1s+fHP1ZeW
	rYDGUUnaq/XJ5QnzxciwgXlw0uiYXEXJhHppA+Bthl16GRdRBF24vY0CXHV9Kwlq1yq6dvGiuKg
	X1k0ubZSf3FtpHUBug==
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr39565999f8f.14.1795982051785;
        Sun, 29 Nov 2026 11:54:11 -0800 (PST)
Received: from x1 ([2a01:e0a:12fb:32a0:b607:e72c:7e12:89d8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm58778026f8f.38.2026.11.29.11.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:54:11 -0800 (PST)
From: Pierre MORVAN <ryarnyah@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pierre MORVAN <ryarnyah@gmail.com>
Subject: [PATCH v2] gspca: sonixj: Add illuminator control to the webcam 06f8:3008
Date: Sun, 29 Nov 2026 20:53:15 +0100
Message-ID: <20261129195340.15142-1-ryarnyah@gmail.com>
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

Add hercules deluxe optical glass illuminator support.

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

