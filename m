Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972337;
	b=yRrdEYpLlEINFUuZefu7CWfFgojDA+jErWcBT0USwqRXLVVmRUuMRlio2MNoJHwW9sXs
	 qH1BnpTqvmUqvzc5wSITbIUx9Iu4PyXL1DW5SYuUD9FPMBWz5+7gcpsctDLnp9hbBLRrW
	 gGgLMAzSmIn0DEo3ZiIlkoVLHDVRp5mUFIYWM0URX4+GWno+3FyDFZ9AKW8wuSrr82uf4
	 UhBwtlLjSmaJPbo14MsXtPxkBG5tk92rmPJxg3w9oeZtWNEAQndkPGrm2Z2FOhiRK7mxY
	 kWIch/2gZ7pcg3p5FcceOtkhF3XeO6ifc5H5N9sQthHPSBRpLs3Q3GWLYOZqnKCHXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972337;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=49oFwE8W3IAetH/lsjRionjWpCIpk0vPTceXV2ztwsE=;
	b=JElaDbnPTlNgO6olDITTrhsEl285z/5Ep9JW7pdG6SjdsGLty7v4kK2wznNWBJlXLUkm
	 TZ4SZ3RzjocIe4ay7gjKj5TmsGeI8eVSTHWbZq/Oq/OsneMFeuOD5mhzgJNyxOuv/yA2v
	 aEsV/+tDftBxP1KdTuFkMPmLjcDCyNVPmM9UbWk2nGrT9fDKyVCNIgrjG9V3zPjGW1DHV
	 95gteGpn7lsP8IU0FMiThdlpu9obJMeCUDDGcknQphSVIRLnTenU704RvYHSkedHpD4Tj
	 /s/dQ6nA57awlrAqgpHh6rzb59Yh/yfIOtK/MCmW8Fm1W5NtINmThtzUw/eI0lAH1uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RIuaSXNb;
	arc=none smtp.remote-ip=162.62.57.137
Received: from out162-62-57-137.mail.qq.com (out162-62-57-137.mail.qq.com [162.62.57.137])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B6E606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 17:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B6E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=RIuaSXNb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795972330; bh=49oFwE8W3IAetH/lsjRionjWpCIpk0vPTceXV2ztwsE=;
	h=From:To:Cc:Subject:Date;
	b=RIuaSXNb77d+38eqGRocUTaOiNdPKQDYeJyTtVMbJLq1nWkqanq2PDX/lzGZZX43Y
	 5qMHNhC6Iz69XWnzIevjRy7GdVSdOoLBfZX4fKNnNdZ+7/4/bZ71GAskcg70wjAnuR
	 1/qIeXyxxRrXC0AvmTOAtkKyOMS4nx/LEv8dSbDE=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 3073AC34; Mon, 30 Nov 2026 01:12:07 +0800
X-QQ-mid: xmsmtpt1795972327tgkenvy18
Message-ID: <tencent_A42A7DC5FA0672EB55892601EE3C33448305@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+LH2NcV8QS3FpShY+jJuUmqtLL6yBoPXVWvUIct1rFWawqKqVC7
	 tUIEKaHE3tvz7XaLqrXaHCRCj4gVy280viQVhuxiJ3hgXsmSDnfu36daTYuTdwYGzWmuzQs1WbPG
	 86sPdcEF7XrMIIPcIo9vbpaAFkMM0yCE2FgsQMXhztDe7eI+L6ycukftWhXsn1a7HbtgDecbWOj4
	 Gw6qpHRWBHnJpEWkv1R0TitRDU0lMn0enWT8+IV0fHpQxrc+pDbgE2A5HfrNbxEv02glvBFYHSzv
	 lRiWv8/GLiMUyAu5Lf/jt6kgn2f4vUMLRMyMMRmh8g64hVRN8zGv340O8qSdrNFcoWpj42+JH+IY
	 pvCtwt5rTRGB6jxLFxJpFy2M5jLJO4pg9KX66387sx3BuZPQ3M7oJnqlCq8uPxbeSh3g0iRAqIzd
	 RMkDKhxMhS8MkhuMjY1BFeOH6eselNo6bokLm0k33NW0l1x9fKNEpmbrTo1KU5ehd1wMsgktFVqB
	 2xqXZnX1RbMV5EkzKZcxlZ0VYMMzT0YNTSyD8Gfw6Cmh7SMSXRxctmIDIpGEs0dA7lYhWnPXe4lX
	 lC5KEfnI0Y3aIgQSP0E481lbl/fWy4/sRJtEhEos9oHhQ8tsW53Sj6zWEmNJRdwBILYOP2SdEN3H
	 WiZhrbFFyIGDCI6VZ41yH61E1B2SFU/xaqm0EKfhyHs7Q/XjTEDumA2ubekRRBqv1awTQj8ZNP+I
	 x95b8ji64iK0tCMVkSbLPXNQElCix76WZBk+k090pV4oY8aw3Mk5jEPcAXKIlaBS1FCLp5NV4tHg
	 42CnGMDSm3hgNronrZo+uMg397o13HeFdYizimqKpyLfVPXqsMPfi94+Ehu636xdxAMTjCcxZtbA
	 sggfybDy9hyz032fYZsy0HGzZS6aMSdL3qMI/2f3ne1NetcGF/pBzRzV5yZQWm/cmcS5vXXPUTiH
	 ShYqCSBCCyUmSmXo6x1yfm5PuKx53EgOoBGd7P/ubUH5zA89Th4Ml3Ftfan4d4QhbDqCc298KVRF
	 QZoJvTmVmvBkIdA0//3oUb1Z0byX1BBFz7xQ8iks2Ku75hPMyG0D8OfwNoW7N2iC/imFKk1okHjH
	 E62G5qLv6bmool6zY=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lin Huiyi <xinghui79@qq.com>
To: tarang.raval@siliconsignals.io,
	elgin.perumbilly@siliconsignals.io
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: i2c: os02g10: Fix digital gain control maximum
Date: Mon, 30 Nov 2026 01:12:01 +0800
X-OQ-MSGID: <20261129171201.793318-1-xinghui79@qq.com>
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
Content-Transfer-Encoding: 8bit

The digital gain control advertises a maximum of 2048, but the
registers are written as an 11-bit value: the low byte is written
to the DIGITAL_GAIN_L register and bits 8-10 to the DIGITAL_GAIN_H
register, which is masked with 0x7. Setting gain to 2048 therefore
writes 0 to both registers, silently applying the minimum gain
instead of the maximum.

Cap the control at 2047, the largest value the hardware can
represent.

Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/i2c/os02g10.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/os02g10.c b/drivers/media/i2c/os02g10.c
index 0983214d41..c1b11ec3b4 100644
--- a/drivers/media/i2c/os02g10.c
+++ b/drivers/media/i2c/os02g10.c
@@ -69,7 +69,7 @@
 #define OS02G10_REG_DIGITAL_GAIN_H		CCI_REG8(0x137)
 #define OS02G10_REG_DIGITAL_GAIN_L		CCI_REG8(0x139)
 #define OS02G10_DIGITAL_GAIN_MIN		64
-#define OS02G10_DIGITAL_GAIN_MAX		2048
+#define OS02G10_DIGITAL_GAIN_MAX		2047
 #define OS02G10_DIGITAL_GAIN_STEP		64
 #define OS02G10_DIGITAL_GAIN_DEFAULT		64
 
-- 
2.56.1

