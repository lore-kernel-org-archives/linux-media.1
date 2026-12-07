Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637031;
	b=wRgHltQi+eVpICEpFbNj+cLmUhaNaVES+lCUc6aDnQhbOGlyBhV1tGkT0UQIF6E6DpBO
	 Z10WpVheIwz8UeQiiCU/z6l9bDq+DICoDWyophSFgtW3jn2D/ppRtuypZ1lNuo1w5R2vb
	 gwE7NKz0hpmIfCk5w7vSarq4cdN2qr+/OlTM2Jepw7lBMK3dRFHFu2rHVVGh25QxWVXEC
	 7UVfozO+bei9PeApw2KuOc7FMrvPq5i00z6ard4UwzKxx8i8XuYHeXuhxVbVVGXD9GUJY
	 frpoH0VsCCdWhOIetMfXp9KLUjGEy7RGUwhRQh0WGeBVLOqURBzNm8oXqzJ61MHUJtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637031;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=;
	b=fO1n7U0IcOSGwzzup+aIBd+raBn7LW413REqugaQ8k68tnQDRAe/iLTnftiKPzxg7fZ5
	 byJXPqlswT/vxEU/J+1jfmI55SPaYJ6AUcqwVkyiU25v7C5Suv+G2E4tsEMrL+M8Lpv5o
	 0gkDu49Q0GulH9s9KeElTnaxzzOBMeUUR/f10ZOMwKhXoSwZ0AiEVaXqEaBqZMx5Ol5Z0
	 Kd8DI6VmuCTUHoLuzBi++OMgyQQj7NKXDxy119wgCmZJQ0W+LNIz9BHLnEibmehxzMQs9
	 SYc9PhzV4h/Iot8CDTMczg/se7pB3EEesQlWQKaJmo//7RL/mfctu6alLJRR8l29X4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN9I9buU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3422606A321;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN9I9buU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637030;
	b=dStheRNYT4tPkJEj2zBi4ZJPNazEf3pOQrRiK8SMLkquN1YtlRL5/gqOdWPee35BGtrU
	 6CsvPTP4C48yrYDqMXSNW1N3Ex92SIP7Z4N/uHJ17VH35FfoZaEkTDkCnfdJcRbfxuH62
	 lY7surjyVP3WE4qtvtWsy689vvodgVVEVJxLLAu5g3LG5q/LVggQHpszK66QPCFToebD4
	 tH7wX3eF7fWxcmXQYsg8wicygFlNdD+Soj86SMaWwpu94traMaezgBjPqGC/KmPPvqq0q
	 yV675pihlyhyibL7ausN5GmaeQ8t6Eij5doSczd9YbTj0QpOBQ0QDIoTfhbCyJwO8fA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=;
	b=V43m8e2Ij4+/8BR3Y9xjPt7nB6q4l0kuMPoGuj7yyglnMzJmW5tVhDyJS1RGyuEHsMq8
	 D9CFhwMKkbPFpqJgyUCYykEA38F5Qejzw2ohnXSTqsAJE7ojcKdpiu4/mk8SwobLfnRTM
	 D4RNbMP74z4p5tJu9QX12tuXuYTzOBxTAzT7vsMPUPMOApQniH5V80cNS92Z/JyX5t35X
	 iBVNIJ87izCQgwTYMUEQs/Ucm1kLN7YxqUxm4LW86NWVeqf49XDg0VOxXlGm1zPQK9KIE
	 eBhYbdXhXpOsX02IPedIkUFCzp21XUdmkWrNBV8uBGScSCSD4D2buUqhzEagd2gCfkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C86C1F00A07;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637030;
	bh=RLS/jgeLOKWzdwCj4pd6cH1OV040FEIUeXWjXTT8HNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lN9I9buU1U6D7hczwUYM5GzI42ekH1bAMFPtvruV2x2knACLUhodYU9UBd2RdLSWt
	 NIG19pdNFcWW6XdWhsvX5DpCsXemz/S0gtFsfNB2HtJWYw7V2YPe7ZZzEwOxyLWVgg
	 OEm/IF8o+7V2eVaSQKs5BL3xMmyoknPTEogu/Gwxkfbx7qtRzQoXHD49NqwEoCi99w
	 28pGx/z3u6ecWq1WTNjBgdckkl6LEaHyhrPOgI6V+ePFPyRb+eyjnmPopXP0sT8rmA
	 vA3AN8YjQ9BxnBGouAn6Vg59dMy7++aKemNCWgwpJc1Gl1dC+frIO6ejenqDjwOuMp
	 8Sn5jeao0bmVw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B791950C29;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 07 Dec 2026 09:50:23 +0000
Subject: [PATCH RESEND v4 2/2] arm64: dts: amlogic: a9: Add IR controller
 support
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
Message-Id: <20261207-a9-ir-v4-2-59697b0e7109@amlogic.com>
References: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
In-Reply-To: <20261207-a9-ir-v4-0-59697b0e7109@amlogic.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637027; l=2083;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=uVqKmngtre8D85X97L1agM7jjiKqs/7e0xWwzs/gfjw=;
 b=yaNpOYAXX+570f+PJBdA1of/2/LtmUO98geUJUVoe08kp/Objs+i5LIPL0c5XqtVnbexQe985
 z83KHJWn37pDwBo3UkpB6qXvse5WV9OGmnR4pnY6a2TS3i8HS43zkLy
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Add the IR controller node for the Amlogic A9 SoC and describe the
corresponding remote input pin configuration.

Enable the IR controller on the Amlogic A9 A311Y3 BY401 board with the
proper pinctrl setting.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts |  6 ++++++
 arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi             | 14 ++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
index a6b380ca47a5..389c9de3dc3c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9-a311y3-by401.dts
@@ -38,3 +38,9 @@ secmon_reserved: secmon@5000000 {
 &uart_b {
 	status = "okay";
 };
+
+&ir {
+	status = "okay";
+	pinctrl-0 = <&remote_input_ao_pins>;
+	pinctrl-names = "default";
+};
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
index 91f4cf319b0d..b1766ea57c2a 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-a9.dtsi
@@ -246,6 +246,13 @@ test_n: gpio@c0 {
 					#gpio-cells = <2>;
 					gpio-ranges = <&aobus_pinctrl 0 (AMLOGIC_GPIO_TEST_N<<8) 1>;
 				};
+
+				func-ir-in {
+					remote_input_ao_pins: group-remote-input-ao-pins {
+						pinmux = <AML_PINMUX(AMLOGIC_GPIO_D, 5, 1)>;
+						bias-disable;
+					};
+				};
 			};
 
 			gpio_ao_intc: interrupt-controller@4080 {
@@ -259,6 +266,13 @@ gpio_ao_intc: interrupt-controller@4080 {
 					394 395 396 397 398 399 400 401 402 403>;
 			};
 
+			ir: ir@14080 {
+				compatible = "amlogic,a9-ir", "amlogic,meson-s4-ir";
+				reg = <0x0 0x14080 0x0 0x30>;
+				interrupts = <GIC_SPI 413 IRQ_TYPE_EDGE_RISING>;
+				status = "disabled";
+			};
+
 			uart_b: serial@1e000 {
 				compatible = "amlogic,a9-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.52.0


