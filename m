Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157542;
	b=VRqmdTL3n08ksR+q/+ImK8kVUENOW3bxCZL99SYXD6THqlFfRB8LKQXnCk+fBuCK14oT
	 m9saf48h/hWQVeYPiOIbq40hXp8VjNCpl2fqZ121M6ImAkb4DRp14rm1i/h6AYefxsuYo
	 T2sFA3pYsavb9rRIril2yQ1ouUm2wbdHviUXgLtSV7Z6IcQymv6m8O04+NX2dmQzIf+8U
	 5frsZiuMxKBsSjXAzKvz4xDPE1Kt8SubY6/zfau1gvCWdFoNbxH2LM7goku10FPphysMc
	 tv1ls2tTQoxLuSPbNUYQjzqnThI8x2wqvzLp8oyvjGRNZvA5bWUrRoq9TJ85qE8nc8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
	b=dX4Hn40IfCcJoqJJnbzv7xQWuig3STztVv30VrXd9qNU3pTHl9EkdKnn5kwablHoNV0E
	 OSJZb8tbZf8nSmOZrhw5EN3+z/ZM62+CXATPfL5fje8QEHpjT1zM/8THpmtuCZvzWsSEq
	 580mYyoRL8ui2WL6NJKgx7njAVyFp1OphNWeEfKEmZ4BGG5sUz7AvIhEiVO99dcmztJv0
	 vvpsqTr5/gLK28SDymvM1gLNm8VtfpvbrzxQwDSLLf98YPo17SVTtUqbb2CEb/WUwNo0f
	 z3XimYaAM5M77JrchdCYNdeQeyKj44VfKdilq8o6UfQxMSGz2jg/QBAHeRam7UFZFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="gCw0Og/7";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83A9606A31D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 10:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gCw0Og/7
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1005633f8f.0
        for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 02:25:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797157540; x=1797762340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=gCw0Og/7wtjIBg0Wa9sK5YmfoQKQkUqnXw6E4ZUF6tKthWxSRth1mxIDkV4nm9b09f
         gdZld7yEtzD0Q0Ure6fRUPuvgl345K2/HRGmXV0GCf7mxo2vyLb4QgJZl+Oo02qzgVgM
         W0khMgEDOOKXoQV1Lxsjw/Eq+uxoCj+p1sfzpbsoOEkLXW5RGLU6quDSnAZx0aBtg6VK
         7N3kx2ZdUOQRS26qbYBTUP0b4xnPaGiaugdGqGBJaFhcGqho4LkFViPx7G21amd+InGk
         ARyM0X35NkMvn+b4C8qz+OdeuKc9ynuhS82jUFWvrNmk0YH5RDb3k+jXsHsvp7OcfCiI
         9R7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157540; x=1797762340;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeXUQnG4eyLiUBdVdmlhMwmMr3ULfZixoa0H6qKspLs=;
        b=Aiuf5HNRJA1lDSsZGhVa6BiAV2vzQ6u1R4cYOxF1sZwT7JCTWY57mb/JQDaD2Jhj6B
         iJ8Y2tUCOjtHkTK6gYtjTZQ1IgIJaM1u3xWTG/iQajjyRqYghV8rl1JqBNUuRw8IxrVR
         ZPEhPDehuuyXUDmfj3H5+9LUKHUP03/+t2Idt3o9hz6ngoM0ZlxW599wIqbrzY6ZRGHH
         eXzdY0n/DGhCyBNMn2TBA0eAocPa+vGs3R3vKnw0hgzyv/x+8p2obC3tlxAPRHf75gAc
         VVkc/leDbgyyYZkTQ7GOGeski9uAZJwjhS/ZWY5h8g4RMzw+PgoYZQKJpQfnzoOxR0K+
         u/mQ==
X-Forwarded-Encrypted: i=1; AL+hErG8xCkBHaPLCq1sCrlpquQH8FskqL8Fb5r/Xmf+iyHfJqef4hUfbHrFKf1DaVPSe2WqKGxo+gW91w7qCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaQKjEDTytLOBCG4n/Bb5qjDXjwG/adsAbtUy7bdaOnwFmoz7Q
	KK9Q1Tlx6+KKHIFDRNOuSPuslvCTsZIdoQbr7hgGorPej/MXKDGzi/dJOH3B3RcccUQ=
X-Gm-Gg: AZFdTZcSjClehgFhk6ZHEVUFqi/6xfWfE4i7lQqnpw5UbS/e/xu/hR+C/uBjgGzrFtD
	gDMLeH4WUR7cNT2UyR8nPG0gYvkHYMPTV0LmVQ7L50PNyi+g+Y9ceVRz3c3SIuMqYKWX9IKf5Q8
	+JcQrlyz6CRbt0eyLivfdtrajSTG/Y1MSgOsSPJdakkh8qKGYL7NzGvSGrVIZWZB1HEJr0jNN5j
	iMPHTmmBX23NWN1grPhH0V8IiPiCYyd5Ql4KV3KaMgq/O+KmI/cCFR5kIHu7RJvj42afvSeKxpM
	nVClw7+m/6gcrbzIi4VgEHcAo94vMindmZGiVS9ixLBoXy79rxET56zMc8jdIZAc+W5APQIbJqx
	6J3N5TQgJwyffue7K62Q2poNiQcfMaCUjnFNpT33AEt1L5DDE/atRCQrvHticUy9eSB8ed6SHkd
	meGQP5TjURgxaWmNM08tp5CFJ7JiqIzCk3tLbF9fYnvaDV/HC5KJT39RZmwQank9LnlIcZBIgpn
	hEn+utxe7KfbuRr41Zfq6GSyM6Q2s7nf+8KAH4ugp5aU+wmdbbT52waVxEj0oXkR7K3cqTP52QR
	LvBrkboaBvHijDkQc32ec2WpZxlFKidYE3hkYg2LOg==
X-Received: by 2002:a5d:5850:0:b0:4a6:4862:28f5 with SMTP id ffacd0b85a97d-4e4e35ef942mr7097100f8f.3.1797157539632;
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Received: from [192.168.0.167] ([109.76.11.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cff1sm2810590f8f.42.2026.12.13.02.25.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 02:25:39 -0800 (PST)
Message-ID: <bdd19646-285f-4bdd-b19f-8cf6d8353a80@linaro.org>
Date: Sun, 13 Dec 2026 10:25:37 +0000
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
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: David Heidelberg <david@ixit.cz>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
 <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
 <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 13/12/2026 09:30, Loic Poulain wrote:
> Hi,
> 
> On Sun, Dec 13, 2026 at 2:16 AM Bryan O'Donoghue
> <bryan.odonoghue@linaro.org> wrote:
>>
>> On 12/12/2026 16:41, David Heidelberg wrote:
>>>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
>>>> device nodes")
>>>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>>>> Link: https://lore.kernel.org/all/20261104202313.72494-2-
>>>> allan@fatecpompeia.edu.br/
>>>> ---
>>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> Hi Loic,
>>>
>>> I'm afraid this commit made a slideshow from imx519 and imx363
>>> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
>>>
>>> --- LLM measurement and reasoning below ---
>>
>> Too much LLMing already not enough animal humps problem. Simple
>> reversion is the wrong thing to do.
>>
>> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>>
>> - Check the DT for the presence of iommu
>> - Set flag if missing
>> - Use contig ops if missing
>> - Else use previous method
> 
> I found this nice/long thread, I think this matches what we want to
> achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba164f7132c@gmail.com/
> 
> Regards,
> Loic

No I already investigated that, the LLM suggested it but, user-space has 
to churn for this.

We 100% have to change what is in -next right now, this is a regression.

Adding q->allow_cache_hints = 1; and churning libcamera is requiring 
user-space to change because of a bug we introduced.

It is also possible to use q->allow_cache_hints = 1; with the existing 
previous buffer allocation scheme and the one you introduced.

---
bod
