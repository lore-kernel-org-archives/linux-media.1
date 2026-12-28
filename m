Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421169;
	b=pgpdQ/D8nBB0m32AEuma6M2r0BVPz2tENx86dlfxd/jr5QUv0ofGbEVOIDx8ndXdAWYF
	 ZtgtKlw3KuTp9VQPUqr/hd8ZAuG1Z8rxLYsRRlQdf7EOvUnU3dVeAohT1nyrQbMhxK1ew
	 Ck+Z85FsC+Vin1fkFRrCYHErjtMY6yR0KUEKDTHELTs3hoy/YruGo+i+zPf61rUV4Vyct
	 TeW1hp7MnDsezmv7KgQVp3WZYBZH//SfQxXos1WeTeVJF4lX9Gls9p2ki5ts+5q6PeBfN
	 jPyRBo2v3qYmusNAr56bxlhIAkai/yhgVW/wlnvecBWr8DKWey1GdLi8MQ+tMz07B3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421169;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=c8GAD0S32e0HNv1C3jIDzBUICt/o3pPhR61J+W5J6SA=;
	b=A7pVIBv1MuhE1TEHlhR3A3ptCKjeCt9u7Pl8Nfrzcki2DnlFhopyss4LFlhSvIFHV41q
	 3f3aoDBPGX3/5jCCiIa4jH+3ii6xMdioSHKmUTV7PWub7RtrpDd7qfc9CBc/olDcgXiRc
	 7hwCJMRnEkAxG4PCUhkPItTKjpPueMkJZBo0vgb59JbJ9CFL9HmTiA45ILbZQc8HtwWYo
	 9IBpOCBfh1eXgfABoP0GAGiZ5rjwpqyBNKHosf5wNfKpyEW0MLjF28GiCheP/+8eW3w4M
	 yzmfjVc0zw2udhNuhEpF4RlyyntZmqOBBY/S8tqV27PYbWhIERuTOh8Kb/9cB1hNTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=d3Z6IANL;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4208606A32D;
	Mon, 28 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4208606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=d3Z6IANL
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jyJZG5Fq4zMlGc;
	Mon, 28 Dec 2026 02:25:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421158;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=c8GAD0S32e0HNv1C3jIDzBUICt/o3pPhR61J+W5J6SA=;
	b=d3Z6IANL1uuWl42YYLtL95E+Cy0l4T7yviiBxIeJk6WBHYE+/jPLeXoH8AJxpKcXX44Bvh
	0VGTQHOboJ2FKp/VbQBpmBqHfuCmhk9efy1ER3HBZLTOjiwgWjFAXjNhoJTmpkN8n0GWuz
	6YZhmFg8u7QrXcGZ+H5iU3KTrv6iMekDWnnLItrpHPSngHrBR2xJqMw93QMQa/Z/RBv9cq
	EFTya2FVM/s7wEjA4MZoHNFg/jpOy/mNEoGQWnZEL9nu0my0TT/MXRAhiqYiI9yjO4kTCL
	WHAqW44Kx8Z/IVRHrXmAKxCcz9cpCaiT7VshHzEtc3b13dznO87X4ZzpEZEfJw==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:57 +0800
Subject: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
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
Message-Id: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=6205;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=h+BlBuW0UAN+OQ+ZEQfSUKqkRs77GpnhunNuAJXZofE=;
 b=R4CDCX3tqjTimtYREkQp0auHsUZ1JjvO61+sgsYrK7szjkjeWMaid+Ye1wvHPQZmRRaAwJpgK
 26XJBtddgJsBcjUwWPHVhv2wUzEYQ3ZW4Zx27+HIwtwbpKaKKfpDah4
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: f331b86d414ac6233a0
X-MBO-RS-META: gf7dxyk4ixeh6gcr4gbbm88gacs5q5ox

Add Devicetree binding for the Sophgo SG2000 dual-MAC MIPI CSI-2
receiver sharing a six-lane D-PHY.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 .../bindings/media/sophgo,sg2000-csi2.yaml         | 220 +++++++++++++++++++++
 1 file changed, 220 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
new file mode 100644
index 000000000000..ad99a71934d1
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
@@ -0,0 +1,220 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/sophgo,sg2000-csi2.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sophgo SG2000 MIPI CSI-2 receiver
+
+maintainers:
+  - Shuwei Wu <shuwei.wu@mailbox.org>
+
+description:
+  MIPI CSI-2 receiver for Sophgo SG2000 SoCs with two MACs sharing a
+  six-lane D-PHY. It operates either in unified 1C4D mode on MAC 0 or
+  in split 1C2D+1C2D mode across MAC 0 and MAC 1.
+
+properties:
+  compatible:
+    const: sophgo,sg2000-csi2
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: mac0
+      - const: mac1
+      - const: dphy
+
+  clocks:
+    maxItems: 7
+
+  clock-names:
+    items:
+      - const: sys
+      - const: be
+      - const: mac0
+      - const: mac1
+      - const: rx0
+      - const: rx1
+      - const: cfg
+
+  resets:
+    maxItems: 2
+
+  reset-names:
+    items:
+      - const: vip
+      - const: cam0
+
+  sophgo,vip-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      VIP system controller providing the per-MAC reset controls.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: MIPI CSI-2 input port for MAC 0.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-type:
+                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+              clock-lanes:
+                maximum: 5
+
+              data-lanes:
+                oneOf:
+                  - minItems: 1
+                    maxItems: 2
+                  - minItems: 4
+                    maxItems: 4
+                items:
+                  maximum: 5
+
+              lane-polarities:
+                oneOf:
+                  - minItems: 2
+                    maxItems: 3
+                  - minItems: 5
+                    maxItems: 5
+
+            required:
+              - clock-lanes
+              - data-lanes
+
+      port@1:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: MIPI CSI-2 input port for MAC 1.
+
+        properties:
+          endpoint:
+            $ref: video-interfaces.yaml#
+            unevaluatedProperties: false
+
+            properties:
+              bus-type:
+                const: 4 # MEDIA_BUS_TYPE_CSI2_DPHY
+
+              clock-lanes:
+                minimum: 3
+                maximum: 5
+
+              data-lanes:
+                minItems: 1
+                maxItems: 2
+                items:
+                  minimum: 3
+                  maximum: 5
+
+              lane-polarities:
+                minItems: 2
+                maxItems: 3
+
+            required:
+              - clock-lanes
+              - data-lanes
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video output from MAC 0 to ISP.
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video output from MAC 1 to ISP.
+
+    required:
+      - port@2
+      - port@3
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+  - sophgo,vip-syscon
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sophgo,cv1800.h>
+    #include <dt-bindings/media/video-interfaces.h>
+
+    csi@a0c2000 {
+        compatible = "sophgo,sg2000-csi2";
+        reg = <0x0a0c2000 0x1000>,
+              <0x0a0c4000 0x1000>,
+              <0x0a0d0000 0x1000>;
+        reg-names = "mac0", "mac1", "dphy";
+        clocks = <&clk CLK_SRC_VIP_SYS_2>,
+                 <&clk CLK_CSI_BE_VIP>,
+                 <&clk CLK_CSI_MAC0_VIP>,
+                 <&clk CLK_CSI_MAC1_VIP>,
+                 <&clk CLK_CSI0_RX_VIP>,
+                 <&clk CLK_CSI1_RX_VIP>,
+                 <&clk CLK_CFG_REG_VIP>;
+        clock-names = "sys", "be", "mac0", "mac1", "rx0", "rx1", "cfg";
+        resets = <&rst 6>, <&rst 99>;
+        reset-names = "vip", "cam0";
+        sophgo,vip-syscon = <&vip_sys>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+                    clock-lanes = <2>;
+                    data-lanes = <0 1>;
+                    remote-endpoint = <&sensor0_out>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+                    clock-lanes = <5>;
+                    data-lanes = <3 4>;
+                    remote-endpoint = <&sensor1_out>;
+                };
+            };
+
+            port@2 {
+                reg = <2>;
+
+                endpoint {
+                    remote-endpoint = <&isp_in0>;
+                };
+            };
+
+            port@3 {
+                reg = <3>;
+
+                endpoint {
+                    remote-endpoint = <&isp_in1>;
+                };
+            };
+        };
+    };

-- 
2.55.0

