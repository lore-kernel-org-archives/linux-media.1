Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774862;
	b=b1WYBOYjVqTBuStqW9OH4JQyuFsKuoPKpfdBFvrxD5Y5lN5RyuQ//PQ10JCs8B5E1oBY
	 D9Mbn9y5to15P8hv6Zu7uwNPQ7jxqdN6G1HQK7wJ7ytDY9TFsoDB+K+UPtMhzfONYBlWE
	 g3XpgKF1h20X7c4muVy+D8XtwQsChFAj4SNMm6bKKynsI6IEsJqIrtG17jqHTwEtPDgys
	 x3bLfiUQL64vepK7Eu89VVm/PvXHwB0Yds88Oei9CSX05EakRGIvGQ1WcPHP/asdhret+
	 AxI0QlSEpGEZ4KNwmGbQBcV3Pd4v6SGUXhXinKo+lwTePwGCBhuDx9KoZP/G5KYhs6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774862;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=upwvI04Katvz231LrTjc5kNo0rF+c4n9+s0l5t9f00I=;
	b=koexL/8pknF/oDNEgr2h43CzhqY01FDGgSYcx8+L1b7LhLA+wncJYE+Z3ABTmJA5lZFN
	 Vr1J7uxA1GUv0KwkwZezoFeJE02xhs4LO2RivrDZKZmb+HV+tDhysUkvTtDtXm0+w3oWL
	 3jIivABu/cS/0L2PjZjPWcC5+b6kxUcCByKXLj3uO57Swid7CTI+7qYrHJlJyefAWNYNa
	 1BHK+bRsqtfC2liwhH0NrHiIUfBIkdc+GBDI+Et70IBBD98Z76FZD6oer8/OYXl4k6Aqd
	 VewipGjN+CaHWoRpPqSq086Njiox8fmT7bMPrgKcu6ZKknhc1u3qwpvM6ig4RNlIm0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/dCxfgu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F223606A32F;
	Wed,  9 Dec 2026 00:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/dCxfgu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5C41F0092B;
	Wed,  9 Dec 2026 00:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774862;
	bh=upwvI04Katvz231LrTjc5kNo0rF+c4n9+s0l5t9f00I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V/dCxfguW3JuKS/lK64N4WoOK0rpKG+eVtLEpMmREgqzGNmRBIvTiC9SQbc03I+zM
	 6GkcBcwPKzb/nID70XTtRiISpPX4FQlEqiQPWjGYeFUOApyGQvXnRn6TQq2p5Ryl5f
	 TnlAu1SBNm+jnnTVlOC6JrJ3u00ZK4aYWi77g+UsBsGI1I01encMPKYGOcLfSFplPm
	 jZ043sqDRLhIr+ApdJKR7mEYnw+smzj7ye7LOf/5eLMUZDvtaq8FRzoO4N/OM9HMlZ
	 LFFyYzbkK/8rg/JBI+LTWzQPGXZQcH3cBIrfriSsSvlJwkmfjI2KAnzL5K5PaUNiHY
	 03KFqncvstp+g==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 09 Dec 2026 01:07:30 +0100
Subject: [PATCH 2/2] arm64: dts: renesas: r9a09g057: Add CRU and CSI-2
 channels 0 and 1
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
Message-Id: <20261209-b4-mali-c55-renesas-cru-v1-2-af710f42ded2@kernel.org>
References: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
In-Reply-To: <20261209-b4-mali-c55-renesas-cru-v1-0-af710f42ded2@kernel.org>
To: linux-renesas-soc@vger.kernel.org, linux-media@vger.kernel.org
Cc: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, devicetree@vger.kernel.org, 
 Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0

Describe the first two CSI-2 receivers and Camera Receiving Units.
Connect each CSI-2 receiver to its corresponding CRU and leave the
nodes disabled for boards to enable when a camera is present.

The resources are based on Lad Prabhakar's CRU and CSI channel patch
from the linux-renesas-rzv2h-isp tree.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 arch/arm64/boot/dts/renesas/r9a09g057.dtsi | 130 +++++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
index bbaab75681c2..9cf946a1f7ab 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
+++ b/arch/arm64/boot/dts/renesas/r9a09g057.dtsi
@@ -1849,6 +1849,136 @@ queue3 {
 			};
 		};
 
+		cru0: cru0@16000000 {
+			compatible = "renesas,r9a09g057-cru", "renesas,r9a09g047-cru";
+			reg = <0 0x16000000 0 0x400>;
+			clocks = <&cpg CPG_MOD 0xd3>,
+				 <&cpg CPG_MOD 0xd4>,
+				 <&cpg CPG_MOD 0xd2>;
+			clock-names = "video", "apb", "axi";
+			interrupts = <GIC_SPI 838 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 839 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 840 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 841 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 842 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "image_conv", "axi_mst_err",
+					  "vd_addr_wend", "sd_addr_wend",
+					  "vsd_addr_wend";
+			resets = <&cpg 0xc5>,
+				 <&cpg 0xc6>;
+			reset-names = "presetn", "aresetn";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					cru0_to_csi0: endpoint {
+						remote-endpoint = <&csi0_to_cru0>;
+					};
+				};
+			};
+		};
+
+		csi0: csi2@16000400 {
+			compatible = "renesas,r9a09g057-csi2";
+			reg = <0 0x16000400 0 0xc00>;
+			interrupts = <GIC_SPI 837 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0xd3>,
+				 <&cpg CPG_MOD 0xd4>;
+			clock-names = "video", "apb";
+			resets = <&cpg 0xc5>, <&cpg 0xc7>;
+			reset-names = "presetn", "cmn-rstb";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csi0_in: port@0 {
+					reg = <0>;
+				};
+
+				port@1 {
+					reg = <1>;
+
+					csi0_to_cru0: endpoint {
+						remote-endpoint = <&cru0_to_csi0>;
+					};
+				};
+			};
+		};
+
+		cru1: cru1@16010000 {
+			compatible = "renesas,r9a09g057-cru", "renesas,r9a09g047-cru";
+			reg = <0 0x16010000 0 0x400>;
+			clocks = <&cpg CPG_MOD 0xd6>,
+				 <&cpg CPG_MOD 0xd7>,
+				 <&cpg CPG_MOD 0xd5>;
+			clock-names = "video", "apb", "axi";
+			interrupts = <GIC_SPI 844 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 845 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 846 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 847 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 848 IRQ_TYPE_LEVEL_HIGH>;
+			interrupt-names = "image_conv", "axi_mst_err",
+					  "vd_addr_wend", "sd_addr_wend",
+					  "vsd_addr_wend";
+			resets = <&cpg 0xc8>,
+				 <&cpg 0xc9>;
+			reset-names = "presetn", "aresetn";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@1 {
+					reg = <1>;
+
+					cru1_to_csi1: endpoint {
+						remote-endpoint = <&csi1_to_cru1>;
+					};
+				};
+			};
+		};
+
+		csi1: csi2@16010400 {
+			compatible = "renesas,r9a09g057-csi2";
+			reg = <0 0x16010400 0 0xc00>;
+			interrupts = <GIC_SPI 843 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&cpg CPG_MOD 0xd6>,
+				 <&cpg CPG_MOD 0xd7>;
+			clock-names = "video", "apb";
+			resets = <&cpg 0xc8>, <&cpg 0xca>;
+			reset-names = "presetn", "cmn-rstb";
+			power-domains = <&cpg>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csi1_in: port@0 {
+					reg = <0>;
+				};
+
+				port@1 {
+					reg = <1>;
+
+					csi1_to_cru1: endpoint {
+						remote-endpoint = <&cru1_to_csi1>;
+					};
+				};
+			};
+		};
+
 		dsi: dsi@16430000 {
 			compatible = "renesas,r9a09g057-mipi-dsi";
 			reg = <0 0x16430000 0 0x20000>;

-- 
2.56.1

