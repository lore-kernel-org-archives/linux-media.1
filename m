Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341264;
	b=jMxZiFovdjkS8qTtwMvX50rjPWDSfC8YaHKvMNx+ojR6qrpV2f49ICK97j6pWioSrYo1
	 Wp/TtWk12CbRKXCPFDJyHoEsjetkz4l5hlJpREPIywcfyVKrdWbNHi8a6jSHPFAJ3NMrl
	 bY1wEACVBAn+W1U1S3JmNVTI+oeLyfZLR3NMhRkcCUKLDpYhYWeWlrpxkKkWntJLG/ti3
	 O93TRo0VywOTqyKgOOyZuGU6XqRsltm09oiAov8/0ui3KpU6EA9zVTsD50Lc2jnS6LERD
	 9Hvq819jF4TkprfCUvJ7fGE6BdlvEeCP901QBcuTDmkJysaCZUKci547BZi8SM5B4Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341264;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SVODeTDjnhHNtYQ7o6VhtjpOMf+6MkqWvU/Uolx8RcQ=;
	b=bQK4rt+Qo9nWX4yEj1+IOUp4WKABwp3Z0Hk6+Fq6LnvfObIXC0rlvc6HET+RSkLWu2Al
	 P+kta/wr8swrbpTbXrv/N1qdh21y6hYzU5onXkvxIvCep2fT3fPvthTU/YeuPwhx6EwLf
	 sYIryOCtClE38n0C9yttaPf08mmEv5a9wf9taNcuYZhkcZCIW4a2bQL5X8i0rMit7GMr4
	 UpYhMdb8AYY16wFtD4thKobNBR+OTuPhK0hmLtsJVzOBTd6eucDIL4FcqZY00gC6tJJb+
	 Y/hBFFKwrHY6ILhqumv9AMYGTccsZR7HMGqb1626NA96hgdsD5Gzrzy+L9NnkMTi+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZS79kpj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB69F606A326;
	Tue, 15 Dec 2026 13:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB69F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RZS79kpj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 79D3D497;
	Tue, 15 Dec 2026 05:27:40 -0800 (PST)
Received: from e126453.arm.com (e126453.arm.com [10.33.8.63])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C45103F632;
	Tue, 15 Dec 2026 05:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797341263; bh=s4YiJn5fgBX97KH57ezbScu46o2azmyH8Xjpms6S8tg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=RZS79kpj6KadDvq6ftUweIYOJNzA95hMY04iNIvfVTyXphHZhn2oFlrJvw2HYWYC1
	 4fGKyKntDNZ99dOcvZyI92QZhdnoXREbXHLfXRSrWl6Du3IFU1L4sYgCckT36jqQOq
	 FJeBlzbBWLmrDK6rpLQFxeNLa7h4HUPXu6IX5Osg=
From: Anthony McGivern <anthony.mcgivern@arm.com>
Date: Tue, 15 Dec 2026 13:26:10 +0000
Subject: [PATCH v2 02/23] media: dt-bindings: Add Arm Mali-C720 ISP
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
Message-Id: <20261215-b4-initial-upstream-candidate-v2-2-b8bde344bd84@arm.com>
References: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
In-Reply-To: <20261215-b4-initial-upstream-candidate-v2-0-b8bde344bd84@arm.com>
To: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Cc: Anthony McGivern <anthony.mcgivern@arm.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Nayden Kanchev <nayden.kanchev@arm.com>, 
 Konstantin Babin <konstantin.babin@arm.com>, 
 Linus Walleij <linusw@kernel.org>, jacopo.mondi@ideasonboard.com, 
 kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
 dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Anthony McGivern <Anthony.McGivern@arm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341254; l=3978;
 i=Anthony.McGivern@arm.com; s=20261124; h=from:subject:message-id;
 bh=JoNKJ0VN94AStNzzG/pV4J2mQUop+TlxGWsmzE2h3Ao=;
 b=IPKR8VaHcCfig4sCVZljBwdOvIZlwcFovsIqWEGwbs2D6UHy2wozP0fMXI5NALQSEPR3Wmqqz
 EWCuA11rPvfBJRwJjM3H4WNw7AFxvaEItOgDmsvs1R8hWyRH8Lhyv1g
X-Developer-Key: i=Anthony.McGivern@arm.com; a=ed25519;
 pk=cvw1HHVRuWpdkn55JpnRyCO2oGBkBWaBXcc2S3CmHTU=

From: Anthony McGivern <Anthony.McGivern@arm.com>

Add the device tree binding for the Arm Mali-C720 Image Signal
Processor.

Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>
---
 .../devicetree/bindings/media/arm,mali-c720.yaml   | 137 +++++++++++++++++++++
 1 file changed, 137 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/arm,mali-c720.yaml b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..8cfc728f534a9aa7c2d01efa1e9119c1845bfdd9
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/arm,mali-c720.yaml
@@ -0,0 +1,137 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/arm,mali-c720.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali-C720 Image Signal Processor
+
+maintainers:
+  - Anthony McGivern <anthony.mcgivern@arm.com>
+
+properties:
+  compatible:
+    const: arm,mali-c720
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description: |
+      ISP main and fault interrupts. The fault interrupt is used for safety
+      applications and may be omitted if it is not connected by the integration.
+    minItems: 1
+    items:
+      - description: ISP main interrupt
+      - description: ISP fault interrupt
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: isp
+      - const: fault
+
+  iommus:
+    items:
+      - description: Input front-end stream
+      - description: Output back-end stream
+      - description: Configuration DMA stream
+
+  clocks:
+    items:
+      - description: ISP main processing clock
+      - description: Timestamp reference clock
+
+  clock-names:
+    items:
+      - const: vclk
+      - const: refclk
+
+  resets:
+    items:
+      - description: ISP main processing clock domain reset
+
+  memory-region:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description: Parallel video input and output ports.
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 0
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 1
+
+      port@2:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 2
+
+      port@3:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Input port 3
+
+      port@4:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 0
+
+      port@5:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 1
+
+      port@6:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 2
+
+      port@7:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Full-resolution pipeline output 3
+
+      port@8:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Raw pipeline output
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - resets
+
+additionalProperties: false
+
+examples:
+  - |
+    isp@400000 {
+      compatible = "arm,mali-c720";
+      reg = <0x400000 0x200000>;
+      clocks = <&clk 0>, <&clk 1>;
+      clock-names = "vclk", "refclk";
+      resets = <&resets 0>;
+      memory-region = <&isp_reserved>;
+      interrupts = <0>, <1>;
+      interrupt-names = "isp", "fault";
+      power-domains = <&power 0>;
+
+      ports {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        port@0 {
+          reg = <0>;
+          isp_in: endpoint {
+            remote-endpoint = <&csi2_rx_out>;
+          };
+        };
+      };
+    };
+...

-- 
2.55.0

