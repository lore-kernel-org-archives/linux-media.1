Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856446;
	b=UwVsamRpQz5RhpmgpnHuFIakg9TWt3HAwrLiOyl5pwpRf2dw1jBIxq7GWjUXb9Fjrn/n
	 j5MrjsyuJ2kDYs0brFGC6Cb9RW4VRQ201onjPbMUSrH/wWbdvqQb5XambY9M7nJChHvPe
	 vMeU3aMtdIba55dU6v72GvhQ+mnHQbNnKGw0XkvCM5R0WUV2mHuMQuQq7sqjCI7xPCFIr
	 bOvYp3FxvAsvlQkR0OmcrpvJIvL/1ZHQrJTgxesiTk4Xncl7Xp9kr4z+3qKxnXvyVA88X
	 idgvduw2ACCkoKdovHbbnGllo7aKRnfe+0vCrp0aFqBaAUL/ZECaVeiNT7TkOyJCKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856446;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9jP/EvkEbwGpRsnFFrGy1jK952N69cJz1gLQKxiviLY=;
	b=BuJBkU2B0FLMjq5O/HDWKnv0xlrmq7bAvSXTcyXZ2zG39xZuPGsVPBfEQvnlQgJW/4EK
	 AcY9UwlKoffEnLi/aXILqE3lT3LcmCdBIqyr2iPheBHNgLMVf3/zT/Ci2uAnfB6+o3mlA
	 am2+wL5hoWzJmEsSYCccDsnOTfroEx8n9tyoU0GVFWtC8wCeZF5mUFYEVi2bX5GN/5sTC
	 MA5hXD9iUsZA8D8/UmIcBvK1u/6llj1qxFfkA+qV1RzxVWzlOUa1zv+W7/qonZ1l6Vxgs
	 7tgQgT8UWKKHOtv4Fa9ty7owspnIS1JXlhjC0o3l0p0ur74NPFYHtDfiw0HebN43e3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOTnapL+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC325606A31A;
	Wed,  9 Dec 2026 22:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOTnapL+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CDA91F0092B;
	Wed,  9 Dec 2026 22:47:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856446;
	bh=9jP/EvkEbwGpRsnFFrGy1jK952N69cJz1gLQKxiviLY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kOTnapL+b5gAMNydzWtSWyyCENyNfl8mj8wrKvFFYTgcvfQBho1O/YGlXSg4H8kI+
	 kS5icPHIDdFQnpc0oFpECLDQGp/UWItmwKNF21akokJyfRq0pM9c8rYq9RC7IXIe4y
	 XjvBdetc4m/v9sKKZqGEx0tbOVkfdHAUcSwtfMjGzk4lo2O2avFf2EREHLmQY4Kf2/
	 Q3ELAQOPtJuVd5m9waOi7BxtkQQG3/VI+6WwsAbQNXS5x6GicCgfXVgWLvWfkoR8rL
	 WtwWGqIhn1sONUXQHACna8Qtw38W0l9ET+yGbhMd0do/r19RPvr0ObYRUuGX8C9wbR
	 3RdrSHaKECTDQ==
Message-ID: <ecc8c420-701b-4972-88ad-d858e6790b4c@kernel.org>
Date: Wed, 9 Dec 2026 22:47:19 +0000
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
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new
 csiphy_stream_on()
To: geocausa@gmail.com, anusha.nandi@oss.qualcomm.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com,
 mchehab@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 gjorgji.rosikopulos@oss.qualcomm.com, jigarkumar.zala@oss.qualcomm.com,
 hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
 bryan.odonoghue@linaro.org, linux-media@vger.kernel.org,
 krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org,
 konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com>
 <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
 <VJpxXRt5YwhmxBOvmb18yV5xyReDXjTY7nj6RCHr_8dZFfy1c_XHGPDaBcA8zto-LqWTc_oSstsxC3bGYGd1ig==@protonmail.internalid>
 <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 21:28, geocausa@gmail.com wrote:
> Hi Anusha,
> 
> Thanks for taking a look at the C-PHY fixes in October. Is there a
> current revision of the series you'd like me to test on the Snapdragon
> Surface Pro 11 (X1E80100)?
> 
> In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
> CSID-680 selected C-PHY, and the rear OV13858 still captured over
> D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
> to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
> live register trace agreed on that rate, and capture worked with
> those values on Linux.
> 
> If you point me at the revision and its base, I can retest the front
> camera and check that rear capture still works.
> 
> Thanks,
> George
> 
> On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
> <anusha.nandi@oss.qualcomm.com> wrote:
>> Hi George,
>>
>> Thank you for bringing this up. This will be rectified in the next series.
>> Overlooked this.
>>
>> Regards,
>> Anusha
>>
>> On 10/17/2026 3:48 AM, George Neacsu wrote:
>>> Hi Anusha,
>>>
>>> One units issue showed up while testing this on X1E80100.

Lads, please stop top posting.

https://github.com/torvalds/linux/blob/master/Documentation/process/submitting-patches.rst?plain=1#L341

---
bod
