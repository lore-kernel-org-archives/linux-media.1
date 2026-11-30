Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041761;
	b=bqqFYCr7BE8J1KJG/id/92AFpeg1PI11koqj6eXvSjsEvl/s40RjOA1NRbdMUiLpxi7I
	 d7YqcjrkFR8zZJrzTYe9TlhZ+sPzznHxwrMbkGHFdfSKw6oCICWgoN7LSXw92yi95gp4p
	 Z8qS4JV2WImh7S/p3ryItQ81PYTQCALH9UE5EUvpTphVMKwSG+R27gaFqtn+RNJrdSjmI
	 ZoyIeJTo3e0Sd7m6VlbXzlnCbfYYUSkVIgwtl873sNxRPwOQK0/NMWe9ym6jDtWqoT0MA
	 nXTrxHJbjvJZ0Ns5jDBYFVKM5jbSmE5M3PBl0/3s1bog8IvaKZfN9c9WxNKFQRpdJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041761;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BYN83Wq7hPHpjXw539uz+zt2HEqXlPyw9lWJvRYAxrY=;
	b=XKnLbpjCxeWXAJz6BY84HuorFiQ+HHVywta82ItEEmbMudKdIE0yWw20CK9xmSSC0gIs
	 ehH+/m0mLyVRW1BZW/E8OhAJAe1paOff7xYQrJvQqaNzdaYA1SOPnUZhsI0P52svBrI5k
	 TG0UJ1IXTWDiW/h7UWgQzG0FWCjPHjHi3rge3HlXSXqmbMDO8lwY4R3i6nofd6Hc7y84w
	 BuVwd9dqMxv2Ku88lEx816XwIDOPBCrarA484Bl6nUGlGNorqaaQKMHcGgWgK12EoLZbJ
	 iH8hTWz5dCMqaXpZuSgotnp2DTBoVgf9/+ii8q9EEAH69jWlIivCvxjv4aVrA1uvWuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GW0DX8qA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9302E606A31C;
	Mon, 30 Nov 2026 12:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GW0DX8qA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1034C1F00919;
	Mon, 30 Nov 2026 12:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041760;
	bh=BYN83Wq7hPHpjXw539uz+zt2HEqXlPyw9lWJvRYAxrY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GW0DX8qA8jUXDDvCVmHswX2D2UJVI4hKp5/S46I9wxmjYwRaI7wYZRBaPu4cCYn7w
	 rU49tAhK6EljamDXkrfbSRuDOu7ftgZhuYuYJb0fUmerN1rna4stHO2nkZ5OyLtbxy
	 IFbwTCFktoKfkBRZ8k2WEPVwtkxN7gpWvcGn7h+eVKWbpB9MB2WRFa1sQ0v2WESTYp
	 8DG/4KxkHAdWhenImzHUdzFWhsy5b8WZDrhNWqkIfpGNlD34FRMQrFm5bM7USavZWv
	 tltRvtY56eK33uQjIyhqN/t7qsKbUayOmFkCtghnBFxDOO4WWIw9Bl95tXAWcReCPR
	 XFlackenmD2OA==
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
Subject: Re: [PATCH v2 2/3] media: qcom: iris: venc: detect scaling against
 the visible resolution
From: bod@kernel.org
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Wangao Wang <wangao.wang@oss.qualcomm.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261117-iris-fixes-v2-2-0b21201ab137@oss.qualcomm.com>
References: <20261117-iris-fixes-v2-0-0b21201ab137@oss.qualcomm.com>
 <20261117-iris-fixes-v2-2-0b21201ab137@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:29:15 +0000
Message-Id: <179604175599.1329975.6250887736707032540.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1179; i=bod@kernel.org;
 h=from:subject:message-id; bh=aGgAYieF0ohjsAoxdD60DsVcpg8AwKQh3FYBSNTiR0c=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDWwcmhUrbEeyUDQbDiIIRyudzH8NOCy7SLvMB
 C/DR8r+0yWJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw1sHAAKCRAicTuzoY3I
 OtpqD/9EojVWT3KQlGjUeweZWH32PZU5TvWl3jbZu6b1tFG/qtv5Upijcpts0UzAvNFZNayR+Nh
 6ZeGpNOF9N2ReW03r6wD2pERDL4g0nmrkqM5VK4yo5qU3gkjSBxOj2/tz6GCJ3MlbI3221fn2PK
 nfBH3aw5peTtylL67LCIvryhmH0TI2P7yW3qI8bMnV1W1+kAPxzG4tgd9Kx9/g2Y2u0QNPVJmx/
 VymlfmVYNefg22OuaSIfgaRnkvihRKPZhPUBpDF1yZRHfNlKArx/xoX3sZxT7N0nOuTfagLiy7d
 yo8hANiHu16oqnJZAXGPKUt9A5bx2cYfRCIgkzDRUmMoaYnN5pAG0LpD8kJ4jBM+AXsVjRSUmFf
 mxWfgke2oyvrkp0XPjSR9Zggw5aqS9Dgv93//UQfWjTjV+/XEP/Dz9OMstPhb9jyk2IO2q/qtLB
 zTikd5T9Z+/07KtMnAQN1EJ13ot7MurC2pcHchaUJa0iQbwMQ8AGh20sSfQTwM4ZvxOdg/fKaRh
 QOjfTqqjK+PKgIe8vwIcICxDNEyFTvYWGvvAYbbqFeetUWy4tJJnMqhdjvKkwC7voVEh6BjwL8A
 E9BMYz0RNlaiv0sldIKkwFq3klOoy39sFBGBH7ru6htftOxdn74pwo8GMdOQB+AmBfJ6QJLNtt3
 I45uvPvANUJrcAA==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-17 11:46 +0100, Loic Poulain wrote:
> iris_venc_s_fmt_output() decides whether the session scales by comparing
> the requested coded size against inst->fmt_src, the padded buffer
> geometry, while enc_scale_* is relative to the visible resolution in
> enc_raw_*. A 1280x720 session that sets the same 1280x720 on the CAPTURE
> queue is therefore taken for a 736 -> 720 downscale.
> 
> Compare against enc_raw_* instead. iris_venc_s_fmt_input() has to seed
> fmt_dst from the visible size too, otherwise the internal S_FMT it issues
> on the CAPTURE queue hits the same mismatch. The encoder does not use
> fmt_dst for stride programming.
> 
> Seeding fmt_dst from the visible size also means the codec alignment has
> to be applied on every path and not only when scaling, so that the
> CAPTURE queue keeps reporting the coded size. For 1920x1080 that is 1088,
> and the firmware signals the visible 1080 with SPS frame cropping.
> 
> Fixes: d9967fa37ca9 ("media: qcom: iris: Improve format alignment for encoder")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

