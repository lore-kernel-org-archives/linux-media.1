Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647040;
	b=u+TzcanYi7LFHAwN8K98Oa3J2fuKh8A9uZ3SsbKAPDwtS95m3WoXKy0EcZ1UorfpXbri
	 bVA+YCqjxr8o6jvooC/kmr3UDc7sz+njyUbfqSa344UkG6ih4bRZnKdGglhbaklvY8yfF
	 Wh0F9vSIW+z6VX44v3xFAk4St4DGPvttXzjJQeFgNR0+Oqq4FJKmt+P8uiY+s9FMRmHiv
	 JFwqmS8QnN9JqHrHik32tcm9rr0l079+CS1TCUN4CQHQfyYTjDtVkVDwPFVawKnTsmRxS
	 05Nv+vGc0AsP5iBmA+Fu2h1pidaIG9fseBbvfEBXZtflPAbKl4kJcdMayvgZsWsknbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JHttCRRlE792D5BTMwS4oLJr/dGhjJePjiNi/WPjnis=;
	b=gh+9lAtyaJsSttHAp5RViDvSSgukfvNedfkbgL+QKiz5u6MxT0BZf1hmjCm2Y43pl8eV
	 tgimBGzz+zPpYltvYUvrJVW/UO4gFNjZFlJ6meFhdRO4ZURpcsxJCOTFJYcaupf1IqMQk
	 W3gQscQbh6dDQIcNa4RQU5RJ1VhAB6O0AVDtBpwO5fs/H3fuedTT0C7YKDD0qOvHIyLeo
	 q/2c7GPslj8IgkxzsG2Venr6lnZzYejk+bqynXodJELjMxcJa58ybw3e1TZz+kdRKMcoM
	 OvxbT4n+5RG9RlgnRmxiHDmyujb7H6U7I9+khDGLo3jBtV1bp16kJo00ulQMKolDAOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQizu8xB;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8618A606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 16:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8618A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQizu8xB
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b589050416so5536241c88.0
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 08:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647040; x=1799251840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JHttCRRlE792D5BTMwS4oLJr/dGhjJePjiNi/WPjnis=;
        b=XQizu8xBcl2gcnjpbzokzs6vTI/xHRBEOS83uiU1nhoBo3iQnf4TVFMeeeuQVhmRDN
         2ZpU85LKW272wZ1Jm1h974gtBcQ5i2bTn+/0K8GqZNPl9exb33wYtB8AyzLjsgtTJpMr
         AnPSfAtYOZ1pdzjnOL1qE0izV7Pqx2Dr4gBJoMI26JerBjE+pmo+jBOx69DG9Xct8zOF
         vOZsRZ+S7F2RBCaFi6jE/J9GvT/VwweyBuOCXzectGjY+lydSavYrGIYhr297e0ugHVl
         jNTq8o6prI9HvqAUPJ3zFN0eciUnwcnv+ZZtee8sAr/chVQAQTZAhq3N/Z73KyIzUn8f
         ecuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647040; x=1799251840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JHttCRRlE792D5BTMwS4oLJr/dGhjJePjiNi/WPjnis=;
        b=BFV4aEmuSkmLk6IyWXyBzwILd4D663JrxWZ7QlRglBerrHerBQs3GZA4q7J1m/Hlrr
         0MLffkawfasHm5egQ5vXIuSo3OJGZ7k8Zx3CxNjjlxTYvlipDKUbEz0BBSVwImguYwFn
         K0lI18mISI0QaJ019sxiqHgGc8v05GTCqeD/NHbzRpbwnOLWGdE/79Z0jvAo5ZRVRceF
         rqKzVUX2RbPJdyDIhJd9XzB3Lawq2L6kXTn9I8CcmElR2OY4TWRIRnaCAYUcc4Id9xgz
         SWIMfhxfvpvkwhSeI+jwudIb8PSdE5p4RKdcswyA+hZ2moQJxhjbZ1jRgqImv1imR/Mq
         tWJQ==
X-Forwarded-Encrypted: i=1; AL+hErGdy8sIKnBnTIwLpR/OQrlIB9U7iITUU86db8T9xE6LeRqSo0NlU2x7LME1AZfs4BkOdzoyIwpi6nsnvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZhLIvCVPOynhfKtvQSrkTY1K2SS13JCsqZBqPwzCCK8GdpD7h
	Sh6DGwPJi+fE92SafTkfVIbYVoRS9u+X7J2CJVvJF0HXOlV8t9z+9/U5
X-Gm-Gg: AZFdTZd4hQiqUbXzf+/nYqkJoEWxZjVmckcGFjVOr6nUi39AtE7UdXAQvRSZbKAFlVP
	AmLpXDzLraIxbW72kF0edtahKiJCoeRkpn/Ki63RRkpIQaQOdrMQ4RZlI3/ESeRvRT6eCcyhFcV
	lYaLcOipyMkfQdhIou1Ea04Ve6ZebPYMZS/yb1IsPLTZky4zwn+wTp/Y2bzVeFOkQe6V+88kTTQ
	EzrBRH5BOTgVb+lJEjj7zz2iqLmlqnm097u+oGSMfuErMZVDtTDj0Q1vE0Vwk1JCCLbBeuc4ABt
	QGH9ypacwwcFpaw2X85O1XY1OoBYZq/vKnJQsjQqyMBo9IuTt2bhzrJehTM7RJDHZtTW4FtirPk
	eJDbjR9RzdMSm0EZY8IxtQ8z/fxx/Xdau/sB1qoOPByhZTxiUe8E9mHwncein8WINFzp++PTIAv
	W1LX0HbhHIVAay4dzaUIA6eYK10bEZO1IoH/xRgouNAZZ+hP12FU6Tw1oCsr0xXOG3cFSvW1omI
	xNwITriyqGfHQFaecIX/Vzvpb1Y6gDEt8z/o8CVLV4Br3gzEfsljKFcD9BXrkrpxC9KvsHcS4B3
	a4J/+1MeRVPoRTUe2tyfshVnICrrFAk5m0aPhSp/GRn25nxMIfD2xdWkg0hXhKQZtuxAJNi1M6D
	3cyoD22+D8M/PYpBU9Gj3O7d/rhmlRxUPmQ==
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr22655578c88.16.1798647039583;
        Wed, 30 Dec 2026 08:10:39 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:2322:11a5:6153:a2f8])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm90079854c88.4.2026.12.30.08.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:10:39 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Wed, 30 Dec 2026 13:09:58 -0300
Message-ID: <20261230160959.4030891-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230160959.4030891-1-franconbiasin@gmail.com>
References: <20261230160959.4030891-1-franconbiasin@gmail.com>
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

Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
Mi A2 Lite (daisy).

The sensor needs an external clock and three supplies: analogue (AVDD),
digital I/O (DOVDD) and digital core (DVDD). It has two active low
control pads, XSHUTDOWN and the PWDNB power-down input. Either can be
driven by a GPIO or tied high by the board, so the reset and powerdown
GPIOs are both optional. The Mi A2 Lite drives XSHUTDOWN from a GPIO and
ties PWDNB high.

Signed-off-by: Franco Biasin <franconbiasin@gmail.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 120 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..df9d229c73e5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/ovti,ov12a10.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: OmniVision OV12A10 Image Sensor
+
+description:
+  OmniVision OV12A10 is a 12 megapixel colour CMOS image sensor with a
+  4096x3072 active array. It is controlled over the serial camera control
+  bus (SCCB) and outputs 10-bit RAW Bayer data over a four-lane MIPI CSI-2
+  D-PHY interface.
+
+maintainers:
+  - Franco Biasin <franconbiasin@gmail.com>
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: ovti,ov12a10
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    description: XVCLK input clock.
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low GPIO connected to the XSHUTDOWN pad of the sensor.
+    maxItems: 1
+
+  powerdown-gpios:
+    description: Active low GPIO connected to the PWDNB pad of the sensor.
+    maxItems: 1
+
+  avdd-supply:
+    description: Analogue voltage supply, 2.8 volts.
+
+  dovdd-supply:
+    description: Digital I/O voltage supply, 1.8 volts.
+
+  dvdd-supply:
+    description: Digital core voltage supply, 1.2 volts.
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
+              - const: 3
+              - const: 4
+
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - avdd-supply
+  - dovdd-supply
+  - dvdd-supply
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
+            compatible = "ovti,ov12a10";
+            reg = <0x10>;
+            clocks = <&camera_clk 0>;
+            assigned-clocks = <&camera_clk 0>;
+            assigned-clock-rates = <24000000>;
+            reset-gpios = <&gpio1 33 GPIO_ACTIVE_LOW>;
+            powerdown-gpios = <&gpio1 39 GPIO_ACTIVE_LOW>;
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p2>;
+            orientation = <MEDIA_ORIENTATION_BACK>;
+            rotation = <270>;
+            lens-focus = <&vcm>;
+
+            port {
+                endpoint {
+                    data-lanes = <1 2 3 4>;
+                    link-frequencies = /bits/ 64 <560000000>;
+                    remote-endpoint = <&csiphy0_ep>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..21cde5f4f49d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,12 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

