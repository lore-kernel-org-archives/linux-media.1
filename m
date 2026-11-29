Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987881;
	b=1tOalpL/ZcPrcmvdOtcreajkql8jawlG7zsa4lQuyqlUNqhj+awP8SpWAzNFQAHoBAw2
	 ++O3ORjL2qGbfRjWxjCdb7Sk46qA5o80GCw/d9/epPAg85UwDKyvGAbuRHdmQ5nk18HC+
	 HBVtbHQyoIYY4yHlYxAu02NUDFdjUYZo1+W4phptf/iu94z5ckjzCjS0rgi9Zv6iL7XXk
	 TK8oxAbwmqklHZVMQM50hcFoOgyT0bpdX7M9pt6GTTXw/nNgXMWkdMBJcBbmIDpLV3enH
	 TlaynRZqFg2ZMnr0Zx6F/+/hQ08SSrvz3njqHdHRbonZlq8N3kBpfojnOKNhX5miDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=u5l9hrEJJAa4e2GHGpLWdrMy+Uv31yuIoTMcEGszk7I=;
	b=2pQQsZxLBbx0WjphVUbVt/HfP/sNGP4YcYoCL0GtTGeoo+RHe7dTt02yV9tdbssKAecd
	 1QO4XRtjblN8P4W4o7kCEn9sws/4FjyY7eQcH3v8cxCD2+EtspG0Z0S3lKg3bFMABnl5U
	 lAaMb+dXUA4PvRuiaSs5Ghc2xI5vyPguDLdGiDdZ+WVciZAS7yp5mNULokV9zb/0VvLlH
	 biVCfhN1OvhbOu9vTtrIoABLQRNjvUokgm45WPDvPOY7tmn5GhJA0a1SS1A7IK9f5phsA
	 dTMJHTxtXqQnhXU4qUuxc6k+Y2y6Tv1KZwqUKAmDdr0dopR9lQsihTS8yBhX22bl4GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hlavki.eu;
	spf=pass smtp.mailfrom=hlavki.eu;
	dkim=pass header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b="hEp9JI/g";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C98606A32E
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 21:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C98606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=hEp9JI/g
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso90398225e9.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hlavki.eu; s=google; t=1795987880; x=1796592680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5l9hrEJJAa4e2GHGpLWdrMy+Uv31yuIoTMcEGszk7I=;
        b=hEp9JI/g4wG6DiXiyqWd0P3Cbs3JzieOI5ha/D+uA9wayTJPhWzmLwXUwdH9y8M0/p
         zgNvxo3IPMjPtY3yBz4Gy6qy7A84wPbYIdlRwmnJzJHLHjf1DFRGx3UZGj+esSIwApy6
         OzSqafbWykROn5A+HheJlUeaZkvwTCdhPvSFQn+Huso2My81euLbrtcjt6Tr2s5wqdnO
         k8etqMHbCh/D8YiJ24r8qVOpM7SVtN8zOf3kOoKzrffokrQQMX40FuNn9sRVGJsyHm7s
         4/RV/PxTryeGHGQH1DyYGjGSvqxc7ULVjEq9phsVY9Q4lPh0VG/zDZVJBWQKetrEa8SK
         4d8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987880; x=1796592680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5l9hrEJJAa4e2GHGpLWdrMy+Uv31yuIoTMcEGszk7I=;
        b=JVePSVJ+msh+Y19qhKQonxDaKkjrKp2znfHEoYs18cr9LkLrRkHxHQR9Pk5PXQT0u9
         U8Prum/s4wdcvtB1tVy+wsY4+r/9isynrvYRK8sruRg6L6ZKp7IbOSnoCkLDjVF6i0YQ
         T6GbtrwBckdExb3cJUlbXSe7qNyxLW+McCdmK/Ysq8SqgFLA/FFw9MO91pi6231clcuS
         N6MPRSgvpcCEg+hQIZ51mQMBCRCmHLKq16tEtj2FO2+qpPiIQKlHT1PAhdAEILi8cu97
         1hn3gXOm+ViJMBg7IrDdW3jjw3oiZcxsUn12S/llQfiFpHB5vSahbuRvS+5UF5GdMG8O
         vHtg==
X-Gm-Message-State: APuU4Z92Ga6feJpjNrCSbRumZHgEU9GU0wyB7XlEr7qITQBuPpb560tj
	pptc5YbGEeYYWkHi6EJrEaX4e+NRJ3MBAZ44A15wlx34hpn4qdrtmZJbXkCVrihMYXo=
X-Gm-Gg: AZFdTZe3BryqruqeCt1xf4E3Cbqoq7ffdsMK3Ew8SCdjEM1FY9i/JNgjD6KdObfgJvO
	By7Mwxq1UnFQdBTg9t08+728o/WDkdGVJesciQf4V2WBfqi1eOjhxVaCatwH91XaMUMbArkMOBR
	M1fZjM3iCvO79ezWwXhYgc14eiDfi1Jf4qTUrnjNroaYYpnfnsaRptGhthYBnTepf1/yKXbysjs
	yDfqBVnV5xbf8c0DY02FnwwFyLieLRtHoYfAk82KJxfjvWixNCefj2JgUIkr6ub32xAv8lvBwcE
	lWlLxqg4KiFRhtpJr0TTGVz3PUelAuLoHY7J69h7HK0z43fAtJtzuGZ8IMmedbtRK4h0ghLvaRX
	YKuqpBU5p1HiPxjSnA982cUBvIaaMSMjM5jirT7Xioy75uMzyFD+i/DVVDlCGT+ef0ipSCWZNdK
	2ENYKZe04uyTgtGce4ZSTmgMGhQJjgBvlFsGbc0HdmClLfxoWxfGSTMOzuzz5i9q09iguh/k2pT
	nsVN2oKzgWO+kTm2VpGQF2ZJt0k2qU/G8nSlZ40of7FVn8BIqseqfm2xJwFlN50p2G+t2tRRu15
	NyXLvDhsDdYlLzQ1NjiijPWlJ699cMbDglbc18bw1+WGtZn70wIWxcLhTeOL/R/g1+cjCTvWfm2
	qRIhEuCIazUqQv/n3eOEu4dNvALBIleRd4K6wUOoAtlZg8/zHccp2OtYf
X-Received: by 2002:a05:600c:5306:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bb887c9af4mr588602705e9.4.1795987880047;
        Sun, 29 Nov 2026 13:31:20 -0800 (PST)
Received: from [192.168.10.243] (dynamic-2a00-1028-c000-1a9b-42ca-d261-317f-1545.ipv6.o2.cz. [2a00:1028:c000:1a9b:42ca:d261:317f:1545])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm495746855e9.1.2026.11.29.13.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:31:19 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
Date: Sun, 29 Nov 2026 21:28:40 +0000
Subject: [PATCH 2/2] media: ipu-bridge: Mark the Dell XPS 14 DA14260 IR
 sensor as upside down
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-xps14-da14260-upside-down-v1-2-6082ac74b033@hlavki.eu>
References: <20261129-xps14-da14260-upside-down-v1-0-6082ac74b033@hlavki.eu>
In-Reply-To: <20261129-xps14-da14260-upside-down-v1-0-6082ac74b033@hlavki.eu>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Michal Hlavac <miso@hlavki.eu>
X-Mailer: b4 0.16.0

The Himax HM1092 IR sensor (HIMX1092) of the Dell XPS 14 DA14260 is
mounted upside down as well, and its SSDB reports a rotation of 0
degrees too: an IR frame that is not rotated is upside down next to an
RGB frame of the same scene. Add a second quirk entry for the machine.
ipu_bridge_parse_rotation() checks every matching DMI entry, so the
OVTI08F4 entry does not hide this one.

Signed-off-by: Michal Hlavac <miso@hlavki.eu>
---
 drivers/media/pci/intel/ipu-bridge.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index fee488ab2..41d86edf9 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -220,6 +220,13 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 		},
 		.driver_data = "OVTI08F4",
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 DA14260"),
+		},
+		.driver_data = "HIMX1092",
+	},
 	/*
 	 * The first four characters of DMI_BOARD_NAME identify the Lenovo
 	 * machine type/model. For example, a DMI_BOARD_NAME starting with

-- 
2.56.1

