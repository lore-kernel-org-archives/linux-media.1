Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041990;
	b=S0e3hNUdrTGkfVhDht07QLs7EF6M9HebXZ/kH7fXE8sVNUniq0rnYCJ7FSjwwoWlbQG7
	 fREgzoOFd4qTSoOPoCHe4HpNIhtkbRrTypSjOw83mWP+f42AOQZmB6o+jKW3SWBq/JAiH
	 e1mtL5rx/RijGaYV/JIA0efZleI/HorAjvhNmWILVedvlUa0ys0+t0J/LBdhCOC41IK/M
	 6GTxlxd9I90K9hpE7+xedD+99VQmDTtemVUOkqTxrja06l6kAxQ7xjST6nk9kxvUnce2V
	 NWe6u3fJoqHKTe+egbtipXgsnUCABcDPKogdEtytlPkouc792rT5sBgx/9Lum8KSByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041990;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GdnTm66ASKM83Yj3CMyDX+YIsgLrKAF+0FOGl+uyCqE=;
	b=4Vo2VgGrjLUEUEFW4dzHxQaHwTrHeJv1eo/O8lBLg2GnuMm9o7g941Y5cWigm/1f0GTi
	 Xjon+Cs15VLGOSxBUj33gR1NRuPEbuRYjHvMuXo9ofqtf4pWJLg4vUtELjC6cdY2yKQFI
	 +7aIzbEO8j5cRvXAJfVFHo0wjm8W22jeBqTd8+lqjvAUKnkjUvM6ro5SIbNFEkLx+mbRN
	 WjS687CrBNmY0cuklF7uihyvQIB4alyvZbQYo5E+KzNcWLdu0Bw+mS704khffoRU8TLZ5
	 EBlOIfscNlGudg2cWqTP3wE2MwmV0QsI6HLjEE0rhfdABYcxLrgLoygPEf9Hexr/cCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na+vBP+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87D9606A31A;
	Wed, 23 Dec 2026 16:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na+vBP+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF051F000D9;
	Wed, 23 Dec 2026 16:06:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041990;
	bh=GdnTm66ASKM83Yj3CMyDX+YIsgLrKAF+0FOGl+uyCqE=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To;
	b=Na+vBP+SRQ9rGhwAPtimarZWhTonYb/lrzJm/sriB5z6MQqikqDlrYl5YmOpcOw3l
	 VZqDe5rzT2QGEj9hcdmp2fQwZKxfXnEVgjEqSqSRlGMuyA1psVWRBEbjdnzFlSq19R
	 h098A4864KeBquVZy9ka+hcq/42LTJhPHZs0MDrWFDupicyOpBiHsmqkQAd42gJ3ar
	 oxUIXpFdUBO+qm9Qa05mGHJXrxaW9vuF0V4tPYXtDOD6GDPo1NPSo1jqJgL2SAJlBt
	 Y0/sH/JFEwVDfSr67iu4w8y0Wmpuw5vT5Lt1gnj1micOrq3mn7qnJcCzIHLO384GLZ
	 hMuQDZopUvvMw==
Message-ID: <2dcb164f-85b2-42d9-956f-520c5e529e6d@kernel.org>
Date: Wed, 23 Dec 2026 17:06:26 +0100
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
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: Re: [GIT PULL for v7.5] media updates
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 Hermes Wu <Hermes.wu@ite.com.tw>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Media Mailing List <linux-media@vger.kernel.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
References: <20261219165855.4e4afaee@foz.lan>
 <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
 <20261223071809.3cbfaed4@foz.lan>
Content-Language: en-US, nl
In-Reply-To: <20261223071809.3cbfaed4@foz.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Mauro, Linus,

On 23/12/2026 07:18, Mauro Carvalho Chehab wrote:
> On Tue, 22 Dec 2026 11:49:06 -0800
> Linus Torvalds <torvalds@linux-foundation.org> wrote:
> 
>> On Sat, 19 Dec 2026 at 07:59, Mauro Carvalho Chehab
>> <mchehab+huawei@kernel.org> wrote:
>>>
>>> Hermes Wu (17):
>>>       media: uapi: it6625: remove the driver-specific audio controls  
>>
>> More notes from my trusty automated side-kick that I decided I should
>> try to use this merge window...
>>
>> This would seem to potentially break user space.
>>
>> It seems like these driver-specific controls were new in 7.4, but if
>> people notice, maybe the *standard* controls should be back-ported to
>> 7.4 so that you don't have people who start using 7.4 and then the
>> controls change?

This was an exceptional case: the it6625-specific controls were introduced in
7.4, but at the time I didn't realize that these should be generic controls
rather than driver specific. So for 7.5 we added generic replacements. For
the old tc358743 HDMI receiver driver we kept both the tc358743.c driver
specific controls and the new generic controls, but since there simply is
nobody using the it6625 driver yet, it made no sense to keep the it6625
specific variant.

> 
> Hi Linus,
> 
> In this specific case, driver-specific controls:
>   - V4L2_CID_IT6625_AUDIO_SAMPLING_RATE and V4L2_CID_IT6625_AUDIO_PRESENT
> 
> were replaced by the standard ones:
>   - V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE and V4L2_CID_DV_RX_AUDIO_PRESENT controls
> 
> On V4L2 apps, controls are dynamically discovered, so, except if are
> out there an application hard-coded to use the it6625-specific ones,
> this shouldn't be be noticed in practice. That's specially true for
> controls outside the "standard" range: usually only embedded apps
> would rely on them.
> 
> Hermes,
> 
> Could you please double check if there weren't any apps with the past
> controls hardcoded? If there are any, then the driver should likely
> be mapping the it6625-specific controls into the standard ones, perhaps
> adding a warn_once notice for the app developers to fix it.
>  
>> IOW, maybe asking stable to take
>>
>>   4ea8c13d30f5 media: v4l2-ctrls: add DV RX audio sampling rate and
>> present controls
>>   2d80995a1329 media: i2c: it6625: use the standard audio rate and
>> present controls
>>   62dfd7c0e599 media: uapi: it6625: remove the driver-specific audio controls
>>
>> would make sense (I didn't check if that's sufficient?)
> 
> Backporting the logic that added support for V4L2_CID standard
> controls makes sense to me.

If we backport, then the tc358743 patch must also be backported.

Regards,

	Hans

> 
> Hermes,
> 
> What patches are needed to be backported to 7.4 to avoid future
> usage of the it6625-specific controls?
> 
> Thanks,
> Mauro
> 

