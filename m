Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265553;
	b=KxDvSc64A7YBEdLrGvBw8yBUbF0xoSyjGgX78FuoVFGJj2mualsNRrbueVrg826PWGFP
	 BsUISHqN9mVyuWsCBFGE/LLWp77YpbHP5otT8rJwSCM6gZuvacdLIljtj7fhpxef/tAYM
	 0tfEOE3Fc0THxLjWrVZFHzvYWaw2zSEUdLjqCvOUdkG9dHTT5FLIErAfOpriP1MmSzA9n
	 Ef9bzFEJgLUcRTJEFprWvccjQjI2DtoaG0BaL9xxR+F3XhRUd4UJBAaXU/D2Pa/0W5LaH
	 i5eZXhfQ9YswWFzzpFzhYsP9GNIHYNmAiaUia7ORoVX7u1rQ+/3hbBAyVeJvgyubwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265553;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=HWzNBIMHHQNWJ+fCNUiQuOLDY5gXtK2pbrro1ef7wPo=;
	b=vgKxzrIPr1bRAGc+Azi3oAuoR9/C4kDZH8Ng+RHCzai8er7IxFF250QHMudJ1HHe2z7z
	 U/OA0GPkKXkExs43q3N8RNegyf0ZnUIuhpHARnMBZ9Dp2KzfjCUuBtsdEOpOSzlb9cCFe
	 tYioxhfmGaiCbBbdHh2mS2WnOl+kPwyJm9On2w24Yd2aol1Fd43DDhe0E8xZWtQRQpiPG
	 vEWrxjyjcqD+NLdenZw5dUZZIChxWo0IyqOVYMSTTyICKm2+HP6YhEZHhlBdIqZMQrSFe
	 AD3hTdsqt+qKzqHsGhK9AwF0hIUe62fXADspPPFpvo5qkq9fva2y2Z03S14XhPsbObw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUWX94hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CAC606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 16:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUWX94hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12EB1F01564;
	Mon, 14 Dec 2026 16:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797265553;
	bh=HWzNBIMHHQNWJ+fCNUiQuOLDY5gXtK2pbrro1ef7wPo=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=RUWX94hZ2O4FFZnrSt9+GOpmSB1989OY3F/CXvp5JuBiGh0Wt1xzMdYNn2QlGc/QM
	 ajXIIzXE9g+CsfDo6CfrGlbYScht7dp44BLke9QFTlS3dLgo3dZaNxHWKPmPd3zyaJ
	 B+9kY5H7itGc8tEOABECbw/F9mpTfNGVCHvMFPZYcNGyqOaj9B6Y85cbxaysFfAGRH
	 Df7Lo0e9lrWjv9wGwi76w34Xerpc5cj/1w7oaU86l8kOCWhN3ZfBAOQT48O4fH6TBr
	 qgdjOO5QChPLeUzXPZ8S4TBuLp7FfFOZAHTFlsseGTpT7SqGIzDGtUlGdMLcVIFTrG
	 XNePe3PZxIqOQ==
Message-ID: <d81bd0ee-0137-4ce5-8f11-c4091b46e680@kernel.org>
Date: Mon, 14 Dec 2026 16:25:46 +0000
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
Subject: Re: [GIT PULL FOR platform-qcom-media-for-7.4-fixes] Please pull
 platform-qcom-media-for-7.4-fixes
To: johannes.goede@oss.qualcomm.com, linux-media@vger.kernel.org,
 mchehab@kernel.org, hans@jjverkuil.nl
References: <20261214123353.45355-1-bod@kernel.org>
 <eHmriuiY4DH06LDVdlezmovKV8IpwxPY0CeIHaE0vPSds_6WQahV9eYfBqzdEDQ-7QOOIlmBB2jqAhteaTwCHQ==@protonmail.internalid>
 <5300ea45-add4-46ab-a8a4-8cb46ecfe3e1@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <5300ea45-add4-46ab-a8a4-8cb46ecfe3e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 14/12/2026 12:37, johannes.goede@oss.qualcomm.com wrote:
> Hi,
> 
> On 14-Dec-26 13:33,bod@kernel.org wrote:
>> From: Bryan O'Donoghue<bod@kernel.org>
>>
>> The following changes since commit fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa:
>>
>>    media: rcar-fcp: Request the shared reset control (2026-12-10 16:18:08 +0100)
>>
>> are available in the Git repository at:
>>
>>    https://gitlab.freedesktop.org/linux-media/users/bodonoghue.git tags/platform-qcom-media-for-7.4-fixes
>>
>> for you to fetch changes up to 3b448e3ccd449ed2497275a9b23081a07814008e:
>>
>>    media: qcom: camss: Revert to using sg buffers when IOMMU is available (2026-12-14 11:29:27 +0000)
>>
>> ----------------------------------------------------------------
>> This tag contains a partial revert of a change in -next
> So I guess the tag should be "platform-qcom-media-for-7.5-fixes" ?
> 
> As this applies to -next not to Torvald's current master branch / to 7.4-rc7 ?
> 
> Regards,
> 
> Hans

yes, this should say 7.5

---
bod
