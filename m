Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922015;
	b=AyBFIedrEkjcnj7iIKNMTCCsrB7sOu+AqvLMi0CLbtJNQ7qUKY3Px+Y2QAs70fqSaZCb
	 Hd2wi/HxOtF/483kqkfRIn9TYN5xtqO7rVwszH1Gb1k5lrr4LGRSbO3WeKaiDbMKmTOmH
	 laGOtI07JOJ/8uFE/iPKIQPgIQaBl6fxhviBcMzMRja5opmO3Wvq/2vAP+zdJ4xORrwoH
	 layrp4rpIU6ZDVExZINeQvpqsQZW3CF8Wl3EG0OU960+9CSv4fleCsAi2OjpdzoKAmZoK
	 bVEb3U3rlOWdLlNUnsz4JcUDzfHtYYlUMzghmQfpbVAwoJ66KeP1ud/Xai70NcU/t6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2MYwaaNZBZMHnFpsDWpHI26y7kzFAw0GWo5+je8oECo=;
	b=g/9K8a4VBuS4RH38G0ujx8nEt84RPF75pLsxCeh/3W+fLNs1ZuGK18+7TN/G8dkPDnlX
	 H6Fuj3JZgXTJngniMWvTQVvVmqVbTW7E2mqCy6TmsUhEf+5FSJ0vPRCKwZsCPepZ8H7Ck
	 esyzy5tKc8Jmsq7O6XTy5HR2f2Fe4aKFCXFlTYqB7n+Oavk4oH5rXxwOnSv2NrMMHU2Uk
	 0pxn6PEkh2nrAmTLH0cEGYLoClFry0GYcZNSg7Qg5a0DU+XuTJPinyv4gK8FFtuGSjSUB
	 gJ48gvBpgbSFMDsO6BxINgjR47ALpribDoc+uyhj+kNJsy+rgK2Jbkdj08Sht3fLEXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBDgC5bs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A24606A339;
	Tue, 22 Dec 2026 06:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBDgC5bs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797922015;
	b=18zndpOfG6yiBI0WPoNHms9VuY58IXrwavKh8w3fp17I5JLmbX8Eqq0vY0jiR7Knqgl+
	 uZcpmct5O7bMyhbCb6XuB71k080ARPsY7U+IReCAZguRwyghIdLU5n5HVoKa9DbtV9Z1V
	 ZyFTybWfxa4mzgs7Me650WPAG6Q85Nk/XCK3QERB1LHPN1tToA0D1q3PHGyFxXqOqZZTy
	 fVekqmETpnaFEDyQ48Pm+2AnCjMeFYmbbEs3JnxWerhEBesgkw4ZRcgNVeE56Bb1siWDg
	 9CHlLAHWCfMg6BpeDmEgJVgjSoL4YpdO/Nl/IN6k2aKLWAJSCtX6HVGeYu5+WrqZirQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797922015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2MYwaaNZBZMHnFpsDWpHI26y7kzFAw0GWo5+je8oECo=;
	b=UQtpSsFpb0lg0RFqJXhu3UpzADv0roboa1lBPypgDRnWLHfm5Y9tBKbUXNQBL4T97Ssi
	 FJNIzMXnBRddpo/FBf3V1bMb9QLNVdJEnO04TS5iR54qhMzoYwgvEiNbYe9GngpVqqNbk
	 Le0s1HpIinFGrU26zcNfwxnBcb1emaX8cDHgBvL7+ehkOMxM2IPvD84KLxCMGwS388wyK
	 TFqMLG58as7AazR7JVPZWl/KZNoybxdiGOcl/KzL0OugyqoqWVcyjvdplaemHpdd+PPFY
	 4RfWCe1wiu7clE2LUII1h6Q5DgMrQpda/cniP7mNlmynA/eru69+8vOqB2ys9d4ZxDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 984891F000DD;
	Tue, 22 Dec 2026 06:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922015;
	bh=2MYwaaNZBZMHnFpsDWpHI26y7kzFAw0GWo5+je8oECo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VBDgC5bsg4l7REVA7JnFGcnz3ZLCb7ghO+LCw8kVmQNiGdzP6wn1LjRSUepCEyhqp
	 YX1RpSh3HiQ21wqnBGnaOSn9aufmAFiwOqz8x1yKA/i9MK1LSaKA/+g/YsLP7cS4PK
	 cs6a6DxK5TZr9X3e0OEaHQOJduKO7D9yrRKrjzjUgQurChomtLdS6OTbOozlqMf+Ln
	 3Y53XqxTBlURMTP1sOBiv9iCzB9fLFLBvvGekcB6mtvu2lYhx/CL9rTJavm0fdb0/F
	 UnKUdbu3NC9c/EToKFF3Tio5EQ4+XZgJ4au8Wc9pZkIrPyq3jNlCScRBbtqs5J+Qcw
	 c51TM0ZNqRZ4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2AA7B56643;
	Tue, 22 Dec 2026 06:46:54 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 07:46:50 +0100
Subject: [PATCH 1/3] dt-bindings: media: qcom: Document MSM8937 Venus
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
Message-Id: <20261222-b4-msm8937-venus-v1-1-269c86b48b28@proton.me>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
In-Reply-To: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Devon Openheim <devopenm@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922010; l=3322;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=q4zPEnR3rOVxnStObGuPoud5CaSZxn464j9myfbsRHM=;
 b=6Jp9cJwPwmtIxDTUqxNTt+VBq3mIg4OzZn15RPXQiEtD2af/Zb0qVp2lMcdbVpLwLOrXn+fsc
 uFa0lphyS7wAmHUDjavvWZVn/nZHLyKvAl8Gb9KNPJ8XOYml8AX3Rpm
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add a device tree binding schema for the Venus video encode and decode
accelerator on Qualcomm MSM8937, modeled on qcom,msm8939-venus.yaml with
4 clocks (core, iface, bus, vcodec0_core), 2 power domains (venus,
vcodec0), iommus, memory-region, operating-points-v2, and optional
interconnects.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 .../bindings/media/qcom,msm8937-venus.yaml         | 101 +++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
new file mode 100644
index 000000000..18fd77d86
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,msm8937-venus.yaml
@@ -0,0 +1,101 @@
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
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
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
+  - iommus
+  - power-domain-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8917.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    video-codec@1d00000 {
+        compatible = "qcom,msm8937-venus";
+        reg = <0x01d00000 0xff000>;
+        interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&gcc GCC_VENUS0_VCODEC0_CLK>,
+                 <&gcc GCC_VENUS0_AHB_CLK>,
+                 <&gcc GCC_VENUS0_AXI_CLK>,
+                 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
+        clock-names = "core",
+                      "iface",
+                      "bus",
+                      "vcodec0_core";
+        power-domains = <&gcc VENUS_GDSC>,
+                        <&gcc VENUS_CORE0_GDSC>;
+        power-domain-names = "venus", "vcodec0";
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


