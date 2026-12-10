Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941809;
	b=p2k5YNWqn8hvG+xMwb5LeFUUkjOYV7s0QoecGtBoHJDfAZ8Wv0Ubxo5iu8pSQXEjLD5F
	 AMk8DecvOX8hfEB15vENe8bstMlAaaLoBYswyXNpLBUEFIsQLEfRFiME13AhMdE1bJTdF
	 AFLQTXJWbLFTlAzGSRRtW5HvrYUw4j7RKopFLtYpnXP2+V9zQCRa5W4sDwJQdHje/guwG
	 KrZoWlmjTq0lYneWQw1FTg54aIk7BfdIVl5QiXH96whpW8BOzWx7bfzxbc+kkEuXErUuF
	 cquq+Qh4FrVLxVgb0rXYM6G7537000yIWlB/2dx0ed4dx03H9HEQ1U1JaU3CSne9ITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
	b=g+DDP1clmyg+OolzGUusog4lFISPvNX/faoMES9iTD2Auioh3n40TNPhINRo/OEFaCdT
	 XTh4xhwo0+yXZkDbpIFYNx5z8I0+ZOq/HVAgqzdj7Y1h0ijCTPa6ZHUk6yvjIpHTxeljj
	 kMAUI1QHPAeE8M2KI0/bEjM/dUT6WcsVbackSDlV1dh7QyoU3zBExKBQq2Dw/FLQ8cAt0
	 DdMlyhpQOhXDgi7HB/6VZEB9zODXW4GXqeOVHsn/EcRnsTQ7W31l0FUykJ7G/DUYL15wJ
	 P7WA8/zVyRrwsbvzpm+z9jTiHo5H2oEytEb1LPp3b5pczF/M7LvzRzSdSyS+L2ulv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB496606A329
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB496606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ceEZbMv0
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2626815e9.2
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941807; x=1797546607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=ceEZbMv0/pnHS0tWqE9rryLC3gJqTZZdcR6UgHMESPFiDKMAM4cmDUfq5iV6ipuiWz
         2mJeBxuuPupczMboTh1H0KOYNOPu3I6CsdHJazuosf/0/HSIA9husaoSB2XM0TFUrlSV
         84JVgbFDzvmYqGLOybiIxhFFhL13gMHTI/2YSgXAsw8ea5pcd3lISFf/gMwS5LpNTZgm
         y1ZzK80LxsBg+pqUG2WsEESVxLty7lL/2yGf1/PqX+ygA0imeX40o9tJod9FFvqFEw2R
         gzryaorI0JOH+2FxhW7j7e0wm4/wutBABoBPUzQr1zo2bG0IbDpbqRSERz74xvXIGW8m
         i9Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941807; x=1797546607;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+3qB4hPNyaPWeWEY1Yffm7nXmYaUenFDBoN2oY1lJA=;
        b=ETs0v2OmE9zv7Z62T1e/8njrRjl6R9it/8IjCTYiQcE9m6JWY8BmImoujDfCApppQj
         9DYtM0j5yazOvswVGK4LRKENePdr/gBoB7unZ8j12JtPNVqabBJZ/Kf0bLW/5YbIhIqT
         fzd4p2TfwBamPadDEwc0GzSPUnbKXRa8brxqtW8IldHV6OwKHw9SN/dA8XS5IA3v/f91
         Y/UBQ5pMAeZYtlpE5g9eOgAwvCIzCL7+nQCf0MqTgX8Dvy21roTd9wFX6Yz2UNcPqX1x
         en1P0HubCtxoxeWyt9QV5NU0kepBZ+bmQgDvaj3mI8A+YSPiNVCGG4tx5J3MPsMafhXT
         4Z/g==
X-Gm-Message-State: APuU4Z/KC/SGluQUXtX7Pico2jzzf+YAjP9KZJT4F/ojyocoOb77mMWX
	/loy1mBHZW2getRB8Ey2rt/xTiIGrWrQcK/KdfFKX0VPpa+B7K1Ahpg7coz9UPx/SxM=
X-Gm-Gg: AZFdTZeTqkcMC5dmKfhxn05Jok17Fnaxi4dabHyx0eq/K2sOe3zvGGFey32HDqrTz/9
	NsVqG2bNINbLoCUrtEamqcqWkuCI2OPdd9o41I2kJfnshM9sJnPwdKX2zS/7f49bWLcSy/MLyDw
	CL2INCJEgoGXm3bcyDvkEas33Z0qYwFU1SjaNITYFGgDojGgGgfZWAgBb1GHxVzttBB+8VJ46iR
	BpWOjhBu8/y+NjYGDnS6uVUBiAu5zJVN8MsBNdXeJldv37fL/OhY9jNn/PTYbPGWWy8cjAy/U2M
	H9da8JLuPJDQaab9M8Gi62Lkrmk9LPOILf57KL8Lv7Vus3i1rR3WI6crTCl+p8t9yp02Hxjea2d
	wPGDFtc/T82mPRaEV5FCsOGrj5HCiioO8SraYmRwSmI5jN2gD5C2yYtiJ2ccys2FiOeeTXFHNnN
	VkElg++SyXyDcKGYAXINA3su0UtgNA5n6mHlHcQguQZqPYesyamV3c42Q4Rr9Ll3sxxiONHzUeM
	YxYSfw6KkB+ZEpaDXIRDcvq24V68hzLGlTPfzN6X6IqC0msyahwuN/gSkWIlwpNRz2MQp79kqEt
	qT1/uMrn6atqV1svVaVMGUXx/QkZBbR2PvdKkdYB
X-Received: by 2002:a05:600c:3ba4:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc27a4ef4bmr13476825e9.32.1796941807313;
        Thu, 10 Dec 2026 14:30:07 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm5663695e9.2.2026.12.10.14.30.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:30:06 -0800 (PST)
Message-ID: <426be33d-c6b4-4293-99fa-7958c3ae2fba@linaro.org>
Date: Thu, 10 Dec 2026 22:30:06 +0000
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
Subject: Re: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> The CSID publishes what it knows about a frame start and leaves a
> consumer to read it whenever it next needs it. That is too late. By the
> time the VFE handles a buffer done, the published state may already
> describe a later frame, so neither the timestamp nor the sequence number
> can be attributed to the buffer the VFE is completing. With two frames
> in flight,
> 
>    SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2
> 
> BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
> carrying the same timestamp and the same sequence number.
> 
> Add an optional callback, invoked from the CSID interrupt handler once
> the SOF state describes the frame that just started, so a consumer can
> act while that frame is still the one being captured. Nobody registers
> one yet.
> 
> Signed-off-by: Loic Poulain<loic.poulain@oss.qualcomm.com>

Not so sure about this one myself, feels like putting the cart before 
the horse wrt stats/params and syncing but.. hmm, will get back to this.

---
bod
