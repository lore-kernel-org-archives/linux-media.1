Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057886;
	b=E50/icFbQTISxXjAYT/IfpdPiQYIJ6xGJ6vnd6vDHxfLk/6B8FZlJPaa+YhFHHa5c/n0
	 LgBHZXB1JxezgMzPdlpguaNlyRBEGbZOXl/pNf3ibAyUzsZksjctefU2n2pKcFQtnZ8xw
	 aMohE6OyDfzL/gfJMrAxs3iNA8cRdZD2Txk2nUgLhNnNWt/n6ekaoXDRKLIDftgcZxKVq
	 X406M5AJsRI2NXDP06AEw/d20HZMAbQVeSn5xQemAdQhcxwStgOt4nDF2CyLNecRbZAIO
	 +Yl3uJf+GaqtFKfLGiC4J90UBO86Qt+qw6Kj+SRHYm8kMrVQ/KEi0AzHPqCyfuCr5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057886;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jD4lKxysJlP8R2ijICGDxjBqDHerS+MccXBbBRgfyW0=;
	b=QFwi9CEdFZhd5KqEMEjcAGzgYb6giKEWMA1yi7kSY/4HjaXYCKoxgNdeWH8GF9W09t92
	 zRLIeqLLRxE63/sTPc+d4vvsqfveEHaPyPETNX7l/XiUoCVH/GHkxu6gXbiM1pz39CCDv
	 dYByczBnV9d8iLUFLC4kCdUQtl6xB3ES2pOaFnX2qsPNkiuZRF5myM7NaTxfXBTy+gMkB
	 IVXSFlPKbP+uu3tjpE8SAbnJtZ/+of/V8p6mzt4le2nMGATsn7RXPzlxFe3RayDBxMb1G
	 RQqmzQvIqxI3EGQHBgnMlzh1AaF0wu95gXuJ6hNdBw913r9nZ/DN+pnIJupik7PrPTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyucNc1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A70606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 16:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FyucNc1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C89D1F000C1;
	Mon, 30 Nov 2026 16:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057886;
	bh=jD4lKxysJlP8R2ijICGDxjBqDHerS+MccXBbBRgfyW0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FyucNc1KKv/OZqiAsVLBFp++v5CxC7BqhbqFIjjdePqB6/QwQqiNpHaeBs6YQuHgZ
	 YXplyK3AG2pIFUwn+cIGmZ3RJ2v2tXXSHQ4gLZlkhhyWjkoSrFnVotT70eptLWG8D7
	 UPD8AezPbGHWuI2u2G5+O1YMKI4VIY1Hg3aMbAT/Kzfx8azDjjdGUA60HgdV7hcS95
	 jIBKcpN9OG1npHFVo3hV6iaLc82yXeA4XfCJEZPIjJDxzkbf3CPZbLFuY5BUxgnLPF
	 CiqerDZpLdOt9Q1x7Q+oBqxJUJwXtWw5zC4G5JzZhkAR23xU4LMVs2KZAN29ah1J2+
	 jTW0ax0cGeF8Q==
Message-ID: <7e082135-5b00-4c42-85eb-850616caf9ce@kernel.org>
Date: Mon, 30 Nov 2026 17:58:03 +0100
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
Subject: Re: [GIT PULL FOR 7.5] RPP-X1 and R-Car ISP updates
To: =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
 linux-media@vger.kernel.org, Hans Verkuil <hverkuil@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 =?UTF-8?Q?Barnab=C3=A1s_P=C5=91cze?= <barnabas.pocze@ideasonboard.com>
References: <awlZPM4gs5Odo-Ca@zed>
 <f5dc7705-bef4-48ed-9d21-09cbef2a125d@kernel.org>
 <20261130161952.GC3157946@ragnatech.se>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261130161952.GC3157946@ragnatech.se>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 30/11/2026 17:19, Niklas Söderlund wrote:
> Hi Hans,
> 
> On 2026-11-27 15:20:33 +0100, Hans Verkuil wrote:
>> On 27/11/2026 11:24, Jacopo Mondi wrote:
>>> Hi Hans, Mauro
>>>   please pull
>>>
>>> The following changes since commit b4e3c4b6a36fd76f57bf3e48638f68ddecc54ba4:
>>>
>>>   media: v4l2-ctrls: set handler error if array allocation fails (2026-11-25 11:31:43 +0100)
>>>
>>> are available in the Git repository at:
>>>
>>>   https://gitlab.freedesktop.org/linux-media/users/jmondi.git tags/pr-rpp-x1-for-7.5
>>>
>>> for you to fetch changes up to b04e4008c452c5a5e5aa7e9a25cd176417de3ea8:
>>>
>>>   media: uapi: Add 28-bit bayer media bus formats (2026-11-27 10:43:23 +0100)
>>>
>>> ----------------------------------------------------------------
>>> Updates for the RPP-X1 and R-Car ISP for Linux v7.5.
>>>
>>> Add on top the introduction of 24 and 28 bits MBUS codes which will
>>> be used by the next generation of R-Car ISP.
>>>
>>> CI pipeline:
>>> https://gitlab.freedesktop.org/linux-media/users/jmondi/-/pipelines/1805304
>>> ----------------------------------------------------------------
>>> Barnabás Pőcze (5):
>>>       media: rppx1: lsc: Fix and use LSC_SIZE_VALUE()
>>>       media: rppx1: wbmeas: Fix uapi documentation
>>>       media: rppx1: hist: Adjust configured LAST_MEAS_LINE
>>>       media: rppx1: Move register definitions to header
>>>       media: rppx1: Update shadowed registers
>>>
>>> Niklas Söderlund (4):
>>>       media: rcar-vin: Return unused buffers correctly
>>
>> Dropping this one as per my review.
> 
> Thanks for catching this.
> 
>>
>>>       media: uapi: Extend bayer media bus formats table to 28 bits
>>>       media: uapi: Add 24-bit bayer media bus formats
>>>       media: uapi: Add 28-bit bayer media bus formats
>>
>> It's fine to add this, but only if there is also a driver that uses them. It happened too
>> often in the past that uAPI elements were added, but the driver that uses it never materialized.
> 
> I'm working on the driver and thought I get it out of the way ;-) But I 
> can include it with the driver posting too if you prefer.

Yes, please!

Regards,

	Hans

> 
>>
>> So I'm dropping these three as well from the PR.
>>
>> Regards,
>>
>> 	Hans
>>
>>>
>>>  .../userspace-api/media/v4l/subdev-formats.rst     | 596 ++++++++++++++++++++-
>>>  .../media/platform/dreamchip/rppx1/rpp_params.c    |   3 +
>>>  drivers/media/platform/dreamchip/rppx1/rppx1.c     |  95 ----
>>>  drivers/media/platform/dreamchip/rppx1/rppx1.h     |  92 ++++
>>>  .../media/platform/dreamchip/rppx1/rppx1_hist.c    |   2 +-
>>>  drivers/media/platform/dreamchip/rppx1/rppx1_lsc.c |  34 +-
>>>  drivers/media/platform/renesas/rcar-vin/rcar-dma.c |   4 +-
>>>  include/uapi/linux/media-bus-format.h              |  10 +-
>>>  include/uapi/linux/media/dreamchip/rppx1-config.h  |   2 +-
>>>  9 files changed, 719 insertions(+), 119 deletions(-)
>>>
>>
> 

