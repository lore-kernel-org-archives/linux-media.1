Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535901;
	b=hrx1ORobh2aCOOLY5E20nDWJbP3+dKc0+OYRmQ89fCD8EzXKmtuxXCTUf3UMOzLNwpoC
	 AXJ4/pbQL3pv2HeY5VEhn1dCn5eJVj0KnYhvLcYlleLNhYicM7j0ZFHdnLaymB499c+Vb
	 LjQoFppZuia37PD9ZQbxhI47YrdWkXdmWfo/Sdxz3Ets7qGeIV44kZaROhyLRLr1h+vFZ
	 n0J7QofXgUvB4B8qQeVhxU/7h8Tb68fQp8Cr8osgfmXbn/3huuiUiJZ3Sgiy7dMdpgZgA
	 LUXB8lHbBHiu8E/WNF/ae6W+vgVqmPnxVecJTdI4e0WNQpalGHzDmTAy3uKdQv3M7UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
	b=BjGItkV6JbVdQDlEtcrqOAJmsZRSLrSZZi9UKVAX8WFbaiqOpKEL9M7EAgUOCurfAF12
	 pluizSdLIaXaoVzD28O1QL0jJ+7ZWbVn6xrThE1AQ7PwQT6wbKIK1LNv+TrXAyBBuOBcv
	 FA6Wg/6dMSxLmiagDvCAS75knZU307XxrUDkMw1jBeQpZ5AxwlOXNikZIiVmO4IAWlZYf
	 lETB1BFq+03EmHrdCJ+tuQSH6hS4gdDqUnrsGn3c8TytkHHQC0KxwqeVbt7shi3gTJv9l
	 lijz0EeapMA3ajwMMLDn5qLEA2gLeLl2aEgCyIODGs4qDDheKs+fN6lXDnV3hlIR/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A24606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A24606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3baYX7Z
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so4734345c88.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 01:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535900; x=1799140700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=E3baYX7ZmUdJt2tNpGmqA8XwHv/KWZCBSLGKrDKbIjy+cZ+p+S/DAVSr23jcqshIyO
         I8V9KvdKspWN6tyaTP7S1cc5Bcq2OEeDF3bWKTdnKao4j1Y1HFD115HfMt7u7vR0pzPs
         pAQ4mOCw9pEFMvTi10WwSto4RtOfATg9gi302Yx/Cf8FI1XPgJZXFRtzbqQRMDgiQ2Ke
         N3qYp9YAot091QZXbBn+N1vg/EUDyK/d4mket6eISdoTjP9eZFWbiEakLhoxrY2qR1Ex
         1ON1i4+Gj10VQnjhs6wQv1fg0zSwswKte1hO6mjQ4FP+YVoBRHRTUjB0HG99ipHOehD1
         2/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535900; x=1799140700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PbCfKdh/pWDDAZ9cLWY+I3AQPblVOXW7O48ydg4kq9w=;
        b=ZfxHGTybuPGM79nqSDzU/WwYF40ECAGodMhcQwDS33O209IRtKiEWGOW7fnJ308WxL
         8QASaKMkHmjZEIQrPOm6ELylceIYAvuxaW+gVyL8OiX6TGe+1mbZUDtt0CD1xGEgZhFQ
         q7thIJT/jKVgKxBVhqQH1RLaYXsO50cx7ecZ/QBMid38IxnoIvU5+mdqKU0MVOmK85CX
         rPyXDtTkilJNk1uKdixpv5RdptZmv+9vJGNxy+RhQxPPjGwFXfpGpS0aGsz3D/sa6dAF
         j8Q1zjkymGG/xYTr+RIHk1bWDxYCUnU/xEzfjws2PUTDkTCJuwvDKAvtew+bsoeHsdBn
         HyDQ==
X-Forwarded-Encrypted: i=1; AL+hErGAjrSFH8WEfJpjWSn1ub930shHkgEYu6D2TyGioAui7ePisPNbN/W1B8K+tciQ8ws4PRAkSdh03GTJWA==@vger.kernel.org
X-Gm-Message-State: AB4q+uER02BgTR0UfKY6Htv2jd6uIRaEhX5RpmaVVsOzeis4ZIyKI/ur
	R1tiumxJ55HpFobmaZsqkQQq7g9UsYLScqLlmexWeH0+Itb9fwXSicgx
X-Gm-Gg: AZFdTZfMjuFPClkGbrYcYAMWVARYkrkUTrH6xKoEI6sFiqPjC+yzOKQAaptc4sQcHIX
	q//Jxr5Oa75gdURnpcSTCmTEfU2gjktNdwCyZv/lQVJbiBkFmtodn05tgwM0+OMXHDXHaxu0sgP
	pb5bNjwPsgVQ061MXrrO+7uTHxXXvX+PepkaDn0tlTUAd5M8BWVwDI1SgCQM+U7XVudjb9deQ+x
	pM45RMWknXCFblKagvdwyt105apnQpaI9eb4TgERVdARQtyqQguNlBVCpiVMKtQyvMAzeN2dLnU
	6AnxrWqcxVbs9RXMoq+7U2JZi3D8bTjUllTAJp6hczwSo72xbwLg1WCOGQKKkpFeyIdr/yrH6Cy
	erXazzNbuKVcPYdereupV3nRN77hAfZBjtjvUCyCs82JXE8PXRx2yRQBzbY2i0mbM8hjWEakZC1
	A/ivE2YfrLKTl0xGZXtoJqTSFrKDNMZpYgLUsaDYqgQsAKe+3lVOmqUM3ReQLqW7jPIDDLlXBBS
	iYsCPc/q/IjEB/HKYVRU5Ptqgs6NWaKlHyZDh9wcSbOdRV94Z54GPFzpt7JrfApwOU0DIhwbF6Y
	j6kh1hJbhg+TOymjIKs5khJyR9GRSM6RvIFRJ2vwDpNEuKwKs6KpqV38515h
X-Received: by 2002:a05:701a:cbe2:20b0:168:3243:c937 with SMTP id a92af1059eb24-1c9b8186998mr20372718c88.16.1798535899744;
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:19 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 2/6] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 14:47:19 +0530
Message-ID: <20261229091725.345469-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229091725.345469-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W bi-directional VCM driver, which
is register-compatible with DW9800K and uses a default VCM switching
frequency of 0x60.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..a2cb94d8d800 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -72,6 +72,13 @@
 #define DW9800K_MODE_SAC_SHIFT		6
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same INFO/CONTROL/
+ * VCM_CURRENT/STATUS/MODE/VCM_FREQ layout and SAC handling) and differs in
+ * its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +86,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +152,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +201,7 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +457,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +467,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
