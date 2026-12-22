Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958751;
	b=XDg2UKZRgabWiqP5+1+Y+bJDo1vO/z/tRqBxsVZINPjNBkUX14PNpP6Gcs7ak6IE9+/O
	 DVRfgP11dCsm5XDC/lm+QeAA7cijrUSwX1EF2oTbqznGhBpKB+6t5rB24b/d90qb2U6iX
	 x7WDMgFzxxRkYpUfXsu8N+E43CmD4vG8IS81Y9Hd6xSEVP+cgxH8Ug5/Oy4VONNYfZzha
	 SYF3HUsQS5s+U/fJsYc7VJ3eAHusS4cl3Gtpob5hH1ybyMFWTyrCQiXxWM0hAxwa7rNkk
	 +mZ8DA/8TiefLDos2W2LAjxeQkNhcARjardxQgbAvMVb3ZoaWWgunvxMInhuxksxPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
	b=NKxDYnjrEd9dbYmEc42DqMNqvooWfoqLy5Q0pJciQ1drm0k5uFILab1kVqh2SQ2E3faz
	 1gdjdby9wUTSI4RCnmh330uXplfjAQpcB0F+PuPvhNBAVCFkKIIBohaAu1W52/pbBhLOJ
	 wSa94S1EvHH5utGj0w3v/knsT5sMJEQYeR6YvZXtjdYJr2zmwlCyxXcUVYZEmeePeAcwu
	 UgbcY560949dYq/GZ98ZTHpZA9kMbCxxHKPqt0y82+iMSP4PhxcLaWBkGq9jlcknhndCl
	 LBCg/h+/VOE48tKqenKMQNjAoQEtgpwlwWAtKeDYE+qSzLFOvP4+u+ZrOqmprqwmSXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13671606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 16:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13671606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eHoEJBIB
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so9514005e9.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 08:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797958749; x=1798563549; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=eHoEJBIBBqUocEStW5ZZ/AuwUS9fZF0A+B2/0pEZX3XFKWtkqbFz54ZKNFHIKgHIxh
         x15m0wQ8MuAsfuurDxqpnvFecw0FX9gKfQdl2QSyUQK78+uM+PWCJGxI2gonN4i5QnrW
         K8PXkyN5P5X80ck4FT1H03qiSnjj9FDyRtHuwLjexDKJh5VaOnpsgLQegGktWpOZ2jGJ
         +A3uOzlfySgFGfpnhQhkxEBc6MV87wioYdD0lLTqmC13HvViVk4ce/lkLJFXUcBLWxL1
         l8HuJx6Ms64uETW5Jhvfp9sRqmEQyw/mXAfU3O00j12zReqwAbZr8ylcp1BQmnj9xqzq
         pLVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958749; x=1798563549;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cULXKXiUeHhKxhNhTrx9qeWiGnq8YFfBZoaB3kT+Jhs=;
        b=hPJ/DCnINWOKw+Pn06+fj0ZvwPDG82wOOqLlOe1A6GPgXYdZThn0BjQ7q3drAg/yp7
         9+Gy3lc4J3VSFw5q3mAJXbgPzstOvEGjxzBKwUvr05kAtSokegMjYvbCU0/A5b4YuNko
         o+EKz4IsJWIfdlI40SUiweorVJ6Vi3iyxgcyxN6CYr572f44RYL7Ily4vAurZD7oPvwU
         lKyhwSnLOJ30qGsRE1dDcXPpsYSKI0YOfI0S2V4CgT9YecjZj34fzBpHfJQ5Obaedzc8
         ep1QOsnl1yr9N2e+wU0ry2U3IntbQN++ElCo5P89NR05cKKCJ5/iJOgeMOkEMKatervh
         2Eww==
X-Forwarded-Encrypted: i=1; AL+hErGUM1G3Sh5orA2WBH5UC/6R+yLZjM6cNGRbYZamrIKzqqmhtLpjSaaHdJ7PqMIkmKpOJK4axYRnodZUFQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uElB7Nx/vr33TvKPTMHVVcoGMXBIXwjcU/Vy6hyC/k5i44myNMa
	U8niinJjd4UeHd0gtMP3BG2PM+of+a03Z0rRu0ZkllzcUT8a7UZiBmFiCrlexl+J+7g=
X-Gm-Gg: AZFdTZeTogC2nB715q+Y91q2S0olnK4srzBZ5glUKS+Dz6r5L9HBIHLKrgYANHmLa53
	F80u/pQs3Ezc+23jZ65XzYKttUujnc8tmX3le+tIgWelkGWeJJHSe0aCHCL1CbKnc/fkWUayWK9
	PdszR5mf0coAol8Et1oir4XcTV5mUnJZvPtjjrysUmAbVjWnCqHEs44juV1w4lt5NTrHOCbkqmc
	RHQsmhzrRX91jMWognVirecvX37xmJ4DiJk19aN7U2cO2VAL9yQKVlx3ijOsWXQS2ghzjDU257X
	Nt8XcmAZAn8tmrpU/EeI1UWcHFuebZKC40V5EuHeyULqkIU0HPb+Y7Q6WivikeCvHJJKqz6pQ9O
	62jKdnhszz+ZWO3QgUMFpw7ClSnyeQdT6PUBb9EqnoP/AavTP3+ipNqi8CtgFYCOWdSY3wH9uE9
	8mT+tfH9vQDQl/+bj1TDlVM7OUwUiTKSzHfgYXTQ8HXFf+NB58vgUILedi9eCDFo4nIrLI9q/87
	mQqkp62ojBClMqkeLhrWu23pXkLueEowlV0biu6uwsXatrBfQhCzX+ZUJTFbKSJuVr/ngTXeucg
	FI0Pyqu+Y42hWzcVq2kMYGJDn5Lx/sZz0AWH3Isp8vfYGBqrMP8xKnpZLPmOsw==
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bdcf8b9323mr51601755e9.6.1797958749336;
        Tue, 22 Dec 2026 08:59:09 -0800 (PST)
Received: from [192.168.0.163] ([51.37.215.50])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm229193085e9.3.2026.12.22.08.59.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:59:08 -0800 (PST)
Message-ID: <8fc847e2-d48c-463d-abdb-9815774e8952@linaro.org>
Date: Tue, 22 Dec 2026 16:59:07 +0000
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
Subject: Re: [PATCH v2 1/2] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: vijay.tumati@oss.qualcomm.com, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <20261222-fix-camss-height-clamping-v2-0-0cf6d4c118f2@oss.qualcomm.com>
 <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-fix-camss-height-clamping-v2-1-0cf6d4c118f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 13:41, Loic Poulain wrote:
> __video_try_fmt() unconditionally clamps the requested frame height to
> CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
> lines.
> 
> A line-based node can therefore accept a height of up to 8191 lines
> with buffers only sized for 4096 lines. As pix_mp->height is later used
> to program the VFE write master, the hardware can DMA past the end of
> the buffer and corrupt memory.
> 
> Compute the maximum height once, based on the node type, and use it for
> both the height and the sizeimage clamping.
> 
> Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> Cc: stable@vger.kernel.org
> Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
