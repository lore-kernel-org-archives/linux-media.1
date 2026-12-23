Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024482;
	b=DLHt3BItWncxpAFBfV06AC2iy5C+k3fTbH3PDv0qBMhawpRGua5N6X6FvjkAqj6hQty7
	 CFtpNUydccRkJzAYdqe1g1+FWhrLS+hxrNgZJUp4NhmE9ZjYrRsNhampwchWfqQ0LSd/S
	 4ijiAPsmxso1HgW6BRith+yZyg/QAuy30KlNKYQAaHyjqgrNBHUMcz8F+sPj/lw8J2HYK
	 uIEZenbx8i9GIB+YEoZAMyOkhb1kp7a7CQFYjl85xkqDSV7U9eVlPFhWTxppxXekX5bsJ
	 yZKZRyoVhdfjsi90LmO4AN/isHMP0Yku1yK1z7q0hrqWEUJWFQx9qTVTO8F4fut2Mqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	b=w/mIUPEEizICHpGAmsMwJqXQMPuI2K19Z+kCGNL7XsPeuuI9uMpFNU+pYRlc5NDwYv/9
	 +5EGiPXEeKJUlJfCcbhNsQ3vGOGh+JDOSgyv+pmmdB688czkneHpKd+2WcVMo/4aY9QXH
	 wD82vakNi6R+4iqcApFACxwymS41KIRQGiPDDyqtkvvLRvqstBqCW0htrw9O3oR5JFN9t
	 O5OnxxDuNNuXk2Px9p4U/gxuxIA7RO5r6awn7kXlVfM9y/dM2G/7KX8mnUG/uw4l5q4Pt
	 Zex0IxxGwV0J+VW4OKV7jRVDritJ7pwTT4WCNAo90CSohq1qemCfNDaIAj4BZ9+BOUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz0HpUMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5DC606A333;
	Wed, 23 Dec 2026 11:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz0HpUMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798024482;
	b=i/AK1TatkgLWpCTpt4qFPHVBbphK8lXFctSNvWt/eMbmDEy314ISrh9Ta4ZmcvgY9ZKK
	 c1ptHmdL81RMP/WecVnH9pVP4i6oiUU0nTKA6hGIKwQ86zSWy1V2LYunpmB90Ri8x2NoB
	 OJwiZt6XXaeQmT9kj57OYwLzTjOzOtmog5PpGiT5EAQH1xG9VFXxFLFzGNzLSxrqBwpjA
	 EaaT7nCZ9iA1aEn9UqykVm3ZWRAt2tB8cc0+7JK9RJPEnE8Y+1AAjOHtyhGRww7dHYXAI
	 OMRk/1KE5ba/jQlcolqPFV1SnI3GY5hncgsXn9p6ek/+KJ5LOt0Dgf+SOti04eyJexQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	b=JHlWKseuiFoVrzhUJMOEOJbo870Mf7cMVQDqzOHuN8Raiwj6jb9w6rBU0rJkkC7JDb3R
	 HAMgPDImrIM9XYKUqh3OSGReC3yOIT8TWnioEHW5MOLPSxNrLx3927zDQEMxaO9NXBF2v
	 MqFU7mrE+9gAyaThQKgtlCp3k460l5Wc+sTFoVHqFddc9kbj1Dp7VjXxjIdrCumZkorP4
	 tFSgDIpU2q65L6X9wV/4HCPCRL9yrxSifh+zis0dT3tsCi33zrkFZl6xFKm2GjWSSojV0
	 nG0+k/Rg6fowjU/BnOuutTbskNwiaRgBCimaTsd63ETo/QwYFaHmosARKPqYrqfz8pA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B45C1F000DA;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024482;
	bh=kZ9wnNH3gj5WKYpaDuPxd8mFAEa1NgTxcNH5DJT72Dg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fz0HpUMsVDEw15sZe7EOuVICAblasv5sia6rBcSStQvCB3PMmay5H1KHLPh3bPTGn
	 Y9VM3boekGkfLV4fGO7c7/tCUWnPtI4fEquS1PlumfrW3WbJ37XKXrGXlroaRZgNOQ
	 fHYiNvMLEPnpJYCiA58o/585ir0V+wDg9VivwPWRoNWUFGPyScYOP3n95pguMK6Rjb
	 8b/UuGWncjqnmxHDlNntJqjuybEng5gyENigcO99hvvRT77Ypm5DBU/+x+jHQMIRGw
	 0ItA5bJ3oj/4CIg7awqPehfaxQqxVhjAIe3oFn6cgKpwyF0WIHXI0XFHK5E4zUKjIX
	 nzA/i1RXZmyvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE99156F4D;
	Wed, 23 Dec 2026 11:14:40 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 12:13:23 +0100
Subject: [PATCH v2 1/4] dt-bindings: media: qcom: Document MSM8937 Venus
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
Message-Id: <20261223-b4-msm8937-venus-v2-1-f29e4eb6e7ec@proton.me>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
In-Reply-To: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798024477; l=3510;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=5jy+EIpeSSCsfquWSavAdIDY44Xj+gEZQrftxP9CIwk=;
 b=wiTYbIs8k9fa2Ub0gyyaM33O3vi6rR8jxW0wXyUpBkIv3BWLfECRnsCsNxlGU+Vme58GphGsB
 gB/MsPG0OmmDoNNkjzIKiQNTFFxIfPNm1KUsimYpvbJRBWJxCJzN5Fw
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


