Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285724;
	b=CCQMvvfjrKZZXzhv5VVT8s9L7Hmenzmxs9QZaDT3y/g1+lkB/7VVJ1TtKw/icAnCwZ8u
	 rCMdPyRljSSLF3bArTEVdpSeGYGOs9MEagpO4RVGWx8KFPk1jb0R9TJWfRLadjR0acDpC
	 F7qVdncdUjwFqXaCAMY/ieqc3nHaXkgL+Lhnjf8yeXHCDrfZiYOccwPa+IY1mWCuIVJ+X
	 9tqYeSi24L/EvS040gpKxFWhtYGw3Q5e39uYe0sTcw98feAhUjYKp0mQBK9eB2E0QCyI4
	 1ttUi6D1CGIvETqNXf+Ch4WU06V8gV7jXoYgl39mSvO26JCa1nSeqK2Ef9f3wwTBRVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285724;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QN97yDsEed21cupkJL26K4xdvipsQpY4rh3LD9DUp7E=;
	b=TITzn7BZvJaCBQdPgnRn2tt/Zfm8STxkoHx5V80Fs0aAc47Iv1v8FGkcd/9sQfA7yV+i
	 T+NkhrdyWQ7eDtiqVLYrrgiWOcCc3GRFIAlGz0k4zttnMNBj6CYananNP/3ZLSwpRkMLu
	 E6BTKKhNzEWOzgOQExtFwz9XWH2vBx5UFP1pP+oyaGSwipV39KXrMZXqvxXEy3tcoGiuV
	 mWOMnHc7zFL8pSDCNpi6NgHEajcgk5Pv/y/UYPtqrX17y6fsUjbTflT1KZK2jxBUutuTE
	 Tg3EfBGDYt+Ga0cs4Nh/SJ0LZ7VzgtsvEJtCEOHp0dUazvMf+bqkEEqHZ+4LklDhZsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVZt3K4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03121606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVZt3K4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 098781F000C1;
	Thu,  3 Dec 2026 08:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285723;
	bh=QN97yDsEed21cupkJL26K4xdvipsQpY4rh3LD9DUp7E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=JVZt3K4yHKq8GVa4iZhXDTu4Lz/yTQ/knHNUSwT5spE73DxEutMoL3G20g+zSjroA
	 oZwf5thHTbgZL3IdKrudgsEqt8BA7BqtjOItCVpeQ2K8W65L635xg01dz0LvIc0dj4
	 cUtJm46BQU0UTlgeVMlYu4Vp2pasn46l19ENKK2HwEBVnRjWHs8HuPBF13naCq3EbM
	 CoZ+TgRiFokRUbIaQvqQP9V9ho34gwL6T9Lqs74DgKymKUwxThPRHjf3qSHSv05JL1
	 Jl+Kht2oJ4WAUKsthRFNBYp6BQJSH1z7Lnl59RxtU8UCJLCAAFGMMZe5vihtJxfIM+
	 HGsjATg1r/a1w==
Message-ID: <20b0f29a-c443-4e9f-818f-760c999e0ed1@kernel.org>
Date: Thu, 3 Dec 2026 09:15:21 +0100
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
Subject: Re: [PATCH v4l-utils] contrib: gconv: Don't clobber gconv-modules on
 install
To: John Ernberg <j@j-ernberg.se>
Cc: linux-media@vger.kernel.org
References: <20260918164751.3617371-1-j@j-ernberg.se>
 <68a9ff99-4d8f-472d-9833-f14e825a80cc@kernel.org>
 <CAAHg4ZiHAokViMQnq9YR3_Ph7BfvPLJ=fVH4+NMWLv53xRisYw@mail.gmail.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAAHg4ZiHAokViMQnq9YR3_Ph7BfvPLJ=fVH4+NMWLv53xRisYw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 02/12/2026 22:08, John Ernberg wrote:
> Hi Hans,
> 
> On Wed, Dec 2, 2026 at 12:01 PM Hans Verkuil <hverkuil+cisco@kernel.org> wrote:
>>
>> Hi John,
>>
>> On 18/09/2026 18:47, John Ernberg wrote:
>>> Since glibc 2.34 the gconv-modules can be installed in a subdirectory
>>> called gconv-modules.d to make it easier for 3rd party projects to add
>>> their own definitions.
>>>
>>> Keep the gconv-modules filename as is in the repository to keep the
>>> structure self-documenting.
>>>
>>> Signed-off-by: John Ernberg <j@j-ernberg.se>
>>>
>>> ---
>>>
>>> glibc 2.34 was released in 2021
>>> meson 0.46.0 (added rename directive in install_data()) was released in 2018
>>>
>>> --- libv4l-1.28.1/contrib/gconv/meson.build.old       2026-05-03 21:06:00.999985109 +0200
>>> +++ libv4l-1.28.1/contrib/gconv/meson.build   2026-05-03 21:08:56.235020477 +0200
>>> @@ -41,4 +41,4 @@
>>>
>>>  dep_en300_468_tab00 = declare_dependency(link_with : en300_468_tab00)
>>>
>>> -install_data('gconv-modules', install_dir : gconv_install_dir)
>>> +install_data('gconv-modules', install_dir : gconv_install_dir, rename : [ 'gconv-modules.d/v4l.conf' ])
>>>
>>
>> I'm a bit concerned about two things:
>>
>> If gconv-modules was installed before, after installing v4l-utils with this change
>> you end up with a gconv-modules file (from the old install) and a gconv-modules.d/v4l.conf
>> file (from the new install): can that cause problems?
>>
> 
> The crux is that glibc gconv installs their own gconv-modules file,
> which meson happily overwrites given the chance. That's how I
> initially ran into the problem.

Ah, I didn't know that.

Can you repost the patch, but extend the commit log explaining that we are actually
overwriting a glibc file?

Obviously, that's not something we should do, so that makes it a lot more reasonable
to apply the patch.

Regards,

	Hans

> I'm not sure how people are using this today without doing custom
> post-processing during their packaging, unless most users never need
> the regular gconv stuff.
> 
>> I'm no expert on gconv, so I'd like to have a confirmation that this is OK.
> 
> I'm no expert either unfortunately.
> 
>>
>> Secondly, v4l-utils can be installed on old systems (often embedded) as well with an older
>> glibc version. I wonder how easy it is to check the glibc version and keep the old behavior
>> if it is older than 2.34.
> 
> We're maybe in luck? glibc abolished the standalone pthread.so library
> file with the same release. [1]
> It might be possible to find if the sysroot contains this file, and if
> it doesn't, use the new method.
> Assuming we do want to keep the old behavior for older glibcs.
> 
> Best regards // John Ernberg
> 
> [1]: https://lwn.net/Articles/864920/
> 

