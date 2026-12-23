Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025038;
	b=Ea2kIgl+OjNHF3oEFz6w3Wjjh7jR6MnGrWnQuI8f+QrtDLsLELB5KR6+5H0HAGAh3L3R
	 K92CRebcVpSAglfh1q6EqFsYVusc4adXOoZ/8rwO+hPghpJsNIn6zdHYaAHMU/V+PrOLL
	 6FuKXem/oq6v8URE0iZLd4l4oNOmAqb69uXM43wXXO+0FX0ssB/+Fe0OMSJgL2AH+FZxl
	 IwNkw9DlObwEjSIOJIYuEVaT/ahMjLj8nbDwjhw514YZXYpGtGX2nF/e6WJhAPgFPWysZ
	 vXRrML1pnOpn6tx633viuhjtAJrj6kP7KLU8VMVABu7TSUazVJf6N0H/OD+ez1FHblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
	b=Y4oBUyBdhrH/MgO0kRE/eMMoq00tap0j484YevO+kpNMiW1Xf608FFE/6bCQR2JsKJUi
	 G8t5OaesIRjpvhpbXFhrvpK9DDARRU1Fj2zoKsQLjbtGbr3Ms7YcAlgtMmEhsl1/5ieG9
	 mEJGoVclLk+J3oV2S+4n1Te14mkmxpEfnPARnvVQQmPmQL3cS7z+wPnFlHw/H3rLtPiU1
	 RRbXroqPfkRGHujZue/6m8+Cp93Zw7LUbKzW+nfRvuSaLN93mlCVlMH5Fx2t51Dp+bbDR
	 JlAyzMYFovMeHeL/NR3opPXbQXu1JZEHLxIiRS3/xd9Afn5jL4l4pi8rPmkONuwUiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7BC606A33D
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7BC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so13210425e9.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=NfPugMZujkD/dlSsJcDRz1awVsW2gTMSRvxF3boRcoYQPxp41nANC/ySCruhmi9+bM
         zPVh/loMPN5WWvXclmyHHZQEZzaQpSCxe/6CYGwv1d6XczE++ke80HCor9ARozwspL/P
         RzkA5lTkKoRoqKRbYaa3pluuvubHU283Ot0HOjh3NHuFXjPvUXk9MFLOK3xKAoyEALTr
         B5Zkw+L1SJYTUDh5YW/WmdoMBHIhbNPj2I0M816TU3P+IOdrsBedPqxH0yN7YFBmyx+1
         3uqnAC9R7reRF9XrVuOlaNpXOQNAb4iaWBOCBsQchvqi5lIkFW6y/5uLZVQ/XZFVxmxs
         xQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=ecdobXSUoqtvIkUx8yL1WHn49dem7avVUq50cBSSnuSk4VFqiM65+D3RAZHOarRuNp
         CwuJPM3bGeD46hNZTh2FsoJWOHMQ7lbNogwp2hduwRT7DZosJEAoUY3VKJD9gYvOssAw
         C8I8zi8Hp7Lp1apqhIUuPeIN3CghWXubfxCuRUPZla9bNKpQJr9ubdFqr79N4INDe6yU
         0moFZUKQRUymcuHfiUxm7thEw6plToE36ytBn/aYGitOE7/abHSwN1hI0JFO/FdvfcrU
         vlw9LHSvU6ZCj9Qh/Kaikh8miPE3pAh1zcdQvOuFoEoFjRo1cRQmdo6qV8eknosDGewV
         GEig==
X-Gm-Message-State: AB4q+uHnO9ePL/t6XkfYM2/CplyV9hhOIW0h0utepIHatn5cmg74bDzr
	vh0tverK6OoPmgejWS9zQW8x5kqhM7yFuFpabB9A+1GuWo2vu/td434DKH8YIx4OC5Q=
X-Gm-Gg: AZFdTZdZJZMGcuA3YTdhwwoPa2ZrPRhd47QRv5q/FJEPgp98ZWjt1G64DOTp4oYi1Oz
	VxXhu8L7BPUferXYlLYpp4ze6e8okb6l2Z0CSbN9QuWvhhByjOoAwwWKDKo2xmx3H1maF5QZVyw
	wiHtd1WH6y464yv70+8bniHzqMRUa6jJTGRtQjUwJkzyL5fSEYR2t6n1PO8+XjWhS5Sd9AncSoM
	KDlVVNjTrJkjwPAVi2ZLD898axHxRnb/F6jhWa2Yfa+zLzChxfB737d7TXl7zEnerIbliGeUDGW
	icT5U2A+w8uTxF/yOY21NiekAokwFWmPbPxXEST355uvfojuX8NFRfMMz0WN06EcHZpZgM69cSI
	UOhr8vxkN6gnbz1c/iAeTtGbiPV+eZJqwNfDcqlzmbb8vodvj4NCEjogb9Boo2KW+1tuzEuUWx1
	trRi+IHq0rgYG9kOem4i4X8zt2rq0rBjEKbs4/8DDiL6/7kwTwnTHO2pIAwpotO1qaTrlQWpFar
	a9UhnFewVbHkQqdVTBirptEo2NLFbKTGQ0eaABEsP5FNs0P1/4HNXvQnJFLu3tFoYALJ9QZmAxx
	9JMBsOmAcnVW6RV/6HKQnHvL9cUtrDG0HN2TplOYCuu/66o0Yw2DLJoUrF3fTZW9
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr93841265e9.32.1798025036710;
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Received: from [192.168.0.163] ([51.37.213.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm242807135e9.5.2026.12.23.03.23.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Message-ID: <0be5af49-92ec-4baa-afd0-d152a11fbca5@linaro.org>
Date: Wed, 23 Dec 2026 11:23:55 +0000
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
Subject: Re: [PATCH v2 3/4] media: venus: add MSM8937 resources
To: devopenm@proton.me, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <uN3aHCaVpd4EODS4PGJCDwhVYEJw-L3KSkPEv5nB7htLrO1znH2sjPSx8L5URboCP5tgZHy2zYWvIhuJlpJL7g==@protonmail.internalid>
 <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 11:13, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim<devopenm@proton.me>
> 
> Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937 with
> worst-case encoding loads derived as floor(freq / 2316) from downstream
> qcom,profile-enc (cycles-per-mb = 2316), downstream bandwidth tables for
> encode and decode sorted descending with 10-bit columns zeroed (10-bit
> is unsupported on MSM8937), and msm8937_res using HFI_VERSION_3XX, the
> cx OPP power domain, and qcom/venus-3.0/venus.mbn, then register
> qcom,msm8937-venus in venus_dt_match[].
> 
> Signed-off-by: Devon Openheim<devopenm@proton.me>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
