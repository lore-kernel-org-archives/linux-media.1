Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940204;
	b=fCWe0exxgtXr+meMiq0LKBT4Ms4AOHGHsfwQ6nlLEZgfvSO1tJwbzNSWqOUw/yrodjVK
	 ooRUG+bNJqfWc0UAWniDAOHeaTzhT8BEWs4TZeTp7wgLvPPMXi/hJekdbu1DUv2i1mzK8
	 z1kxZMOuL8MuQi/R4SEb8/SG4JGMHEAecDLbl+/7Lu1PAwQE011gurOCtg6KclD4r5+QG
	 0Sbbt/Smem/lhNUjGogLE2ovhInfyuK9znlxh5LkMAnnuKf+WXuyp6ufJfDMPlkwqD/Hq
	 2PrtV20jly+/9Xxg5Js92INlYtpeSA+aG8lerRDnUR81fUAB5WOiZ7PVA4N1vuxUvZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
	b=5cHass1FuJwjAlk4DQt2/p//6GiKHYzcTEEk0S4X2IHqht39/XVgJVe1U1AiFDNkR/LC
	 n3zzTemj9sdSzmYmknGhU0fqC7nJhxPcYTTjo/+hg5htKuq9zyA7heX6xrGqxOh71P/eS
	 czx3QcP1JVckFGE7PN2OdijkkoeEG0+d5jp2cNMgnvqhtivtnPRRSXxOWwDktjR9I5Q1N
	 EZTNo5r4tyLKK+qY+LDc/+aiFqxHsoWDsYh0USSxFbAzpQj9Wgc05+CDZAgDwnDnVYLSF
	 0FZVdrCivecUWKwszMaEJeSD3i5aU2zmg/zyXjLYzbd8TqadHTAZxG3XobNWCIkFL3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E4A606A325
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E4A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KpfRHxOK
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so1905205e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796940202; x=1797545002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=KpfRHxOKHpX/SYoAv4f9nEX4CclN1ecfL28oGGseSSw2dUGC6zXvCJuZR4/Ov2Vun2
         CMQj/ZslRA7KasjPEiJ2pk0DiUWITtUqAlYs7lCD5xsW2Mk6wOQKBidjOXPBFzwESFgX
         H/eJuX4qui0s3AKg66Fkd2a/SXUTtZ2LW7dTgBmoWM8q/Jj3yFnLkBPf7TJ6u5H/eepI
         TIdk94Tt7A2eczSTkk/C82bMbALGykwxKWQ2zMWXU4jXH3C2VafWa/l1z/AbwFvEvupt
         YD2t8Nive4L8qwWERKSBUemqxXCeax7gBEPXTNCNuAr2oS32iTmPTEdozYEhG12ZFNFf
         +Dbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796940202; x=1797545002;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=spFDBQPS64f6TH8sg1D+heOmmSPjaDqEd7fXZnE++mY=;
        b=KrOmdWrQBdqN+czKeBmM8OicUUJavVmtb45plj0cg1ECIrPeihtH8hO62CS7SBl1lQ
         NGinl2dBkxH2nu84LlzNSebLas5z551H7Oy+P3RYxdmtx4WpXB2JiCItKFBQW9z4vGGk
         jG81qqMajmd/21TcjSwrrcqya5ZyqJn5THxpRxjSuYnV40ryD+HufJ5gouU5qxuecvC3
         X0r3kVrK6uciY+tq7DDbtSVRLqrKf2h1ncl8Ns6nNaJIHdV4KZt7n9T/5XfGEnSRhNVG
         kItw38//PFbzdrcBSPfLBsL0bZCIVpWChuIl9HI9qpxakEhSbAW1zLdHh9/MLj7T5p0l
         t/rQ==
X-Gm-Message-State: APuU4Z+jfmHuKZMJ9sLYxPl8OiU1NwQHQ+oX1SjEXidGSaA1m/oP3WU3
	LuK9df7Q2uGKQogHvQTbRTz1jhyAqjBSr2Uq+mUSbRg1k0dWPHIEEixjP3xmwLjyJ94=
X-Gm-Gg: AZFdTZf2F3ciWCn0TUg50uOIsYa8yAjVF0E1mjk0D2x1fYC1L5ssMUwAqUSr+EmKA0P
	St5DN46vLh0trkxIdMAZWosU4/k9nRq/GPtENUaJf8PHbdjULSOQMHqUY/dsayHgLYLF0H/LZop
	+6Qb08GF0k3IQslh+9APSD/HaV8OesREqmQRq0EKLuLMf+Ommk0wkmgwQfgl36VyYzH0bhvm6L8
	JxSFPrt7ydltSSBG5vAAgTp4OX2nRa7SkQXti18IoYM+72G0pQgNzpxpv9f70ux88JIrOX4losc
	fT4CKNRor7POMwTwvtGRi8NwJwdIKW0tiWouqRw0eq1A1ipwzFjnVwd/c1gSBAF+uu29Q3IQd1C
	7RAaoeBfEzucxsCaTl1+ewrUgJjMqFYjDaPGtxoo/K9BCOi8jBs6aqlilsjKSSYHckDtikKbwX+
	lFAEB1g2C8Ory1AdEwCnK4BZnL08Udf4TywxHHOLP5KVMBEZFR/BAcGGP5AGGQRCONAg5247xWC
	1iE0oVIMUfjnR13fVxuHLXrM2IryI5n0KB8V1yXU9A7fXxjdMPIN2Dmu5gQnjghIXT1U9xf9fn4
	6WVi0WDwk7i4i16Bxu62MIS/5gTaRd6+kSqsnN74
X-Received: by 2002:a05:600d:112:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc27a40fb3mr7227565e9.33.1796940201823;
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm967876f8f.11.2026.12.10.14.03.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:03:21 -0800 (PST)
Message-ID: <517c9739-832f-4fdd-95d6-b3255a5c33f5@linaro.org>
Date: Thu, 10 Dec 2026 22:03:20 +0000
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
Subject: Re: [PATCH v4 01/14] media: qcom: camss: Add csid pad to port helper
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-1-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> 
> The function to convert a source pad number to its port
> index, and use it in csid_get_sof_seq instead of the inline
> subtraction.
> 
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
