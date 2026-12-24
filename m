Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082527;
	b=M/L+YLre08dLyBDtsRfJWKyQgT1vB9YKdgN1oDMDQ4RQXKWiMxqO/4/zoN4libnOpM/e
	 uQNh/KNanXuYZvf3znU2zQoDJkTgMcMkwlIS21zYs3NShq0hG2iGnSrAskCuAw4v53G0p
	 OAd2E6sanEqoR8ZRu2bHNwV/QvIbNGsJ5BygnxohXSPpql2JqQClzp9Y08no2hWbuKXiU
	 moINq+RKUaCCxO4/Ur/BjXI6Fs1onJX9N8BPRl74caRoONYCWq6joXbzz4DqSc3OVdHG/
	 2i6VSHu8jAypEHxG9xRNZJe7Jpo90BHkOuSMiQ2mtPqewmldRk/B5+Sf+8iUYocv1jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qKY60sxfx2UhY+zTJRxkWVmzuhYauyi0uSzOA0Y0G50=;
	b=rX7pg9RCaSy9+KQm34Tx+HA9DqLYIhvWuqaULi2EvBUC07Ndn3l8CehYMTnHU8HLuf5a
	 QNuidv8Xv/mY8yDwsEtxAOBEsHEWDGXYK7dTkN0afLcigc0wz4/hmP5IJqJLS9leIAu7K
	 mEg31ze0qlBbl4a5yEc53CaFy266U+jg+FxizIerI+vrPBUSr/WJr/0oRhk2wYai532/X
	 h6/6wJiYBicxp78lJ0Z1fcCOhq5ZP8ut/V89tVZpxW4xqmfdF7eP/hvwCElSfmZJjSBDT
	 3JnqRTlviQsFEBgY4BTPyaDEFvWF3dBzLETLOdY91ZSLLhQ8zNa7KvSW9Ng7IGERahQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvSbfwZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA58606A333;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvSbfwZj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082527;
	b=YTkGZm8ASYrXu/hpMW3BQxLNxmVlj3kw44Y2M8Mfc93yqRd2PfPIPO1Pv8rAYsHwIxhX
	 CN6LnXycKIouVkHN32jvC3CTX+oWc3dtrgF38+YdJc2QClmMmpz1Pw8YI3WM3qWzbiEfk
	 bg4I6X0KesH5nzH18LJuK7uWrnXz+m0nvQqNxpEsFu03dKsu3T2CQhB+uotuUHe9fj9kn
	 1pFJgFhaaVA2ocJsV0oV+41xW1/GeK2kDW8JLgwcYVvsbBWbGLlLxyA5KuCSL0yCBOXyZ
	 5lqCuTvIgPdF0F7K0Nb2ILAi7d27ky/mJ6TbNybECxgDC4Ts6S26r/bA3D2AeaJj8Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qKY60sxfx2UhY+zTJRxkWVmzuhYauyi0uSzOA0Y0G50=;
	b=xBIARcidmufdp2MVgV2vBt4hMKMbLsHdMPTalIWp5V7J5GFB8X/SmLUXzdCs0UwS374Z
	 08q6uw3YOdQf9kp0iogdYfCAAxS2ODszci5NEzCnJFuMpEk+bJ1i1/HQn/bXxK7WmC66d
	 LP+IZYHMM57oPGWFCcKdpgeOVQGFEsgXbHavHIwmTss9YzdRV4FudVBtEpV88UGEWfkTU
	 5KNwpoK7eU0BMDVrEhrWokM2hGSSXmLpWrzPYj1lMmTugfLWp2dsladpIWnkILha+XLVB
	 ZVrFER3qBvG0ILR+CAtf3AN9xeenlNM7KIsRinwDE7n9TBDKFZB/xMP509y3aEAdxEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 126131F000DD;
	Thu, 24 Dec 2026 03:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082527;
	bh=qKY60sxfx2UhY+zTJRxkWVmzuhYauyi0uSzOA0Y0G50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PvSbfwZjKH452SIfBW7H3bdHNq0Ui59qpIygLi0UedH3X1J7Bahf6ZMBnn9+nOmnl
	 vmSXf2ZjRTk4OK5BM0BfpUmMdhS65G14lKcwf2mhuH0arbIMvsFQ7sgVN1ihGWY7ny
	 IKU8m5iZjM+SC6TkUPshpZwe/PzfG0+CpRj1IhDRfM6F/rafO0HojEgPoSp/eb8ZUa
	 k8aht2oXSOk7YrBaEOdhVnACkvb++jNMdI2mZlwg1EE8LvSDwEbZGo5B1rjkTH2m6a
	 Nhx04Ox39IRDr6qQR3gJ6RErMlOjHh9YocfHf2ReusspG/swAXQIbvAgJN4pZz2Su8
	 iMQ2CupBoSdZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BDA4572E1;
	Thu, 24 Dec 2026 03:22:06 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:22:05 +0000
Subject: [PATCH v2 1/3] dt-bindings: media: qcom,sdm845-camss: Add
 interconnects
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
Message-Id: <20261224-b4-camss-sdm845-icc-v2-1-eecdfc9d4822@enser.io>
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082525; l=2382;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=A3IFNWbNKiDDtPIu5rO1zbiqhwNY48AY1kV0MTPHmfk=;
 b=KKUGoU1puRLI6rKilfgUu6pZn8QiH3t8NKsyQNbBVsau32Jnmw59mGbj0QQCUGNfv+3bruaqh
 Fulp9VYfRWTBHGZ7DNNClSE6h/uJnA5E4XeBe+OFhxcvUKKa6rXPMVZ
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

CAMSS on SDM845 reaches DDR through two camnoc HF ports and one SF
port, and its registers through the config NoC. Describe the four
paths, named as in the sm6150 binding, which has the same two HF ports.

The properties are optional, so existing device trees stay valid.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 .../bindings/media/qcom,sdm845-camss.yaml          | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
index be09cf3a3b3b..cd74255050dc 100644
--- a/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
@@ -76,6 +76,16 @@ properties:
       - const: vfe1
       - const: vfe_lite
 
+  interconnects:
+    maxItems: 4
+
+  interconnect-names:
+    items:
+      - const: ahb
+      - const: hf_0
+      - const: hf_1
+      - const: sf_mnoc
+
   iommus:
     maxItems: 4
 
@@ -233,6 +243,8 @@ examples:
     #include <dt-bindings/interrupt-controller/arm-gic.h>
     #include <dt-bindings/clock/qcom,camcc-sdm845.h>
     #include <dt-bindings/clock/qcom,gcc-sdm845.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sdm845.h>
 
     soc {
       #address-cells = <2>;
@@ -337,6 +349,19 @@ examples:
           "vfe1",
           "vfe_lite";
 
+        interconnects = <&gladiator_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+                        <&mmss_noc MASTER_CAMNOC_HF0 QCOM_ICC_TAG_ALWAYS
+                         &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF1 QCOM_ICC_TAG_ALWAYS
+                         &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "ahb",
+                             "hf_0",
+                             "hf_1",
+                             "sf_mnoc";
+
         iommus = <&apps_smmu 0x0808 0x0>,
           <&apps_smmu 0x0810 0x8>,
           <&apps_smmu 0x0c08 0x0>,

-- 
2.56.1


