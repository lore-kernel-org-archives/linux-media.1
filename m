Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639474;
	b=waLkFeiK1dz5WAhhF7hJrUAM5JK9SpWIi0sZaYLbLYdjIDO4cFpRoJ+eXsi/pI0525/R
	 5w28UxndKT9bKq56Jb8b0b6BYqcXXvwtV6BHNNlnZN7gqXykU4aeKym0T1e2NjAjSlYsx
	 /x4uNxSKUqNw0tiAU7H4KlGem9MCgrmn9tiPQHMTYdXG7wxSQIm0sVDcHPduDYHXkKsXB
	 L264cLlMGOQlExOWN+h+CR571fNFd3JKuE2dNMlYbghvSFHV1z+ORygMWsSdoKF5v/OLA
	 IiKj6LNsumtkbk+v22KmKZkBUDn7+Vd03rK7BDdCQ/1nEzxa6iu0RXNHjDx/alDMyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
	b=behRsBa8Sb0vU61vl3DWN2VEircjNLx70CxFP1r8W4E9MHbNe6uFrXf9pfUY780J4HFe
	 SU+k1wbOJagOqvf3UgAhAwDETlkzGU9L+73R2l+Y3m/wgdoDxIa9H9P5+ZJMyvYt4fYSe
	 PB1EdX0Bo2PZG2Jo9D6t/IMiY5HeEdBMzLkracuc53clySL7vVwZjvanfX04lB3siCm1W
	 g+sGyDhED6DdnjlDZK2ej9PheAAzHo+PpnkYu9gghvJmfQzZHNESb5ht+dAVoA0+H9/vY
	 HEv0CoonoGVrOsfomTkcDm7N9E4Qaic5WYavnAUYOGpR+k48L1H46UYkhnuQI41jrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDE2606A69B
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDE2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso22187505e9.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639472; x=1799244272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=GJUAD6d5d4hJJhg+LCugEjCRHLV6eJnb/8FympYGifSFrk0o4hDF7ZJa7kPNzkK/me
         DRC4rI5Dc0IOQhoGhbAgC2AF43p/9WlLwjzvFbfF+ynZwtldpTRZYSK9Sqj2mu/oAdIi
         45f74oP5H7p+L4j2GrZa2LYuamlAjXLcZhGrH7YfNuZGtxK02RSsmnPEkzh/SmCblGbV
         iOgo7JeseIZdJDn2QhWm85PM+nmz7evit/47t/8Ds4Hwvb2svdI3TY0qA7m7B0cMRYZV
         ZHTnFga6yAsLNYvg+5IujYnnhBFahp5/Q2MRT6DldUUXg0gRsrybzyPUkro3GNyqG0TQ
         fgvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639472; x=1799244272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=g10v+HXaxVtwjuizUEYPQkfHwSi4sQIDLf33H71YGXnaAyA/hKPLI5WjRgnGJhlig6
         enytT/8enqYpII+In//+CYl3ObgpqkXqAwCE7vL/cBmBHpsurux+R5Yf3ER6dHlmEXm1
         XX0GxA0Lvc/IR2u8cMfPbnG/myXs4XL4C3lLTuA96Ptml5tHzXy+O2zogWZmxFOqqhJn
         N51+8KeIzaYOWEvWtkPFMXCNCeByPGGnUBKjUFBc9NdzBJpRCJbfgGYfY1JTwVy7wpEe
         dOvmIdI+BW1OJkHPdOW/XHadw/NqCNTyzm2PpZzTQ6PPe1Gam5K0uE1gLyFoBVqir3Uq
         dOtw==
X-Forwarded-Encrypted: i=1; AL+hErGk1/AFTdwB0Ol/GZU5la4Fu20/6X3tNoUz2X1rn+HyrSsgKx2RT8EGNFlhxTOA3aIoSyNmu8NDRzhLKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsW92C2+XH/F26X73CoLGeg7OPvEBcUA+2NY/VeRgpe91cXukz
	2jf67raF3G50JDhQGABkf49t3+S5cOsXRdNuYX1K3KxrgGYUPiZEN31O
X-Gm-Gg: AZFdTZf2xrtQWVJEHaWHT04AIgMsThEdhbhjS325wltIvyC1DYl0A0TDsz461kox0dn
	XKzf3zPcli2Ic0put2SCl6QnslNEJco+RlySPelNxepEdCAm9kio0r1EehoQjUF6g68JIjPf8VH
	RejEekcDaeh64OwKeh2AE6VC2QURDQx2e06wZd+vferhRhm5TorYDe8+4BsrJ9NCx47Vwv8zH+u
	Cbk7Bo5WrxRuApbzBaLpe5jKf0chQqhrXGV42aFVpdk7dOL5k109XJoJsbLFJMqv3RlKGy2Ofpm
	fH+rcezmfrG4QLWmiByy5dd+8bLHF81shJCQELCWRJyMVHdi7HEP/TEL0CsGxz144H1+w5Yl90R
	czvlFP8RxJnN+b+Ib7eLgGg1Y1IYV5PAToKu4hV4NP5X9uA5pKmZGrzpubLCkhFpqA/L7KWwE+b
	zzUBPjN4NwuPEkGBR6NDJ4h+tQ8+abJ7/q949TD2xTke+jIVoo5C1ftW53egFEM+r2UXzyVK8NR
	lRLiPnUGpUAZcALLC4Hbqvj7LtpwIayv0op5XkNIgik8gMS/7d38zBYpA8zMEE0KPPIMUXb3o9W
	PeEzTYaqrG0UnAuxMLuZ60sXqWfmrnsRm72c57OsLQ==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr428461395e9.17.1798639471971;
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 2/3] media: i2c: ov13b10: add OF match support
Date: Wed, 30 Dec 2026 14:04:06 +0000
Message-ID: <20261230140407.72041-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add an OF match table to allow probing the OV13B10 sensor driver

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index 4910f0f77..d80dc965d 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -1706,11 +1706,20 @@ static const struct acpi_device_id ov13b10_acpi_ids[] = {
 MODULE_DEVICE_TABLE(acpi, ov13b10_acpi_ids);
 #endif
 
+#ifdef CONFIG_OF
+static const struct of_device_id ov13b10_of_match[] = {
+	{ .compatible  = "ovti,ov13b10" },
+	{ /* sentinel */}
+};
+MODULE_DEVICE_TABLE(of, ov13b10_of_match);
+#endif
+
 static struct i2c_driver ov13b10_i2c_driver = {
 	.driver = {
 		.name = "ov13b10",
 		.pm = pm_ptr(&ov13b10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov13b10_acpi_ids),
+		.of_match_table = of_match_ptr(ov13b10_of_match),
 	},
 	.probe = ov13b10_probe,
 	.remove = ov13b10_remove,
-- 
2.98.0

