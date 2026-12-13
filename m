Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124597;
	b=J2SCaYF0WNvNiuWNi6g49ZvZ5UlLQdKmJQThJUhW6hRSgnifK4Au1WdJ1DqvHE2aFoOb
	 u194BgkRn+gn34ADVsbm0yx2oMFn8OjjFNlFZQCYEv+G6OePM3dPv3qriRhKp3Fhe2vYv
	 NFhfcFca84pIbQXdiPtSrGy+yI1vwQtYq5hYkr5VDB8sA747ws6fKN2U9iYEEsBtjqFEW
	 X6PJRfAy7n9Qc2ss04nnD+j7e+4F6oqfrcYMTjh207p0NmZyisvqtT3Clz9O0GSH8SITl
	 uNMfPsVkLaakTu55GA638Iy/GWchcA60N4X0p/OF61D+94kyCH57Fi4+1gVResh2bwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
	b=dxKNFmM14bT6zTIczG6El0ue6K3Z0TOxkL4pie5l+Ucp8TbkYsmotzneBPb4dxL9xbRY
	 kJnANrXLqv9FXQmRLflSZnYDXhMU4WIu9plYCaCxbLeeMokHT5bHySHCyWZ6f1R5mRyT8
	 Kxnyj+I5KY2PjRMI9SOEwblx7sxZfUYDtbmHCCKxQGcphx8vanzF6CQMmfOzsnM/E/PEl
	 AKbpq69yCNtJ4ERPPl6RnYHN/tfoqUmRfcKUXJwonJS3LSF5JK2rI6qlP15t2iLKIpdSR
	 sl/Ypd1AlNcoxAmJD+yFMR7/lBWY2FDp2F66+p0SgfyWi+vhXoAhpfi/cRWV9s8tIhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD62606A329
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lIkd+ROI
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso18317275e9.2
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797124595; x=1797729395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=lIkd+ROIit+SnG/e8QqpZbkGnyZdSoMWe7Yu2hVPJHsFJnwvDLujamKt5A5GBwN+RR
         bKpszXZb7CS6LC8rbOhmI45NQbqYz9ht6j15PcY9LVt1lkC4iBoVN8Y8ixFFHS0Atewx
         sV87f4PRzHH0SjDoOFRw2yRHZaXPQFQR+FIYLvURKKv4EgreMHJiMokvet8zOLC2MQna
         bqkHbNyu092Tdty6Tjd39TK3VgFBtgrdXSw+oa8Hq8BjT5op46HMFGkNU8F2aLUMUKni
         PeS4BKbd3Hknv3UeSXDX3Hww0/aavJaVVyHCTZ7hAKiDGGpNTw+wlGfHOyQeyAOARE5a
         ffEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797124595; x=1797729395;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/1/Jjn2cHcufKGliplTOEcerzqryROoFD76m6Kl7K40=;
        b=UB82QLbK+hKZ2KEcnA2Fm+Rko5pRLR15kUpvjxEj73PHWHpGUHZ3pO0zt8ppIiT6i7
         1haReVOzViFLDmQGwAiYOoi2eZ17Q5yaxnap4Ey+nrKE87W2JHYI4bmuNZmOj+4lhuzy
         MGcULsSTSVTu1nY5AFZ6QVEee9m0UmH1u9UyNRMzM2VnhF3VaPd+oERRio4exCTqhSUt
         FiRmM//Mhc6F6WdjI9dO+0E1+V5hrZvVY7Gf2Gf0g79//Y8Qq5pZRU1mWWfjuNkRbSrM
         qoiTSMKQqC3DPrXsGO0syrvGHvzboxLIbYAhf5enOFjk43sDrC7upqT5ntC3d+lxh6Zr
         ZYmg==
X-Gm-Message-State: APuU4Z9b3Z0lBi+OtrneHqHVWhX1Dz5eyXg7mspitR0P/ml4hnnkCzRn
	ZwSx74mIWfkWMlt4DnOcRN+U5oTg5nAEVW8vJTZLYD4pKAYH4tFoErZQB28NVt3QnpU=
X-Gm-Gg: AZFdTZdEqP49Os6+UzRvWNYsY73uiWjZsu8OqzQESzQ13gm8H2JEzs7T5xIJPSEYWBi
	0x2bzD5rbK3G7aIF8e3rmTesJtAzZUrFMvaKG14CNnnpkVwe7FmvXR0DKNDO6H3ObQHibyE0buK
	vl4o8tqNPsuaewSmen9r+efPkKnM7OHVQCLM01o/9+TIQbLfXDzIxjQl8/CN+cwuzdEc1lAa5Jw
	cI9SjHc9RueObksYjQx7e8DR6mrHCyyn8321cMpGtTMc+9UN0il6dbSS5EHE/Fb0J/5xC+peEMU
	g/lPPe89qP1slCRSDnuRA1XU91iKJ9nXilVbqLamt+SzeuH8HNKaXTujMEkOFdfpsxip1vavm4D
	zO9AghCmnLnWIvhNp6qjxl5wBZJsGmipasf9JIMMOAVKJa8uaNwUFVhWyC+xGb5H07ztx5OmeU9
	ReHE7zaYZGSK4mq6HWD8PO8NwvAUuqCyZ0QI2JcB7CT6cmeHKSNGUB/MH/lHerJy/XMfMBL0MlQ
	LdxZEWOaBWyEmu4hn/T2C6iY/RypKzbsB9gUcvmRcBZCevrssIKiXynfCnUvrkMdduWIhI7EFuX
	Pw0atv0fc/0VL2jDYg711kA61mm7bvSJgTE3ApmMNg==
X-Received: by 2002:a05:600c:4e41:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc34d849dcmr48927215e9.24.1797124595360;
        Sat, 12 Dec 2026 17:16:35 -0800 (PST)
Received: from [192.168.0.167] ([93.107.73.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152882sm848860f8f.3.2026.12.12.17.16.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 17:16:34 -0800 (PST)
Message-ID: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
Date: Sun, 13 Dec 2026 01:16:31 +0000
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
To: David Heidelberg <david@ixit.cz>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, Allan Siriani <allan@fatecpompeia.edu.br>,
 phone-devel <phone-devel@vger.kernel.org>
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/12/2026 16:41, David Heidelberg wrote:
>> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video 
>> device nodes")
>> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
>> Link: https://lore.kernel.org/all/20261104202313.72494-2- 
>> allan@fatecpompeia.edu.br/
>> ---
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Hi Loic,
> 
> I'm afraid this commit made a slideshow from imx519 and imx363 
> (downstream code, thou still, not shiny ccs driver yet 🙂 ).
> 
> --- LLM measurement and reasoning below ---

Too much LLMing already not enough animal humps problem. Simple 
reversion is the wrong thing to do.

"Sorry, Mr. Kim. You may be the Captain someday, but not today,"

- Check the DT for the presence of iommu
- Set flag if missing
- Use contig ops if missing
- Else use previous method

Transwarp achieved.

---
bod
