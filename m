Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392234;
	b=xprgVz0Y44/7LtefFe88uo3GaMUJi1vXfAEo8C4PN2Nj9rKi7l7ukkIzHnwwYeDMZ5N/
	 yQOGwQyiVjMbdEkE+LmwBmC2/DFB0N7W+0xQjGXwOuaZkcsX5B/Lg/NVAEIH43A6iEI8A
	 aMPfNbSEbSJ4wlwnvuk+0SzowDWgOl7RC10cXLgIBVZNkDGQobb9FMe8i1tYEab/fkWbX
	 K58hf9uoffIXgpjANQmzrwhqBYLhdsRU9l/IUK/pYnciCWounjdi9pNsfpOtRBVmzrgVE
	 fzLzcUwt+87Vkm/kBfUz5GlXvIIKAtUSXgcnUKrUIuYkbGkD5PcL1J3VAQ1v26cLxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
	b=n+slYlo5exAvjRIVrNakyZ/+8lFzQG2jUaobMasQ9FcaQHQXa5GSk0b92FL8zjrRuVEG
	 i3BYdxDWgPtgv3chPJKDLJJWbwPfDFwTPxjdMrd5GBg6Ek5iUfVR4x5F9N9ZwGUk3zdqO
	 ZsOInDWh4TUBbX7nv4K07copFcKFZI64sMatT57QO2mbnZ1qA9kIXfGqsP1KV35eLHMfz
	 rgr8qWIp3N7vAsZLuC3mLvVaU3NLm8unRrX7jdjOoS04nO7VrCsOE3TKpm8fBiQKVoTkX
	 SrKH6RYdVSnf+6pwibmXVV8AqFq9OkvwN1bWOCgjybZm9YdjjjyLflprpKLlonN/sZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2358F606A686
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2358F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2OV0blO
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so461602b3a.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392232; x=1796997032; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=K2OV0blOmh+qQ//QiyapN8vUTyMOLA5zF8jgpVcy5/PJ3gtjrc3ZsEnUsTAB7z8aXH
         T3UjO0rvKIDaWg8HD5u6v012v9c68ESpsIDpZ2hEN8wT9wUnVNJNrRKtS8rjfSZ1tRlJ
         aL9tbcL80Ybjv2QBvGSaLsSkbDj4WcXlOCkvkQnTHnv+RRUWrJknsIlicWH+jhPolJeV
         GJkO/3+zdj5H3AV1a+Khcjhk+SSSv1YY/TRy5wdN8dNKIZ6IrVBJckxQkPakUtgidG4b
         21JbtLc4EAjoiD1GssAL+paRHJOm0N3ABK5XwjPUlVazvupHSKItAIGIMIyST9F1gU+K
         3bEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392232; x=1796997032;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tFTq9TekcgIQTQYsXDV1nUFzMyimDU3WVZGtKtb368=;
        b=bVvfcESjkNQuKxud76Oey3pj9GLncckj5BjzmAk0+09AyZkykc6p9ujdwzhau+NKdb
         5ph7MckvONaHvEpk5i8vI6sOJiRwX5lauCSUeRWUTHl+yHvewv/c2K2ghVIk/IzhJFtU
         jdrySIP8rstphqZ239mXj0Apex77kSFMluGoxm22dDe5ON/BHJtWu6RDfZDf1aR+s7c9
         MqwMUZGtuKFZ19SGOiaFwIO+n+rhqaGT82xbhf1jGDOhtveFORtNjJd7j31FQPgp6QpD
         jSjo9mGk3RYQJiqIL4bv5JyxupTnTLeOg2BgnwYZWzB2tbM+v+MpbqMm/3duoUB3tWgE
         VkJA==
X-Forwarded-Encrypted: i=1; AL+hErG61qV39ZhuphRFB/unL+5ZeDPB6bcIHoitisYP4E6mVIwuSznCAIwQfuLAQJO1oQ+lU1FdtNT+y4J0ZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+KDrZOT/S8DcdU+ImMhB8uN+paSkYcONY7w9C5E73Qi40deViB
	+WLUtTMkrUX4gbYKrZroK9V14W+q0bDipWcZIJNuCcY+xGpbTzJJY7bD
X-Gm-Gg: AZFdTZeeyKtC8+Kl4QpsAUmXckgeG3VO+FImJPnK9JHXpbvl4x9wbjvweP+BVHQISiN
	LvAhgMz9cdKIB5VzkH/TrAUYlcZ9GGmK9XPKxEed/ZgGWlNpZcaUeEUV5uO5H0SP9FuIhfmfjhK
	rItgsf1yUDd9XTxnmzHgHbXbDS8OJ0T0HFED4gRnLEGSahXMzjDM6o8ugD4RmWyPnH0S8Q4Hv/2
	MXRl6V9pAUMo5wa5/06GHms0h22Mqv5gk+f5/4yOxWQrjlMgFQnmtQU8mEMMJxvq/NWuNmWKJXJ
	S5rF3t5g3QThSXjT4TqaFcz4PM/dIaAgqo3eC/dLfZuoZ2u9oOTIR26kLS4qMNuxjmuY7/sFf9B
	ujp6FnBMxalBXDRhv+nwu9hSfbV5q9jEd1JQbWRNVHKgR2SbbP8SNVHxVNOsfgkMr2p0yN+d+K4
	WNBY2a3VlsP+AjzqjaoFUi9yXRZla3tKonIzeTzWEMaX3qwM22EQI5GSeHoleFJPF2G8OX+jvlE
	soirb7E9kTHYYvwm7M8AMTD5L6C+0a7SLvtR4JpsAw5A+416IAUnEk4xYhV/1vm2G2JLbb0x5tC
	Nq2ODLfm65zUuLIzhccWSBJ3XFCi2SxLDQ==
X-Received: by 2002:a05:6a00:2d85:b0:8a0:70ff:aaf0 with SMTP id d2e1a72fcca58-8de2e5cd379mr1743482b3a.49.1796392232314;
        Fri, 04 Dec 2026 05:50:32 -0800 (PST)
Received: from [127.0.1.1] ([2404:c0:aa07:ccec:f361:9a05:2119:fd16])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm1588796b3a.48.2026.12.04.05.50.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:50:31 -0800 (PST)
From: Hikmah Gumelar <hikmahgumelar@gmail.com>
Date: Fri, 04 Dec 2026 20:49:54 +0700
Subject: [PATCH v6 2/3] arm64: dts: qcom: msm8953: add CAMSS node and MCLK
 pinctrl states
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
Message-Id: <20261204-xiaomi-tissot-lkml-v6-v6-2-385bf76f42d5@gmail.com>
References: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
In-Reply-To: <20261204-xiaomi-tissot-lkml-v6-v6-0-385bf76f42d5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>, 
 Tuan Kiet Huynh <huynhtuankiet33@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 Hikmah Gumelar <hikmahgumelar@gmail.com>
X-Mailer: b4 0.14.2

Add the camera subsystem (CAMSS) node and MCLK0/1/2 pin control states
to the Qualcomm MSM8953 SoC Devicetree.

Signed-off-by: Hikmah Gumelar <hikmahgumelar@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8953.dtsi | 145 ++++++++++++++++++++++++++++++++++
 1 file changed, 145 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8953.dtsi b/arch/arm64/boot/dts/qcom/msm8953.dtsi
index 753167c3f861903dfe6168ea672b8e487f7e6813..396472ba8f2805696f44d280873e699e7ca10c8e 100644
--- a/arch/arm64/boot/dts/qcom/msm8953.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8953.dtsi
@@ -753,6 +753,27 @@ i2c_6_sleep: i2c-6-sleep-state {
 				bias-disable;
 			};
 
+			camss_mclk0_default: camss-mclk0-default-state {
+				pins = "gpio26";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk1_default: camss-mclk1-default-state {
+				pins = "gpio27";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			camss_mclk2_default: camss-mclk2-default-state {
+				pins = "gpio28";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				pins = "gpio29", "gpio30";
 				function = "cci_i2c";
@@ -1214,6 +1235,130 @@ mdss_dsi1_phy: phy@1a96400 {
 			};
 		};
 
+		camss: camss@1b00020 {
+			compatible = "qcom,msm8953-camss";
+
+			reg = <0x1b00020 0x10>,
+			      <0x1b30000 0x100>,
+			      <0x1b30400 0x100>,
+			      <0x1b30800 0x100>,
+			      <0x1b34000 0x1000>,
+			      <0x1b00030 0x4>,
+			      <0x1b35000 0x1000>,
+			      <0x1b00038 0x4>,
+			      <0x1b36000 0x1000>,
+			      <0x1b00040 0x4>,
+			      <0x1b31000 0x500>,
+			      <0x1b10000 0x1000>,
+			      <0x1b14000 0x1000>;
+			reg-names = "csi_clk_mux",
+				    "csid0",
+				    "csid1",
+				    "csid2",
+				    "csiphy0",
+				    "csiphy0_clk_mux",
+				    "csiphy1",
+				    "csiphy1_clk_mux",
+				    "csiphy2",
+				    "csiphy2_clk_mux",
+				    "ispif",
+				    "vfe0",
+				    "vfe1";
+
+			clocks = <&gcc GCC_CAMSS_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_CLK>,
+				 <&gcc GCC_CAMSS_CSI0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI0RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_CLK>,
+				 <&gcc GCC_CAMSS_CSI1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI1RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_CLK>,
+				 <&gcc GCC_CAMSS_CSI2_AHB_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHY_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PIX_CLK>,
+				 <&gcc GCC_CAMSS_CSI2RDI_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_CSI_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_CSI0PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI1PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_CSI2PHYTIMER_CLK>,
+				 <&gcc GCC_CAMSS_ISPIF_AHB_CLK>,
+				 <&gcc GCC_CAMSS_MICRO_AHB_CLK>,
+				 <&gcc GCC_CAMSS_TOP_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE0_AXI_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AHB_CLK>,
+				 <&gcc GCC_CAMSS_VFE1_AXI_CLK>;
+			clock-names = "ahb",
+				      "csi0",
+				      "csi0_ahb",
+				      "csi0_phy",
+				      "csi0_pix",
+				      "csi0_rdi",
+				      "csi1",
+				      "csi1_ahb",
+				      "csi1_phy",
+				      "csi1_pix",
+				      "csi1_rdi",
+				      "csi2",
+				      "csi2_ahb",
+				      "csi2_phy",
+				      "csi2_pix",
+				      "csi2_rdi",
+				      "csi_vfe0",
+				      "csi_vfe1",
+				      "csiphy0_timer",
+				      "csiphy1_timer",
+				      "csiphy2_timer",
+				      "ispif_ahb",
+				      "micro_ahb",
+				      "top_ahb",
+				      "vfe0",
+				      "vfe0_ahb",
+				      "vfe0_axi",
+				      "vfe1",
+				      "vfe1_ahb",
+				      "vfe1_axi";
+
+			interrupts = <GIC_SPI 51 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 52 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 153 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 78 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 79 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 315 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 55 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 57 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 29 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csiphy0",
+					  "csiphy1",
+					  "csiphy2",
+					  "ispif",
+					  "vfe0",
+					  "vfe1";
+
+			iommus = <&apps_iommu 0x14>;
+
+			power-domains = <&gcc VFE0_GDSC>,
+					<&gcc VFE1_GDSC>;
+			power-domain-names = "vfe0", "vfe1";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+			};
+		};
+
 		cci: cci@1b0c000 {
 			compatible = "qcom,msm8953-cci";
 			reg = <0x1b0c000 0x4000>;

-- 
2.47.3

