Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855017;
	b=jhst/gWI7O9SfHz6qddRYitT5VXGQXyO4VYwx2tuSRTnvfqggWtiW0cn6/7+HbXdgCTy
	 atEjRltYP6XSR9IghfCl7AexHHoL+EpBvlFVozKuBOBqLXbIJfiyxhCwJ9UlJtKvgQX0D
	 zGZVBAWeJxS8/GJ9mxbhiw72/cn2KCoxMhsUwOiJDPutRG53Vh6sBKAXYrpAkoXY3Hg+j
	 Jp1GQsTOkm2oA6UV6ScePl3qJAgoucvYPLp/kylmdgEOP93Ut+SJ+aldEsMa+ucoL++Y0
	 qoCrpZez6b8l1jIC6bSOwIG1TZgqlONOAuJ5AWQeBnY76sdgwVw6D7kQiDJRTwH120A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
	b=2P4qoBR0pp90vgb6+ZyNlBb2bU8NB1jCmq9pxPXUzJLJ4Sph03KYjJpsrPssKskYUECc
	 nWTkx+t+z8sPiAjJFlP6q70uDULsM5LA4GIUjuyLO46WzqU0p9vO0QgZCPfCizJGfx2Iz
	 9svtr76KXLLK331id22kL3PAYqmvC7mCX4yZpOGqIEMQUNOQ8p2aLVZQiVL5mC7nxavPk
	 5Z0I2dadTiZOoHBQKZNcZOAyP5v5Q4w41m7tEr+Pn3apf9r926McCGN3zyikQUxr3y7Yk
	 h+ERTdCsQ20cgtirv3GkILYVtyDmEOedBQA3DmIBrTwvphdGzj6o24NV8PxsIRWhS5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC26C606A31A
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 22:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC26C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wNV+ChAt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so11407665e9.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 14:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796855015; x=1797459815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=wNV+ChAt/NZGvbyAoQZJiGPll0lZrljUp0k76Bh1KgE/mLzbyIwSfJWnzPlkuhgpzl
         ZTVZisPXFPbeB+TBGWvZFm0DaogyYeYFigTExDjfcc0Oiz4q0ESimxySM06r8TQFr8HS
         iGnJLDzIj/OujAv8Sm4t3a2N+kdpabRV41MVF34xfQlmEyseSFvvhefHmbVtY1FOL49+
         Oz0yZqOqw70YCoe5IOkp7740A/gQibiJ1A8LX8A8rIITZ33eKrSjHAxkr7ROISSnzdlv
         MnvIeNH8I5B4A9d0WDmovNpU2H0pXXylSD52WLgymeD71W7mPny7jV2k0m37IrPk5NYF
         8jIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855015; x=1797459815;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoaNIffZ2nAcgslwchlR0E2LvcRmGFIXNccZ3/IUV5c=;
        b=eSsabocWeDN8deJB+DxCRJHhqKj8Y7Fy6wPgHoemCB+8qUH5UTha3qemQGGMKJRz6z
         Y97IuVcosYqO1xcgR6nvnkYFwNwj1EUo7FbXaMPJr28KGtbCwNXuKDS6TFIFRGCuPSgK
         yGL0VGp+IsrCp+ptXXmb6qLLF+SLQftNRLiP2KzLldw3IjOfDFXAnVtqhIFpZjKL8LhR
         H6sk/XDEeJq6BLDK7KP06PHXcCLGifq/dslEl3UfX0CWuJylCsP9Jx+dnfALkaupf386
         WldZ0msXV4E9IE7z4S31UHD1QXw1eT0gD6rNhbwpuWmD3/5+uAU9s0mRE38uiNGg77/z
         6bvA==
X-Gm-Message-State: APuU4Z8YebuUE2Eo/eBZihmoTpQ68dPnVKVFFfFp79aqXtrnRk035+XV
	eKKZ/0dvRamawiAaHd+2VO/+n59jZuT7AtrBLXXrpcikgZCKskCOho0iWGJYMpQ1kSY=
X-Gm-Gg: AZFdTZdYx4jg54v+hNxfPvp9cEVBV+J3jahE+0WORSz8fN5nUYDXmaT/S6h7c0Uq378
	0mVUm3oWFe+fOkO8lJ1vrjZc4cN0x2hYlagfMTbIIQ2slF8Ex3QkQytjncnXT5b28HZczbhIhKp
	Q7/X6LtXxmw4tokr8xN6gXg4j9K/axZ8PEg6/ndA5kAwKDI/xebl/OmqqAd2GmrJr4qZA/OP1IX
	MrdgwDDLTIHtKFVUkPQknxF+/qyJsplY6uReW2HWlksNAZsmiPI95z+RyhzyLuQWt5kB8yACOEA
	OW/vW52JXHv8R6yHZoO/c2zEMWz7RrIeUPOa9RUhDBxA/IhnI/aGHZXcjA8HXLEukRheqWeqNl2
	v/3eJYRj3LZlYnfEaPS80nK2BsChtBKxNFLwsSBjZbpInYRT89v8PxB2SxMr+wWDzRcLCRGNQAp
	xKXgdTmJlBbdXtYyQxiYKQSuiu0A80X9OUftkPngfSCUnEtc44bc7i0ckJJMkRiDv+7dWzJMlis
	li3N1TTWBWeQPA9rd8vdra2QHuL8m3S0fOoHbnC7NVjps7kt8s8EI194O+L+cv4cZIEGPlyX7u8
	O/dHAaf8cRrcfsg1txZkxWlaPepZI6Fw0Sllq5FoqA==
X-Received: by 2002:a05:600c:1e22:b0:4bb:e7b4:31e5 with SMTP id 5b1f17b1804b1-4bc0ed3bbfdmr73783975e9.9.1796855014806;
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Received: from [192.168.0.167] ([109.77.105.118])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadaca9sm5716735e9.2.2026.12.09.14.23.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 14:23:34 -0800 (PST)
Message-ID: <cd7d1ec2-79bb-4f1b-bfa7-3490b4f3756d@linaro.org>
Date: Wed, 9 Dec 2026 22:23:32 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
 <-_DfkPJ5NFejYj3Qot4m1VZI8zhsas87Z9dTRc6kkHojOZZZ9cQBsVNeviTnZ5D31cBaxN-zWmGDnS9lx6vDzA==@protonmail.internalid>
 <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 23:09, Dmitry Baryshkov wrote:
> On HFI gen1 the encoder input and output resolutions are set to the
> aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
> after userspace crops it to 720 lines with S_SELECTION: the firmware
> encodes the whole aligned buffer, padding included. Formats whose
> aligned height differs from the output alignment break completely: the
> firmware does not scale up, and with a 720-line QC10C input against a
> 736-line output it returns empty bitstream buffers.
> 
> Pass the cropped frame size, limited to the raw size, as the input
> resolution, and the same size as the output resolution unless scaling
> was requested, as the venus driver does for the same firmware
> interface. The padded layout is already described to the firmware by
> the plane stride and scanlines.
> 
> Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
> Signed-off-by: Dmitry Baryshkov<dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
