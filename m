Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122964;
	b=mQ2qlHN1QPRBmbV0t9hPd9poqPjmxq4qfQCmZT9HE7lmaX5rxKkZNy0AwwcdYlkB0UnD
	 85MP60TgfxRS15rjnPMPZVljnza42xGj3048/fbaX8xQeFl7bJEECwmGsx23RS3U4AjPu
	 s1RI3o6eL8gHlfgGf8BI/Brq7glUS/0KwnB3HM05dWnpZeANfHbf4N2lfThzoTyG9y/3F
	 lnwPRrvXmtZA2z3p7nLN62K6mFvZaw1xhTjpYa8squ0+4+YRjTia1iausETGXfE266xyv
	 pXLt3bf87JgEGvgc1mjeCrEF1ECu8VMjbVvbwMXVSHWHiVi1Iux4sgD9BZG7d6XSAnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
	b=GZ1ftVAIfH9hrwpb6VQP2sMj7SkqmrdRbgXVtA7nO8iF57D15/DY8FTwQWXzdIgTAntw
	 od0o3yS203L8q4hn0CTDHbkSdS7LCpLSNtU8GVu5DpQB5oKrvdXvjdTVD1iqpjw9FeDRz
	 IF4Cp68Sfxc6FTYzGYYW34Ty8VJUqMeep+gSzPBJDeiHgi4h+Kt6d/Xwy0BbbZ/1h0ra/
	 mM01QG8cHw6acfxwvSWLxfeym8fSH70rFejs92eL+Svc6owhyst3EQByrHvg5Rre8BdlO
	 CnN06y4FgMvuz1kr0tYho9TloaRdp3GdNBzhP6zvcGUjNSLy/Br1CVeMdvipG+R7t2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgbB+m+9;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8146B606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8146B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgbB+m+9
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0426a65e0so65639525ad.3
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 03:02:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122963; x=1796727763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
        b=bgbB+m+9jJ6Ljivdns6pwvqLpPJiVlagVZIQ+iUoc5/EnxvZFJw5p1Ew5zzSiK246s
         qYB3DOngeEpj0IuDzrPHxyaEzI9BZvbFC72SqxAhmXn9o4dNhcbZmpYl/WkvLWPz21uG
         0iqMvvRlEs5m/nhmom0xOTTF4oESJL+hc7PL9S/3gJGazAWt5jzzs4McJGr9bcsYAsFW
         Q/cWcBS9o+cpe2nAVoJplUy+I0/t0jbZ5LEcxQgc7KoivGVDZ8n798oyUOA4uApu+T3l
         ujJ7MuLfYYBMYtX8hcwpVM+9w8emAk3ZIH0v+0x2SgMy43DWeFyj6t8CItaj+icPJJx5
         Y3Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122963; x=1796727763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKweadrzr19q8jYO3pdqOaKAxxOrYwo1gZrhFbJK2yg=;
        b=WjR0b0csykDJ5P5Tox4CUOn5QCRDCgiFyvM2osSwra47oRMsrwK346VupCsue1xSkU
         N9HqxYBinpz0kdmrKW2X/idYUNpPuNDZ0kY1oubrf6JWps9QSMhjwr5qijo8969BGCNQ
         GL7Q7aO1fgG356mU4KBTIDVMhKv+ByK9bKbVoGiTzcwaN/slBkxaZtH/KvF9efCKliAQ
         6S1JvPbNf3rZSnZx3rTaunT8ZNo4HTrDBnmOgn8jEJQhAJvWRPN066w1jp29TDmKj/YL
         YeRBaTH5MSJZ76x3jT3N8Ef/vy7Y0CdumQ61rbbVy6TgiYNEwlNsadt1StQokrBa7H+a
         fwNQ==
X-Gm-Message-State: APuU4Z8JJnqaDZlYt50J1Jnx4PxFgjdHgfg9glKHgWbOqQD27DllmcLy
	nvHPU/hshyB9iCDwlYoLf1V7hfI+OhZKJZDpIGhAsE3ji5cLJIX+okdxVV+Fzhto0Igahw==
X-Gm-Gg: AZFdTZcbo+8lf2j8iig3qPhtWlY81jyCMa2FVxiJjyK/m3+pcbUK9T1hXaIAO9Rz7i1
	/C1mDOW+YCRRrh5GROhO/ZuqEDLChipmhNerSbwUpTUmLaeOb9sxLaLLxPNSoQClBjho0SbYxd1
	43T6DCxir1Y0422PI3nZ/6nabO/UvUgf9jPWZpKIoRz0w612Oux5+1/dU7AhfSqhqEppr1yotkC
	Mg7nhJqRN92NdTZsMgcG7P19poAheGMZilYsaMj+9AW9VvL+USAcYYLtriaG4Fl1X8YMPrjCbHF
	WPgiCxokFXrzWKKbVn5EzSpQtaJvrOk0oN0SF6ZbNnF4++ARCAcsOxyKgMrnMoxgdqNEGESvt7k
	1ioWkU4FjxPnt7BG9mxclTLFG47MWZurTu61/TMeHtlU+B7kp8X16QG76tsqz5S7dNP6PEdtXHQ
	7fDrAKgP3jnnMOi/xGQmyJABBJJOouMqKiU6ymU7MdoNSFX5vsJORBghChleQh/3emYLDv5BqCE
	mB9+0G6KtmmFS7vD9UEFCRU/8qI0qD6Ym30RZJh1dIGFq7bxYwaN+54TWAQK5L1Y0k1z6xpjjcs
	p7Ngj2BsIdI0hvGuVhxT9dgIsft7C36fJsyySLZ9FtnXjet5qEQ7kLFMbqs9Yji1sa8UX50FfJq
	ZV9on7no/WV+9B1N7L9TmApzK9c6m
X-Received: by 2002:a17:903:41ca:b0:2dd:ad73:c98b with SMTP id d9443c01a7336-2f03f215726mr346105205ad.35.1796122963534;
        Tue, 01 Dec 2026 03:02:43 -0800 (PST)
Received: from default-vnic.defaultvcn.oraclevcn.com ([161.118.211.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ea7aca93sm94095575ad.44.2026.12.01.03.02.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:02:43 -0800 (PST)
From: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chernyav.a@gmail.com,
	hikmahgumelar@gmail.com,
	Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Subject: [PATCH v4 1/2] dt-bindings: media: i2c: Add Samsung S5K5E8 image sensor
Date: Tue,  1 Dec 2026 18:02:34 +0700
Message-ID: <20261201110235.3327189-2-huynhtuankiet33@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
References: <20261201110235.3327189-1-huynhtuankiet33@gmail.com>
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

From: Andrii Cherniavskyi <chernyav.a@gmail.com>

Add Device Tree bindings for the Samsung S5K5E8 5MP RAW10 CMOS image
sensor, including required regulators, optional reset/powerdown GPIOs,
and 2-lane MIPI CSI-2 endpoint properties.

Signed-off-by: Andrii Cherniavskyi <chernyav.a@gmail.com>
Co-developed-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
Signed-off-by: Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
---
 .../bindings/media/i2c/samsung,s5k5e8.yaml    | 109 ++++++++++++++++++
 MAINTAINERS                                   |   8 ++
 2 files changed, 117 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
new file mode 100644
index 000000000..3aa50bd58
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
@@ -0,0 +1,109 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/samsung,s5k5e8.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5K5E8 Image Sensor
+
+description:
+  Samsung S5K5E8 is a 5MP CMOS image sensor controlled over an I2C-compatible
+  serial interface, outputting RAW10 image data over a 2-lane MIPI D-PHY
+  interface.
+
+maintainers:
+  - Andrii Cherniavskyi <chernyav.a@gmail.com>
+  - Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: samsung,s5k5e8
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: MCLK supply clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to RESET pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description:
+      Active low GPIO connected to the XSHUTDN (powerdown) pad of the sensor.
+    maxItems: 1
+
+  vdda-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  vddd-supply:
+    description: Digital core voltage supply, 1.2 volts.
+
+  vddio-supply:
+    description: Digital I/O voltage supply, 1.8 or 2.8 volts.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - vdda-supply
+  - vddd-supply
+  - vddio-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+      #include <dt-bindings/gpio/gpio.h>
+
+      i2c {
+          #address-cells = <1>;
+          #size-cells = <0>;
+
+          camera@2d {
+              compatible = "samsung,s5k5e8";
+              reg = <0x2d>;
+              clocks = <&camera_mclk 0>;
+              assigned-clocks = <&camera_mclk 0>;
+              assigned-clock-rates = <24000000>;
+              reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
+              powerdown-gpios = <&gpio1 11 GPIO_ACTIVE_LOW>;
+              vdda-supply = <&vreg_2p8>;
+              vddd-supply = <&vreg_1p2>;
+              vddio-supply = <&vreg_1p8>;
+
+              port {
+                  endpoint {
+                      data-lanes = <1 2>;
+                      link-frequencies = /bits/ 64 <420000000>;
+                      remote-endpoint = <&mipi_csi2_ep>;
+                  };
+              };
+          };
+      };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index f72ce07a4..10b7bf57a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25013,6 +25013,14 @@ M:	Andrzej Hajda <andrzej.hajda@intel.com>
 S:	Supported
 F:	drivers/media/i2c/s5k5baf.c
 
+SAMSUNG S5K5E8 CAMERA DRIVER
+M:	Andrii Cherniavskyi <chernyav.a@gmail.com>
+M:	Tuan Kiet Huynh <huynhtuankiet33@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media_tree.git
+F:	Documentation/devicetree/bindings/media/i2c/samsung,s5k5e8.yaml
+
 SAMSUNG S5KJN1 CAMERA DRIVER
 M:	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
 S:	Maintained

base-commit: ccf78740d63813c452c035b57d17a650492562fa
-- 
2.43.0

