Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669933;
	b=d5cA7B14dQ1ZZWcGqfC/B9E/xlrcUeuvwfb11FIBBeIcz6SLmjZGUiUOqitB3iDJj/CU
	 /fxrufLzl8rtBKgQA5g5OwNCijZXqqE/hFE/roMdxXrir6yu4xgP5Kuk0hrPz014LTx2T
	 ZJdZUx/SFg2rveGPOvj4rTmq7NMPt9MjB+2JypwqhZbpJNdPjOHQTXEH0dXYLGHSSpasz
	 W1xrDBWXQ1XWzFF75Cl+fHcP4gYz+8Mx3ZFK6xOnXYKCF78rnUQTv7jokhfFGw1D9owOX
	 +idxFcrWd/a2LN08pUjoLms8n+Fr0TNzvXVwXD7NObF0fL24hSrc8qlILfIUKsKg83Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNMBI+a1+ibq0BS9s3nD+1OnPzBiJtnhi9XTf5kZL+I=;
	b=dj+VGuf0cDaW6oxLGCDoQ46h1Zg4wq4g3wq8teQCseMwGDKOvBNjjfpCjOd7HLvRZ50+
	 4ZPMXcCcCwVek7PEUb9MM3mhOXL10GG5OhzhnYSBc/4zYBzrtWqhuFnwtLazOy1cI00os
	 LB40Qgh3Lv5blkETONPDha5gGYHDMQCFT8Z2mw9rh+wTftIaR23iCFf49gXM93Av35Uiz
	 R72s1IQDsJFBPW3l63+pRRqvHb1xtcep1GHRmEbAONjcskeTmiB6ZjtEycfENGZ108Ll5
	 ubxnHuII7IwuAGRyxD4Qzp6mveWNI8NT0Q0OuDbloq92KNlF0AsccVj3eWv6NcY8iww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFehbWQl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF5F606A33E;
	Mon,  7 Dec 2026 18:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nFehbWQl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796669933;
	b=Q79CgDuuS/cVGkrrw1w4zDLbYvF1YrHhQFz+XHCppJvrtOTJbP3ji2Nd3D85EzrFPnEq
	 2eCSuqc9k6yUZ4/nrMmh+x7kxT0Pb3v2ncVBNWg7J0yQQ/E+G73rrOBHdC8GXpD9dpaxY
	 lkAb17615SLL4lmaEUKDj2h63BBVZ6Sr+d53OHv9f9PYAPnJN3sYHAZ3ayTY2zNv5pnbf
	 +97AdXIGqlxNv5xG6ol0tbp5kVVn9OEQaiG5XfEhPWykyFLraDudcZ6HTn14Q9AfT2jgr
	 J9L8oO7yDJdJD5EW4L/P3Ub/uIzkNnE0K9Yk8IX8+VS+A/aUMhGhY51yAT9habn2w3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796669933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wNMBI+a1+ibq0BS9s3nD+1OnPzBiJtnhi9XTf5kZL+I=;
	b=xUntd7d4KJhheLAPgsIm20PZBj6g75XRjRpPhqDgu+B2qQli/oRefry6B+ilG3MZMrDw
	 c+jVK13a6L72WTZHXjiMRY8X0PA7hyusGvg13QamFUii7P3XsSk56L2Vc//iggzIZuF2M
	 oM6YcNi4sR7qWH3L/KiH744LZP4oIA+uMAImirzn8/6Kk4QEdcrQcBdIHtm3dDMEGrUIy
	 5zpc7p4/nljRlCMLxONFKzCpFojTKisl45penBqHVSVo1qPcsL8jNS0Q9MUW77INJvgAc
	 T70OwoUM1NsagSlrw1OH63Gh/DzyANzereRp2zVk5bUTnscNNZKIQ40zPfeJYw+hSMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53F961F00A18;
	Mon,  7 Dec 2026 18:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669933;
	bh=wNMBI+a1+ibq0BS9s3nD+1OnPzBiJtnhi9XTf5kZL+I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nFehbWQltaoVkQ1TbARclGTKUw/Bus0FdiF3wp3HIhbdoUNffQDdoGdSma7LuV1Gu
	 dM1lC7r4S7acn/NGHGx8jawCssSJJ4MefhSAj6dtlIUnAs7uEPDSaKqQW2aPWqPYpI
	 47w1Iwf9lUMUSXAfaCIi/uL1xanYBeng/ap10hSq/s+YILuOLs6haWnEHzue+62Agf
	 b7+FREE68ThKCGbvICnxrNZkPNImcjIzpCMBNPu6ZC6VScAWzsfUkfc8LaXVmcYV8T
	 eC4xn/Hk8XG6JEORU0+SXAPHpO7Dyra6nXoDjugxOYM7TgwjK+f08qGj0sIb2guOXf
	 jo6VknkGhnXGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8EF150E98;
	Mon,  7 Dec 2026 18:58:50 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 19:58:49 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: sc8180x: add Iris video codec node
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
Message-Id: <20261207-qcom-iris-sc8180x-v1-3-cea59ec42c95@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796669928; l=3330;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=yh3Hw3Zrua/I2DKqgzbwjTS6ReTewgI6SxSFvTmdVbI=;
 b=PwYORri5At/DNm3IlVSpU//vB3VwcGAGlWCVJahcn/GPVm6mNhDMy3BZG0hxr0GfoF0wObXxO
 ij8hh/Kxn8LA+GSgaBzJOQ+QZYhfRBtg1FbwJLM9W+X/qd7+PHiHvUW
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

Add the Iris 1 (VPU 1.0) video encode/decode accelerator node at
0x0aa00000 on SC8180X, wired to videocc, gcc, rpmhpd (MX and MMCX OPP
table spanning 200..533 MHz), interconnects, and apps_smmu (SIDs 0x2300
and 0x2340).

Leave the node disabled by default so board device trees can supply
their board-specific PIL memory-region and signed firmware-name.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 86 +++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a85e3211958d..7d18b430fb5f 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2943,6 +2943,92 @@ usb_sec_dwc3_ss: endpoint {
 			};
 		};
 
+		iris: video-codec@aa00000 {
+			compatible = "qcom,sc8180x-iris", "qcom,sm8150-iris";
+			reg = <0 0x0aa00000 0 0x100000>;
+			interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+			clocks = <&gcc GCC_VIDEO_AXI0_CLK>,
+				 <&gcc GCC_VIDEO_AXIC_CLK>,
+				 <&videocc VIDEO_CC_IRIS_AHB_CLK>,
+				 <&videocc VIDEO_CC_MVSC_CORE_CLK>,
+				 <&videocc VIDEO_CC_MVS0_CORE_CLK>;
+			clock-names = "iface",
+				      "iface1",
+				      "bus",
+				      "core",
+				      "vcodec0_core";
+
+			power-domains = <&videocc VENUS_GDSC>,
+					<&videocc VCODEC0_GDSC>,
+					<&rpmhpd SC8180X_MX>,
+					<&rpmhpd SC8180X_MMCX>;
+			power-domain-names = "venus",
+					     "vcodec0",
+					     "mx",
+					     "mmcx";
+
+			resets = <&gcc GCC_VIDEO_AXI0_CLK_BCR>,
+				 <&gcc GCC_VIDEO_AXIC_CLK_BCR>,
+				 <&videocc VIDEO_CC_MVSC_CORE_CLK_BCR>;
+			reset-names = "bus0",
+				      "bus1",
+				      "core";
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_VENUS_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_VIDEO_P0 QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cpu-cfg",
+					     "video-mem";
+
+			operating-points-v2 = <&iris_opp_table>;
+			iommus = <&apps_smmu 0x2300 0x0>,
+				 <&apps_smmu 0x2340 0x0>;
+
+			status = "disabled";
+
+			iris_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-200000000 {
+					opp-hz = /bits/ 64 <200000000>;
+					required-opps = <&rpmhpd_opp_svs>,
+							<&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>,
+							<&rpmhpd_opp_low_svs>;
+				};
+
+				opp-338000000 {
+					opp-hz = /bits/ 64 <338000000>;
+					required-opps = <&rpmhpd_opp_svs>,
+							<&rpmhpd_opp_svs>;
+				};
+
+				opp-365000000 {
+					opp-hz = /bits/ 64 <365000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-444000000 {
+					opp-hz = /bits/ 64 <444000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_nom>;
+				};
+
+				opp-533000000 {
+					opp-hz = /bits/ 64 <533000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		videocc: clock-controller@ab00000 {
 			compatible = "qcom,sc8180x-videocc",
 				     "qcom,sm8150-videocc";

-- 
2.56.1


