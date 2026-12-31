Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734924;
	b=hA49NO5sX9fBqzHhz67YSiiYqEkBgkNyNV7BFzLDK/m0eS1Z4VO2kefs8JxDxZuvrs3S
	 kSO4RoEJlNFOgEJdga/EpQbu0ffL40G48euo2XTfdAtNuziB6uu9D33wp/N+t2qJ36/aF
	 E3OKoVk3EJv3R/2oWcKGct+Q1elpYogopvogiIgbFIoP8Wa+tIxYB9VPNxuM3s8cqsQ1K
	 9b9/nYCu+9KnRUEG7wgxo6U65VWRvEdwG0G9b79FNhEys5teBMkZ7KWpEUNymUZfDnIvA
	 15ydmTYwZe06BQTwHojoC8A78bP12Xmgt+JWMUHryIs4wQ5ZxZrqQSfANUfmPiGR/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
	b=bota19G7g3KhOviGrQpNIuVfSf0RjZ/B1cnwqxkUDIdPBteQTGt6a4Q8BwDdXQYEi8GY
	 c9vKX4HeIBhPZ+JWO1BZZEydMeSZ9WsR8ck6fXcWpEGqA0XWzeOGzADavS7+shStiA2Av
	 lFvMZ+FCVD/yioknHWmVJ97ajavr2JtQq2726nO8psQkCe5lfqYQ+ULuwkdNjn8EDyCck
	 CUXHLyZg3+brwvrwQlzlTufkVkcMde5dn8G6O7TOl3cERZPUB/l89m0Pk1KT9h2QgfAhb
	 PrCg/xprrsY0mdnu/+fYc6Xxck3GEr5q/yBZGqdHOCtFb2hDRXf7pmfa4El7w/hQN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dq7wOZoZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B457E606A683
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B457E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dq7wOZoZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab8092b33so12376652eec.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734923; x=1799339723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=Dq7wOZoZKLAJoKax2kfdEI/FG7BNfsp8/6uf2TbL8Sjk2+QEdAATxXv53Uuopv+46g
         uRPCMFuMYEjWDVaP5k/JaujuLf8UrboLrNLhTSHoxo+RvzG85O+eb+cLWvDJD/sT8P8t
         Ipg1u/468bCI5tk7/S6XTH1j5AaGL5bvAFFIYSc8z2OVuS1wDA/LYfNAGqgb0Uzh0dRN
         atexhVn3n8lXfoWLe6IeaBlga/qMmSw3UcuQPi9zBp7QBeO3N2aCBQF0JeLH2ht+W4/A
         pUxGf1uutq4WqiyK/z/No1rZa2Ay2mpY0K8hpLjOJjIdb+tS0wrgGHrUcPnsUNhiB1bz
         qndA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734923; x=1799339723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AKfmkNXKP7on1WEGwhCDhGgDF25v4N1RbplZX9KAgDk=;
        b=AzszfC3WqDwlANPFJNc28pUpMP1jhI/X9pAfguZE2IPyWxbs+Foy7Lq6g4nv0OKU/Y
         96aEF3+8szsnAOWf9yqNhMcVTuL8dNcKwxnKYyWazDiLIzmAqrhEc3mDnx0QYUxokIY0
         vF5XHR6ItZSN/31++RyZfAWvKDa2rI/1WugZQhD1w+fRM/ui2dt/QHmcpgCfBeSepWUf
         xUICh3n/3eqJSQxBsLscLA0kn5abyI3mmksXjnVQOg9I7WDLwc+xx+NXUCy5SuwssAcf
         LVFE1vH/P9nhF2aR8x56sKnDkbiK1Xkvqe58p2Zd6p6LOhlyG9k7K/83lTpWLPMnymje
         j4Sw==
X-Forwarded-Encrypted: i=1; AL+hErG3HAdgFy/d+MIZT3gneaZ/IuLw6YfqwQXARSCs1Yh7VFIjD6RDuIDtG2HUB8dguA5r8rDKQeyQw3ZANQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFD+RirL6csYoICnH0tQhLs+0JLCp5QNEu7qNKB6XsMBEBwPxf2
	Ivfyqo2qxVnGuZdW6PtCOqun/nRTfzfp9JFZMSZhlFRyKqD54gIncZLz
X-Gm-Gg: AZFdTZd/BzZMS2oBd2qSnZg3X6znXBKyD87+EbiUm1Lj1dXP4lFZ0I+bwb66c5Cxulr
	YACFr5uEkq3NWXdH7D+ofTz299PvWbT8bkMCsgPExtQ+mtqA5NrcObSZ0gYc6Ad/eASH7cdPmCg
	FG+XN2oHFI+9hsN0BGmUdx9GE0kC83QoQh8Q3kdO3t8XOHfWR/EoVmcvafWJo2p6HroawJCBP5z
	mryYmbosWRQ3/kywzRIdXppZHPJ/4fuJwezGPpoRc561C8iWzzD7MMbieZBQV16ThPu0XIK+LUt
	sWrlMnEoiIL/2tah2YmQLusbwahuvEz4NTFB001YW/qVoOUanBDNhD/l8QvXe5iofx6tFAFGcoe
	uPMzJUxCG53VYOu1x+VOZbvBCmaFNN6mtXJEcgqjlF6Gqtz59CsyVQZKgdHykh/nC048tTCOBOw
	M2sO7qgqgUv5gJHXCw92ZHB8B8Bzn7MsHW8fgA9DAjKZjODmkbzlm0NKugGIauStgpY5UEdQiid
	nK9XTt+7A0U353C0jXA/f2k+Ns8kt1HTJroH/5aN9EZHsNWycnZ6Bqn71BP0qjeGs+rSn+CXD0t
	i27Kd9N9fpa6h0xLIOlB1J9P88jwrzYQX9LGlNp2In+8OZYERy03v6jqw4kPywOtSa1yvWuQ8hQ
	g2o8L4J068Va5okSzlv36T8YVBXCXuI95KA==
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr41316142eec.31.1798734922574;
        Thu, 31 Dec 2026 08:35:22 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm54705107eec.18.2026.12.31.08.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:35:22 -0800 (PST)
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
	Franco Biasin <franconbiasin@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Thu, 31 Dec 2026 13:34:17 -0300
Message-ID: <20261231163418.609454-2-franconbiasin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231163418.609454-1-franconbiasin@gmail.com>
References: <20261231163418.609454-1-franconbiasin@gmail.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

