Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510064;
	b=OqfHKjAZkd31dy2FLA7b5KiwvEU3B2uF1ht1LYkGugQn9/HVaJ9Wv1WhPlVV82//lUuw
	 UoWwYTd1UTO8pWHO8sK9e7NV2twgc2dbmKDFvkCJSWRSpRjpJgrZjga78N0kCKuZxBXp/
	 YajHZ/R4gFKE/vRp13RaOF5Luxqm4mQZan6dPvaLsPCq7kdiM1g7uYxcC8DN5WhBrW7Qu
	 LxIwfYOTRhZkEz+m8aYsSBHz0Q1Ah2v+PRGWMoQ9AZ5RZV94W0Mo8erT8yzNQlkZpWqVD
	 kSXR0OZ9hyjqVTlVfsCkBn8OdCzL1GdhdRQ8OcuikwdsQar3V3/eoCUNaCxHsiCfYYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=smCz7R/gDssh7xo/EuyWU+znSRdzxzy/Gh9CgQ6xsVw=;
	b=31gByQXO6WDDHicHF6omj0akf/iQHExgYjYuytDPa031F8GjiSMVguw2OkCguWdI6CCs
	 KwAxcfQlt6r+LCcaGDBp0wyQN4oe8OFk0f7KF5cLce4PthFshai+Jd2p7lwHpeCBb+vZi
	 MagFXuhQFqg/WJ0Ca3WfsvLU7fweGxrPrS+AjXI55vBRQLylP/+n+fyTwa0KRMviSh9hY
	 AwBgvlZ0SrY4W7ZYZr+7MlfjIPpj2k3kMTaPlECi6KnOWqWk/SiDSzjYockuaoTFm1IRY
	 b0c84IajPIkBmcW3nVWR53Cy7Sn5mmRfGUC6+1cg4saX/LTLAM6sjR9omgQoi2a1d5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b="2PKJ/qfl";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5825606A329;
	Thu, 17 Dec 2026 12:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=2PKJ/qfl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797510064;
	b=awLVc/jhj97L1kxZBiHScupcsRhv8mEw7D+9YMnd9gwz8J4sWg2sDz39ta6TUjbGDhv1
	 o4BoBqJ+DqsxOcmh1OhMPWZv5Cb0LQjvjb9FtE+bax35+YEWIR73qWksOtVG6ycrD522B
	 kD4OYrjYyFrZsmjrsC7sFTxtD94GnB0IGRtVLcdAHcN9oFWT+Jst1m/y/+FJt6PbAn6M4
	 4sjHO5ZGnPTBnj5uri2k70iICKwP7lokdyF+RXKLSoNn4sVnGeW9qdJqW+q16yfaQKG3y
	 VvxW9CM6SiZ5PfVK9zM94c2U5Ynd6RfPznWxk3g3qes5b4FEcRSDLnnGA2fvli3AftA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=smCz7R/gDssh7xo/EuyWU+znSRdzxzy/Gh9CgQ6xsVw=;
	b=M2LSHBjrtzDdCXSRSuRTFifaqXC3LDi7lwrto2M+Ma5nXErVupSo8aPfElrJuolloiDy
	 s+AE3pstKbdEZaqeB0iYQVzI+tLK1TeKi1BLqFTBuN22//708q67+RpGmvWwEdFYoRdMy
	 1VlETpbEkJq1DlH2JQkmj3KBUpaEbztN97+uvuGSt4Ws1B/BQap4IDDpdhFeFAEc2Jieq
	 IWV4VqrfjSk/+7ee1H111PQjgdowkDzkuTAw5VtYpbPSJB/HE+yO+bDlsIjWwJfk6yhEV
	 ZB0psPfLQ+/pNT2szqm9BtCNztccrxalTUsaj86MAWT41GVsF+xdbtnn5ghO/FWfo7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1F7E1F01565;
	Thu, 17 Dec 2026 12:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797510064; bh=smCz7R/gDssh7xo/EuyWU+znSRdzxzy/Gh9CgQ6xsVw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=2PKJ/qfl83hK36S1GUSxvqBkhb5F57I6Xun1vN2OkmsJQIxBGoODg8yDFSomIzdPk
	 KDtmxur5qJ8Ez1fdSAoqKSMJ1AMpdBs14UZgliPEVw6lKTmZhevCu2XByO00JI3U9E
	 uJ9P2+X4MfL19XjsTOWatiqtqf83a3JIIl9sF4Cc=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53C2854C40;
	Thu, 17 Dec 2026 12:21:03 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Date: Thu, 17 Dec 2026 13:20:53 +0100
Subject: [PATCH v3 2/3] dt-bindings: media: i2c: Add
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
Message-Id: <20261217-vc-mipi-ctrl-v3-2-f3ae3b8cf5ff@linux.dev>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
In-Reply-To: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797510062; l=5603;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=clAuorNO5krBvQhxpOtLyBVU046G1YGHKfyDXaZncxQ=;
 b=cPXQXfbEi30hj7X9R1WgR7lD/X/dY84nxUQTvmN031d+ejI+ZG3oMpuS6G3o02FFCwInEKk6U
 pVwnNevPAFRDH2Mi8DhgOzpl4y2GNhu1/QQL8pCI2vL12zv0s2JjwTZ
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
 .../vision-components,mipi-module-controller.yaml  | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   7 ++
 2 files changed, 107 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
new file mode 100644
index 0000000000000..80c5cf346f450
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
@@ -0,0 +1,100 @@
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
+            clock-frequency = <24000000>;
+
+            i2c-tunnel {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                camera@60 {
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
+                        endpoint {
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


