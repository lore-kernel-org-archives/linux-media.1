Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639476;
	b=fBwH9NUEWqA0gByC5p2s0Nov+DKPR94eTfi0ElXEktDdaFwPtpCc7ZB1TZVpE3C4j34S
	 WfI0+Ov5LPGKqpSBM5FbQL9T7xO9erb29fedcUFtLE8KspRiTV2Jx3SGcirCwph5FGcxR
	 EwfW7toEFL+jvdmmJdADi2BhtczsBybaZVsTy8gOJpsfIY85JStrYooGClIp1MdkV/OdT
	 Ky6s9xW00OXmlUOhtsqunsvMdhlZOWTaC9yleN2Rn6YkHrDd5eDCH98d6gFs/RxyS/IN8
	 bdvdnkGpnU2ALZuUTxT7fCmhFviGE24L19ZRl9wj5U802NCIyCyOtP3quEqT0gBETdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
	b=qQwKltiz6gFqBVcqOt++zVr07DdCyoRIS/m34bFSy8/tAxbGT/QPWrJL1GyW8moryHHx
	 GJaWCc54tuNfzM/JvsqqVVBAP/OKnr9FEMwf/COKi1/1iBB84gii4B0QQR2TJ67L1nlqi
	 i8186z6AwH665GfVQfGfn7dqW0ZywLf+yqgHlEVLpvbULdVMUka48AuutP5N7lAMY/4He
	 ADFVqobRZtk8FmABwFmPJsmYSm63bHH1Irk921uNhQhjxNLuc4bg3P1BbVlfooIjNrjtm
	 LH2K117tnbXv676hQDGmMKSvfNl6shr/QZtorfezZR+mT93x+YvkVxyJGgliuDEEd7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DD2606A69C
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 14:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DD2606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHl7Be4k
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so56647325e9.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639474; x=1799244274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=GHl7Be4kvvge6Zrv3MYHpLN1Jb9qk0nY8NffQXMy2iVEOGLARoBOglM35Ucl0VXDRg
         I2GJ8zsBpv6fM4Jj35nZ1g7zz4GGeKQYXx5WZIZerGMWBfeq0D5YG6PbLfvhBZ0BO0GW
         S9vmQCEr+0GS//3fZTPReCfFTSQbcyIqlLoPKqrqeuA62YIDQVHA6gxqWzbG3YHT+Zs5
         SYm/F+SQJMmYcLHoHDVnwx072dO3VtWRNoVL9NAQAJJYfF2aharQg5C2tDeMeta4zGmv
         PzmelBotKo9ZD+GLyrXpkLmZpHyfuLqaex4glx8UVo2jG8KV0ZCX+lLB6a1CWC225aSU
         Setg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639474; x=1799244274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kk2XXXv/jLXG7l7onWWzd5BLwZDyPAPJp/2i6XAHNnA=;
        b=KnVvwyWQQXEWcw9+pVphljLh4qdRsxFPCWjE6HLSEuZ+lXT9aaUNI1KQdOglxVvsKB
         YhehGYInSHOAOzdwhNzXUhYUx0IlXA5IOKb7LHKV/kWaiL24JIeG6KS+koaj10miXT4l
         3A9QNsoOLhgZbN2sw4ncFsPkMcfixMB2kgxHCO9BlLiQi/aOdHVE/K+6iyFd0f1d1MZU
         AQqUTNRSZ0ztD1zHiWwzh7r40LOsTvn49lHV7xIM02DzEhvJrGSP0aWxnq5IqToA78VA
         OvP4EgkcBoeH7RgCiWAzrI50QKnQLHIXnmp+CcWky0bw2oSV17MDprgOmzxVIVvjO1pO
         KGXA==
X-Forwarded-Encrypted: i=1; AL+hErE7lYuCENJHGzkDzFYnfIXXQDxC87AT202DPAJAwGactknRiht6MQEhVMeVyTtrjHXEEbQlSiPfxipaiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGd2xFQCltEv79QOad1Y5efK2Smtv5dgY7xr2/3+01RPOY/utQo
	8LmeHx9CkqGIwMAl8tco54x2NIXGatY7h0g7Lm41c4pmwSpvkJvd836p
X-Gm-Gg: AZFdTZcOaF0OPmi+vLrhqlrjIObU4oVveCdGp8+vnRawsmN6INMNimlNeSlvVRTWW0c
	QJbQnQe1b53lpKaZTKP041cd44q5XPT277zmvhrDnvd2qAZTksvwCuQPTBckbmti3/rLjNUxdsN
	xd+cLimoTQEUwBeHIy4l3PTdivhSalA3xMSBEReyn5d8582VLGFwny6Dr6mHa87+XHumuvq0cTG
	GkWQRUoXz9KPy4ETOj3DTt6iJ8SfkVmYzCOdY/J8i8ns2B1BMoprkOTY0C6bo9ENXqyVhGW8XM9
	qDQ9T6E3x/JqpT8WjEgGk1TXska0iIcvK3mdlOOcYFEUOnRtyYJ7l/n0LYRGgUtOtVqf/l2lH/z
	PuF/I8IevUSEKY/xoEWizyQqIeXkNcwd/0H3KPyJp2FthfCliViY5wHiqaGNS/tVTUAqrveT5cB
	vrWpyCvAA9d3ez857DNUhCElvaMJis061mLivxXOg7Bj6yLmcMnn4/0vIYDjyFi3DUa1nZ/u5Uz
	BjkqZCQ6bxQ94GHKY7hSfxr8f9t3Q4xFmkz4meFITLYjzF2PtF0LqRk1IsRAwcSM8aAqMC0OXxY
	lomin2rX5SyfA6cWWDhyNx3VSKNtUeyrRXIo6z3tzA==
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr413384105e9.28.1798639474102;
        Wed, 30 Dec 2026 06:04:34 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:33 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node
Date: Wed, 30 Dec 2026 14:04:07 +0000
Message-ID: <20261230140407.72041-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 86 ++++++++++++++++++-
 1 file changed, 85 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..96f49a2b4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/phy/phy.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8250.dtsi"
@@ -79,6 +80,17 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	camera_wide_vana: camera-wide-vana-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "camera_wide_vana";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		regulator-enable-ramp-delay = <135>;
+		enable-active-high;
+		gpio = <&tlmm 31 GPIO_ACTIVE_HIGH>;
+		vin-supply = <&vreg_bob>;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -342,7 +354,14 @@ vreg_l1c_1p8: ldo1 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 
-		/* L2-4 are unused. */
+		/* L2 and L4 are unused. */
+
+		vreg_l3c_1p2: ldo3 {
+			regulator-name = "vreg_l3c_1p2";
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
 
 		vreg_l5c_1p8: ldo5 {
 			regulator-name = "vreg_l5c_1p8";
@@ -401,6 +420,62 @@ vreg_l11c_3p0: ldo11 {
 	};
 };
 
+&camcc {
+	status = "okay";
+};
+
+&camss {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+
+	ports {
+		port@1 {
+			csiphy1_ep: endpoint {
+				clock-lanes = <7>;
+				data-lanes = <0 1 2 3>;
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				remote-endpoint = <&camera_ov13b10_ep>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	camera_wide: camera@10 {
+		compatible = "ovti,ov13b10";
+		reg = <0x10>;
+
+		avdd-supply = <&camera_wide_vana>;
+		dvdd-supply = <&vreg_l3c_1p2>;
+		dovdd-supply = <&vreg_l1c_1p8>;
+
+		clocks = <&camcc CAM_CC_MCLK0_CLK>;
+		clock-frequency = <19200000>;
+
+		reset-gpios = <&tlmm 93 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&mclk0_active>;
+		pinctrl-names = "default";
+
+		orientation = <1>; /* Rear facing */
+		rotation = <270>;
+
+		port {
+			camera_ov13b10_ep: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <560000000>;
+				remote-endpoint = <&csiphy1_ep>;
+			};
+		};
+	};
+};
+
 &cdsp {
 	firmware-name = "qcom/sm8250/xiaomi/pipa/cdsp.mbn";
 	status = "okay";
@@ -498,6 +573,15 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	mclk0_active: mclk0-active-state {
+		pins = "gpio94";
+		function = "cam_mclk";
+		bias-disable;
+		drive-strength = <2>;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

