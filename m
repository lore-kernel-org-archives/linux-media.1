Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941489;
	b=qY5Blmqx3v7/OnvVgOvxNxhFgRrMqtlH+t8BIdTlv4A8q9SVRxX2Xyul70tSNk597f7j
	 6JdZ18g0o2wGBmO1LjcJJzWfJ7sFUxzVP/4B9ULSAHGnhPBme44+hhC93avQs4oT3lf8r
	 4+Xds7yz3Yb/jMTO4dyLWhVGcc+G1BIerRkBGA2QIuNYpU1V8HAC7+85KTuEjILf9kfsq
	 Qv9TLLqABCdkUcmOvIJ+jCwm0IBs2lptapqUiGLnK0pqB2WMjeoh4dBpxSGQgD2pNRxaY
	 5IMiHyfuuDkkE4IluUOvvhSznwa0yoezBoNvDUu6oM+4uj+zBqiFORLRpkkdlk+rsNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
	b=2WvI/wwqE5rLX7mF22E/vWvLRonviHcHWHzmgh2Hkcchylt1PkdE2N9PGhhEkd+jV2zx
	 Y/UaB2+szaKq3AC6JzE293OJS8pbaz5dVeXekIQw5+ZEm94fpF+XOSlz5UNe/NDeBNh5f
	 6VMpKjXkOsGPt0jeuXezwrdI1Xdd0uaKS5nlN2SZadRn1ChiI7ydt/hfStg3VJ0EhQHT2
	 UWtTOfaJt01GG2IqLkonm3Jm6pnx3ng/d8ubuiWh8AkST4nUo8gZt9xhvl5oMJsNOjvsS
	 sxbOoeOMuGGjoqptUSLMgfyAm6I42zlRUdOLG6OeeMIjUWDC0dc/oeCmdqVQQKql1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BB7D606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BB7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oo9Q4UIp
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc20334795so983685e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941487; x=1797546287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=oo9Q4UIpPiynWMrJvVXfBvCcqIx8HenSl6cDCC4jwVWRmmZe3o7YAUgfB9bGazdP2D
         nOf+07CiAUgIcVPrM4+hRMe9Ly9xHkgCA4nhg9qobWsHBFDt438YjJwdtaMAYx/jIfsm
         DfNfBt2gPKu3nFojLGOXl1WYZU4Knxk2VZLw49ozg2oN4ox3ZIA0nKGOVAMliRPczvv/
         X13rVZbwKbsKGKC0udxVuWvQvgp6Luk0vajXiKI7TEawUjDrRFkIWDl887oIQxbwTX9q
         +mF5EhapP7J36R/jlVfts6jZzvqPp0nPPKNFDVGZjBNvuOuPpz3ir/2HMsAdLO1cJi6I
         q3Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941487; x=1797546287;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzWQ3RR6SRr+3Pldcrfg1VhXy7pv40Kjs1QsA2A1dUY=;
        b=1nifUvfsLN+40Z6HCFOUzKzwqtCZCgYWtI6NNRMYqs4wtyqAh0MCJ5AUT6xEC78PSM
         tSLPGuzpQ7ZeE+MxWXcabRuc2OVUQb+svkTLSCnfAhdIX/ZlAYGpp3kKwXCFExzJ+IIG
         gyJ0TGRM6UgfEcY1M6cpJlkgBfmaEn7pcRCLUoQxJy7S/DoIebvFbudLtufoiX4LvWEG
         gbxMdH+U2FLDIMc3qAsM6GSW7UJLGrJ8NWntx6IfugsfOPxUVTtrjXVRtnfWjHLEmmSD
         oMcRxORlCuiCNC7rtrCGwcEq6fDGJgpwMG6lzFZe3sR/0l2xCplre3/dKwRyk3n5I66Y
         1c8g==
X-Gm-Message-State: APuU4Z/ZfVdXWTIcRTP0nVIZDFfni5BG/yMGt/POl4LC6gWGDHysMty9
	cUGiAWJpKbCqGGoBzB57tZh2Vwq4JpmoZ2px94Udk4Y4Rr/c+3sRu4r6+b6Qf5t71Js=
X-Gm-Gg: AZFdTZcKg6ZCJVo1F9c28RtcoksUBc2AszLa2xIrCjla2q+eIkKZIGD7Gw9KbHgN/k2
	Di522x1lNwpRcv+vM4d12MeR4AbE0/flvFToP++Zncl6/j6TZGlvVS5TgK2uh8a+GwZrwgpqajR
	YM6pO2pBCXxl2C75KtFcbeoDHqLv1BJ4AAVN76JshUTI6xmyB5XrCclcdtjAjFOXVzvDxoj1ZZN
	0f9zRNhQhs4ytNCCHU12LdiVuHT0RJ6mbjevT+lLCkdVQvdXCmBWfAag3S+OUyuf4e29qUbUOfG
	aTbyV8xsQEFT08GnnoeJr6AxRG2yezK1U/O7zd23xa4NbxscJyQyJm5P8W+RlHdS71YGTjKK2xr
	2Q1CLHcmCw9af170wxLyjmsgvJo09P/DFw559aRhzla6Jgbz+QUqGAT9njKlLmXdO4mPEQytEm/
	rXsEKoT8Yi3DVOi2VyP4ZFJ/khqtL24tKRH2PXSSLeOMwvw7b5mBf8j1Dpara5a7QTg9FBG+7te
	4yovZ358zfgANvS811Qmv6RALTcMa0/GZHEFeOIt5VF+64Dmsvyqk8iELH4EHT/8ev+KqsN5mt3
	vru9fedGLzXxu1trgIIYsDN73uBHslz+meFxcDcF
X-Received: by 2002:a05:600c:6995:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc27a450b5mr12502415e9.7.1796941487576;
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm1213197f8f.16.2026.12.10.14.24.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:24:47 -0800 (PST)
Message-ID: <27a8580c-99f8-418b-ab60-190f2e64706f@linaro.org>
Date: Thu, 10 Dec 2026 22:24:46 +0000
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
Subject: Re: [PATCH v4 07/14] media: qcom: camss: csid-gen3: Report the
 hardware SOF timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-7-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID latches the ARM architected counter into TIMESTAMP_CURR0/1_SOF
> on every start of frame. Implement the sof_ts operation so that the
> value is used for the frame sync event and the buffer timestamp, instead
> of the time at which the interrupt happened to be serviced.
> 
> The register pair is latched, not free running, so the two halves belong
> to the same SOF whatever the read order.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
