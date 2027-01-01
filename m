Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831544;
	b=yYbxQ+nkhW7N6WoiBflUsc1YMhg+3TqPmSuFbhgE1agUePXxUpULOwNfPatn+6ubBiLF
	 MgHKFOhZkXYEGiTBOGbriJDgBSyPlmIWTKKwkf6L4yYwSCZNH+Sbht6Y3ONJckEWkP5kW
	 BhcTuB76D4eeKx58LjVDRkqqzCgMikVqdB4J6taUIftNTYrF2ISYv9wWFMdSy+g3JM685
	 5z9QbuZULaEGiYaTzsRTu6sYtRAjX6LNK4wQvEkLxz1eZKhtb/lpW4CZUDGNJU1OBv2tm
	 qJxftXpoM+O55yxibHQWkrbKTTqQ4RS+a1i78SIDaovhhV3SZH+aXsAqF7eyDn4k/gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831544;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xji0MMUR+u1yTg2JNEpjY6OXVjbel+6HA7Rj5g0BylA=;
	b=14JCesDVcdy7gNYh2M/EX36RSUtm76OpzgqkYQ0RsVn0FrqlbuyQDQUYTkGYbaDtYAvb
	 juDLSo/hDUUrjWDkR6wz73DWT5Cgf7R2PWER82ZCsr8sKwChI/LetumCYQ6IXvcq4LAu5
	 VMHze5pqqOThLBzFj903gV4TVKLgquOWciYIyGqaUMe4aJexoVhJxTng1PHJIRrz6KLcg
	 0b3D4mYEDoY6X0UY8IVmvTfcQpS3S5A5V0+p2zoWULrj0xOaQjuZs+SX/giZYUkDsi8M/
	 YLAeCi2L6/XC9PonrNIVSJZwmLYoDIqWNuxgeDn4nO3/dp2GpTaAz5QSyHTZ+EBv9bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oftLNcj/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE728606A684;
	Fri,  1 Jan 2027 19:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oftLNcj/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831544;
	b=mRpKAGeLzJVlW5DERdE+r+Jjr0wZXsXSJBnNtYuFM+/e+2mZKSG8SQvZzoFA8MeOmJ1M
	 A+lFkWU7eEXAYK/5o3f9opY+upbFtUewHeNLZHZyOwwWzyshUgogqn5TGyAOso22qhB8w
	 mXrsOnC6JAD/N0AevJkEsIStQc1XBO8DsvJbsI9tyRu1+3AqAN7ZtZm4TbevXNSSVeU1g
	 20m5LQsH/zJwygqj8YKHk2m5i8tHg/8w6Cbmf730sJk+R1GbKQlaoRwm7IzhTyTnoedtu
	 MTlt9dF3+BG/TsYjTkWbqfZCYPddVWKy5rvosd12qAqzP3Kuy9glUohv6FZiwM2zZLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831544;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xji0MMUR+u1yTg2JNEpjY6OXVjbel+6HA7Rj5g0BylA=;
	b=M5UHkIhr482n7f9bfEAn8bi61C7nZ7nrbs3+lpvELcqbPU9mnbyQp6sobZomxAkI224M
	 JjaQvVs+L/hA3TasPtpMbMeZIDkJUjfRRQMiMti4U71OiIG3uZ5t977K+rzy/xIXC6MGQ
	 3+BR0agFaDHODwoln0jiIdE7SJHIaUMWnWFwzE6XdZ/5HEP0/pnKSnkUPLG+AutDhjwPf
	 QQxcr4Toca+AnnqBMmlYTiD1trd1HsgYlf6YwIAcUki+rgm/qN8PS9SR3SQbXxi35xZZb
	 yOuoafiSB6HXJCB9ObTo2tI+cyMrsMzpjfKWN0etZy79SlWBuW17+KaEr4CvyNNiKIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 49D3F1F000D0;
	Fri,  1 Jan 2027 19:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831544;
	bh=xji0MMUR+u1yTg2JNEpjY6OXVjbel+6HA7Rj5g0BylA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oftLNcj/wDC2PrDjSrMiLapBTP1kAP3fufZ9BBRBprRluajb2c2Pdjx1+U0uVuSUW
	 sTVDGgpsug3rL2O93+MgSAiD1RtLzL2+4BA/4p7+b78+i4cTXbi4/tezTXYNYQjQjB
	 VDcwVC9a2Xf4Yz7tqqkvZkge9UxlEn/iJmAk8ZQUzjL6g0YeeSQRxp5lZA4+7UfBMy
	 Bz9QoBinZT5/nXjvoZwRoo0YaADILAd0cQkX1ocXPc8P5DwDJeiB5S6QKf072ZYBXh
	 p78brYr5AFpaY6IDvt0m639HMcpSCbKhSQB7navTqkbxPZuY8WcdpjQgXQtIYU1ilw
	 G1ahNX+pFfLog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CB0575519C;
	Fri,  1 Jan 2027 19:25:43 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:25:44 -0600
Subject: [PATCH 2/2] media: i2c: ak7375: Add AK7371 VCM support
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
Message-Id: <20270101-ak7371-vcm-v1-2-cbd2bfee7e70@gmail.com>
References: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
In-Reply-To: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tianshu Qiu <tian.shu.qiu@intel.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831542; l=1556;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=X2IRN1HGZjLFRXq42dxUOnIMwo6iPadh485NzetpQG8=;
 b=nd5EXjYsbpAdxxuSf73Jcuq6y2uIy/OLy3UxQQjgYa/rlWwJj+5Z9Nu2uCtVeEqHfVgEt0TMU
 wJKOzsfjGPSASgIbH0/FEnXwZIKaXVLUIdOwRBvo0d7499oaHpG3wZR
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

Add support for the Asahi Kasei AK7371 voice coil lens actuator (used on
the Motorola Moto X4 rear main camera). The AK7371 uses the same I2C
register interface and active/standby control register as the AK7375
with 10-bit position resolution (0..1023, left-shifted by 6).

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 drivers/media/i2c/ak7375.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/media/i2c/ak7375.c b/drivers/media/i2c/ak7375.c
index 1ece5708b4b2..3523baae9a73 100644
--- a/drivers/media/i2c/ak7375.c
+++ b/drivers/media/i2c/ak7375.c
@@ -51,6 +51,20 @@ static const struct ak73xx_chipdef ak7345_cdef = {
 	.power_delay_us	= 20000,
 };
 
+static const struct ak73xx_chipdef ak7371_cdef = {
+	.reg_position	= 0x0,
+	.reg_cont	= 0x2,
+	.shift_pos	= 6,	/* 10 bits position values, need to << 6 */
+	.mode_active	= 0x0,
+	.mode_standby	= 0x40,
+	.has_standby	= true,
+	.focus_pos_max	= 1023,
+	.focus_steps	= 1,
+	.ctrl_steps	= 32,
+	.ctrl_delay_us	= 1000,
+	.power_delay_us	= 10000,
+};
+
 static const struct ak73xx_chipdef ak7375_cdef = {
 	.reg_position	= 0x0,
 	.reg_cont	= 0x2,
@@ -329,6 +343,7 @@ static int __maybe_unused ak7375_vcm_resume(struct device *dev)
 
 static const struct of_device_id ak7375_of_table[] = {
 	{ .compatible = "asahi-kasei,ak7345", .data = &ak7345_cdef, },
+	{ .compatible = "asahi-kasei,ak7371", .data = &ak7371_cdef, },
 	{ .compatible = "asahi-kasei,ak7375", .data = &ak7375_cdef, },
 	{ /* sentinel */ }
 };

-- 
2.53.0


