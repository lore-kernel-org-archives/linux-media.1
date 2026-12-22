Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797922015;
	b=KkW7HHy1Vn/WNhZ6IU/Y581GNEKmlb7oGsF0LNmPMM++oyoSYWWp+O5iqhBykJo4J1XL
	 a7TC+UWelHHgqzwI4Bt6o+HAftBDfGofVMGGUd/4d7paKOVCPBXpmRBGp/eMl9z6exXnb
	 CuNZP4asItXOA+0oSYqgf6jb0GlrtAOcE2XeYHLbVvs6qh3gaqyefedxf8Ifb0Cem5lnC
	 t/Pwc/tGzbS9N0yvJdTguOcZnlvkNBBuaBQhHzS5NUpG729TjdzMWfpz2jUF/gQUXdkCx
	 1rZbz+27QOh+S7yjxJLARCvpHPrkpx4vi4W0xfTJzAmeI1OCUO0eRtdoB0kug3MdgNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922015;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=22dnnUVcuJDKEB1mRo7AC+RMzu1tqE1dH1VGw4ate7s=;
	b=2Jy7EWkyiTtUbdXRcPjBt5Ppy05nxD6ng/wP5TTIxnTXD3DinUJ+nMGP6QhtndX20QHV
	 x6uNby3d61YfAwsBeYf4RCuLNgtyyzkwp0aT4QV2eOFRwOL0IAEQFk8LUjPcFb10PzmYr
	 paN1vS5hLBO0/kQHW/4l+T9KwVZ+AC+S95ZAILnWzuOB7F5L9OgPesZbzpyPRED8XZTnV
	 1+V7olG2DhhcOtjyLSA3I727szu0800voYQVlcBZw8xvOEsk6UfXoM9K2xZW4usJWmXGu
	 CfkhmwjO9R1jluz5mm0Zi24WiLFBT4IgWZsUuuQxgzazC/1SAGOST/m0/LA6DSEMZCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILFzUTcG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFCB606A682;
	Tue, 22 Dec 2026 06:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ILFzUTcG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797922015;
	b=QGtYCaYXtfZqk/zSEtKZN6Cih63s+yX965DLfUaSYbMxXUNq+mwzmCGJoFt2ti73WF3Z
	 lwO60ESXYAtmOj8bibdL/4AuJH9vT+Ja9zSqIbIwWESE/X5LPOBurVw1rD3jeMcjiCmdp
	 4htw6/TH0jAslSNSOWPbAPvB1BhiDmHTiuTrgzsv9FvFz32snRgTRn5fOYqTQkWngts1Q
	 RDNFfbYHiC+/SC/Ef0OKsQPsk4+0Q58zaZG/k/2i6Jn6VXR6wpPK9Jtez1Fddwl+zUCU7
	 fy4rJqCH6VSj76zON+QxoGyEW6rCpRBR1Qqb7DEaWJtkxU0nOavoWtMwbebBSwqr2zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797922015;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=22dnnUVcuJDKEB1mRo7AC+RMzu1tqE1dH1VGw4ate7s=;
	b=UMdYyNx3u4XKhsvEC1rhzxH1TRd9rKKSp6Pb6x1NUgZflJ0yyGC83uf91XQYeWhOeheg
	 iA8Dsj8Yv/OwIii9clmiKeE8/jETqY3NvgsDJKkgW6T2+qsbdMt1arYTRKBHmAIrwCju5
	 6saSdWq8Fmok6ot3O2o4Wl82OSs1Ea44F+Qk6b1v7mgoY6r120ka5OXUWqkH/Q2IhPlHe
	 KvSBlwqWj2oCa4t/oynMBKxTrCXUoHX0ZcWnG1/mj49Sk00VGqwIiYnXjhaHsmY6DgP9/
	 SHUNcTeb3IZZXsGvQ5w5TeG/aCDmJ4X2Kb1YecjAXlhHHsP6ImXKfzJrSGXedGceYPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1002A1F000D9;
	Tue, 22 Dec 2026 06:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922015;
	bh=22dnnUVcuJDKEB1mRo7AC+RMzu1tqE1dH1VGw4ate7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ILFzUTcGnx6Ym7ffCvp8l+3DL5OFbG9i1NmcrCgLK6P++9JV0azXKyctu35TNH2m0
	 hVq0ErrKspD6Ed0l1kklxSrqMYzP3UJZhBDsITG8fEtrMiNFjt+s8TobDZyr+AqeSr
	 u+Ad5fm8KJhXwSo+n484ageqFVFcZIQ/4olz+tyWPRG/k7PWFpW2mjcnauT86rQhc8
	 /zL22kF/OVPLO15HCQxQSntFfA1NFGxOGp2BJpDeK8m557znn+zt4vG7h0iWDluwkn
	 8D2tR3C5KHTRlpBVU+CUzpuhIXOiuPvLKgLKPUF5qAPf5+oEwd+AdjJTBRn5AyjGC/
	 vcKds0ueqbb6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92CC85666E;
	Tue, 22 Dec 2026 06:46:54 +0000 (UTC)
From: Devon Openheim via B4 Relay <devnull+devopenm.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 07:46:52 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: msm8937: add Venus video codec node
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
Message-Id: <20261222-b4-msm8937-venus-v1-3-269c86b48b28@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922010; l=2831;
 i=devopenm@proton.me; s=20261208; h=from:subject:message-id;
 bh=1xFILJk/yYtFl/ENMbq7XyLE0D9DwjfeD409Df/rG7k=;
 b=cbuPVjdIz0kZWTqmlzOBqtAFujQJvwuTnveMFHCeCEZeMxpwjifarQcJurA5wHxnZZJtzCrcL
 2C9WfX4TQizAzmImnLclYjrgT6UeW9GZo8+94jmgk9lZy1TgrEj5TW5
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
 arch/arm64/boot/dts/qcom/msm8937.dtsi | 49 ++++++++++++++++++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/msm8937.dtsi b/arch/arm64/boot/dts/qcom/msm8937.dtsi
index 7de6447de..a933baaf5 100644
--- a/arch/arm64/boot/dts/qcom/msm8937.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8937.dtsi
@@ -1363,6 +1363,53 @@ adreno_smmu: iommu@1c40000 {
 			power-domains = <&gcc MSM8937_OXILI_CX_GDSC>;
 		};
 
+		venus: video-codec@1d00000 {
+			compatible = "qcom,msm8937-venus";
+			reg = <0x01d00000 0xff000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&gcc GCC_VENUS0_VCODEC0_CLK>,
+				 <&gcc GCC_VENUS0_AHB_CLK>,
+				 <&gcc GCC_VENUS0_AXI_CLK>,
+				 <&gcc GCC_VENUS0_CORE0_VCODEC0_CLK>;
+			clock-names = "core", "iface", "bus", "vcodec0_core";
+			power-domains = <&gcc VENUS_GDSC>,
+					<&gcc VENUS_CORE0_GDSC>;
+			power-domain-names = "venus", "vcodec0";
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
@@ -1394,7 +1441,7 @@ iommu-ctx@15000 {
 
 			/* VENUS_NS */
 			iommu-ctx@16000 {
-				compatible = "qcom,msm-iommu-v1-ns";
+				compatible = "qcom,msm-iommu-v1-sec";
 				reg = <0x16000 0x1000>;
 				interrupts = <GIC_SPI 113 IRQ_TYPE_LEVEL_HIGH>;
 			};

-- 
2.56.1


