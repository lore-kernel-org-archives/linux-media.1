Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535914;
	b=gOhGE+anyaR4hbvbfIKyaxqWT2+t8mdj/dgwxuo1sBmezEa1ila5rsL0O0pfuDm/nm9h
	 LPGOJbJtlcje9tUyL1P6IlElzqtnD5IBhfMmV+NCxw/5jJ7H6dZa77mbFLk7Aqx4uh5rL
	 fn6G5kC6iZQ/lNBGcxt314kW9bVAEhyUukBLp34qQ1M5JNXLNOk5h9kKSSWzIYuGItck6
	 BNkH5pOBf5R6rvPxyTeHsTb97soUPU3DF5pLpVyCimqDcj/GbcTRViC0v1ZjbUxm8/VJo
	 EexIvaRogBiGCNgmE1XhIDKPrTI6YjT+XbxBkL/aySfRhoviaOpiyX9Hd4MWRKhj7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
	b=ihjxME20+YSrHFuH9hc8b9DwR2gbQz6pjjpr/a7acwwD+2xM2B6gRv2gLxBThvEdOnVC
	 Tr7hSQuctGWrVCGNc4amEaxlAXpSJibfUMoyp6EsBohcgkZz1c7CK0kcA4obFBUogfzFe
	 ImCeLdgW2udJjyc4CUnUdtUULMycaJxz8osVDgZfHb2I7SjCOcnJZ0lP5C5I5uQpYOgAa
	 E9/WxZWgMCkdMOGIrO7u7rcS0JH3gihbuDM5BiAdOd0XkqzvrFMeMoB+/bowGtW0c2KyF
	 6JmgXzIkQC1Q42wXZB4u3H1dbIoz7sI2cuEBuuusIDnljvyWfFMEByf2SRoaRjmJQLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B6B606A335
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B6B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qoBYaikB
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1d46385cc95so3233198c88.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 01:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535913; x=1799140713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=qoBYaikB5micBZB/crevWXNQ8DdVYXRBZrTWe+vYaIv53Ud0c19KQZkIX4QXpPNGzA
         Cb7zxeGLx4XP8Tu1ehsf+DkmyeogHMFGQVqBPlvsSR7nD4un0he1rYU4zhyIBIuBzvkK
         /Jlkn4r4r1LvSL/M83hJRFVEeF1tOHkErvZsKkfHibLvqpr8qH6cYNBUy1qWJUneanr6
         EZTra7Erm4JyXsrdUfChjX9+HXk9P/aQiSDkurpHny+pPYwcg8jIzeEgchPOwIgav8bV
         RKHRuDfX//3+ZWBJRpiMm+WhFkjK/d69HqNt4AGw7Q0Nl/vmQL0VCZz3hvDQFdok1XQ6
         trmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535913; x=1799140713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EZnU+M9ZhCiTPoOrUNrhlqxNkL5ddCFKpToTXr+TCd4=;
        b=plE/NLIESCAmGFRuf42dtSiqf3RUPJItk6f0wIw0E2TxkgJk/0cAwnYUiLI9DecFNZ
         +K+18WIavqVQJsheM7LRn26r4pZUkutyImwHGOlcCB2gG9xJVrPfMIKsPMmMfjHF1/UJ
         IU6X/kW1LJYKNlXsmF7udDk2+VSGnO6h6U2ZYXjEL4Clqir1D13SEZdtN9Nf8Z/xX4LX
         +GWoYKW+OVS4LDs6StvDxzmCLe8CEM7lZ5fsUArdl19xZKg8d9J5p1kh5c7MSfoUMQoV
         MdF9gy8XXbLgCVfmNmDDBEttHJLsuZkXtxIBTDF32CG7p5Ewp8qH+itseJRlzQaQP67d
         xHWw==
X-Forwarded-Encrypted: i=1; AL+hErE2paaFa4ml9Dj+VvyV3cWUHMhFljMLsMhVVgjySnHtqg+C5693uvcEB84euDLDV0QIoBCQK3Ebd7tcVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHaM16nU8/0gGIU+cPit8Ja0W8OC4UV4001e0x85Rx3JXyaqLg+
	oI9KmmvZrYiyWUgBvT3cDITaOs+moHp7z+JuJU1gHGT7lRmoM9XebN6W
X-Gm-Gg: AZFdTZfwynIVzeiGp62gtqszkXl2mlIDYTeGWCeWdZqr3dDUxGdtOMTi93wtGfKoZBC
	ISOIqhqq3soBEJUgRDz9X54BzgBfm//T0AoeWESs76+Ppw8gHdovGoU7GjTwUcJiFaoD4RiLqhy
	59Cz5kVuugWW4WLTJgGGmLY+1G6IVuKue1nrYflHAr1J8L98OnLS2FvD1bwUQMKhpZpLD5nemJc
	Xu+arPp0kTH3PDyiSpZ52wuHfbd6hM475CQOkfw1RU/O0pc7jdPZG6teTcKdwydE+exKtRGSx32
	7PqdmJT8anLiLdg4kjmzLRxKuHF05sjesXff/uJtWJwJj3CAVxEHXu0oSMrRMtfGEBzE8hlqr2d
	pggqFJ74GBSVBOQY5o6RYaLlPDs11S47PafEJO9csHM3wEJgg4WBaUDH5+TDIvS/Be59OF8iTyx
	EeqeXpDmCBhWYnerImHcCooL8cTlrfnomfpyhk5B/FgMeIoU0r9y05bGqMfvQw3c/ocoGgduXjH
	P/NU9WGgXww4oQJfke49Ewp2e2KeARTGHD64QgOJHk0e9B5hcuyndcnyP2e6HTxvANc/JNfeNQ1
	4hRau8/pnlyk8dn8pYGrHKrXAVAPf7MS7Zc7adRrL61TjcZRTamtkRrutUE=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr34255198c88.25.1798535912990;
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:32 -0800 (PST)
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
Subject: [PATCH 5/6] dt-bindings: media: Add OmniVision OV13358 sensor
Date: Tue, 29 Dec 2026 14:47:22 +0530
Message-ID: <20261229091725.345469-5-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13358 13MP monochrome CMOS
image sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
new file mode 100644
index 000000000000..7875b8d88515
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13358.yaml
@@ -0,0 +1,119 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13358.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13358 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13358 is a 13-megapixel monochrome CMOS image sensor (the
+  mono sibling of the OV13855) that delivers 4160x3120 at reduced frame
+  rates. It provides full-frame, sub-sampled and windowed 10-bit MIPI CSI-2
+  images (up to 4 data lanes) via the Serial Camera Control Bus (SCCB / I2C)
+  interface.
+
+properties:
+  compatible:
+    const: ovti,ov13358
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (aka XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
+
+  clock-frequency:
+    description:
+      Frequency of the xvclk clock in Hertz.
+
+  avdd-supply:
+    description:
+      Analog voltage supply, 2.8 volts.
+
+  dvdd-supply:
+    description:
+      Digital core voltage supply, 1.2 volts.
+
+  dovdd-supply:
+    description:
+      Digital I/O voltage supply, 1.8 volts.
+
+  reset-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor reset (XSHUTDN,
+      physically active low).
+    maxItems: 1
+
+  pwdn-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby. Optional; when absent the sensor is taken out of standby via
+      the mode_select register.
+    maxItems: 1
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
+            minItems: 1
+            maxItems: 4
+
+          link-frequencies: true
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
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    &cci_i2c1 {
+        camera-sensor@36 {
+            compatible = "ovti,ov13358";
+            reg = <0x36>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&pm8953_l22>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                mono_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy0_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
