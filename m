Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854473;
	b=NlOhsBsp4vyrHJwS0G+qrRHzI0nA4PeV/J6EsY9erR5o28nw8zFDwcphrm5zafB8+MaB
	 gRZ2stg/fRwFQNfv6D4CHIvspBsmT/z0Qru78VD32JdPVobfUN/PQYyWIWpctMlakHKMw
	 Xofe/nUnitMFXelBWmHh4UMrrqgyL9FW4fV/Tx9q2RUxYOgup8SBEZQg/Tp4B7mIqDZYL
	 6EdKA2m0nWcyxDvUABkp6+dTZLV2ZGaF31AHAaI4lZdz1UV4t4Ha0PNWWB/UEiPHWaVu9
	 imeIxwwp5XMZKBXswDhmoLd6GYBszVtCUzDUFLeKc/6QQM2Azv+07qfphM0Ewrgspgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854473;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w1UHCV5/OeolkOSWjyzVnXe/N6yg7dMzPalNx7UVdoc=;
	b=kdx/VzaU0ncDAmSgbuk4n7P0ld8EqszAwCtdkSGc8F8JOF43tc2D+pkBcJPG2J/cSmI6
	 tNUyEvvQV7uul/GfNAhBhWw1lkwb/kpBeuHALfG3SKteVbHTbem5jsN06SgqIzjfozf6/
	 UviT+DelvGwEjaueiJsdmtMNm+jntbEvcQTLBg65BxmGpLGSRDGY86MMzZ05jLwkKgd4e
	 b58tnPZpSwroOv9un0FbHNJCU6X1hxXTwR4CM0p51AHMbRemc6vhR1gonAlLiZYOHoBj0
	 V9CPXZnL7cnyZZEoiY4j6NiQCSvSg4q/6N19dGlxxHbiW3sHgGQ73WILrW/hnwnFwhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFRCC+wq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58CC606A31A;
	Mon, 21 Dec 2026 12:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFRCC+wq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854473;
	b=Z7C9a3nZAdMyGtiz2bEjlxpetFCPV/1f2DHFTyw4RgpYMf50aBSXaeRyAxpd/axEpalE
	 wTdyuIy01zXIJHJhrT+nCOHjXw7BHiTudyBWF4yD8ahHKp6zZV1zoSoNZl+7RmG9N1XLH
	 ctftAXITamy/FSiosxah/RUwCu3VG7Aqzs7SJseiQKk4OS/SdGY+tIi5C6EPzqDJnuPQH
	 0ItlHEeOL+cdrmHpyIKiewfUM8Zxve59Jtl+zzAjx8flHf5jGZTRPZCQbmvTqp9Z44JRm
	 GOO3PBOUCBunthWhvEoVSA+jsem2M4TV3Z5OnMDydKpKhOthjOhsO9f0VLJunOxJo4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854473;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w1UHCV5/OeolkOSWjyzVnXe/N6yg7dMzPalNx7UVdoc=;
	b=Do5aAumImNZCtz0X7k9Y8YZ1tsWHteAUC1emgdHJUodlO8cq8Ct2uwexm+bmD1nw9EpB
	 YR/eM8De6I2tfDVxcNWnuOkZ8alGuhj5KW3TzZhQUHrI0EXETPRCxvCxAt6KH9CSDDYC6
	 fmrfUxokrMc5omZ/1esgxG8P6GWWT9rawl7Qu3ERsR6SwSCkiy9ANiVwuT3STRj69n7Ei
	 lKRa6R9e2mvRAjMqi/I6uAz79QeFOmlGM8nsfnlezPLj91RmNhPaTYL1+i+y93mrcyKa3
	 jabbPzjRkD1g0ZRWRd4ermno9wfsgNORxeqSEt7hAf9zHAPsixuYcxR9LPBiH1e/jaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F34101F000D9;
	Mon, 21 Dec 2026 12:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854473;
	bh=w1UHCV5/OeolkOSWjyzVnXe/N6yg7dMzPalNx7UVdoc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eFRCC+wqVnoB8mxBuumTjqv+aDQ0Zw03/aqaUCSlazM+krmOZq26SCosxsZcajwtc
	 xobHLHhpzfAWiz1V5crteDTxfQAemMmp/b0hYBN4wTO5+ao5MHE2+qyr8aQ0ugIpo2
	 u7cCWJ9ghHJw+EDOj/w66MUDJBnW0rlcTVhUg44TuRy/5ZxSm9IVvpqNhetz7Cny3F
	 boYj8cpY07rgvq+9obGhsQ0C+ec5wlYnsIH37jSp+LVdkXwAPpjQ2cB0cM1SC5Snpy
	 wT+hGopzAsO6LQXHzEKbMgZ2VDDhatXUAAnk8UFRE8zOX/s6QCXyUrMgk7Brskq/pM
	 IboIl8LDXuv/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50A8D56210;
	Mon, 21 Dec 2026 12:01:12 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 12:01:09 +0000
Subject: [PATCH] dt-bindings: media: amlogic,meson6-ir: Add Amlogic SC2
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
Message-Id: <20261221-sc2-ir-v1-1-218f266fdbb3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAQVKWsC/yWMQQ7CMAwEv1L5jCVi2pTyFcQhCYaaQ0B2QZWq/
 p2kPc5qdhYwVmGDS7OA8k9M3rmAOzSQxpCfjHIvDHQk74gcWiIUxfNAPvXhNPiugyJ/lB8yb6H
 rbWf7xhenqb6rEYMxRg05jXWqndhi5nnCPe56WNc/5Rj69JEAAAA=
X-Change-ID: 20261221-sc2-ir-8926c7a39655
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854470; l=2170;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=bKB45XXfMETypPMvRR1Yl/gMQED46oIUQXomGykmZFw=;
 b=H0SZ8rVD/4eTxZVuqtuhvuGGNvoVNErhuGgQiwhihRJ2/HHHEYiJcKTtJr0ky9dB0cfkKXQvn
 jt//zH4x3EOBBZxTB9NmzCCKJFT0UERJC/80N1wnVz9GcqMuZgwsEoJ
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Amlogic's SC2 (S905X4) and S4 device trees use the same IR receiver
binding, register ranges and NEC decoder configuration. Document
amlogic,sc2-ir with amlogic,meson-s4-ir as the fallback to select the
existing hardware decoder support.

Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-sc2.dtsi#1440
Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s4.dtsi#1774
Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
same peripheral register map for most blocks. Mainline has no SC2
support yet; this is part of a set of small series adding it, ending
with the SC2 SoC and Jio JMSC200A board device trees.

Testing: Built on next-20261217 with the combined SC2 series.
The revised device tree has not yet been booted on the board.
The IR receiver is disabled on the Jio JMSC200A. IR reception
and hardware decoding were not tested.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.
---
 Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
index 27c89f8f8c3d..ffc41b594427 100644
--- a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
+++ b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
@@ -20,6 +20,9 @@ properties:
           - amlogic,meson8b-ir
           - amlogic,meson-gxbb-ir
           - amlogic,meson-s4-ir
+      - items:
+          - const: amlogic,sc2-ir
+          - const: amlogic,meson-s4-ir
       - items:
           - const: amlogic,meson-gx-ir
           - const: amlogic,meson-gxbb-ir

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261221-sc2-ir-8926c7a39655

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


