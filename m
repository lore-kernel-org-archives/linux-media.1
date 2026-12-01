Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122982;
	b=4HnnC7/g82ptZVGMl5APzi/6YsMexDaz/WczitOQmYTypq6Zw2Bbd5K3qFYtc1/mlQ9L
	 JIxvFLmKXciXoT5XXf5V+NJ9NkGLABeIDEsDG2bNoxojT1FNaxmDXqeQmrpVCRl+bi7Sd
	 h2BN/Fa1zG5A3KzwAzMKXC9ujEGlk8M85EIkNB5IzrHcsexMuXJpCoyRrzVp5Qi2Yhuec
	 +vMIM1kcYiGAXniwXhCH/C2mYakCpCmMLWuxengXSxcg4uzkenqiQwq5QRF+OhS7/agiE
	 YCz42ss3z3mByUubuniAL+kNoxKBIXbfyvqkuXAvMtL+fRVM3oSjcetERZ0CcMZCUgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122982;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pS7I08KTqb385ZK+YEjLkID3U2/NkZ25e7bhLUC0b+8=;
	b=isYqkQbTi5ZejygZj10gM85DVI+JMTdzn+8AnKyBu1XvF4H9qrQclwL3IdRTUV8AljvR
	 nd9o64eRnbs39ds2MlVERUZ1kDD7d8Or9HGRFBZVzuIDikQZ3bKmZTf8xH4Xw1VKJ6q4Z
	 MQBIxyQTPcsFrd70pA3ao054D04WwASMMhWVjbYvFKnrYknggVvWqr7KBgdP/XQ2JMowP
	 9ixvH9PW15Qz0UlsEBIF+nCy8bWF5DFK/i3Xk3dTjxNhQdlCOCMSpaXGH6U0u1qZ75Nve
	 Rr5Q3QzChh5+ayM93K/CXzDOSsFO5L6HTvEkkofqXUGJ6nZPjDzMPpFhftHsFXaozAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty94UTjX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E4B606A332;
	Tue,  1 Dec 2026 11:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty94UTjX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122982;
	b=gX2C1wMzXZ0RNPIwDB1vGyzRZBcts0jEILa+9PQfen13kN20EcaNEN64/Z1hl4uyaUeW
	 +3nh0knEnNRLP9Qg9TJS/bxF6Z4rH176tl7tP0BiyxQMVlUwkWJysWiYooWA07a/ekSSV
	 uokX6XgP+/XqRPI5k0mJSRBwPylx08BqZV0M3Vpe8bLN8ddvSuwZS+eVSXS1bcTAp8mEK
	 OSvmCIJSd077id1J7jMpM9uMrEm2xbmuTKvi6cssFacgTQRkVO80cwIHnvRO37bbiYXL+
	 6MJ21lrH/GcQpA2mFunneojcB0lT/mImxfdKREd/dBxFyYapxt9k/uy8BgON2oeZo1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122982;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pS7I08KTqb385ZK+YEjLkID3U2/NkZ25e7bhLUC0b+8=;
	b=zEGrUi52BeMomXkOu7Hp8H4I02Jz/UAHQDoeamKuSQyhpq8gdupHTSlB+/2y3jYY9o9j
	 mJrzmJxUbKSRZkq9R47DzHsEYQ58tlW18k6YmJ70tiWYjaJtsu9Ph9nHJ2l8dqpgFL64H
	 gaW0D1ASlb9jEyuUcGNtIZdinTsR472ad6hEOiGL4jEU+z58Si5GAi5nk4JtDRaFH8bgL
	 qL7rCHG6NIIc+6J64/WCvgSJT9sDkthmyo3rqR98ANXdzL5jqferJJZzmbvMQv7yR72x3
	 314ZB/fTfi1/c2W5LOGkJxfPrhVNM3Ps9S2E9HCkpqfFVcthRPPskchHAouJAK6wqhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1C1BD1F00898;
	Tue,  1 Dec 2026 11:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122982;
	bh=pS7I08KTqb385ZK+YEjLkID3U2/NkZ25e7bhLUC0b+8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ty94UTjXeK+agtd9lyw0TdfcLciXgkuIaXxk12nmKztnT9X0buQOljsgDvP/0pfWN
	 TKgDNzevwPESsr1m3/VoHaEbw0UtR3i43Bgj7+pXFIiaa1tWlA6j9sfxBMaqIF65lS
	 PtbOO7JnVKAOs8OG02HzintGlp+W03v+hcsHR6qDaPbRKkeAa3453qqXC9Schh6OB0
	 Hy1+3uwk1/egWh+93D71DAjdjN6QbIZKE/PoMIuJF+tsWAdZeQaB24o7FG1P1wXw7B
	 xiQW3Z9euZkU+jxSlXFtw8pGQ5u5k3QN1A4gRyo3YPNefIFIuuwkxXJE8XtE0rkUXq
	 WJbdt0+o+Gwmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99E0C4ED42;
	Tue,  1 Dec 2026 11:03:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 11:03:00 +0000
Subject: [PATCH v2 2/2] media: rkvdec: vdpu381: Compress the co-located
 motion vectors of HEVC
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
Message-Id: <20261201-rkvdec-colmv-v2-2-8ba3e18eab46@gmail.com>
References: <20261201-rkvdec-colmv-v2-0-8ba3e18eab46@gmail.com>
In-Reply-To: <20261201-rkvdec-colmv-v2-0-8ba3e18eab46@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122980; l=974;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=1SarRPguWP1kaTLusWt/h5KBvyHhxP9oMhVk5ut6MU8=;
 b=LN6xlUcmgdqe2vn6fuukEigk/O70HZa1RSZsmoSFfU1LwhxGbU0ZPOnQJgPR9RmXblSEmxK31
 wmu2sOe42kVCgS2SGY0hAofCu5ZPvjAbmBLRWGnAyId+zKV5j7XwlKb
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Store the co-located motion vectors of HEVC frames compressed, as the
vendor code (MPP, hal_h265d_vdpu34x.c) always does.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
index e1936e87f45b..f2c3138af032 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c
@@ -404,6 +404,8 @@ static void config_registers(struct rkvdec_ctx *ctx,
 	/* Set HEVC mode */
 	regs->common.reg009_dec_mode.dec_mode = VDPU381_MODE_HEVC;
 
+	regs->common.reg012_secondary_en.colmv_compress_en = 1;
+
 	/* Set config */
 	regs->common.reg011_important_en.buf_empty_en = 1;
 	regs->common.reg011_important_en.dec_clkgate_e = 1;

-- 
2.55.0


