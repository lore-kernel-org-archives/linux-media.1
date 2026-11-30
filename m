Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023391;
	b=OGaGhnioYLGPvEOIbEiHySnupwI95qVV8+5UrQlYd0mZ2Gimu9shdNnjG3vt40s1Xprk
	 X0d5Gboa8gYJZBEAnt5nI19Putu573n9C2tjIPprO1GYM1F5ystKj37uL4DRRHzC6pUXU
	 y+KQ902P3vuclxOgcyTOUcYlHnNUs7rBMMhI41W0VkSNgMMBmdOnnc6hQx4u+cqlgHM4B
	 UA82kCbKb5AWVjFeySm+iWbqyNxeno4ijR1BxKOiFJVI6kBZtvXeQf1yZ6sFNsBinWNOG
	 GfxCsynoS6zCQtNKgZIytElmWrXkezSdcwC+R4rToSiU1/+Z4e054eOxkm2hc/OvTLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023391;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oc3ZWk33iy1i56ehqXVatQpggfltmlxpX2+9wEh0E+o=;
	b=EBxb6PHbfspuSfgzSo8M+cnYTuEbKrZGjFb5JiYzWr6ihrwI4SoEVxejBFTbxWPL+7ut
	 b++ZAg/4TLJVoC5tVBvZLxy1q0sV8Zv1jfLPD/ZYlzVu1ouyTEOuNPJuR/oknHlOy7hWK
	 a0Jw+JJBp6zvSUjAn6eJy18F+zdfjG/85yKq/4/Ek+OIelNCeecabrBiownIAoYtIgeVy
	 dnZaoA8k49tzASbv35zvRn1CL7tzL0WuAq+z7ofSaWXqFp0F61FbqZ5qdxNtQF2jJ7YMN
	 +M6uZsWcIiwbOQ+Fhaz/OStX/kT3AU+HX670H8OHcukmUciz+XxR4eJVH0vKmU3AK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rA50HZSy;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29941606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29941606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rA50HZSy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796023382; bh=Oc3ZWk33iy1i56ehqXVatQpggfltmlxpX2+9wEh0E+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rA50HZSyRl9Too1A3QLnQKSM3km0Kbrv/z/FjZX5WxjvA1NAzal28zY7ub0f0jde5
	 rPUVOML68QimzMhgJavLuctSK6JyI0WLt37BpotL+AjQ6d3tyeZRM3d6IZWPyLCOHi
	 pJmklwl0KUhBclq5/sl9kROdc98qXFGrOwoqX4dI=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 5C00C860; Mon, 30 Nov 2026 15:23:00 +0800
X-QQ-mid: xmsmtpt1796023380tw7wxp05o
Message-ID: <tencent_0032213532D3A5AD7520415FB76870E11009@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5ubVh/qPWucNFWKJkTIFAf43ys7P+1CpGQ0YUgdWK+U5vrpXwxI
	 ELo6dUZz3t0yuZz+UoGJEQRsBdEcpUmrcP5HaeOauOtstQ4+nU+To8iXtkQzy2dLfbn8OuADJhC2
	 B1R1wp/0PP+JxScu6bB7KbjlVvb1wslXoliWM9NUIljJOMWk412STjsTQJgsZBpLdXmuU1jqksOx
	 WKshA1PUi0hMtVSmG/3z7VvGi0/C7AaqofbPRvwuwwwlK4D/oJVkztRv5EfpIAdUvnCTnax9VIxl
	 YuZ68hBTiY4jaxrPX4yLVraj5PBFfYKg093vrFKYvx1wgsfJj1AfdyNxvfmtD09xIKf0urUl458t
	 J75Jf0A+CjqB219WEP7hhiWimhPk0vyFqEq9U92rpoUrJ2IeI1n756hdMWOobhC1jBjtc4lWn0VA
	 0yv3Q6tIuXFeU6tgvYss5IvFG0n/5M473HKzpvsrWkHGk7Iga1J0Fhrc67rYIyt8mQ5IDuzV3Zri
	 8RthsoL8gzYiX1gnI8wlR97JlasnNerI+zQk3Jso1R5KUU62GbbRvcdEFHHI3t1NtID/ougNHywn
	 geWdxMcaKSPIGx9DbOpb5pe7E3TuZuvsAsaiAgf42T6CVrA6VJnGOk+C/+e8EzG1FjKuAYq2wk5g
	 4H9fjCdggQEx7ErS/yPtRHvCcJiYHzznUdUNcSdIOY8A4NtfQJskyesjPg368zJZYBskqAWkiZ2b
	 /asOcvSSi84hab/QNfvz7wroXgOxMLZkDkFCfP5BSrq0NYWFe0URj+Vivlo2xpHEm39J0cXVQ83w
	 YLpfzMt2MV2yIpxVHnwQmQkpzzFhOH8eoJLCQOau+ZeT1f3FPEp0E4KUPn1l8vV9Nm8Axs/56VDi
	 enlU+DdF9wwWDim5c9KCg5lgmGp6c14x43GIQ87Rz6lzoDEpJOWhIJvjwvalfcQHjHIrz+NeKspQ
	 nrvgk/4bY3XguPHDnvcaRxwpbYHXwuDxfTFsVhxPcTc8zUAP5svALcGpFV32ZXgswQ3sD4uzLwc5
	 aQZZoG6aVu8QjampDepzTBUCt8Lzw16eMP3V8QKgX3ePGL3v30GefyREW+C/0TQGXKQKECEvQM1E
	 Xj+F2d
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Lin Huiyi <xinghui79@qq.com>
To: tarang.raval@siliconsignals.io,
	elgin.perumbilly@siliconsignals.io
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH v2] media: i2c: os02g10: Fix digital gain control maximum
Date: Mon, 30 Nov 2026 15:22:56 +0800
X-OQ-MSGID: <20261130072256.56698-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_A42A7DC5FA0672EB55892601EE3C33448305@qq.com>
References: <tencent_A42A7DC5FA0672EB55892601EE3C33448305@qq.com>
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
represent. Set the step to 1 as well, otherwise the V4L2 control
core rounds a requested 2047 down to 1984, so the advertised maximum
could never actually be written to the sensor.

Fixes: 263d0fa1d46a ("media: i2c: add os02g10 image sensor driver")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
Reviewed-by: Tarang Raval <tarang.raval@siliconsignals.io>
---
v2: Set OS02G10_DIGITAL_GAIN_STEP to 1 and add the Fixes tag, as
    suggested by Tarang Raval.

 drivers/media/i2c/os02g10.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/os02g10.c b/drivers/media/i2c/os02g10.c
index 0983214d41..eb212b2f5e 100644
--- a/drivers/media/i2c/os02g10.c
+++ b/drivers/media/i2c/os02g10.c
@@ -69,8 +69,8 @@
 #define OS02G10_REG_DIGITAL_GAIN_H		CCI_REG8(0x137)
 #define OS02G10_REG_DIGITAL_GAIN_L		CCI_REG8(0x139)
 #define OS02G10_DIGITAL_GAIN_MIN		64
-#define OS02G10_DIGITAL_GAIN_MAX		2048
-#define OS02G10_DIGITAL_GAIN_STEP		64
+#define OS02G10_DIGITAL_GAIN_MAX		2047
+#define OS02G10_DIGITAL_GAIN_STEP		1
 #define OS02G10_DIGITAL_GAIN_DEFAULT		64
 
 #define OS02G10_REG_ULP_PWD_DUMMY_CTRL		CCI_REG8(0x13c)
-- 
2.56.1

