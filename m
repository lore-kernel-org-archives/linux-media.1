Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041814;
	b=vsIzp/4ZEf9NUL+lj5rK6cHwqkSvIaop8aBXqUNfQCcHJmFLoPi0R0leht5SLSliYo2a
	 WmeW9wTMPRzkTnLZyoo1zI8+S2iwkcFc17Ls9RqW5R/NnlOrM5rPrO+H47giY1j3zzWSP
	 Z88UFc0M3zUJYA+yKqeEx3e9kRlWsaNZ7twlO9hIqj8KT3m6Slak94xnEeEMjOPfA8oDh
	 jMVgH55bDimIixyADbyy+fbYA7qfwykiAhXeGz8C0UayX+P8+TVy/RFQ5x+NIiLMemD7h
	 d09KODTk1y3r8pExf2fohpie/xX25OkpajdpDHaswgrVOsktw6DDE7O9FrnCknwYMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041814;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nn4wzI+D4hTPeBSyRCnFzgK+ji7UEbtE6LNyELjo/iI=;
	b=NEH7THQArlwIhtlst16c534rpMNVzVVY9fcLCoZV1Gh8Z+sYK+/2JJRDfZdD/0JaBdpP
	 glkpu/Lf5Y2TAwGv7aRmSSDkyNodeeUlgHhXiK47KBlNqePdYAEqDdnITekEQF8j5C0XA
	 PGpQZRYenMSTSegCFVjqOfpxOFESYWevn30L4kxXyxzCwoBViTzS45gZMwGkjA6EUUZhU
	 nvfe6mC3pt6zIqZjquakQYLwbjoZvjwaz3lCmHaTGKSlQ+sDSb/HJ9+hlU++ZeVQr3WBj
	 KgEZDwPlhNXcdAqkVlL2ykTLc0FFSF1GI89AHcorAIQqVRfoze9GwElY8m6vh2mRV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZN5jXMxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A736606A32E;
	Mon, 30 Nov 2026 12:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZN5jXMxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6508B1F00896;
	Mon, 30 Nov 2026 12:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041813;
	bh=nn4wzI+D4hTPeBSyRCnFzgK+ji7UEbtE6LNyELjo/iI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZN5jXMxhRkQby+r1JspTq7OhaplxuMF33xYTppz141zWBjIpXZwMCqjw9GCjITmfc
	 ILxUicFdDso/Hc5Kj/Fbd1EmYWT51Q2e7UjcqrSprsUwdrxoWbQ6Jwu2bHeaUNXH1u
	 Gan7GGT6sd7kJe57TQdH88tebk1yCINRX86CFpT6bv9w+rJCU6mXF1rM6I7Asrc+lc
	 FJb8jfdIoF4d7i4wzcDejuAtQ5M+iC7Hy9EbG7kA2UUNxOC1cQ+yfsHy2lUuXTJNIM
	 RBM3T7qxNdQIe/iUykoOV+Eyfyrb/Ce3295PjlvL9+ax9XDlO7c7AaljcEBD/2h/aa
	 RLcX3n/9nGWjg==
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
Subject: Re: [PATCH v2 3/3] media: qcom: iris: venc: reject encoder crop
 rectangles larger than the source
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
In-Reply-To: <20261117-iris-fixes-v2-3-0b21201ab137@oss.qualcomm.com>
References: <20261117-iris-fixes-v2-0-0b21201ab137@oss.qualcomm.com>
 <20261117-iris-fixes-v2-3-0b21201ab137@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:30:09 +0000
Message-Id: <179604180937.1329975.12935689655746250118.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374; i=bod@kernel.org;
 h=from:subject:message-id; bh=Q2Zo8Lmeack51OfV/UQTOQdiVTyPtni2dxxL8yVAcHo=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDWxRKjdbxty+Ac/YJQv7G6AnkJl/lRDVVawkW
 Yfj3TSheLWJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw1sUQAKCRAicTuzoY3I
 Osk+D/42WNvhb4NpZ1HHorz0NUyq8hom/13kTN1l014SbG1Q8bOwK8dV3w8sLdUWVuSVAnXdM5z
 qxyufx0XvAtvuSSVBIYI+kdeMbQh620CtizTJMmyEhicgC0TON6R1Y44TepXTakwLAQRYPXfYSS
 S5RmtU8bal9rl/nMogFuN3PIsGHgUoFcsRvFqjcheHnlF16/0HaR8ZxpBgF6AUrY09u+gjjEQDs
 IcgFPxvGvxA6+mqCYmlInNrbCCHWCv1Ov0fUSSPzGwhlAA85paPpjdn5WnpFCAFW+focL+Z9vmG
 eAmzy79v0cg6tfQm/NCOPGJi+iNrWA2kLY8NhUg0ibSRxuVLiWCjONpT8qlMsfVA3MKVbU5JPIY
 f3cEiSjbotVYOb79cYjpqCO7Fo2hhZcgAxMLTYT9Wo4iJZMqBZvP9WkZxLsO4umOiZxwOPJr7SR
 GEXD9BJj2awCvqfyGKR+mj0A2RXQFEWMVH+BBUgNl4ZujWTXnY++rsAft6/8L6ZLFccEz46y16K
 gs24PtyBe2tWiqEo4TkZfR4Gy90x8Bm2l2gFhxBXlQ5fIAAgs7rLORV/q0HkIbs3bCMQL+edmlY
 MLnKSuQMafag48VbBJAsgV5SEs8lTrMqrsGITaVHkBXkNvZptNg3C81RztJd3+uORSG8nukPZZZ
 ksQPnjNpWUW1iWw==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-17 11:46 +0100, Loic Poulain wrote:
> iris_venc_s_selection() bounded the V4L2_SEL_TGT_CROP rectangle by
> inst->fmt_src, the padded buffer geometry, instead of the visible
> resolution in enc_raw_width and enc_raw_height. fmt_src is rounded up, so
> userspace could set a crop larger than the frame it submits.
> 
> iris_hfi_gen2_set_crop_offsets() then underflows
> 
> 	bottom_offset = inst->enc_raw_height - inst->crop.height;
> 
> and the encode fails silently. All ioctls succeed and the EOS event is
> delivered, but the encoder produces no data and nothing is logged.
> 
> Bound the rectangle by enc_raw_* instead.
> 
>   v4l2-ctl -d /dev/video1 \
>       --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
>       --set-selection-output=target=crop,width=1280,height=730 \
>       --stream-mmap --stream-out-mmap --stream-count=30 \
>       --stream-to=out.h264
> 
> Before, 1280x730 is accepted because fmt_src is 1280x736, and out.h264 is
> 0 bytes. After:
> 
>   VIDIOC_S_SELECTION: failed: Invalid argument
> 
> Rectangles within the source, like 1280x704 and 640x360, are still
> accepted.
> 
> Fixes: d9967fa37ca9 ("media: qcom: iris: Improve format alignment for encoder")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

