Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421174;
	b=PlxRPIKNPh1SyuJ7duuCsQhtx7MDj17dPowEwrC5iLY5YBgM9pjfOsNlvHx0LX/Wu3ob
	 3yaE3kbtGtIQKddvsS35efF5cd7J4Ese9HjYOqdXKS3UTMFY0LyISJcyafruWPguNMtKw
	 yYb87ajLkJGkVucM2UM0lleH7DyvV9T8/P8WQMuwaUCLnnTQAnZ9axSBPw/C3VNWkF5xO
	 E+WTwtfshryyXvfVoFQ9KIWTOryYhsGUSV9ANKOlG2WW5A1E8gT3JQik8nYmQsJiJvWIU
	 a/OPk3xWguB2tihkQaJ1vV7ghvhFOcJWT80hSYRwO3w+SYM1XWO7N2bUwrup/tVVYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421174;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=wH8HTy1OxA1Ft8Bt9mEHtZu548GNjOH2P6KVIzUTgTE=;
	b=bCpStXlgnNum8cEf3CaoQNLLlqMOZd70nviNDwQQiIFdU1BUy9YgUYHMkk3Ipfd4IE+T
	 ExVBBTBXO6Kwc6zYJ5QI1qLKBfJTzJPkyBAV5nv6m2+0Od9eNJjVqRvaClmSMu1L2e+7y
	 v95nTkhnR6x15VLPCyBESORVHGjwVBdbLPZDV9x63d+FPPoc6VlZ1PPPEvL1awbmkgtVz
	 Z7LYEgKTPND+0fM6VuqFwg+fPWzZyRo8w8q9T49nHoIQW8Xt2hVmBCy6TQhfgU+bcZbl8
	 98MaAh6Wt91R4VgeTidyoIq2Yuc0gGEzT/a8dvLMIaDB58XLUWj/b3Ws9HWXguhWnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=C9gPrXAw;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA884606A32A;
	Mon, 28 Dec 2026 01:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA884606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=C9gPrXAw
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jyJZN6JjbzKnDJ;
	Mon, 28 Dec 2026 02:26:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421164;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wH8HTy1OxA1Ft8Bt9mEHtZu548GNjOH2P6KVIzUTgTE=;
	b=C9gPrXAwe9Pmogns+jMZrRulaHbPCzaseCurhJcLQZmWeMQB5+iaEI/IrYOs3vDE6BZCMC
	y8mLXAEpbtWaCR2O3lBsb00Idq7rB7kPMP0nh95A7O1r8v00tgd/LPVxeYah3dmJu3FIx3
	HVkHKPB62/YfU8lrtY30oCGS69h8q/iWoyTwr16U/Hs9C027mGGp7EJ3i029FaEZm3uOOH
	GxUOTdK1wrzY9r+FqMQC+Dh9Qb5CubQeRe/T76aoJzikwPMPMkWjuD0jBngINtLSF4ANw2
	E0QU4g3nfH+DQjCUgvMEPhgJnFit1WZKTERM8l5l2mQAueTUu3TUbnG9SCexIg==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:58 +0800
Subject: [PATCH 3/7] dt-bindings: media: Add Sophgo SG2000 ISP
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
Message-Id: <20261228-sg2000-camera-v1-3-f5e7c5b5377e@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=2886;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=eyxueBZ2BSQO55LVnAxYEKAGCN4YC+lEqQsZ0WiUH1w=;
 b=V97SuQOcVJ+8a2B5msKyMw391CblYysHipHxux8GNTs1sfE8fsjBdP/qzmX5EEBOWLJMZ4X7+
 MXYt/fmlGU7CkIkPeUGNYFAuIR81w0yZpem/rIUEOqeNzXpIHB+mmuI
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 4299f57b5e6ae87fcf3
X-MBO-RS-META: tsbs8kqx7hkqd3hd8t1hygoujr1up8ku

Add Devicetree binding for the Sophgo SG2000 ISP, which receives video
streams from the two CSI-2 MACs and writes RAW frames to memory.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 .../bindings/media/sophgo,sg2000-isp.yaml          | 101 +++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
new file mode 100644
index 000000000000..bdafd7707c88
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-isp.yaml
@@ -0,0 +1,101 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/sophgo,sg2000-isp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sophgo SG2000 Image Signal Processing Unit
+
+maintainers:
+  - Shuwei Wu <shuwei.wu@mailbox.org>
+
+description:
+  The Sophgo SG2000 ISP is a RAW image processing and capture unit.
+
+properties:
+  compatible:
+    const: sophgo,sg2000-isp
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 4
+
+  clock-names:
+    items:
+      - const: sys
+      - const: raw
+      - const: top
+      - const: cfg
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video input from CSI-2 MAC 0.
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description: Video input from CSI-2 MAC 1.
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - resets
+  - ports
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/sophgo,cv1800.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    isp@a000000 {
+        compatible = "sophgo,sg2000-isp";
+        reg = <0x0a000000 0x80000>;
+        clocks = <&clk CLK_SRC_VIP_SYS_0>,
+                 <&clk CLK_RAW_VIP>,
+                 <&clk CLK_ISP_TOP_VIP>,
+                 <&clk CLK_CFG_REG_VIP>;
+        clock-names = "sys", "raw", "top", "cfg";
+        interrupts = <24 IRQ_TYPE_LEVEL_HIGH>;
+        resets = <&rst 6>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@0 {
+                reg = <0>;
+
+                endpoint {
+                    remote-endpoint = <&csi2_out0>;
+                };
+            };
+
+            port@1 {
+                reg = <1>;
+
+                endpoint {
+                    remote-endpoint = <&csi2_out1>;
+                };
+            };
+        };
+    };

-- 
2.55.0

