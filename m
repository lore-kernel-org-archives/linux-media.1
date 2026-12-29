Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554356;
	b=2N4jNgkpK41Rgh/9ejUjsujG+FKqNgXhi/X/tm2YJ9TQJD9XJ9WdXo7v2BaEn77h65NU
	 7bO0MPGWIMaYcf7CAYjetHnSSNh4AGmixb5m+1Ik69XSq5VwZPq30lSMCoQwXWGqwm8Ot
	 4Y0FX44x67re9sjoJnIJQMxnh+rDSVvqBQDZ0Fea+ZwuHqBvmyqmWvwYEW2Abtbv/9DVQ
	 aEhXC0B9GvJSs0PBruw6G6bdbqZyb87GpE3ONlLN+uhSPwnyiQynl5E7iaPF50uDNSBMh
	 OjhYrlKg8fsygggSCIXQTrAIFzzDOlvWrVniX6NCBYv7G0xe33YjeU5hybu712kqBHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
	b=GzHjrlA55mh/1Fo2A8acZcdl1yq+9hV15f/2ughjRcfK4R94FIL89rcXAoP21ZpqoFG4
	 uiUDWNB9ja0sK91HbEVbfo5UlEsGIX5It0XuAHrkEPbCT7MJJhmg/tbvEi3U/+Cge1hRu
	 Ny2lJZPOf1XfnkstAM12uiZwhQxkwjhDLIQFkPqkb4RI+N6F4aeyroEHe3/tAFuSMf85Q
	 TqiGsu1iYKXAyNR7X1UCAr56vllUoTJtQKGsaSf8fn3fuetTe4tfKfGAP3gFmy0DnyS9m
	 JtqXhwSh6/LZnXGbX8rFDqkes4GzIxQoUUN3WH/uMVtEoqlqeIMbfleWxgwI9/e1eHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE111606A683
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE111606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso13853803eec.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 06:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554355; x=1799159155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=SE4T4GkWJT7fuHc7yFjUv6nxi33N2b0IYU2XDmwj9mR8YUeFSfl2uvoC3LKsfrc1kY
         UgJ0tBf1WIW5zL93vXIo9nKznJgimvhl72+3KKfRYGUuTI4aMe2TYZFyHrabxr/dJ4jK
         ceGnq5R02bLCWAfV8z6eKWwhC0iTsW3jOndCeVog088sRQqgUB/Pz2TSgy8Q7BQdpUM8
         5SaDJzyKyQUnGadExy4Lwvt3jiuANSrckV/VLrhpBpWmddJ8d3NmXmlwYHTSrw7uAk1d
         dPyJ95qIF4ZgqURwDP8uhQviEVj6Y6IfzDPIXaz68dBVGCrKGbqsCuA5KryJUD9btD96
         tzgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554355; x=1799159155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=d86HdnR87oM95mBF8drcnPoHmqbw/6MVGpbQFbv+5BaiZmMRyEnoxFqQebPa/Xi3/U
         iyQXUA7MJLAQvrAUho1CGLd0ExIGF9/TijXcjwnBXIYW0PtQeHSEHotuQwxSHyQvBY8q
         XvDx/hvY9VYysWddFhLKdV8zSnDAH5QJi7b1BloLQ8nLMDkzQB2MxZCnigcd2YooMXqK
         gtiPOSWn1bJsI80wPY68G8jUC8Hh3xRoOlys9fQ4nKD909N72OPUWqGOepFDcumx7l6s
         Mc5t1d6nbZ/kcWDnJr3KPfdI0Vg6N9bpV85XYE86L0PlOlRmknnauCatp7xxSeXViL1c
         jj9A==
X-Forwarded-Encrypted: i=1; AL+hErF9RXIsRoP3lFifCX5fcHtDRy4JgKXRVetAl2tmO/kol0s6goiU8CA01qriWYAkX54V3KXGvhVeygSHeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWwB9PNNZOx0FOiPEK0TUAJ1mBBOtBPwkeeA536s2DQLf0Lwrh
	fsTPmkXopElf4Aqr1DHneM/AiE5AgIF6oIqPa+IyoB2WL//FU9hniBNK
X-Gm-Gg: AZFdTZf+hQ4an1TQMOHL6M2H4JOX2ie2UfUprIHGOYsSyv29EqZsFT+vwcwmqb0QtvF
	YotiMa41KhCG46t+tpBCN4ERSV6UX02fFafmr/J362FEuMn8O0qDvPqi5blKtlvVJ7b08/C0qkX
	09xJctni2H/FlXV84SdxHQmU5L1VXJk26HgFzu1A411oyRhZvvxYHyTXTWz8pnjn+e8/RWirMMM
	r7O/yW++C6YTpNA0jYzQgZmJJziQO2wPl1Hcu9V6eDQHkE+a7uJzFFBBfuDtHnjcwaIpygOje8Z
	Hgk2sdKhgeW7AijEw7YuLXKhjZUwcbt4MXh/mB4TdMTI5bSAqcj0W1EJwZ3p4no6REC4fFBzbcB
	uouf3G1EmT6eswbC2nM66+3sMO4tlleCtbjvDrEKAf79VlnFRmGJWgztWyZICC3YJjwx/cGCpGz
	/XyHEQ3G5HpiJf/Uic7wVa6VGVLt6FS3UTJoCbOcnS8KNayLfJxcPU0lV8e5hW2+H2zE3Y5WbQg
	lVQVoLNVGIF4vKMovdKC1xWWCC8MIEK4T+5W8VGDJP/mgSwmTM+jU3bnDvzIn6qeJllXVlr5baV
	28eZT9aLcZwkhQqqMaMGwCgaX3FP88u7mRr7lWbndhOaeGKSmr/HEZMPiOM=
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr32952163eec.21.1798554354864;
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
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
Subject: [PATCH v2 2/4] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 19:55:26 +0530
Message-ID: <20261229142530.553993-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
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

Add support for the Dongwoon DW9800W VCM driver to dw9719. It is
register-compatible with the DW9800K (same CONTROL, VCM_CURRENT, MODE
and VCM_FREQ layout; no INFO register) and uses a default VCM switching
frequency of 0x60.

Mask dongwoon,sac-mode to the 2-bit field width for DW9800K and DW9800W
so out-of-range devicetree values cannot overflow the MODE register.

Tested on the 10or G (Qualcomm MSM8953).

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 drivers/media/i2c/dw9719.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 5d5da0439dba..740802720ddb 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -70,8 +70,16 @@
 
 #define DW9800K_DEFAULT_SAC		1
 #define DW9800K_MODE_SAC_SHIFT		6
+#define DW9800K_MODE_SAC_MASK		0x3
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same CONTROL,
+ * VCM_CURRENT, MODE and VCM_FREQ layout; no INFO register) and differs
+ * in its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +87,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +153,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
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
@@ -189,6 +202,8 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
+		dw9719->sac_mode &= DW9800K_MODE_SAC_MASK;
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +459,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +469,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
-- 
2.56.1

