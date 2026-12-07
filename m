Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637030;
	b=dftXqqmjw0CeB+J+3S36ihlKjVIlxuVbhilgMaBJnpG63N6/BRZnB1arNnOsBd16/nhA
	 Gh5SNiN4KnNcbLC7k5KDb2MwE+w9JFobhufAcyJ8EIRgTdcQmq/I6gXzF0roy/gYn8E7L
	 fY5P3w9/8ddf+JFx0CIaYwGW0AkM8RaOS7+esZz6R2fjKrljOP4RgYM8NYXCoNp5OSLG4
	 SVWUKfgzybh4Z69Azf1IjTqFdpJVlxfV+x3wn8CtbZqT436vxJ6U9Bk1xzDLaJAmzM2x3
	 4tUx8OGpNWNHPNGEZy7yEzBBWkj+IAIqcpdmCQlOWt4/ZNbuiIn8XkkZ21HQSGOOAkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637030;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HQkdF+6GVHVhXGkW8uSp7nZNiL2SLB4UuniruSxMKw=;
	b=RLKCR9b1oC7kN7wc5Y+CoOp12CN3o8ITQ7S3dmaUPIhgpxWwreMpuI5CODxRIZbImxQh
	 Od0fGzvZ4SrAVBr0PFZSUZIh6wa77Il6fYDAJfmw1sYNl5T4ZH6hBoTy49+Kh8URbA46N
	 ZHSg2xHpKMQPUbWq620JiOP4S84x4JyBD17axca3ydykyXgxFMwhX7UiYnVVWVP/oSZgL
	 Pps63E4WwO1HoHU7q0AbagthkWyNkjcN/7hxUOt8WgslSj0zW4oD9hNcwG/Ge9ZnIEcyg
	 0mCTYhseQvbixKhSQBtaZwUC+Q6O5GET68vQz+hvV2NoCidyG8NsikY000KsnAk7LPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwHC7N9U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A1A606A31D;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwHC7N9U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796637030;
	b=bA07NkcU/8Ar0rqg7Y89ikNmBr4c9OURenEcsWqt4Va1ENbpdVUQnyl1ETCL1sw6ZO6k
	 udbRzLw6JEnOR+Uorir320Bdmu8fHkR05n5Crzu2H/4eL3lnxbkbeLoDVXJx3k/KPBLoa
	 HxOtyozyJHdH4pNsv5buEYxhb9Ts3UqBEMj6LEnqVuvSsm+J2YLrGrlvI/OtbamO1WWGu
	 kiqw2xSCoe4UMjajOoVKo6pMdxhcc4cdpb84gfB0xM1708quxNHV9uXNd1wxuSroju018
	 H4/enthDsw0kyIYcwk4HjKHg2wR10fN4krWhZr8CammGYTQ3ICKbNDcxMag1OMgBQng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796637030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3HQkdF+6GVHVhXGkW8uSp7nZNiL2SLB4UuniruSxMKw=;
	b=a/E5cdJUQx06Tr4rqzdN5m0CUGjA1BaROAp/i6FH7mBBFk2C7Fy0tlwfI3BjU7zc+wbV
	 f4J1WCbx/CjBCSiRg/HZeWDBbWj3/dsCFESvSaXIOLJ43LoWx7eZIIAe6BURusLjOlrZs
	 zF3BrfeCxSHffi8WCKFJRPcvDYEDWTdMbgylB/nsdlD/mXdgIHV1mBol/Lk2QDRZn7M2Q
	 tjjJdI/1O7aQI25oAcmZSNlHziyhabRYxTQTduchdPBzEnYUMXLe3Z5Vu3p5NMZ1zEj/P
	 XXRcls82Ru426hf54N+gFUCfNgwFesk4Pc1WGi+U4EmDYvcS72ufsZkYCJ9SO+gpkkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E2F51F0093B;
	Mon,  7 Dec 2026 09:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637030;
	bh=3HQkdF+6GVHVhXGkW8uSp7nZNiL2SLB4UuniruSxMKw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IwHC7N9UG4kF2n8XNmq5W+DDdV1NIpfAeh0JJwxIfO3y34hFWdkaTMzKnnqw8JM1t
	 MSEesc04j2RlE1nOLgNjyZxDOu31Rb0YoJmQuIOvX1qzLbvjEMfOmMVJypiWzKCh66
	 2/E9y2FC4I3ccBSJkCVqOvzzWiX9Ts/Dfeowg4TyT0IHbaTllzbZGrLUpNSfkVH03h
	 8jxymoDY4U/Y6bR6caBpPvy4FwhSUtI6V3wULqaf+8d12wEu8MgkoeVG+V1OFtVBCZ
	 PFJo0Aa0mMVRTWayaicJmGOOgs/1rPgo0abn9C+y84SEhXHejWDyHYsAC3M3M/hueU
	 fas6izh6kJ9uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A6F550C21;
	Mon,  7 Dec 2026 09:50:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Mon, 07 Dec 2026 09:50:22 +0000
Subject: [PATCH RESEND v4 1/2] dt-bindings: media: meson6-ir: Add Amlogic
 A9 IR compatible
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
Message-Id: <20261207-a9-ir-v4-1-59697b0e7109@amlogic.com>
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
 linux-kernel@vger.kernel.org, Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796637027; l=1145;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=rmPAoSNSZx5LMEoeF/b4E+Q1f6fRs3+ubaclp6Z1pc8=;
 b=0GE9NfxbsseDoBHTiSoN74DX7/6MkoAepiND9+tk8CCGN0Dn/2js79wxuM4gCK1pGYzaDCh9R
 +Lkb5rPQO+fCUzL2UOVgfTTSn89FUOvJog/CSVzz8BU0Af21ynuDquF
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
Reply-To: xianwei.zhao@amlogic.com
Content-Transfer-Encoding: 7bit

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Document the Amlogic A9 IR controller compatible string. The A9 IR
controller shares the same implementation as the Meson S4 IR block,
so add "amlogic,a9-ir" with "amlogic,meson-s4-ir" as the fallback
compatible.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
index 0f95fe8dd9ac..db9387e43eff 100644
--- a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
+++ b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
@@ -23,6 +23,10 @@ properties:
       - items:
           - const: amlogic,meson-gx-ir
           - const: amlogic,meson-gxbb-ir
+      - items:
+          - enum:
+              - amlogic,a9-ir
+          - const: amlogic,meson-s4-ir
 
   reg:
     maxItems: 1

-- 
2.52.0


