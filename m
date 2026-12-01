Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122982;
	b=X9ggZxGj97vF0WvsAM6PEPL2qaM5IYbqGE+Jd+KjwveKdRNliHiamzHsldkO7kvZa5oL
	 sTxmy+f3kkMumJS6ZY9oYu5KPDbLVd2izARIpL9+SwAgax3vKFRN1u31wQoAcODGhVrNU
	 GbhlarOdpsHofoK8m84SgpWgQybLimLaWoL9iVYXrrRkxIAgVeZSqYnRtArcICBLvcgdf
	 cHz6tOY+j95y6aSAI+kJOMRNOVZfaH00yBuPcWTVOmojfib4JK7o8EnkffJBrpx4PC0ob
	 nxwSlpDv8tSV+QytjeWMhk/KzdxFMop/MBEibbXFU76QwmgXcpYSDSLKc6qruW7r08A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122982;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Mn0BVCJqSi1T/8z+BSg3NCjDcaLROMHsG7oJy2qIm4A=;
	b=lgKk1mtkTxuIW/Xy/3GA7Xp8Y2v1drQjzSCQPSi9iMvHpLiz2VkrsIgyZQHvSgRBmTnJ
	 dwTiOgya02Uuqzhbx/R9/jh2F8mahI0TA1xk304h3cdxQQNE8fFn/UENK3wkq2eZWD5dU
	 VALWnMPAmoB35NIT7Ksg+nOJ2xURKlKGogzODHAg6Tr74AnR0WGLDDxWbaUQjX5ixFT2E
	 J7bJhvB8IjfSs0OvuNVQgVDsg1PPvUEzqPKO1281bELG3lq2BC2+A7yTAh+m67ToP8PbT
	 yQacLm/umUiharCZL7QtLy8LM9W8aVAp2ElwAToZl6jh/JuD6MJNPAgfuvdC2vZnuDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6wwfJd4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AAA606A329;
	Tue,  1 Dec 2026 11:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6wwfJd4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796122981;
	b=rnOyJOpiMZmkgLF6gBO6K2BVsOxhgxxFOrvanR2Gd0G9HA7TsRxNKJ03XGpkXDK4MHns
	 B2cHCntcM3g6DtT06PfspXvX22zkheOTR0BECzOMLeUGyu847Kh6S832IYpjFWx1NJG+l
	 sWIkWvmuafoytuYU6uLgp6IrmZLeYESUrqb+m04nSZ3ZKGCbi7QXLUVvoZBhxAC5z16nn
	 QQNtaDRmjgXsJN5YfSm6yMlzt/kj8jK1C+S7S+T/sil9s9/aN8edc7PYxSLbqcBAOSUkb
	 CDSm1Pa5QaghFNTM1TPv6GqmhRVb5T7PlcsBipK8ACyukRhD3hPW/IGo27MSOj6eliw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122981;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mn0BVCJqSi1T/8z+BSg3NCjDcaLROMHsG7oJy2qIm4A=;
	b=2nkvZHewmqwCusVVYZW/6AviBBBOlDkbE7i1bGOdNCVFqa3XcmW7TG03YYAQFTbfheV3
	 /sUS+8ErF9zt4dueK81r8rzVj1HZ7y+0FVAFG9Y8aknF5KCVt3aMIR2UT9bzfuiRq2CpD
	 oKehs0VULSH707j0Iev2eoZ3y/USyxVMX7aYpHa+5YmZdmtx4lTtAM5VAR/tOisOs8vS3
	 DadafbnxDCCc54JgW4M8JR5g0UnZpBUtLoqYVwsxrGucBKj33sJb/ZUbojYElBuzOH7Mc
	 bvvJuJXrlzumo8jdcZl/6yqEzwJCQ3yO9qQeHf2Lw/KUwJlJufur3F1fbx5/F/ltRpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF20F1F00893;
	Tue,  1 Dec 2026 11:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122981;
	bh=Mn0BVCJqSi1T/8z+BSg3NCjDcaLROMHsG7oJy2qIm4A=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h6wwfJd47HOXdKjhE4+4+vWZ+edlG31yHwo8y8DijvCuNulZMapK6BvdADcBZ5kcS
	 SUlqhYaHK2I1A8/vfQGaSo+yzUzKtNJwCcGfuhxAew3WBG6G1nl4F18gNYoU6F0XXL
	 hKROp7pKTmCDcHypKHnKJIrx+Fl/vbbaB+1HbWsuTIXDGW8G3aRpD3uCcjnrLmt0wk
	 7b1iUa6umy1ZKkRKXhKFDzhd8Nbf8kc5YjcehiaKv8IBvbgGrDDPilVV58M4QKp95z
	 rB/HqELBmoqFAwu/lEWqeqTjt+V7CjqUbwn45NGnvAIlO/6XMcOiJpbXAJ2hCq3XYH
	 OVcTwwiuseAyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4E75A4ED1C;
	Tue,  1 Dec 2026 11:03:00 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] media: rkvdec: vdpu381: compress the co-located
 motion vectors
Date: Tue, 01 Dec 2026 11:02:58 +0000
Message-Id: <20261201-rkvdec-colmv-v2-0-8ba3e18eab46@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBAFf4Xs2Zq2tKKc/A/DAcoCq5SaFhsN4
 d+lePY4ybx5CwT0hAHKbAGPkQK5aQN5yMAM9dQjo3ZjkFyehBCc+Uds0TDjRhuZ0prrwjT5pVC
 wTZ4eO3rvuVv14/Bq7mjm1EjGQGF2/rP/RZG8P+koGGdcyOassFZ5V1x7W9N4NM5Cta7rFw52Y
 me6AAAA
X-Change-ID: 20261110-rkvdec-colmv-455057cb3974
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796122979; l=1629;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=GcdhPxODuxePzDTUIghK8qQQP5t+O27CWdR+L8XePRo=;
 b=6GfWbg7cSuyu0fxZkP9zXKti73ff98/wXabmiXHKWdSmUWy6Y68SKJv04pR1WIq9yEIBoeZFS
 ZU9/xVoM2s9CfiA7wPt4aTz3nJXU7Arpxu93oCZP8oVgu9uToD3nhFs
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com

The VDPU381 can store the co-located motion vectors of a frame
compressed. The Rockchip MPP does so for frame-only H.264 and for HEVC;
mainline never does. The H.264 worst case needs twice the space reserved
today: 8.3 MB instead of 4.1 MB per 4K CAPTURE buffer.

Patch 1 enables it for H.264 and reserves the worst case.
Patch 2 enables it for HEVC.

Tested on an Orange Pi 5 (RK3588S), GStreamer into fakevideosink, 240
frames, compression off -> on: H.264 4K 65.4 -> 68.4 fps, 1080p 214 ->
234 fps, HEVC 4K 98.6-102.8 -> 104.6 fps. The frame checksums are the
same off and on and match FFmpeg's software decoders. Fluster is
unchanged (JCT-VC-HEVC_V1 146/147, JVT-AVC_V1 129/135, JVT-FR-EXT 65/69).

Developed with Claude (Anthropic), which wrote the code and the commit
messages; I reviewed and tested every change.

Changes in v2:
- Shorter messages and comments. No functional change.
- Link to v1: https://lore.kernel.org/r/20261110-rkvdec-colmv-v1-0-012b84ea43f7@gmail.com

---
Arun Iyengar (2):
      media: rkvdec: vdpu381: Compress the co-located motion vectors of H.264
      media: rkvdec: vdpu381: Compress the co-located motion vectors of HEVC

 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-h264.c |  2 ++
 drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu381-hevc.c |  2 ++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c              | 12 +++++++++++-
 3 files changed, 15 insertions(+), 1 deletion(-)
---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261110-rkvdec-colmv-455057cb3974

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


