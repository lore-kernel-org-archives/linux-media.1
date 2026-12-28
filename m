Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421194;
	b=qHVOBjHm6RRb7p9NS05EjWUe8IcpnvaMBhV207RZLnUAfYakzXpK/LQCsyLlZ5LfL+Fd
	 CPKUtsQSzuiqlqdKNmeRXvU9K6SHVqnBi8rhf2ztUf+FmnyTZ1b+y7DAKpzniUOJ5t/jh
	 qU4eLHEuk0zFwf3zWTZNH6ABz71FY4Wg5nu91ETxhuFYLckRs7rC7huy7FKVr6+PMQRjB
	 u31kstu+lEnTUblkPrOJv8Ln1/px8YOTdktfBzoF7lUQ90oNJdeHK7fU3aZ0GjVHt393K
	 x9dyPW6R1UxSOJ+mtWb7LS7nf5oO8sZiK5KEy25R8UIfFyqMocN/j+l7KO+vYxyVXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421194;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=trn4VmwovQSfaAryeHWlqFAwUR3893PyVjhGP5rF2Co=;
	b=pQ/VI+gbmMp1FCNQT0dkkZkNkDnC6yG8XaPaUkPx2wtV9CfZHbXfeHvYk3uHT+k7Gq59
	 UlwfD3A4YNxZ+WHRcYP6B+SS3M39UaKSZKCF4TM4XXfug0boqaGf2yF6kE9Jk8rPw9vMJ
	 yHDAet9RE2LgQ5U3iazH3fOi0srIjkLtYCOemWU9lIzYPZAQU3p+gJjJ8KDo93mle2Wcv
	 qLUlOV0Baxocd9Iq01vLb79HG9KjLNiZLnZ1vvK6qc5JwiA88BhVd7KZMXx1keVp2w3Kj
	 P6Yxoh1zJ/VwSc1jhxF7tSC2o6+VZJzX6CQeuofd3OJpabFz2Ut5ZrE3Co+JONDACFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LIkQkJQK;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E697606A32E;
	Mon, 28 Dec 2026 01:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E697606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=LIkQkJQK
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jyJZt3gk6z8tRK;
	Mon, 28 Dec 2026 02:26:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421191;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=trn4VmwovQSfaAryeHWlqFAwUR3893PyVjhGP5rF2Co=;
	b=LIkQkJQKkpA8CuoebM5k+c7TNw3SUhMBRfr5PrSuBuptSaHPlZtfREwXF1wVnEr2ComYgs
	LsDnYEUb12mxhNfZdPJUZCQkKKoI37CR2uAlNwiueFaGB8B2hu+Mh1pHrfB2xAzngup9QN
	iB2gZxWzTt+K0NkgxBkSYlDvAgmdTEEqaBUqR/FngtQRJLwqjirq2GRcJDEqRa4h7rzLJ4
	Y2X/OqivFLtCRc4y7+kQtwRxDxICAJ7s/aCjZZ4z/2sBHKdhxMj3l//M+hEt7CuGoZSkTH
	TAbf4GfnCsEIjgfUNK7Otx01GqmIBMzljrOvhPIPlDXy94UV9dgKX1weqYWa8A==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:25:02 +0800
Subject: [PATCH 7/7] riscv: dts: sophgo: Add Milk-V Duo S OV5647 camera
 overlay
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
Message-Id: <20261228-sg2000-camera-v1-7-f5e7c5b5377e@mailbox.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=3271;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=Sbjh3raSwl/4im4n9MdHMm5Rqfk20fDhZoZF042Fs6Q=;
 b=PZV2fYSQvGE7bQxlxLGqNcIfOmA0UjnBbkbB62yVTNjwb+XcWgoabAfUb0pwrcLVqeWSQGv8X
 ZMYANqphT95AhaKYyJKUpD4MS7i4sPCWHMyHCofpdwHX3v9L/SIrGkV
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 4e15cc55cee354f5c9d
X-MBO-RS-META: 7pdfiztjs9cwgotn66oyyc8ks8mgx7ic

Add a Devicetree overlay enabling an optional OV5647 camera module on
connector J2 of the Milk-V Duo S, together with the SG2000 MIPI CSI-2
receiver and ISP.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 arch/riscv/boot/dts/sophgo/Makefile                |  3 +
 .../boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso | 85 ++++++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/arch/riscv/boot/dts/sophgo/Makefile b/arch/riscv/boot/dts/sophgo/Makefile
index 49639cb0888b..bd57b918d1e5 100644
--- a/arch/riscv/boot/dts/sophgo/Makefile
+++ b/arch/riscv/boot/dts/sophgo/Makefile
@@ -2,6 +2,9 @@
 dtb-$(CONFIG_ARCH_SOPHGO) += cv1800b-milkv-duo.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += cv1812h-huashan-pi.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s.dtb
+sg2000-milkv-duo-s-ov5647-dtbs := sg2000-milkv-duo-s.dtb sg2000-milkv-duo-s-ov5647.dtbo
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s-ov5647.dtb
+dtb-$(CONFIG_ARCH_SOPHGO) += sg2000-milkv-duo-s-ov5647.dtbo
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-licheerv-nano-b.dtb
 dtb-$(CONFIG_ARCH_SOPHGO) += sg2002-milkv-duo256m.dtb
 sg2002-milkv-duo256m-eth-dtbs := sg2002-milkv-duo256m.dtb sg2002-milkv-duo256m-eth.dtbo
diff --git a/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso
new file mode 100644
index 000000000000..7809206b31a9
--- /dev/null
+++ b/arch/riscv/boot/dts/sophgo/sg2000-milkv-duo-s-ov5647.dtso
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Device Tree Overlay for an OV5647 camera module on connector J2 of the
+ * Milk-V Duo S board.
+ *
+ * Copyright (C) 2026 Shuwei Wu <shuwei.wu@mailbox.org>
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/sophgo,cv1800.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+#include <dt-bindings/pinctrl/pinctrl-sg2000.h>
+
+&csi2 {
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csi2_in0: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				clock-lanes = <5>;
+				data-lanes = <3 4>;
+				remote-endpoint = <&ov5647_out>;
+			};
+		};
+	};
+};
+
+&i2c2 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+	pinctrl-0 = <&i2c2_cfg>;
+	pinctrl-names = "default";
+	status = "okay";
+
+	ov5647: camera@36 {
+		compatible = "ovti,ov5647";
+		reg = <0x36>;
+		clocks = <&clk CLK_CAM1>;
+		assigned-clocks = <&clk CLK_CAM1>;
+		assigned-clock-rates = <25000000>;
+		pinctrl-0 = <&ov5647_cfg>;
+		pinctrl-names = "default";
+		pwdn-gpios = <&porta 4 GPIO_ACTIVE_LOW>;
+
+		port {
+			ov5647_out: endpoint {
+				bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+				clock-lanes = <0>;
+				data-lanes = <1 2>;
+				remote-endpoint = <&csi2_in0>;
+			};
+		};
+	};
+};
+
+&isp {
+	status = "okay";
+};
+
+&pinctrl {
+	i2c2_cfg: i2c2-cfg {
+		i2c2-pins {
+			pinmux = <PINMUX(PIN_IIC2_SCL, 0)>,
+				 <PINMUX(PIN_IIC2_SDA, 0)>;
+			power-source = <1800>;
+		};
+	};
+
+	ov5647_cfg: ov5647-cfg {
+		ov5647-pins {
+			pinmux = <PINMUX(PIN_CAM_MCLK1, 0)>,
+				 <PINMUX(PIN_CAM_PD1, 3)>;
+			power-source = <1800>;
+		};
+	};
+};

-- 
2.55.0

