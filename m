Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798098622;
	b=Lm4icAWV9cEGyltLo1m+m8Tr7fmQAVL7/7uK3liNQmooY9cwvvA1640kVmiVydsBEVpJ
	 GcO25G0WdrFYrzlbe/q5JDM1e+7L1leEqqOxjqvrp4J0zrq3Gdyo4xoYoVVYSBG6gMFEO
	 eQ/AdnGNdl3b1aF3OrSulYoa4Lt4TCvVwp1AEkCROMQjI0IGZU1EennuvHYr4PiqlMuZs
	 TapIKL9y6oILIWXdw5ZiikRHUAP5vCKhfn2J9LhoHFAKCOpYyJ+bWbKjRuygWeEK119vB
	 a0+EGRI8SfyLM/rHXovXktBZxucn2mKE4lTTK5l2C5FPW6mPC/+cJO0bU90jRI3mndg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098622;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xYS+h3YUjz+kPzMnXxTmzsukbZh4cQ0dITwgGi4wvoU=;
	b=zBtXg2LbfEX9hQewMlCAuW7rAD0idqNWbt7YWxuenhVjRm0w5h7bQMtwxJ6k03WfXUAP
	 TkCboFgAZJ0V4VfkR/A8EM48HKdlKW+jQmYyysR8DRsgq5kSKZdMk9TqbammT2zf4UqU6
	 UktnGdyUdLRfInUH78xtdqgi6URtUabjD3iyUTbdP4THtF/RFIlt5xvWJZvoXQOT1HSrF
	 0//tKeCE9jLCOcnq0G5WVirfKGZAPXnsmEHpeL82RGYOZq+5W6pyvRXfpskYOz6xFTOMN
	 IeO0iF7YX8oL5mhimxnAQwmPeuLhTvYIkUthp9cIgvkRdnA+9fwj3QPwiGqlpFXjDnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDZTjWPy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0B0606A6B0;
	Thu, 24 Dec 2026 07:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDZTjWPy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798098622;
	b=OhmCiE+a0avxc6kImUI2RWGjEkeWpyOskLZdlHoe6VppQcmiNnvTLbuowaFhJWZLYtVD
	 VJ3wELr8iWFojhfHMgc96R/nkrrD2BW6EAuJFNTiNgZ12ZEMYK7jCoZWpOCB/nx66jnpW
	 +PNvplfEGYA4wCfCvreSgIsSi9QeHp6qZ9iPevtiygmIzyDIPLc1ZPiYmkfCQ1j+Px5Fi
	 zwsGRs8zSeN6O5W8pEG8iIdRSfagF4U2bmnxCjp7vT/3aR2DYPiiDrb070ewnamZZQ5B/
	 Sg9Iicg+Xus70myvRNiD6sod11KkfCaDlSpnA51z2sEip9Fw28kAwiKOVuQeOjQgsQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098622;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xYS+h3YUjz+kPzMnXxTmzsukbZh4cQ0dITwgGi4wvoU=;
	b=3qhPJ7zrSR9LLvWlUdcOlgfL/gKTfPGmdDPyaRGfwfw2/bV3OxaEsRibLvv5xsYeesnz
	 i9hfPPhU/EYef1V2OcMDnxwMUImiOjOd/bDhhn29LC+HNgTN7Bi00fiV262ty1nRpr8ob
	 3sW9fYtDHFzvV+oz8cLpKakg4FLIORn55NRW3aR8BvoyXLhx7rZrFnV8VREH974ideRFC
	 O60K1mrpB3v4FyjFqzYQpCzj/DA8i+X+in6NBZ44Fm2RFTX8zvzBX289TQRf9Gxbe3wKx
	 x1cXGmh7IdmmoJs4tIch5nmJgyRDWcurK5tdKuYE/wwU94iTz4xsyJS5/r3DjvtpfwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D78C41F00AEB;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098622;
	bh=xYS+h3YUjz+kPzMnXxTmzsukbZh4cQ0dITwgGi4wvoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XDZTjWPyZTLWNmSMbT/9bW9cr2hBuC+eQHcil8Vs6pdlbpuoWkHGtoQr0QNMwwrrp
	 sSakmJCLTREDApXd9QqpcZfqMtwWFkcEFZx17xMYKNyVTu8iFbIgNU68oXw6Z+RaZn
	 ScIzZuygMmJDgCC0fQrFvhl36oO8uQPT+IWJBD5YKKbhyHFCs27VEam6HAlP4lGw4x
	 9BEQfyaMQXSpQK/ZEoIiQizgTgUOFJbRqhMNTanNEm1ThctbA9po9pG2qkx0fo6jBc
	 vRc1XcvZP+pNDHmN6YEq4qzcXeJ79+k66fG7zvqX5iwzej1WCfP7HGP/4Ba5ibP2dX
	 P0bx2cflEwaGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6625D57402;
	Thu, 24 Dec 2026 07:50:21 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Thu, 24 Dec 2026 08:50:23 +0100
Subject: [PATCH v3 6/6] arm64: dts: qcom: msm8937: add Venus video codec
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
Message-Id: <20261224-b4-msm8937-venus-v3-6-9e01cb0176b4@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798098618; l=2233;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=c81qDw6L+M5ONCmP/yhzmId8c80EIjeU8FPkNdICE94=;
 b=3aKc7dAHe0e34mOH9bDP7DioOUVC55f6QRmOUNUOzN6tIY2hORJ4Fg40/ksNr77b1uKh8kMxO
 h1949SqYY4JBEqauFPqpfzqX32uUYNnjROnmfwOgcXnYt0QuCNz7jbF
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
Venus boots with the default qcom/venus-3.0/venus.mbn firmware and
4 MiB venus_mem region.

Signed-off-by: Devon Openheim <devopenm@proton.me>
---
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 48 +++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 9931f4ebb..02dbc2d00 100644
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

-- 
2.56.1


