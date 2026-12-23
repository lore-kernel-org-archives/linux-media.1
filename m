Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047127;
	b=QwA3/dk3uSPJ6N/w7XzuIjwB/ONmDUPhw/U29w9eLWrgMgF7MvPYugoBQe6XniV/478S
	 gjxBP6ygDL8uU9qqUJujl73OLyqoOcFBykaQztmzvb/MVZe1sHw1zmlB3MlVx8c+ZA8+A
	 fBHMIgCsBaCuIP7/hsuynKLij85DcUgYu5Qcn9axjiVsJtTZ4DJn3kohsHpTHVBOyt74Z
	 i4a1rjYIaIGe3uNRCVDiAYdyTnKElIC8xL+6ERi6D4pbGnY3GIGCiDVioHJv9wa4UUf7I
	 sMLJZHYBmeB4p0pg2oDp6vAo9qB77J4ofLRu8UqVPABracDXAsuO7kJsk/FrwShL2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
	b=dWJrMGbTyWEHcdxHEs0IiVKtHvmZZATnZ70Mu0xMhmdgltnXEzj5GzPqHLI9bnkQaD6a
	 D2cV8yZIZa/Kl2TY7u/n1YdxM3uN2HIf/6HnL+NjwLb8H3b9aEcBgSow3c/403Sejn7S+
	 mUfGWu9tQ7c6JYIODbUU4B9+76egDI7p7LpIexKrIGptraUYdIfMJp/y6VDI1fFwgwKTY
	 eJdBjZWiG0epk6H4kYdQ4hdkUuKWFjv+LPAFgdH/zUKNdx91NUD65/dZ4kCFDYdlQPs+4
	 87TIxykLgH4DAK5RVICy+y4IPspvB2A7LpgegWRPMp/zmBhZgkeVJNpoZAAY/RjcJTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0MXayC5;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FA4606A680
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 17:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24FA4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0MXayC5
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so2465223eec.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 09:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047126; x=1798651926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
        b=O0MXayC5hSS+Bxh8sg0z+wL96CRPOhk+CGtu4pz3nRsq3o1UX4mr4RyF6VAlZcZWIz
         wRPTjyfphAlet0qEHHkPVP1rokkg2WzrPNEAuKJtQMcC6wGpi2FD6777YXnP0JVuQKyY
         VhpVrn5Jc2S+TCPX2vh+mKC8DQIf+lgj7sFGrD5fzGatfTw8gj1pKNbe0oJFBTWXobAy
         +50yDcPixWhNmHnQOOUT70JtAOfa0b7bDqrisXqBAA/StR4RAjUbgOo5s4ULJfF4B++z
         5RMWqj5Wm1BsD+dvd88rYV98ZZEJvfLJOH6V2xqbHhj1mowICtbStOlfOOWTibDQP2/V
         8OBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047126; x=1798651926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V6+E8IXuq+19oZuN523yc2zzPz7Vf06iRAQJiMyYMOo=;
        b=RQy5lviMQBH1lqRCY8gqLyQJcqqcWKOgPQ5YDpmDTdBUo4VOSdK0EFJGXE3bkSdS4Q
         z1U5Pe6r/dFI7Xck8PwS2pIuZOwn4dGt6u4fE7ACpjxcPuTUfp8X2qF4ryc7FTk3VM8l
         oxlcPO5/T0KooVBrutdaGZK5wPRzdr7iXDzoK+fi1SZIBWZ3xGFp5x5PhFYUviPAJ0bB
         O6wzMtC7YO46uQMSST15XbqKWVZZg/FTWd/yleyXKDesUducEFSKSLJ8sTDEuf3oDBxO
         Oj0ULNzszHiLHTNPSroUDtsL0Q1AyN0urPyVYMLdUV01+Ux2wNs+esmEV6YAvs4Gs5YD
         cfCQ==
X-Gm-Message-State: AB4q+uECuWxBQNp68VBX3nScMwWk3+SC82e57BB429YbfAnnHWDmI/Gy
	R688rETroAJ3HFNtEXWPhrUAM+D+U8QWhTxqJJ/YW8E2EqaxEYYoB31e
X-Gm-Gg: AZFdTZe+84C4Hd6Db+oTjuUkuS2fKVKTylxKJbrYMmPvH6BqP/OkzwbJqDtPXRdN9DU
	dgRWQyLazYH+Y3iWs/KwNts0l3vJpjfwDfdgorcmxznV+vPVEHYpyA0Z1oEOAGs4nca2K/c1l6K
	ROYyIjHNvj4D/zrwI1k0zs0LZspgj7DIYkRrat54z7vrye9shQ20El6orrRujimTbVIy+PmBt0x
	2awRG9Av5QyROvHxkW59gp4cLJeLItHy6XRyJGUFITQhL51Fn4zHjHplFPWXMqFBwSGz+t0pkJm
	csaZk1dNMyy1heGyuqkzVFMpLLwz9GPh50ftjprmYbi+H9hTF4aV1R5eKwS3O8lJGHE9iGn8LCg
	PEIsW+DmBZUHdhh+hPdFzhVIDW27DjCbzUkO+ITpgwg+mWwGaIXNdvxL8i/UvN4ZfGRpdfipAWs
	2GbAHs7YLM6F4OAD6C0nqS/jUZDDuOK/6vGkIBVCOG16nFJR/9lWyRcDTZQXOgJ6vTonk+3oGAI
	aEzdngNkTC40FmfJCN3/LrRH3yOayUhaFfwnhSwYioi0iy//f/98eWHhM7DSQgcEqGaFXRW0ald
	T1YWdkZg8DgdcgMDOBkvi9z3POBix92qZz9ub/NXknp5Jy80an6dJ/EdvMGWQiLBaPMaErMu0a3
	tQRpNac52l7FoiGpyTuZ8AP5DQHXuQ5dnR/hy1HyfA7WHeCuQdQxqDs/cgqAQ4g==
X-Received: by 2002:a05:7023:e47:20b0:1bb:4ee3:95cb with SMTP id a92af1059eb24-1c9b731ba07mr5916551c88.12.1798047126103;
        Wed, 23 Dec 2026 09:32:06 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:c46:a473:cdc:7e2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47621922c88.8.2026.12.23.09.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:32:05 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
X-Google-Original-From: Franco Biasin <franconbiasin+kernel@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin+kernel@gmail.com>
Subject: [PATCH 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Date: Wed, 23 Dec 2026 14:31:38 -0300
Message-ID: <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
References: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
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

The sensor needs an external clock, a reset (XSHUTDOWN) GPIO and three
supplies: analogue (AVDD), digital I/O (DOVDD) and digital core (DVDD).

Signed-off-by: Franco Biasin <franconbiasin+kernel@gmail.com>
---
 .../bindings/media/i2c/ovti,ov12a10.yaml      | 109 ++++++++++++++++++
 MAINTAINERS                                   |   7 ++
 2 files changed, 116 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
new file mode 100644
index 000000000000..834a7c7ef75b
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
@@ -0,0 +1,109 @@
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
+  - Franco Biasin <franconbiasin+kernel@gmail.com>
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
+  - reset-gpios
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
+            avdd-supply = <&vreg_2p8>;
+            dovdd-supply = <&vreg_1p8>;
+            dvdd-supply = <&vreg_1p1>;
+            orientation = <1>;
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
index ba4249428e52..1279dcbad463 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -20689,6 +20689,13 @@ S:	Maintained
 F:	drivers/media/i2c/ov08x40.c
 F:	Documentation/devicetree/bindings/media/i2c/ovti,ov08x40.yaml
 
+OMNIVISION OV12A10 SENSOR DRIVER
+M:	Franco Biasin <franconbiasin+kernel@gmail.com>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+T:	git git://linuxtv.org/media.git
+F:	Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
+
 OMNIVISION OV13858 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org
-- 
2.56.1

