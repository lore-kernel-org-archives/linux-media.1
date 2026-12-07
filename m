Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669932;
	b=gPjOxTDBJ0XYh43cPhWWGOoCAJMx68MOUUkrzBgpUgd9XXtiQktE16W1DXZ8aSIVnmZ4
	 oqW+1mXgH1pmjowBYgg3wuOpn6j84nq/Mu89yz3WXQ3iQe7wfakDWjmuPldSRkbXYGjpk
	 qmm6myQZLJzv5l1ldRJGLShWSzEwDFgPoBBvototvOYtCcAyNkTcqmXuceAKKOKFBX5lG
	 EXzInkiia3kWV9PdljyRa7+axPdp3zrC7R5KXR7f/3RgBbXaOXx+YMI0+itlc53ORtdXC
	 nM9d9hId5wzbpkN3ILAnYq+J0KQgj+S02A0cXpzVA4etl6z+HbyVJGnZ7xM3tef1Fpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669932;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mx603P6x6GQVVfXk1qHkkgrFPvdyEhAQjU08T3zCYHA=;
	b=ynClnNY8hX4eHpFMW7XKJXDVHiqySW+ipWIZEMS8ktPZqZxCh1QN6SDK5YR2H2EzHVtJ
	 MMzFVnDr/VylQoS4eV0KKkaFnRpzvkg7XsUqvZ7OD+vU9LBK/MGVFSb3Z3zW9TyLzqJJo
	 1POcPx3zfFvSpVRD8+OdYzOn3pjKytJUoJ33X422z/v4CzJuHhnNLMEF8xCpP8EjD8nuT
	 nKJXw3FV69q2qHyCfgLMVDUTFK4QdcsE+VQu0AsJIrJGgyJm4SsuusV+jVcoI2coIXR6V
	 s2VndXn07SsBD+YdcwVPARm3l3lRzkKaJgUwYUcd3GehSS3CS2amr9aZGfyfcJFUffg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0JEQw1e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B65A606A338;
	Mon,  7 Dec 2026 18:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0JEQw1e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796669932;
	b=b63HK8chZ/8ZHyXy5EKPO2H9W+t97pgydQxB+88gOpuvD88yftrTVNsJMVutc1Nz/Itu
	 HKklk+/LRaFdz7Tf9TUrEGFpu8ekuEqVkfK76c8SRXa0EMhuP06xRo502YfRYrlsJU71Y
	 xHcijQWFR7ovt5jZJJWecJo95zHhjupVdTR4wdrqutKSuW4DYkp6fCZzKDNVdy1UcLE7h
	 +JScj92A96Z81StfrYRe2Vf5AMvh8W7beyRCUSUERByBNbUttX5iXf9B4CeEhp7PPgjsa
	 bEvqCKi+OZaOW3q4blic1s2A0KXl774J86TGwiNDAGQsvVxQB2KyW0jnRUUOlMWV5ow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796669932;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Mx603P6x6GQVVfXk1qHkkgrFPvdyEhAQjU08T3zCYHA=;
	b=PXJhqaM8kSJ9uWgYifE4zk5sanMM/Xci1DYpiQRJSfNO9mkf9duBa+EZU1GZVidvS6jc
	 PzIvn0EdV5nTPMQrm9ZcD9h65zjAYRM2QP09upwCtXtswQX3jxFuJMP2HyUn1mSDt69Pv
	 KskmCC+jq5401r4S7Fg85HziAf8xhWDOgTV7j0MNtnGCz7U8D5LCWPdr+fdlaeCBsMC3l
	 LOiJjiDBPmj2cE8lr2ilrFYHL+87R2C2zMUMtW00esU6O9y4g78Cvd+RX//JULoalEpYF
	 GYp/43g77BxeptINfYbO49QA6j4cfsYGry1AJ9G/FW2d0YHg5bryDBJiEJMTpi4wI/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F24A81F0093B;
	Mon,  7 Dec 2026 18:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669932;
	bh=Mx603P6x6GQVVfXk1qHkkgrFPvdyEhAQjU08T3zCYHA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I0JEQw1eF43yde/URYjQuL/JkkbQrWt+MQuooZfKC+p49Yi9KEl7VDkC6P1Sc7pe2
	 M2lMKVvtCaKxdRu79sBcZsCrN/Jz4YHIb9kZPQo1ieg4qI33xz+A8LAcd5njDznEsX
	 qWcuxRLvMsT2UAJV7MTCqM5DOCN9NIRrr6ISfDhA7aO/gmzCTF/pZBtQkrpIm3oig+
	 00HhV1xssh4Q37m9lqJutzi7b4jQNy5VGdGxheSsqQRiG72d1U0oufMtr1NzwiDZol
	 EJ64H3MDwpaD2n0t/FZCNACl83oMTXz6sRHI3AQatM4xLX0n8tI/9xqh4O55VwMRj7
	 B6Intuj7reudQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E4A50E7B;
	Mon,  7 Dec 2026 18:58:50 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 19:58:47 +0100
Subject: [PATCH 1/3] dt-bindings: media: qcom,sm8150-iris: document SM8150
 and SC8180X Iris VPU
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
Message-Id: <20261207-qcom-iris-sc8180x-v1-1-cea59ec42c95@gmail.com>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796669928; l=6131;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=TEh1JAY8DeQl4V1UvaLYu/8MS2rPg47b4yiv9PIvRVs=;
 b=O8apsYx4t8zt0ua/6B6nOw/4/oK+zqdJGcw5YJ3o7QeRjJXYBWjfBLxsZaa178NVkjgS+vaOc
 qnQG/b10n/zAavLxSQVK+mi20sqhFEkNssmvfmNhPtgQdvehWOeFyS8
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Document the Qualcomm Iris 1 (VPU 1.0) video encode and decode
accelerator found on the SM8150 and SC8180X SoCs.

Compared to VPU 2.0 (SM8250), Iris 1 uses an ARM9 controller subsystem
with dedicated controller AXI (GCC_VIDEO_AXIC_CLK) and Iris AHB
(VIDEO_CC_IRIS_AHB_CLK) clocks alongside the MVS0 video codec slice
(GCC_VIDEO_AXI0_CLK and VIDEO_CC_MVS0_CORE_CLK), and is not hardware
cache-coherent.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 .../bindings/media/qcom,sm8150-iris.yaml           | 179 +++++++++++++++++++++
 1 file changed, 179 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yaml b/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yaml
new file mode 100644
index 000000000000..74461407971a
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,sm8150-iris.yaml
@@ -0,0 +1,179 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,sm8150-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SM8150 and SC8180X Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+  - Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
+
+description:
+  The Iris 1 (VPU 1.0) video processing unit on Qualcomm SM8150 and SC8180X
+  SoCs is a video encode and decode accelerator.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - enum:
+              - qcom,sc8180x-iris
+          - const: qcom,sm8150-iris
+      - const: qcom,sm8150-iris
+
+  clocks:
+    maxItems: 5
+
+  clock-names:
+    items:
+      - const: iface
+      - const: iface1
+      - const: bus
+      - const: core
+      - const: vcodec0_core
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  iommus:
+    maxItems: 2
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mx
+      - const: mmcx
+
+  resets:
+    maxItems: 3
+
+  reset-names:
+    items:
+      - const: bus0
+      - const: bus1
+      - const: core
+
+required:
+  - compatible
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-sc8180x.h>
+    #include <dt-bindings/clock/qcom,videocc-sm8150.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sc8180x.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
+        reg = <0x0aa00000 0x100000>;
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        clocks = <&gcc GCC_VIDEO_AXI0_CLK>,
+                 <&gcc GCC_VIDEO_AXIC_CLK>,
+                 <&videocc VIDEO_CC_IRIS_AHB_CLK>,
+                 <&videocc VIDEO_CC_MVSC_CORE_CLK>,
+                 <&videocc VIDEO_CC_MVS0_CORE_CLK>;
+        clock-names = "iface",
+                      "iface1",
+                      "bus",
+                      "core",
+                      "vcodec0_core";
+
+        iommus = <&apps_smmu 0x2300 0x0>,
+                 <&apps_smmu 0x2340 0x0>;
+
+        interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
+                         &config_noc SLAVE_VENUS_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                        <&mmss_noc MASTER_VIDEO_P0 QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc VENUS_GDSC>,
+                        <&videocc VCODEC0_GDSC>,
+                        <&rpmhpd SC8180X_MX>,
+                        <&rpmhpd SC8180X_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mx",
+                             "mmcx";
+
+        resets = <&gcc GCC_VIDEO_AXI0_CLK_BCR>,
+                 <&gcc GCC_VIDEO_AXIC_CLK_BCR>,
+                 <&videocc VIDEO_CC_MVSC_CORE_CLK_BCR>;
+        reset-names = "bus0",
+                      "bus1",
+                      "core";
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-200000000 {
+                opp-hz = /bits/ 64 <200000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-365000000 {
+                opp-hz = /bits/ 64 <365000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533000000 {
+                opp-hz = /bits/ 64 <533000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo>;
+            };
+        };
+    };

-- 
2.56.1


