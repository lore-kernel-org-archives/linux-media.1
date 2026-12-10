Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919383;
	b=xokkNnf0bCQTvMT6NCwzjLelNvp7tiibNMmFltGcgQ2jtlSFWnT7NkeYWDZlA/QDI05c
	 ZnR6nD0mNrF9O4tWUxFphMLzNEcuAwe+WrgDaqTR6Unszs2RHsXxTUF4HOtZ19qyj6aft
	 d9tMaQ8VPnVvaJuK3Z+/kjym+zhvIoz1jqF/iiqbemfMXXpbaWFqmhioJ+yABX9bhjDE2
	 MRM1zrouWb+VDJ7rcQjwYoPfD0KOnxR+m3lkPxP3GnDxyVc68zA1dO6vXnw2Da3EYtz/W
	 Hp8xMIKrlolTTHm7mJfgkigPrlnb3kJ358mtoASrM0G5jaoxyGvL/w5oh+nCdHkWRvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919383;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=zwCpWKOcHLJD3BI+PXGm0WC0JMsEjfyxFM/bGasqSaQ=;
	b=Qdut1imtpv1yCk28lwgXju2wmqNAh65wodcWXdbRTQVvR3oegw0V0uhbYt9H5tfnK+uw
	 UBqqYs1R3nOyKiWOUd/1O10p8fiTFOtb+J9T9xzZQxC6VVVUBJdVswDiZtReYMx9V5l6Q
	 3EPU3a6TrMSAmtVp3Pr7Pnv+LxBFmh018rSBpHsVxYyuje8MjSOOxwOqoprT039vRWkoI
	 PRAuomd1c+u2Ra+Ai8r+Jzl9nRGccyZ6s1Ent5lZIbqZh+KfACdhyEKrkovWJkubDem4R
	 6Pl+0l37OLrtwMNCbEdBoVMVGPDlRF/lqIJTweJj6JpasaElWUvW246gVDu75jJDY1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=BrF2IIff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A02606A33C;
	Thu, 10 Dec 2026 16:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=BrF2IIff
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796919383;
	b=bWwe2iKXsWZ8OEV8L/E0B2IAhTR9dYTS05Hv5HannsHbtKjDhhur+WkY/LQbTA6bdHEq
	 JjPZjHkPWvY5Zz+OYYdeT9NxzpZ1D+1xLNaU+M0ub61Lc+dWSrRp6kp+7RR31ela5ksXS
	 I67xdKsPFaBbL1hGdIrG0Mo3jUMZD1zpKEZOOpt1XdpYRPh51qfamKS6NXutJosEONRsr
	 Zh+VJ+EUrjmBqY2+SptJvjs8XqYerEAKXVVgCNFBRhajeOFWpjuVir/Ol9GwRKPGGLere
	 w3Xx0v7Bg2DWgwWKgOQEc5JJiG6cF0hkHg29LHDRrVMh47nJGVNQ3CNUrREVFc6IsxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919383;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=zwCpWKOcHLJD3BI+PXGm0WC0JMsEjfyxFM/bGasqSaQ=;
	b=wt9QBcBtUCN6Y+ASo5Lh3Zt0127/VORMwnl7z1Og06nWr5q1nCCVUWquH2jEkGnIBxL9
	 hpMUBZPJ2WA9Cb1aNXvFDgVwM0/SOcYJXiS4Y9NIJpnXe49DsBa2YnxOpvL/oOVMOY5NC
	 a2l/mADzEkfi27p+7L/D8c3GNiWYc5K0xMZ20XmHxgjQZWjiYYIh2oWvOmI2tIJuK6+fD
	 Ogr7uPEKAbCi9pJaxzVBHHWuHWI8/2PYwFY26lN2CVXK4BU+RW6/pAS3uQiAduadIZk+n
	 8Q4pu/Tv+nkhrNqnUm7Fzc9swTtTIYOq88t7yN0pp3Mg6eM0tx6ofBA+GGtVwsj6mSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 43C591F00A11;
	Thu, 10 Dec 2026 16:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796919383; bh=zwCpWKOcHLJD3BI+PXGm0WC0JMsEjfyxFM/bGasqSaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BrF2IIff+mCcdjsHCta6xHifphnmgDZm1UD/tVlPI0n7NBjq1AjIP2nqhSuKiFqTl
	 kfoHJ9iaYdHq34ERPp8xGaKtLtb3/QhOB9wmE6mosWjNuUk8VXdGlks7yOZSZ4iUvY
	 Tp+o+Hr4OH3p5vNLfHVdyFzvSyRsdnQmHnJc7P6Q=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C41DE52193;
	Thu, 10 Dec 2026 16:16:21 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Date: Thu, 10 Dec 2026 17:15:56 +0100
Subject: [PATCH v2 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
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
Message-Id: <20261210-vc-mipi-ctrl-v2-2-3c9b6ee2c497@linux.dev>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
In-Reply-To: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Richard Leitner <richard.leitner@linux.dev>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>, 
 Gyula Kelemen <gyula.kelemen@advasolutions.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796919380; l=5637;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=jCefR2O0lHjWbk8D6fXlDnLTxCEsylzJJa5Rm4D/EZc=;
 b=Xq5VNh0l4TLhdqi9pzmROQT8hQzL6rv+ZsSIUkMsBpUtDuIN2mzkHax0iIbXx8/bXXo+WPxgK
 3vseyJQdWjhDst1TwwvPCqSUUUpEhTCcE5aOlqz1U4Ku68iMMSlTevD
X-Developer-Key: i=richard.leitner@linux.dev; a=ed25519;
 pk=8hZNyyyQFqZ5ruVJsSGBSPIrmJpfDm5HwHU4QVOP1Pk=
X-Endpoint-Received: by B4 Relay for richard.leitner@linux.dev/20250225
 with auth_id=350

Vision Components MIPI camera modules feature an FPGA-based controller
between the module connector and the image sensor. The controller sits
on the host I2C bus and forwards I2C transactions addressed to the
sensor onto a separate, sensor-facing I2C bus. It also provides the
sensor clock, derived from an oscillator on the module, and switches
the on-module sensor supplies.

This binding describes this FPGA-based controller as a single, generic
compatible. All VC MIPI modules use the same controller with the same
register interface regardless of the attached sensor.

This stability "guarantee" is based on information from the vendor and
on about a decade of experience with these modules. Differences
observed so far come from FPGA bitstream revisions that fix bugs. They
do not change the register interface, are not tied to a sensor type and
cannot be distinguished by a sensor-specific compatible.

Should a module ever expose an incompatible interface a more specific
compatible can be added then.

Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
---
 .../vision-components,mipi-module-controller.yaml  | 101 +++++++++++++++++++++
 MAINTAINERS                                        |   7 ++
 2 files changed, 108 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
new file mode 100644
index 0000000000000..feb40edb2389e
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
@@ -0,0 +1,101 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/vision-components,mipi-module-controller.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Vision Components MIPI Camera Module Controller
+
+maintainers:
+  - Laurent Pinchart <laurent.pinchart@ideasonboard.com>
+  - Richard Leitner <richard.leitner@linux.dev>
+
+description: |-
+  The VC MIPI camera module controller is an I2C-accessible system controller
+  found on VC MIPI camera modules from Vision Components. It is implemented as
+  an FPGA-based soft core and provides unified register interface capabilities
+  for camera module control and sequencing, along with management of on-board
+  power supplies and clock generation.
+
+  The controller has two I2C interfaces, one towards the host and one towards
+  the sensor. It forwards all I2C transactions addressed to the sensor to the
+  downstream aka tunneled I2C bus. Therefore the sensor can be directly
+  accessed from the host bus. The sensor device is represented by a child node
+  in the device tree and communicates through the normal sensor device driver.
+
+  The controller also offers an optional sensor abstraction interface, which
+  is not what this binding aims for. Instead it describes the direct sensor
+  access through the tunneled I2C bus use-case.
+
+properties:
+  compatible:
+    const: vision-components,mipi-module-controller
+
+  reg:
+    maxItems: 1
+
+  vcc-supply:
+    description: Power supply of the module (3.3V)
+
+  '#clock-cells':
+    const: 0
+
+  clock-frequency:
+    description: Frequency of the sensor clock provided by the module
+
+  i2c-tunnel:
+    $ref: /schemas/i2c/i2c-controller.yaml#
+    description: Tunneled downstream I2C port towards the imaging sensor
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - vcc-supply
+  - '#clock-cells'
+  - clock-frequency
+  - i2c-tunnel
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        vc_mipi_ctrl: controller@10 {
+            compatible = "vision-components,mipi-module-controller";
+            reg = <0x10>;
+            vcc-supply = <&cam_3v3>;
+
+            #clock-cells = <0>;
+            clock-frequency = <37125000>;
+
+            i2c-tunnel {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                vc_mipi_sensor: camera@60 {
+                    compatible = "ovti,ov9281";
+                    reg = <0x60>;
+
+                    clocks = <&vc_mipi_ctrl>;
+
+                    avdd-supply = <&vc_mipi_ctrl>;
+                    dvdd-supply = <&vc_mipi_ctrl>;
+                    dovdd-supply = <&vc_mipi_ctrl>;
+
+                    port {
+                        ov9281_ew_out: endpoint {
+                            remote-endpoint = <&mipi_csi_0_in>;
+                            data-lanes = <1 2>;
+                            link-frequencies = /bits/ 64 <400000000>;
+                        };
+                    };
+                };
+            };
+        };
+    };
+...
+
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..47a3890687744 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29886,6 +29886,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/iio/light/vishay,veml6075.yaml
 F:	drivers/iio/light/veml6075.c
 
+VISION COMPONENTS MIPI MODULE CONTROLLER DRIVER
+M:	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
+M:	Richard Leitner <richard.leitner@linux.dev>
+L:	linux-media@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
+
 VISL VIRTUAL STATELESS DECODER DRIVER
 M:	Daniel Almeida <daniel.almeida@collabora.com>
 L:	linux-media@vger.kernel.org

-- 
2.53.0


