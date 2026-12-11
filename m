Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007757;
	b=YbDhk7QnTt3ZWd95BmWl9XDFGV5fYm5EzaHQj5As9rXJIfdNttMJo0T5b46YCJPKI6EC
	 saPDZaQnNlnxHejvzEzqAJv+Qdoz31SUW7Yf6nJPbQmv7LurOzxCezun8kdvtl9AD3cyO
	 eKb2tyZkdI1bQIqbmGxvcH1xt1n9HvFXqa3UBuX5dMIZ6mNY1SMN8h8E43t9vwcLkl2Ei
	 eCfZ7OUve2j7urty4Y0+FWetukPz+vHNbcFCQjBPW8um3mX0xJChQRDngJLvKi+LDQHYe
	 3LmI5pTp/+3M13NdUAejc0bVal0uyKw8gXz/XUCbm6+nGY2fHrnQt77odmEMOLzydbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Um9/EHY5n8Q1NRNjvuz2KAomIsHfGNtPKEQxVcAGh84=;
	b=07Yggf6w2NjWvl5Uv9x9GYwk8UDdxqERSWLAoy7O55rphC77qmwZd/M1fWo+GCZofI7N
	 lBrYTxrcY9kmFrKXF8MtTOKEdYtNOH7rlT7yQ4ArS/vfT1uWHFL4adEnC5JL5UJitIBlw
	 jvkA53tMMnlGxnF9+MFmb9W86IDhZgt2qjOEOIx7XyHrnYG5g31MYoGgIuwoXJpMia3U6
	 pRs+JSFCa30/Na2VyorDK2cOlU3bWuXYcdggyamxgSgophGL4vpbYV3oWBwcMR64DDmYU
	 XZ6t/Gq/x1dXkn4hx8YGMyLqw3P98dEUWcXxeV57zviA0Syjs/Xc0uce+UT/mQCB6Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJP9HZb8;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DC6606A331
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 16:49:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DC6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJP9HZb8
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso8828945e9.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007755; x=1797612555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Um9/EHY5n8Q1NRNjvuz2KAomIsHfGNtPKEQxVcAGh84=;
        b=PJP9HZb80zdH0zSdlmZfBd8wjI10rSPSKDSXP+J+7AcPJdydwfRdNVraQv17ttJOhi
         9/RDQ5BGfcJx9hafo2RrK1u2A27AdkzNO+eKvn+QzUbYSNUD/GfbrW2uRhoJeztA5vaI
         uZ+qOTlZl3FKpwYBbINclKEk9noXjvWBeIJQodIyOORSptcyq6G/Y8y4Pn8M/PDXJhy2
         ct/oXHA/+MprgsDZ8zyB2G2woLT1cRXYNklW0IpxdVRv7DO4jg8wZA1+jmDnk0F9x2Fy
         1HM6UkbdiplDxGofTZpQxVqihL3/2G9BIwRjpWtvbmtPmpMtaDtIfOVpwMBb227QZEm3
         K94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007755; x=1797612555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Um9/EHY5n8Q1NRNjvuz2KAomIsHfGNtPKEQxVcAGh84=;
        b=EFDvZcr9NdrwIErh54qAB76Y96SHNo077wJUYMDG6zZqmtveCuVlsIlAMUMPiRNA++
         dccDj19zPi9iwSpb9hmXtQBfsxz7naBjrh9YbhAzCgR2CmsXbkNtGBJXohqcfvOr5ogj
         cD/HF2K85tCmIl9acNKMWAaMWZ1pu6tYFbQA6gXWTeqyzM8sVAaPA10xM7/Cb5Sb+ohI
         LGLKBzriUQ7I7LlJirRvOrfGzIi5I0SavVFWvkoSdXqsxuuPI1mXPiw5Du4+dPE0HX1z
         7+Fqe3+v4WrIgBWLvI0B2r14Y/52uworJx6oSt22WL3g4DHJqoRVbBl22hJf/5X3sBg6
         aJag==
X-Forwarded-Encrypted: i=1; AL+hErHbx6k8ugyTeaiSjKpcH4BpfYWinvJ3yctHU+3jnXWptjTrSF2TiufR7OwLtmb6yMkCvuaYdmCqS8pEPw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Qlwpqne/NHVWnWnv1zAA8qp+0H2rl5Px9yzGEv/7ExBdl5OjH
	L259ZuR5+SWpd1/vEomxMXIvYvUN+eOdKYlNheiJgL4+HsOtlcrK+GguB4b+oM30LPONuQ==
X-Gm-Gg: AZFdTZd2wpfLe5xW+AyAbIZWyGM7/oo3gctkabWJHG/dp48sFXOZzDjVI1S/D2PFjHx
	zXOgHqstPvDH4Dg6nRQTk9IrLpcdpjPaei7RG4whn3esyzsFN7csCF1bgWYHh28rYF4vFMegCTR
	/1SvgqxO9y5Im8mNzh3eMbS34zEBGtECPwkveXuOXfw5hN3SsZvjxRGPN4VQWxBYJk2mfiXUPRG
	eulJdfjTGJ+Dw4VySZeVuVY24Ol5S3NbtPlYKs56x7IVLImZQlaQ+1Q4L8i2OVoxeFDOI//MtNi
	nUZEJor9+kFiHD5sE5Kklxf1runQdO/OWQFRfgqN1awQ/EC5LAaVj8RBB61c8UVGoZZABI1zT/E
	rw7I9D7h8up9BtIFeBClOm2f4KFevYoGHPZrPqfLmndTo96LIW6P/VSLcqjazWNyjniivNbE8I7
	P7gH933CqRL1jQ0mBOrnvsfUD9zFoM06uYwwo1y7uadGmhosgeZy03Jqc+5wIKI2315eNVNO9t/
	ZJ1zUxlz8p4hm3hGyRYVoKsj4FWIqYqJpHrEem4rs4h16lYP/+tuvFnj9u/YNgoKuC8iRwnkiTm
	wegC699CLj/oAEQdBwA9euX+Oq95Z+jDXoqy81ugA5/JTUS58xImHYg/z+I4EyC7nXcO8tM9nXl
	DGxQFfeEONsb7+uzWFCBCT9JtPLn8KfMvkYerroXPMROQhl1iM93h
X-Received: by 2002:a05:600c:c178:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bc27a450c2mr65877655e9.9.1797007754965;
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
Received: from john-desktop.home (86-40-67-107-dynamic.agg2.mah.chf-qkr.eircom.net. [86.40.67.107])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm65544935e9.15.2026.12.11.08.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
From: John O'Callaghan <johnocallaghan@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	John O'Callaghan <johnocallaghan@gmail.com>
Subject: [PATCH 1/2] media: r820t: skip VCO fine-tune correction on R828S
Date: Fri, 11 Dec 2026 16:48:46 +0000
Message-ID: <20261211164847.1091869-2-johnocallaghan@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211164847.1091869-1-johnocallaghan@gmail.com>
References: <20261211164847.1091869-1-johnocallaghan@gmail.com>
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

r820t_set_pll() compares vco_fine_tune against VCO_POWER_REF (2) and
adjusts div_num accordingly. This correction is already skipped for the
R828D, which always reads back vco_fine_tune=1. The R828S with a
28.8 MHz crystal behaves the same way: div_num gets bumped, the wrong
PLL divider is programmed and the demodulator never locks.

Skip the correction for the R828S as well. librtlsdr does the
equivalent, using a VCO power reference of 1 for the R828D and for the
R828S-based RTL-SDR Blog V4L.

No bridge driver selects CHIP_R828S yet, so this has no effect on
existing devices.

An AI coding assistant (Claude) helped to find the problem and draft
this patch. Testing is described in the next patch.

Signed-off-by: John O'Callaghan <johnocallaghan@gmail.com>
---
 drivers/media/tuners/r820t.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/tuners/r820t.c b/drivers/media/tuners/r820t.c
index b9a7590ae..edeb50958 100644
--- a/drivers/media/tuners/r820t.c
+++ b/drivers/media/tuners/r820t.c
@@ -615,10 +615,11 @@ static int r820t_set_pll(struct r820t_priv *priv, enum v4l2_tuner_type type,
 			mix_div, div_num, vco_fine_tune);
 
 	/*
-	 * XXX: R828D/16MHz seems to have always vco_fine_tune=1.
+	 * XXX: R828D/16MHz and R828S/28.8MHz seem to have always vco_fine_tune=1.
 	 * Due to that, this calculation goes wrong.
 	 */
-	if (priv->cfg->rafael_chip != CHIP_R828D) {
+	if (priv->cfg->rafael_chip != CHIP_R828D &&
+	    priv->cfg->rafael_chip != CHIP_R828S) {
 		if (vco_fine_tune > VCO_POWER_REF)
 			div_num = div_num - 1;
 		else if (vco_fine_tune < VCO_POWER_REF)
-- 
2.50.1

