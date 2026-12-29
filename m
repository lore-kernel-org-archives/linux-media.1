Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535905;
	b=VAjEu0878pCOwJGw3ldtrRddSFzpnY/4i1yL8Duawd7x3OcHuUxvQkkSpQAdg4sIDqS+
	 Fu1aq3IZ1zxm5bIKt2yRmaHoPulSJgMzbEH9HU1VtohlEFy8BOfbwJ+beWK5aZtKyMbF8
	 lxVUGrOC/UN1Eh3yo4BWruIzel+bEcMTbIQFRVzRYopUEoaCo81SinYeoBOBkpkn75T2O
	 +P3aqMCQnlcPuDjWJcv4iuc2hQ3rLElTTVI1YAN8eCqtkVt2Vyf5+NUbXUodFjj462weT
	 uXT66U9xiXGeMhUpHXx5S/VETKPYdwPy5TyUyyn22Q1q/6twJ1NM/MLS+FBTD/juSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
	b=jCBL2zD/Mtr7daXS14dDpBbkrH/vQbMGHCjH/1gcT2aNcZkXHPw7SOP7rADsmWyaw/Vk
	 knpcVl0O/KVsRZKodzPwKYCJJr32jaO16qyscVlhZrWF+u/Yt1bsGe2hMRujb/V+L8l2x
	 Lc2gBUR8vQPTi4Hy+M2tSJIRtGGbBGTgBBWhhMPHDK9BeVnGAJYvgvArvPQviojT8jef2
	 +zz+X09kWXM+sGPcbjz4KiWE0SnP5O2kFV6hs3oQWRUtJqP5yhlJvPSFKLyt3jNlcpy1D
	 zCZQZvP9QklLSJaQFC6+dIxP4rb3nbh6XkaoynJJM/uwNkQAQgxb98OLldoYf9C+9kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D127C606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D127C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LznpwzIG
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so7564027c88.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 01:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535904; x=1799140704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=LznpwzIGFT0Vzu3JrzuiinaHpVqF61Ix7xAICAfwjjq3RLtO9PvFXTZitz4ZJ1KxFZ
         uEYWM1HiBTPTuBiylEz0+4LalqGZrfxKivwFgBUVVfUNG6HUWuDXNr74YBbpl1ubctbC
         0BJo5UkQszYq4Wr3P2/bqLwWNxMibPScMZlXjBxh9r3e0nI34upQm0660oNUAvWtwpTz
         UgdLfN9b+RiJSOfsdz0kv7zlMKtPHHwFqjqZXVhqPY/P0a29w4zgbj52dpxksGbBA2hA
         uvByknOQqI+YUWrGnkSpmg3mB78+5mi/UmugOYe5Gn69gJNnh5kP/je6MP98g79Wi2IU
         6PjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535904; x=1799140704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sn8/oM+aIco7WMMLT9VEa59k4QDWuXX5boUXgn0/MnY=;
        b=VkLEHRuy5CZ37ubuSK4XmxzD5g7Az0GFMAlnYR0osNX+gVXpZ99Lu88PQTpJr4Zi/9
         nCYjAXQchCELPfBwIQ3WGKuxUKHTEezGEqMg/1lX2MFR4YGUKJ8zk7Sk7woF+j9ufz8b
         Y6bZ3K3vN7875y46GidGgaRX08gj/xL8o/s35UdYvJIic+GEaegv4Tdqo9ZN/bmMy6sZ
         g8l1w/CGNMzjxi7mAPwiq+Re6gpfg7VZYfocdLmKkhEj82kezs2DvBuksrLo2Ifmzxam
         5b6dNqGeGq8cbaN2l9FeAQqmI5QFifmTwwhwpemC1MMNWJWnujGzFnQpSyz07jmaGySo
         F1sg==
X-Forwarded-Encrypted: i=1; AL+hErEwKGlVztnRCWkzTdFWkD7TCirkKzZAy6iioZ5OlmF2x38vt+uwDtJ3LZrzo8NvSMwvl96uD5miV+A3RA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7CKFFHY22LlxTt0sZ8qZ8Wv0yGZk7tthcTzEeQlyYxqiSDENG
	Q2t9hC6uIZbJ1oByDtxIxtfX0FUC2xzeobap5if7jylzEwQZvzJlTq7r
X-Gm-Gg: AZFdTZdIM+0gQ07w5X/bsbHuhHLywRg+wvdk8tI3c+SggeWxkvt4XnDEO2m70kWsbmu
	WTE2cUoNZOBf+bXSwi2enAxVjOJktDfmbFCyuscc85FIxtDyhDMuOvxgDJtF6yBMZZBas/3lxIe
	leZalh7edpt8u5hjYQiHgm4yW1vkx/diC6pt4gzdDXFW7oTZ9YS6sbF3IRYRlvDU1uPrbG72iq5
	eyp6szn/Vl6y2lmRZRZR3PpINGzndFQ9T1OEqhkTOF0VaJaifhRedxh8h9CFu1SwNz7+myJQywH
	qbu10bfg2w5mLnRx4z+0ELWlbHc+U+bjKmLH9dDHqukKVLGLhCpYJ3EV2K8wgzAmvc2tt/yd+K9
	Ppyvgxq5sU+7UqYfluWfocknHsf3X0E4ZPbG1SUtsk/DNHwJXievrBjbCMmPz/DoO8LLHKCCha/
	RNI8J+11g/3ZXnDM+cky3h9z9ESXO9euDhIG0lozhujd2Qb0/ijTgV6CI6RNwz0mmYZi7MDeRL2
	CefXmFDjvDoBJLXsye8a1RStmeVIDupChPN/5NeO5Bh9NRGhDNC3BuOTdwUOtSwBcpZFYcB/BmX
	sYPzfYlhWYNB29B+oTDMO1DLKrxEpGeE0md0zMW4zrMb3XfV0zHZn5lRu3U=
X-Received: by 2002:a05:701a:cc22:20b0:1b5:e9d:c641 with SMTP id a92af1059eb24-1c9b7db27f7mr24751191c88.18.1798535903970;
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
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
Subject: [PATCH 3/6] dt-bindings: media: Add OmniVision OV13855 sensor
Date: Tue, 29 Dec 2026 14:47:20 +0530
Message-ID: <20261229091725.345469-3-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 13MP CMOS image
sensor.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..cefc3ecfbc24
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 CMOS Sensor
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 is a 13-megapixel CMOS image sensor that delivers
+  4224x3136 at reduced frame rates. It provides full-frame, sub-sampled and
+  windowed 10-bit MIPI CSI-2 images (up to 4 data lanes) via the Serial
+  Camera Control Bus (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    const: ovti,ov13855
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
+    &cci_i2c0 {
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            clock-frequency = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                rear_cam_ep: endpoint {
+                    data-lanes = <0 1 2 3>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000 275000000>;
+                };
+            };
+        };
+    };
+...
\ No newline at end of file
