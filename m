Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639472;
	b=12lYSlBtIN4yfOaCh53VYuMTgBPOAgHyOssz1fDk8iRyf8JdU7foslK1eE/cvUbMhlOH
	 bS87LvU37YEcMcsHEl4x3ddUp9KZ89Ro55Ob8piI+vzhBtI3hwVNmR9DiHK3h6jGCW88C
	 UPiUx8zhjaZf2hayvNgOUu0Ff0EHAGZXCNexvrrUgV2JzOX/XjsMELjTINPJELtQSHbUD
	 LzgIoEqFpQgfEttyO5jv3bvuyTjMwB1tM+pFozLBJG9+YJAix2r17a9GzC8NicewGy04o
	 80nxh9qtF5KcwagS7E+gBOr79ZzC461tfTBSXbTf1z0DKzK7yEdg3CnTEI1gympBSZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
	b=C+o+xSUZsS+vjzCJVtQS/2twoe6eHVd/vvZaA6tUffQ430nwN48nHwYXzgdx7EafPqFj
	 EBa+J60+JyCohH45nKNJXpzh1JJ9EDESusnkn2bPmJrDo1Ak34bJNw1MNGCv7+J34qck4
	 RH+U5VAv8hlZmjnMzCQnsaWld1rqLRQlNFOZrMXVLbeU3OFxHF5m1d9u2IZZ8suHj1Xz3
	 JPJ9mY32wxglrjOXgO0nFUHHuzok47z6lrx//44mpgljpm6vRKSNYdOnM3pMN+92Je/sr
	 kkmHh73USs6n7QCBGzbwYsHO5dKRiHdsv4VlChewr1Gr6DRnPZhQDrnflyOGB4ddSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ADF606A68A
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2ADF606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00Ikxzl3
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so42703175e9.3
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639470; x=1799244270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=00Ikxzl3LRa9lrZ36bpd6c3k8qTGLIOMSwR+/fHhdJfXkPALJKakQQu13RnvBqZwOn
         cZdIqzM/kwvmx6zsSXAggzAElgBpQC1GzabQvWYG0M7T6LIfPV6fuCfcukzQVNfC70V7
         W4KLv6j67XtXDuToEOUHt292bWaNsL7lV5xGmravavup5jgEaKsjz5khZwSAPXHz5nqR
         qMvY9TtfQMxcAPcSzmZ426oH/penqTbS43A6sYd4r2r11NkrFkZ2KvTsJBEkDMzxJ5EM
         Uq1fmq9KwGZcizzij1preU2Cv7sRWcCaNTqbfEWvSHaXAnuUh4GTeQk06hZyf0ugGGvh
         Ff4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639470; x=1799244270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CN9mbyjyE4+xYo8yMcTikWZoP4D97GTZgNtQSO7sZYM=;
        b=i5cbFeXycDU+QmJKSJSyy2UjNgL+CJwKjSy1v9A2JHgIDBuimVl25LS4cOwFwXGhNc
         CPlc5KLubjsJk+xDUDEsLUVJsCAWIK2IZRXDPeUPSYpVbvUvYqbxyY6rgGj0ohTQld3N
         fgrwm552kWExwBCRXC+siQrgBZU3XMCS/mwDBV2MEtFgg0mzWDCKMKNZpOmK9LeTqfg6
         dkLhooGJsXrsoXHxLHxqfbaFlaPhFyKEBTQoBxLMaN1oID5XB92Ed8sbZseXeJEsmDaF
         n537eQMMNdEhdbwtdmuhgQV5SuGElHI1jd5Qesv+itcU0B9eE+70ozC/xQWNkuvPcIzk
         +c2Q==
X-Forwarded-Encrypted: i=1; AL+hErGYbFs6yzMFLGGE7KLHo5QNjZgmmQ/xy03d5gIpOTIyaFPaD7HzSf13ke4xaovjim6Vp1uCP6F0egaFLw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOz9FSP+QC4Za/fEWiFG9mwu5NfFH8qgIjBpddhoMXpx3qaAHK
	K5yKb1ocLgcva61Jx1tre/noMsZgJmYrWZCqYweP1e6j7xI2qUaFPT6K
X-Gm-Gg: AZFdTZcX9jNYY/+tF3M5gt1GvURXqH657/MWJQw2W9uJvS3zRgeuj9ECY3ofy4rEUK5
	Opv7O7zIvg4MFs4g/BeHe0/TpDjP67w/5fncwVLZtcJR1u9DrUMn4XTts1pXFHVYzpmUfI9iRtm
	pwpoOF3dO3fRzGUCX0v00BNFMPhUoAbpYmdvV/030gTj7ePGkoIwHVki++nSmqoQQr7nTSTJ2Zq
	bFV5M08ySF28FFYjnHjTYQ1YyZg67s++5fw1JGgVStU/+4cXXVLfjbZqAHV+Qu82mOLyXPfkosJ
	dc9y1xNy0hp6yRXAvFnrl5fhY+BniOVqmXhnWbR20D2GoXhyRqM6a3srJy0Gx77UOVLVWGiIJyX
	gY/YAIH2Q7LvKaTxf+ty6paW8GtPfEflrEEFt/W9kVJvld2o7QIJ9a2ceJyFwmAPJHd14vg6A2h
	MNDoga75VoiE4YrTaepjWPQlYDAbY3Rr7G6jhlcVCZbSDC4pL9u5EajTAI99GQHv6bwu48Oayan
	mYY+xYWparg3EEPZXJaWckJJwj8PsXUrJJ/n/g6Ie0M7WjQ0W81xr1TGDNBzshU4rSr/99S7SJJ
	u2GYfjbYenCInE4ypOGZlYgul4NwOxfH5EGMoFqapA==
X-Received: by 2002:a05:600c:e552:b0:4bd:d2be:c881 with SMTP id 5b1f17b1804b1-4bdd2becdc3mr332898945e9.0.1798639469871;
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:29 -0800 (PST)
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
Subject: [PATCH 1/3] media: dt-bindings: Add OmniVision OV13B10 sensor
Date: Wed, 30 Dec 2026 14:04:05 +0000
Message-ID: <20261230140407.72041-2-illania22@gmail.com>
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

Add Device Tree bindings for the OmniVision OV13B10 13MP CMOS image sensor.

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
new file mode 100644
index 000000000..eb909f6af
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml
@@ -0,0 +1,125 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13b10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13B10 Image Sensor
+
+maintainers:
+  - Arec Kao <arec.kao@intel.com>
+
+description: |
+  The OmniVision OV13B10 is a 13 megapixel color CMOS image sensor controlled
+  through an I2C-compatible SCCB bus. It outputs RAW10 Bayer data over a MIPI
+  CSI-2 interface using either two or four data lanes.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov13b10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: External clock (XCLK/MCLK) input, 19.2 MHz.
+
+  clock-frequency:
+    description: Frequency of the external clock in Hz.
+
+  reset-gpios:
+    maxItems: 1
+    description:
+      Reference to the GPIO connected to the active-low XSHUTDOWN/reset pin,
+      if any.
+
+  avdd-supply:
+    description: Analog power supply (2.8 V).
+
+  dvdd-supply:
+    description: Digital core power supply (1.2 V).
+
+  dovdd-supply:
+    description: Digital I/O power supply (1.8 V).
+
+  port:
+    description: MIPI CSI-2 output port.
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
+            oneOf:
+              - items:
+                  - const: 1
+                  - const: 2
+              - items:
+                  - const: 1
+                  - const: 2
+                  - const: 3
+                  - const: 4
+
+          link-frequencies: true
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dvdd-supply
+  - dovdd-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/media/video-interface-devices.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@10 {
+            compatible = "ovti,ov13b10";
+            reg = <0x10>;
+
+            clocks = <&ov13b10_clk>;
+            clock-frequency = <19200000>;
+
+            reset-gpios = <&gpio 93 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&ov13b10_avdd_2v8>;
+            dvdd-supply = <&ov13b10_dvdd_1v2>;
+            dovdd-supply = <&ov13b10_dovdd_1v8>;
+
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+
+            port {
+                ov13b10_ep: endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy1_ep>;
+                };
+            };
+        };
+    };
+...
-- 
2.98.0

