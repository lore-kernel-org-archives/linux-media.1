Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072553;
	b=Wj83Lz8RFzkZ60oX1/UsVOnSReQf25jDvucyH9s0RpMxhHj/z+UFVAq1KxMH4NF3Lh9k
	 aD0/6JtYY+5BeddSkOwqio1os24NcTKQp7JIaMkTQi4Wj/Udu+EvAYOWnsSYGcJWUDkab
	 YZFvf3wj3r3NXfwbNbUdy3o5LYUnYjRshgQeMSemp4vVbvrEQ4nXZaCn0LqXcnQa+zFGa
	 v+TmMpvKY2RI8EtDySsD6T2XJgUDoT2HiA12bncmrJyUKbTHmU+tIh/GGfbgGCS7zCWfh
	 RbAx7zEolNRDV+gHJVCyQZlznNkz7pzBrWbJuSGlUv4/3Ov/zw9mFo41s5H/Ul83pYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072553;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=GZktuYac9cWISpebJqyzwHmKIgynDVyd+0aRtRvLRKg=;
	b=Z3lOYQizanM573IKMlyjuKqfmVjh0Y2prP6pLzpMwCQcSBrvbfMwKymL2TWAD451757g
	 ZxQ8Pxgs2ImRxs/zDdCKcMswXhKKOcANAPr3IGI1Eo6e6wv/ytQOJZoLMsjnj6wpJZ7vY
	 YSyJJHtjyrQhI/ytK/PIxEY5+K6witrVkTak6NgiRGuJnDyCVSGcg43VgmutX49gRjShU
	 VdCquqPmPx76bsEFqAxTfb0l/Mnvar05+ChbBzoYWpq5w4MLJftzgbU7cPe4RGs8qqW4w
	 5e+eDSRUlfRPNv691ADuP8LIYizd2hUq2ru5B1dwVonUOXcxRnySW24IC3EMTx7H17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RkshQJBK;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B548606A31A;
	Mon, 30 Nov 2026 21:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B548606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RkshQJBK
Received: from [192.168.0.21] (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 518044C442F92B;
	Mon, 30 Nov 2026 22:01:59 +0100 (CET)
Message-ID: <5aad4885-a069-4b80-b8d8-87d8518c3060@molgen.mpg.de>
Date: Mon, 30 Nov 2026 22:01:56 +0100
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
Subject: Re: [BUG] media: ipu6: use-after-free in v4l2_release() after
 unbinding intel_ipu6_isys
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
 Sarang Sapre <sarang.sapre@intel.com>,
 Divyamani Tripathi <divyamani.tripathi@intel.com>,
 Manik Bajpai <manik.bajpai@intel.com>, Hans Verkuil <hverkuil@kernel.org>,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <abcc474a-bd58-45da-8551-d7925ca18d52@molgen.mpg.de>
 <aw1-SbVhPQW-eVlh@kekkonen.localdomain>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <aw1-SbVhPQW-eVlh@kekkonen.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1796072520; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=GZktuYac9cWISpebJqyzwHmKIgynDVyd+0aRtRvLRKg=; 
	b=RkshQJBKnbI8Hrt1+UlWZH+cZXsefnyV8r0NsMHQNCJtboR91Cp61W1w9uMaN6g0lVDRpGNlCMlY
	g5AwT9W1/TMxu0ySdM+nZDktcQVpzXIXfx3FcikJQNz8Q9i2Pe94ojlUdZ+olMIYjze5+8HMFvccV8
	NQYL7wDQBr0DjE8e3xDOfpjB7QNx5TGUU3FjMLRdQnL0JH8TQ+FTX9OiUf2fbJh3T7D/ZzGeD2LwGR
	dTnhQNHHcDbTx8MCzEXgpUhj5zRv6gPKhd1HU/bV5p22GJpPSKY851gUnfR0tU1AY4zgvR+vzwmL8+
	VbS7G6/OQRj8I/ct2Az840S1s1E/5mYg==

Dear Sakari,


Thank you for the quick reply.

Am 30.11.26 um 14:46 schrieb Sakari Ailus:

> On Mon, Nov 30, 2026 at 02:04:11PM +0100, Paul Menzel wrote:

>> On a Dell XPS 9315 (Alder Lake, IPU6 8086:465d, BIOS 1.26.0), unbinding
>> intel_ipu6_isys while a video or subdevice node is open and then closing
>> that node accesses freed memory. With Debian’s 7.3.5 this hung the
> 
> Unfortunately you can't do that at the moment. You'll have to drop all file
> handles to the device nodes related to the media device complex if you want
> to unbind related devices (relatively) safely.

Interesting. Does Intel plan to fix it, and, if yes, when?


Kind regards,

Paul
