Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272309;
	b=C28w7itp7nVlI/qUrZGGqJJUyKJ/RMnnSIAokv191N3mEmhehshEbMxZox0TgNFpfKoV
	 VhfBTXbKSiAjFfOFMcCBMaxcIGgGQ8+7OMMLNm9K4mBLEc8UhazYPBbQOhcKQ0pWyxUAx
	 BJVO07AySPtCfunqKRNydZNogB82MmfqXP63NTWuOWorpC1ecnjB8AbgqnOaOaipdzASZ
	 BVc4q3buC4cMfcgkxCE7fbeT4jzpS7MprIAAhbk31dQDE/pLWIxBUDxURdg+uhaI7UDkK
	 +DJzslM+/X9Rzn3p8byJRRZdxhUsxfHxoRCih/6MYhxRehYQB5fBJvUyl3mD0n3romg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
	b=xyvtPA8wejCmQL72O11LyIPA8mQa5YAW1EPrh8AbQ8V8N13XMFyh4l4mz6lXwF2twnhl
	 1pubcECugNkPt2QV+KWhQoopa28UblejwK5cTVqbomhCsi8waV90F01vEURnMoY8iMymR
	 Kr1cPW3gSLkGy3yPHY5rdjqEdeQC1z6aSF4Q5IlbRUvVO/QnNY/h58a4Axp/riayP3U3k
	 +YvAK0sX32IEbo3QbGHmudaSuMku0yndTU7W1hIMe5S7ivryrQ+wgApDNE9yEENpsgrJQ
	 rtgcsbPz9gmoK23Cy9Oj59pR0rLKWjOJpqHiba1tcJPGyxiMrj9B2y1Q1L8jRWsi8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PE2VenYl;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB224606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 08:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB224606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PE2VenYl
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef23c94113so2608772f8f.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 00:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798272307; x=1798877107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=PE2VenYlfQoc7Sw+8SlELL5C8rI2n02TAJMtbEoZVzLnFc+4XiS2Wd036jbCVWFOGw
         JkThw+u78n8B5AR+ftb0gtoPU1mYKDKNXZf1vZsbW8ZTPRyBRNvuyrl+lYkcyWkSA0yQ
         1lMRAGXWGLKV9Z9nfQyGy+Wkg9WeNh44562znYmv372y81j2iROZrlnSS5LietP+7dpB
         spu7sk0QWw7BFdOibkUOmdHPMEB8MsFAiRTQH85LLzEA4jCBfp8158/IA8pPKWEsde8L
         IB2AO0veVbZDnr8lcUbKbvFMdzTfXm9MooHQeShH79POFpaSjYAxr2XSOXHlhlhkTyTl
         WZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272307; x=1798877107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Alb9Z0pJHpc32wyZT0YIglbBXmI/Z8oIhi11px0coMc=;
        b=bzs6KP4Wv4fo7+Ab/rsUk4JyqvytietTUVSPu2kNWZOI3PA7o138LcyECRrU6N/64q
         snKwH9rnknmjLY5nAxLTwIG/+Hd3BgWtXnru3N0l5KkHVcnOHM3V6SwZ5fyUbIiB/R+t
         6WLFUXT2YS8wCyf5mouzGKZ4Ls90/hgAkrkRw0TL0SFcVSvhuUU3EyqEKJ9zviKxSXHW
         MOM3yMh1uj4ntFdTLTAmBGPzR+nSDTTwCSe3ck2slVf19Tvt9lwgCsj/v9jSOSPM/JE6
         4rywAOAn2yhptxok2uywshC8r+qSApUBkRY672wGwA0ITlIKZD9WX2vbH5QXhn40s4qp
         O66Q==
X-Forwarded-Encrypted: i=1; AL+hErG461NW1rr3DpXw43DP5qG5R347bAGmaeAB8w8dREmo3QlKO2wR5+twov8yrri4cq0LJZIqqI577prhBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH/nRPqbO122O96VDgwb6pBfKUtFUxVck6YfU8c4fgCcpsdKB+K
	2lbNQQx5aJeXtsm8Av0o4JMZeXqjimvgyr1H2J/cp4TYoR1VTcVdEhE=
X-Gm-Gg: AZFdTZcbSATY+EiqXxLnURdGiBUSyXwwfFDGrZDhMCCSV8rtC3mGUziBXrdwynrVEJV
	R/rzMwYcCTRX5xm6yutvSqahAqdb7cfpcbWTKlX2SkIJ7ax04Bkian7awIh7hoLauLWZ9fVyZKn
	xfpBzhJLMx0N5kozubHhuRPi3VXd+zyGnwTdRXlXqq5Vl+o9KoXnCvzC/Dk5ZMrF6C7IGX8PP8H
	Qdae1XukmPnZUQMxX+aVIy/jQ2Sq5JbNsv2Z3tLGhUb81/dF4l+pFoi/U5eu+Wq7AqL4NegTT2S
	EmC/UMPv0PD30FxZb6rMd9GOJQFj5XO68dLQO4tClOcICPfR4fxXa64OAb9SZnjGFDjr5FER7oX
	7Nx7wW9wmPxfls6QlNwJjAyROiQdZAM2rMANbYaCCR3nEp8N4PoR7VQbriJ4VY2/9G2V98yDdYH
	Pf6Vr2WCKDSZcTFYb2yf/ihc1jPND6VL0/RiXYJhOAd92+SUMD7noCIOorgN1AqGU6RVHGozqAp
	4Q0wCLjP/S05dg6GBWmCHcTAhQJaU2sc0FfnsF8VMMbr9CXv8W5fxr87YJ/3NzloWIRWb/qckw5
	GISqY9eoSefcNjCebSizihobsYoM7oC0BmgPKWtmghny2f+heEAPYDFdUxkjyxAFX0Iu3gEUjBr
	3ophBrw8jUDnmx5bIbNv3753iCC/bJvdofgwPXTRlBW7yhz/O6pg=
X-Received: by 2002:a05:6000:29d2:b0:4f1:4d43:28ee with SMTP id ffacd0b85a97d-4f14d432af5mr9327453f8f.0.1798272307083;
        Sat, 26 Dec 2026 00:05:07 -0800 (PST)
Received: from localhost.localdomain ([151.57.14.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm20892089f8f.43.2026.12.26.00.05.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 00:05:05 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Venkata Atchuta Bheemeswara Sarma Darbha <vdarbha0473@gmail.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Igor Paunovic <royalnet026@gmail.com>
Subject: Re: [PATCH 3/4] media: rkvdec: Add VP9 support for VDPU381 variant
Date: Sat, 26 Dec 2026 09:04:56 +0100
Message-ID: <20261226080458.59986-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
References: <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-0-180fb2d1f10c@gmail.com> <20260726-b4-add-rkvdec2-vp9-vdpu381-v1-3-180fb2d1f10c@gmail.com>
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

Hi Sarma,

As a co-developer of this patch, I run an older version of the code in a
7.4 tree. While working on that I found four things that also apply here.

On 2026-07-26, Venkata Atchuta Bheemeswara Sarma Darbha wrote:
> +	rkvdec_run_preamble(ctx, &run->base);

This drops the error of v4l2_ctrl_request_setup(). If the bit depth
changes while CAPTURE has buffers, the new header is refused, and the
frame is decoded with the previous one. I'll send a fix that makes
rkvdec_run_preamble() return the error, so VP9 could check it too.

> +	if (aligned_width != ctx->decoded_fmt.fmt.pix_mp.width ||
> +	    aligned_height != ctx->decoded_fmt.fmt.pix_mp.height) {

The bit depth needs a check here as well. As it is, a 10-bit header with
NV12 buffers is decoded with the 8-bit stride.

> +		ctx->image_fmt = RKVDEC_IMG_FMT_420_8BIT;

This runs on every S_FMT(OUTPUT). If userspace then sets the same 10-bit
header again, the control framework sees no change and doesn't call
s_ctrl, so CAPTURE stays on NV12. I set V4L2_CTRL_FLAG_EXECUTE_ON_WRITE
on the VP9 frame control for this. Weihong Guan proposed the same flag
for the HEVC RPS controls [1].

> +#define RKVDEC_VP9_MAX_SEGMAP_SIZE 524288

That is enough for 8192 blocks of 64x64. 7680x4320 needs 8160, but
8192x4320 needs 8704, and the format allows up to 65472x65472. Larger
frames should be refused, or the map sized from the format.

I saw the first on a ROCK 5B+ (RK3588). The other three come from reading
the code. My versions of the first three are in [2].

Are you planning a v2? I can test it.

I worked on this with the help of an LLM (Claude), which also ran the
tests on my board.

[1] https://lore.kernel.org/all/20261212013742.1736179-1-weihong.guan@gmail.com/
[2] https://github.com/beryllium-org/linux-beryllium/pull/16

Regards,
Francesco
