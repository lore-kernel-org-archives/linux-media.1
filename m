Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421187;
	b=f3oc72N3LBDUxTJy+xLyae6S9BHlsLfLQfFRmZ1KRRJ1eAfT60O+i+Bzo8lJbLlauWG/
	 bkiP/XYIfu6CmD/VEDzxq1Qf6oUBG4ovscyabw3AhwHkA4CcXwDPu0aPSjlSZoH8ne5A4
	 jbvtuu1WRrSOQDh1xB/73HPXB9CsBsSXl5r7r9op87btbW4r2R9jbRZ6hEyeWpY4OE1ZP
	 upMqXpyp2AXSoEVrBAw9Sek6FR9ROvzTRDx2cBIA1hADt6TIUKDLUbGMc0eEuKhmY/y4j
	 +YMB7sNXdADC8d5sSciesBNMHVDrqYKfEaY9bOFUXh7MD3mNQ0NBVMTKPa0hS1s0Ypw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421187;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=AoDuUTfx0RSCD2znwL72SLvQnxQw3sKfHBPmtMnebdI=;
	b=ZGH5otZHHlHBlaaLGEGKifjdHArYGqqwy6BzGsL0RAgF/wP7C16ET6jHeLPIGfBa52fw
	 CNSjtGtzleR6dj5NE6VODZ2PXLsJkDf5XZE4Dvp8cdiERhu+2A0O6i5fAWM65WQe28N//
	 WDiXE38k+1yeHI0WdBeYzFU9bTmJnUOdH96Xzkbyl7SwvlRb5FCZW67SuI8M9aTtPb1GV
	 jUKEXYBZm9EKHtsyftEooAp/hyA6bQupv39e1yos8FfzxEGJdY3AhVn1LZIo7n5++d9yb
	 hqdc0oiXRGE3/8SfUmKOnvMQv7C+qDdzAIHfiINBT9vQUAedj2LM4Lt5jBvuoBnr4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=c2UkfMgG;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D127606A339;
	Mon, 28 Dec 2026 01:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D127606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=c2UkfMgG
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jyJZm13m4zMlls;
	Mon, 28 Dec 2026 02:26:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421184;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AoDuUTfx0RSCD2znwL72SLvQnxQw3sKfHBPmtMnebdI=;
	b=c2UkfMgG7ONtPyt2pEYlwXtHn2Ny+NK6Uz2Y47/9wPQX0KnlwxAUfutN/kPjGUEG08J2XC
	DrVABgx49rhm/xnoMh3Uwz5Z9oAr+EzeF8bEaoOiDAwXLVPxNQuS9l/XMfHrj/BBWp/b4r
	U2mD800tkj8aG8GLXHxuu2C/5T22EVUzE8dn/Pyp/fp8eGHZBVW+D6Xo1L1SuTw4lyvkQ7
	JyaFoAabvgOHaWtFOfDcrvOq7yPYSD99J10rkUBOXZBchyFUvYA3/+lblU9S4r1UwkSaTf
	DSiFaZ9LMNuv43XTk7knfG+NJK5g0DumdycULFQwUAxWVTjEmqHLA7wgZ/FK5g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:25:01 +0800
Subject: [PATCH 6/7] riscv: dts: sophgo: sg2000: Add camera subsystem nodes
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
Message-Id: <20261228-sg2000-camera-v1-6-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=2679;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=xTAYINrkfycJO83RXWQjP0HmNYJk+r5za19aDdDJLDQ=;
 b=JWeHyknRYX/uiVi/Gknbg5KM35cOeW11Jtq+xCGu5vz5YpGPw6YLDzHCzB1fNvIijYV4PuJ9y
 0VLG/lxspyTBcutrZM0nb7PwtUDB/9VtHeftv0vPIQvI0FU1cJX/Sx+
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: ea3pzp7y1hzicwftd94tx4yfmc6xy1k5
X-MBO-RS-ID: 31c5fd7789f6254c4ef

Add the VIP syscon, MIPI CSI-2 receiver and ISP nodes to the SG2000 SoC
Devicetree.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/sg2000.dtsi | 89 ++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/sg2000.dtsi b/arch/riscv/boot/dts/sophgo/sg2000.dtsi
index 38462769574f..2bf5b80475ba 100644
--- a/arch/riscv/boot/dts/sophgo/sg2000.dtsi
+++ b/arch/riscv/boot/dts/sophgo/sg2000.dtsi
@@ -34,6 +34,95 @@ clk: clock-controller@3002000 {
 			#clock-cells = <1>;
 		};
 
+		isp: isp@a000000 {
+			compatible = "sophgo,sg2000-isp";
+			reg = <0x0a000000 0x80000>;
+			interrupts = <SOC_PERIPHERAL_IRQ(8) IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk CLK_SRC_VIP_SYS_0>,
+				 <&clk CLK_RAW_VIP>,
+				 <&clk CLK_ISP_TOP_VIP>,
+				 <&clk CLK_CFG_REG_VIP>;
+			clock-names = "sys", "raw", "top", "cfg";
+			resets = <&rst RST_VIPSYS>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+
+					isp_in0: endpoint {
+						remote-endpoint = <&csi2_out0>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					isp_in1: endpoint {
+						remote-endpoint = <&csi2_out1>;
+					};
+				};
+			};
+		};
+
+		csi2: csi@a0c2000 {
+			compatible = "sophgo,sg2000-csi2";
+			reg = <0x0a0c2000 0x1000>,
+			      <0x0a0c4000 0x1000>,
+			      <0x0a0d0000 0x1000>;
+			reg-names = "mac0", "mac1", "dphy";
+			clocks = <&clk CLK_SRC_VIP_SYS_2>,
+				 <&clk CLK_CSI_BE_VIP>,
+				 <&clk CLK_CSI_MAC0_VIP>,
+				 <&clk CLK_CSI_MAC1_VIP>,
+				 <&clk CLK_CSI0_RX_VIP>,
+				 <&clk CLK_CSI1_RX_VIP>,
+				 <&clk CLK_CFG_REG_VIP>;
+			clock-names = "sys", "be", "mac0", "mac1", "rx0",
+				      "rx1", "cfg";
+			resets = <&rst RST_VIPSYS>, <&rst RST_VIP_CAM0>;
+			reset-names = "vip", "cam0";
+			sophgo,vip-syscon = <&vip_sys>;
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+				};
+
+				port@1 {
+					reg = <1>;
+				};
+
+				port@2 {
+					reg = <2>;
+
+					csi2_out0: endpoint {
+						remote-endpoint = <&isp_in0>;
+					};
+				};
+
+				port@3 {
+					reg = <3>;
+
+					csi2_out1: endpoint {
+						remote-endpoint = <&isp_in1>;
+					};
+				};
+			};
+		};
+
+		vip_sys: system-controller@a0c8000 {
+			compatible = "sophgo,sg2000-vip-sys", "syscon";
+			reg = <0x0a0c8000 0x1000>;
+		};
+
 		plic: interrupt-controller@70000000 {
 			compatible = "sophgo,sg2000-plic", "thead,c900-plic";
 			reg = <0x70000000 0x4000000>;

-- 
2.55.0

