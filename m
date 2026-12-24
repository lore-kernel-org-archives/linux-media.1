Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098621;
	b=FQllqn9q+yaM1qodM19YylXQSk3K6E4DiA4PqSSpzZtf6B5ekYrPVjzW0VuLxulTb95c
	 QyWnxl5MVpN9E5+A+QHDhqcfkiptSIW9DAUH2UUo5OGP+xn7uvxERQwyx6/D/G/ppRXIt
	 DhWHQaz+2/ezmUqYKQbK+nBYLRYHckXjL/jypFcOv+754wFr8YYlWl4xBosFWNNwcHubj
	 C6dJnAWkSfNC2DIKI6gbYPYbpLY4wh7zNaGJre+olASaqavJRuGdj9KbA55njj87qF/u6
	 9zN2gfRytwKzGmIqco295MSqcBN3p0A+S3Z7K96PNR55miOGeEWh4WZ0JcplUyU6D9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098621;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	b=jEuDRokR8lnefV9FFUwLiyN3DDjIvQW+PZItWOBO6KquLN7iPwuGX1pE0Lf6La5Tnz5Q
	 JdSnTesO4BvhJy+DrYDeUtgewQM38iZuanIq6n29vgXoUfrEEUBwDzUi8UiCbX0as6jXd
	 6W/BAx7NN/rajjVw8Og8AcCNzeO1cLoZNYD8WZMZcuRpS7BzzxnvTBjNkrkSmBoWRaAzQ
	 XP7DVxMYj6Zs/xoOl1P8Fl/pS6rBeNURMYwpXFA4zLk0Wf9oUzbel8icVSRjDTIaSThv1
	 KVQmJnhmD5Ji1UuzhTyDa+zyYmgMxOm1mhYPgNwm4oQpV3vSQWdT+5QNRFPO0WKMcig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiKRMI7Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479FC606A31F;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiKRMI7Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098621;
	b=qgiPnXibKnt0nkcFTuwW+BFx+kqs2MzUTxoKyymgovHSTuAPy7DRrV/785BW8jt4bPfP
	 gA9c17KpH/hybMsPDiyf33hAlfDDjm94GX/A+WBB8lWXg9Wk6QeCwLZolzPN+JR/6uNiQ
	 udpVS/UNzcrsKSmCVx9ZvzpB/3T3IUDuXoQGNuftwXqzwP5OIOGe2fd8X+emEkI+ZMkaY
	 wFJwHDH7YzuBVQq0lMAehPC+kxOhEvma+aEx6C96/ucI9GkH7ZZhtxSO98ecy+uiNK3sV
	 Iyx92aCUbpNgPnI2P12wd6zpt8EbnHVoMkpw1yBaglQBdnkUasUncYZn09FjzBMjVnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098621;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	b=NySgVncy8ezuY1EO+mA52K6IPBOR7NrkFAKhMjRRdp9nTCf0OE4giT5Q+zl8JvqspVBY
	 tLz1tfLP8HKAtn+b2maVk5xntx65KyCykjfU8oKmexqJjnaPiojLmpIAj238b5LlmMhJJ
	 4WfUkPERBOVo9SVW+SUPr3NvCdMi2iFvRWRUVm7wEp6j/bUhIhFUPc0SRYavOpNOamy9l
	 W5CcHTPQSOQVdgYW1lF2N0gPUiCpZSNFxpf+PP3U64/VLhsxiU59sMx4rEBWXyO+0liVT
	 2H+IMB4gjidzSV/pDXXJ6o+OFPDoWQJgeblSRLnqM4JjHHx7rDgNuMspcxPmkRbjMEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7269F1F000DA;
	Thu, 24 Dec 2026 07:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098621;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GiKRMI7YuIuFcpUYUQ1Jx0WXHkzYSwNCqOT5HZ8wQ1+3vzhuwa0R0wqzobOO0dHZR
	 k9cAdAT220WjkCzV4Js8HJX83rUO7eS+yyaddEFGRkXglPjjJYa3VRar7EXfNn4l/O
	 NjAaBO53Xf4Qj7K9k199Nru81O3FxhJcPS2dC21Rfj+v7+afwLAI1Zt28645AqzHl0
	 VXuQ3PZBXnS2q0NI0+dNZPBIMcEmHiKWJXk6ODIxjNEokeh9rEU8B+sAD/x7q8NXbm
	 SuuyHDDUimBUfOU2n73HU2wp3zVUe//Yt0BkkYyLHmoVz0PNyYDj0N6/sQuyOrLrYO
	 Jpb1kG+hQtNcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF67F573EF;
	Thu, 24 Dec 2026 07:50:19 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:18 +0100
Subject: [PATCH v3 1/6] dt-bindings: media: qcom: Document MSM8937 Venus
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
Message-Id: <20261224-b4-msm8937-venus-v3-1-9e01cb0176b4@proton.me>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
In-Reply-To: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=3510;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=5jy+EIpeSSCsfquWSavAdIDY44Xj+gEZQrftxP9CIwk=;
 b=+OKuIdf3uMHRTmplNG4Qxydg/9y7rZ5x93o3KDl3l+G9V8SRFzLVlWIf5kUZUvgLVe5UfF6Br
 MmofE0PkEzVC48nDH/B13rsNAqPQdOWgNMufGL99eFOKTkk4ndzyMT4
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add a device tree binding schema for the Venus video encode and decode
accelerator on Qualcomm MSM8937, modeled on qcom,qcm2290-venus.yaml with
4 clocks (core, iface, bus, vcodec0_core), 3 power domains (venus,
vcodec0, cx), iommus, memory-region, operating-points-v2, and optional
interconnects.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../bindings/media/qcom,msm8937-venus.yaml         | 106 +++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
new file mode 100644
index 000000000..49f1ae0b5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
@@ -0,0 +1,106 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,msm8937-venus.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm MSM8937 Venus video encode and decode accelerators
+
+maintainers:
+  - Devon Openheim <devopenm@proton.me>
+
+description:
+  The Venus IP is a video encode and decode accelerator present
+  on Qualcomm platforms.
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,msm8937-venus
+
+  clocks:
+    maxItems: 4
+
+  clock-names:
+    items:
+      - const: core
+      - const: iface
+      - const: bus
+      - const: vcodec0_core
+
+  power-domains:
+    maxItems: 3
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: cx
+
+  iommus:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: video-mem
+      - const: cpu-cfg
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+required:
+  - compatible
+  - power-domain-names
+  - iommus
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8917.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom-rpmpd.h>
+
+    video-codec@1d00000 {
+        compatible = "qcom,msm8937-venus";
+        reg = <0x01d00000 0xff000>;
+        clocks = <&gcc GCC_VENUS0_VCODEC0_CLK>,
+                 <&gcc GCC_VENUS0_AHB_CLK>,
+                 <&gcc GCC_VENUS0_AXI_CLK>,
+                 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
+        clock-names = "core",
+                      "iface",
+                      "bus",
+                      "vcodec0_core";
+        interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+        power-domains = <&gcc VENUS_GDSC>,
+                        <&gcc VENUS_CORE0_GDSC>,
+                        <&rpmpd RPMPD_VDDCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "cx";
+        iommus = <&apps_iommu 0x16>;
+        memory-region = <&venus_mem>;
+        operating-points-v2 = <&venus_opp_table>;
+
+        venus_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-166150000 {
+                opp-hz = /bits/ 64 <166150000>;
+                required-opps = <&rpmpd_opp_min_svs>;
+            };
+
+            opp-360000000 {
+                opp-hz = /bits/ 64 <360000000>;
+                required-opps = <&rpmpd_opp_turbo>;
+            };
+        };
+    };

-- 
2.56.1


