Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798024483;
	b=RwgPZ9AY9pour7k3DnAc6bh7iUEO6uu2BXaNJ8/VMeErIdLh3lrTtU2Lc7ZLTqHGEvle
	 cZELReDgRhCL87ltG/G+scacXThyFCbl3z/5xCBdhnpFlRFQbdvzoe1hm4rJf9X47MQvH
	 ZKw1gMxIJb8UawjNQq+qawqQx3k5lVwrTn8TICuifYJmHEZ5LEiXowW2zSv1wKK2QS0Tp
	 3o0RYFXlR1b418ixvhqXz+yhB5bRI+hw9A/mhfKYWvI71EtG7K5jmzBffO/LvjhmDE/wf
	 1SxAtcS2F+pRpBDzUgUqvA0gJvkb/nzRDC9kspSAIGM3KVd3QbUB6o2QZV3al99COPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xzPCpolZ/IuMryzIkgR1+mbkHPsK2bP/6GYRPHcbFXo=;
	b=3TvfHkWumOE1LCumefso6xMe3BID2KeqTE+qSEUT77Yo+cJ9Bz16avSWqyIRvaDRwLdR
	 jT7zMSEPVnZTANaoL3MClOAWk0gsAaeLZFr1nzgkK1v9UxXNcOe/YNFj3CuBBprAwtAjW
	 YLftZlNI729wWGmIzhtAEKlf3dMNfaF6dbV+zReyxcRwVmsVL7B/t2z+Uf1jQTdvNQ1KW
	 6IdYAFCZLlrfMc0MOExG8zhQWdKIPmk/+5U1vf2RsTejyaxzxmXImiu6TpNuCGEuwQ/48
	 yOHboTvczx4OLYTQjMs2FglSnPYFdzCT2Cay+pxEv1vIEJGPj3uQV2qdkRwl5UjongA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7QjhQjv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6C7606A698;
	Wed, 23 Dec 2026 11:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7QjhQjv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798024483;
	b=mhHWaBs0AmYA1rMWqZBK/t03oEVxAqR5FgA0XCga5jPoeVv9yIIO0D1w5u5jZxhBZQRj
	 pvo37RauL0soHMWufz9sW7hfsL8EUW8waPKrSHpuLhyXTdJMOFm4XsiQqKERPoFUe1Fbf
	 i4HvIk/4zycji/J1Y1yGdavAYXbwHfXPG3EPRnjv5jSZOfHgI1Xiq5UUIMqxr91NvTnwS
	 m2O0t0IJOHffHg6qIlncDuzO1KNPMCtCu8zzVko5Nm92SLTvibDHR5YG6mE2c1wsrTnWp
	 Ib/HmEhady9nJ7a7k7JMKmR79J2ZFlLdvNKnUgW/ji7jJO4JpCceXPdFK9EBaRC7VDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xzPCpolZ/IuMryzIkgR1+mbkHPsK2bP/6GYRPHcbFXo=;
	b=oUD/KSb0E1ctgPUEOXe4epKR9OghRF5OeXnGkXHNatieLYadrVzUEH8ZrseqDYiG8NaQ
	 x4yMSZwmHUOwbYGdbz+ppXZdzNWMYp6gnH//Al/64/I7QrCqC5M/fBgckyb/dPMR4qJ9H
	 tbg1Jpa8/9z/3eAxdSunEQ6b2WK7DP6mKULKrX3LM21cg5+8tHvekIgHlEXXRFzle1uCF
	 1BT15FFlwFXWczXxgZ+PaIMTw2uyxkVxTZoVewvGtj9y4zZeggIaLmH3JxEZzVg8wq6S8
	 usXwpBmqcpascVnmrMLCMz4jNrwjzxnZFkauzgVb6xpf0Yx8S6uiaEDe8/u3l93u9XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 56CAD1F000DE;
	Wed, 23 Dec 2026 11:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024483;
	bh=xzPCpolZ/IuMryzIkgR1+mbkHPsK2bP/6GYRPHcbFXo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O7QjhQjvq2EcC6EH8eBclLERLGduNs26FBC50N8+ske3hT2IWbOrs5MdqzW+05CkT
	 ohAJz4a9D/bKMCKaFDg88gdI5zi+2/xDj3LFG2qeig0azqQeADmMxP7uUlIac8dYQJ
	 lhx+8ZaSzYR8cBcZtdqqPBjWNemZXcb+UXVyyrKKJxH79Mlh8spQVtlisyyz43uY+X
	 7QmOnYsH8EqqOyaADrC5JSlA0r2TShCvnRe2LHcid4DiiABJgXrSSTWu+qTIaCX9+9
	 ao+yurmHwt32qOaTZ0pI8NV95JDTSeDjyk+memq14ErPysew0yqtOJO24r5MaUoOZj
	 CkMCE88X93iBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB9C756F59;
	Wed, 23 Dec 2026 11:14:41 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 12:13:26 +0100
Subject: [PATCH v2 4/4] arm64: dts: qcom: msm8937: add Venus video codec
 node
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
Message-Id: <20261223-b4-msm8937-venus-v2-4-f29e4eb6e7ec@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798024477; l=2866;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=SeLzZljyzUXTv9HrKatKRPSDWG9ab2QtSOzo4P/lhiE=;
 b=pYNYZTg1i3VioQzUMEGp4bo9ZUxjHADdeExUrVc8tjaB9tUTdqdI360C8IGMvjlBv15KPBpof
 EoeRKuUS3VfBtsm7tjWwmbsr0VMR+BR9uaeexk+udWOAl6EAz5y376f
X-Developer-Key: i=devopenm@proton.me; a=ed25519;
 pk=5QN9wX/PLHcvwrRZJtOUPxIcu+sgtgwwMGDIbYnlbeM=
X-Endpoint-Received: by B4 Relay for devopenm@proton.me/20261208 with
 auth_id=1792
X-Original-From: Devon Openheim <devopenm@proton.me>
Reply-To: devopenm@proton.me
Content-Transfer-Encoding: 7bit

From: Devon Openheim <devopenm@proton.me>

Add the video-codec@1d00000 node and its venus_opp_table matching
ftbl_vcodec0_clk_src_msm8937 to msm8937.dtsi, disabled by default.

Switch iommu-ctx@16000 (VENUS_NS) from qcom,msm-iommu-v1-ns to
qcom,msm-iommu-v1-sec. On MSM8937, using qcom,msm-iommu-v1-ns prevents
qcom_iommu_sec_ptbl_init() from running, causing
qcom_scm_pas_auth_and_reset(VENUS_PAS_ID=9) to fail with -EINVAL. With
qcom,msm-iommu-v1-sec, the secure page table initializes cleanly
(pgtable size 135168) and Venus boots with the default
qcom/venus-3.0/venus.mbn firmware and 4 MiB venus_mem region.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 50 ++++++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..02dbc2d00 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -1363,6 +1363,54 @@ adreno_smmu: iommu@1c40000 {
 			power-domains = <&gcc MSM8937_OXILI_CX_GDSC>;
 		};
 
+		venus: video-codec@1d00000 {
+			compatible = "qcom,msm8937-venus";
+			reg = <0x01d00000 0xff000>;
+			clocks = <&gcc GCC_VENUS0_VCODEC0_CLK>,
+				 <&gcc GCC_VENUS0_AHB_CLK>,
+				 <&gcc GCC_VENUS0_AXI_CLK>,
+				 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
+			clock-names = "core", "iface", "bus", "vcodec0_core";
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&gcc VENUS_GDSC>,
+					<&gcc VENUS_CORE0_GDSC>,
+					<&rpmpd RPMPD_VDDCX>;
+			power-domain-names = "venus", "vcodec0", "cx";
+			iommus = <&apps_iommu 0x16>;
+			memory-region = <&venus_mem>;
+			operating-points-v2 = <&venus_opp_table>;
+			status = "disabled";
+
+			venus_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-166150000 {
+					opp-hz = /bits/ 64 <166150000>;
+					required-opps = <&rpmpd_opp_min_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmpd_opp_low_svs>;
+				};
+
+				opp-308571428 {
+					opp-hz = /bits/ 64 <308571428>;
+					required-opps = <&rpmpd_opp_nom>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmpd_opp_nom_plus>;
+				};
+
+				opp-360000000 {
+					opp-hz = /bits/ 64 <360000000>;
+					required-opps = <&rpmpd_opp_turbo>;
+				};
+			};
+		};
+
 		apps_iommu: iommu@1e20000 {
 			compatible = "qcom,msm8937-iommu", "qcom,msm-iommu-v1";
 			ranges = <0 0x01e20000 0x20000>;
@@ -1394,7 +1442,7 @@ iommu-ctx@15000 {
 
 			/* VENUS_NS */
 			iommu-ctx@16000 {
-				compatible = "qcom,msm-iommu-v1-ns";
+				compatible = "qcom,msm-iommu-v1-sec";
 				reg = <0x16000 0x1000>;
 				interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
 			};

-- 
2.56.1


