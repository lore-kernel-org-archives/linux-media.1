Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798640125;
	b=iXUBHfK4MZdTXBIwrqJx+5eJi8n43TDGYPmPtbzlYQeDZ5G0IZhh7q766LouBx4DzCi6
	 HkhulaahNI66438uN8KvPNGzddh0fFpT3HYLl5S7JfdvvLVqEguA67C6A6x4HS7lgYuNo
	 86QyQI7ah8AwUFytsjRYrF+46QZeXJTgkax/EUzZa7nL3pCrmcUAVJGtcYz0kQIaSchTM
	 UOj+xMDH6htsEXCayi2gZ0pAQjznRsi0pliI+iClL7lJyrvLJuB5EYEsDt8gK3eYUa1Rd
	 B8b896DnHDTV2GHQWBvb3MXdODNHEnK+qOudIEdt7Tu+eZxD+OMSyHnV6xl9yQ7ChJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798640125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
	b=RxmSV6VT5xAjXgsT/SJRgJdN7IsJQXBp/MNH3AqZgSPTVB1cmdXoMYE5q0/Wqf+f3R/x
	 GYWfirHBYFQTPkL3v7i8DqEG8EicCGxCvQwNUA5vC8N6Ev2WSG4WLzbJ81Jtc67oMVmtl
	 a389dvwRMU+uJb7FbB4tq5drlI8vG5XaziJSm36OoVCiyAfLfjODQqHACtSzvSh+rQQeP
	 a6+RAaf3sWjzFwxkyjw1vxTNzYDepG/vxLY7n+e4CaOCgDURcAqeNrtJX7u1i/eAcTWSv
	 bKV/FujRoZeSLwIY1MAC/KFEGMXjGiJzsYNYFJHZQcqZiBGzO7ZQT3UyyeTkGEe7/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C3F606A682
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C3F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTYjYz12
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so2901309eec.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798640123; x=1799244923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=OTYjYz129Q4DOvBfcwdkm4+xUU+ZYU2Qxk5MGLUrOltz65gxk5utxwbc5oPhKA/tER
         dL9pR46lU+una+w7KWGCE4Z0oMPTob6ohLfJAPUQXKdhR8dNI89qmq2XOX/O7c9QPrkD
         piJA1nzIURyJyLVRkWdxBLAn7QMqOFyJ5wIWRsxtVMAlQfKgIOuwjjUQxus/Ju2TxEeH
         M/1ciIDvVceru6OtXG6qE47BFmUFn3BSaOIHNuemjkpMQ3EqJDl/roX3t7Mndz1QvKWr
         EiPoDqMK4fZKgTjIQvl1eSfstHXg2viZBajQNZqPaxVibdExjbxPHxwioFT//vVL8PE+
         ePuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798640123; x=1799244923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSKpIB2B7U6sJOlPmioEzkFSqk+H1rv9tuBK0Wqy7Gc=;
        b=Su/SA+bG99Dnb5P4bKPu4GmbZsd7LGHXRPppWUm0bSoaNOhm028bbEnCKy3QzPIfAR
         skfFNsIHqAR/e6lkutIM80dczFYupqXzCnEo+s2UUyNS7CziuoUHb8ji6nuCt7HD0f1L
         cMWOBGt25SCg3Sz+sMLY7exqugqRznu76cgrWZkOcTAnf4OXwh6NnTyXBB9mer3cg9i+
         U7jm8gbRRPmmyeWscLElcc5V9abzkmEOPAVyFGLrdR/e6Fda8/incl8WeQ5ClLucDfWj
         0U+13jJiQoXFAW3vFy1OyZiV0FUJSs7UTv0vscwtoCiVj30DLy34QOaRV31xIlLxt8mq
         uWiA==
X-Forwarded-Encrypted: i=1; AL+hErHM9Alm1zHQHiQQYsnqMe+zgRtUgmvnDaBROkdsgzSJ2jS4rbHqjxj/fEap5QxWiw3q/9sf4V/NLprTLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXlyJEFs5Ua1XzszmHVZbnHTfAy8DEeAq4/sI2p1v2colEpEfQ
	o6VAa7shBw8V6EBAI3sAUuNzug5KSHsxcWFW78LggZT+XMNjLEkPwi25
X-Gm-Gg: AZFdTZdxEC8hhI8e9SvmUBEHUqxqOzaF51/TfvrL34WZj/bLiHh855LrbdDofzgxgsy
	2GXRmKxGqxeqmCKGraIdFVNIZm0BHtzCwIDu3TSsKbyQDk7GWdGzfOtLDMM123v5lBKzi3syp7C
	NefmwybMY81vPJIUI5A2iYjaEZ/o7MQ4oK+9JHRjgIhkM7HC3PGF9x2io8qAJg4xJqgvK+o2Cdj
	DDZXuXdoaQT4NcsEL3ozCmVOlxPERPdIBag1kpS3IcSHt8hlIQ9CEvIpVj5ji7OHY+BNcL0I7cZ
	XNrIRysvUqXcrZZFwGx09w+9QVHTxuGiFm662lxwdhemRynf95L5lsmsC9vCZYeuPGnR0HGnfpG
	Q1KqOIBTPerSRDIctmoWbV5NIYpoJzaIj4ONplzGNNiRCjyTHAdIrpM7TSJ7oCSjPXDYeeOfDWd
	kSHpZgLszzISzCRkUU2CaTS9qowIt+2vji3YWsIzy5lStFhp/Cj2QYpFZ4E2Q1LGDT7tRsrSO8R
	C2dVzmxSL16D+sOsPL72uEESChTi1ZN/Bj4EVVUYZH7qfW7qk2Xlv4HxKxdR2JsX2mmKe3O9OCO
	wZ8gVx1wb1Cl9XJqkcAjiP7u09rhU8tATtF/zzBJE4jgoiecuuRA7UoUihU=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr36088363eec.23.1798640123163;
        Wed, 30 Dec 2026 06:15:23 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm87911856eec.15.2026.12.30.06.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:15:22 -0800 (PST)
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
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 4/5] dt-bindings: media: Add OmniVision OV13855 and OV13358 sensors
Date: Wed, 30 Dec 2026 19:44:02 +0530
Message-ID: <20261230141404.155589-5-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230141404.155589-1-123v.mathesh@gmail.com>
References: <20261230141404.155589-1-123v.mathesh@gmail.com>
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

Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
OV13358 (monochrome) 13-megapixel CMOS image sensors.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
 1 file changed, 127 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
new file mode 100644
index 000000000000..796eb3f2ae87
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
@@ -0,0 +1,127 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+# Copyright (c) 2026, Mathesh Velayudan <123v.mathesh@gmail.com>
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov13855.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV13855 and OV13358 CMOS Sensors
+
+maintainers:
+  - Mathesh Velayudan <123v.mathesh@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+description: |
+  The OmniVision OV13855 (color Bayer) and OV13358 (monochrome) are
+  13-megapixel CMOS image sensors providing 10-bit MIPI CSI-2 output
+  (up to 4 data lanes) configured over the Serial Camera Control Bus
+  (SCCB / I2C) interface.
+
+properties:
+  compatible:
+    enum:
+      - ovti,ov13358
+      - ovti,ov13855
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description:
+      System input clock (XVCLK / MCLK) provided by the SoC.
+    maxItems: 1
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
+  powerdown-gpios:
+    description:
+      Phandle and specifier for the GPIO controlling sensor power-down /
+      standby.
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
+            items:
+              minimum: 1
+              maximum: 4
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
+    #include <dt-bindings/clock/qcom,gcc-msm8953.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera-sensor@10 {
+            compatible = "ovti,ov13855";
+            reg = <0x10>;
+
+            clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clocks = <&gcc GCC_CAMSS_MCLK2_CLK>;
+            assigned-clock-rates = <24000000>;
+
+            reset-gpios = <&tlmm 129 GPIO_ACTIVE_LOW>;
+
+            avdd-supply = <&avdd_cam_rear>;
+            dvdd-supply = <&pm8953_l2>;
+            dovdd-supply = <&pm8953_l6>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    remote-endpoint = <&csiphy1_ep>;
+                    link-frequencies = /bits/ 64 <550000000>;
+                };
+            };
+        };
+    };
+...
-- 
2.56.1

