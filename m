Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223618;
	b=ooCNbttblQzx/Z1ZnmAEBjKLEE3Kg4kpmqIwYcLIwCZKYlSLhyXuUZUtB3YQxGxw2QJK
	 suelMp+9aVzrJ2YML9kneKshgegU3baz0Qco3E0nuOrs8AI9p6aK6ro9klm/4DB5/MZCb
	 V4tE6F6EB/VGEPjA3nhdtwMO2DlNgSVBpYkn9Hghj0QaB/Mu+gh9EcGDcTDg0e820V6C5
	 lQ73Zak+uPIVQozYVnk0aypXKU4hs0BDcqlUfqCnZ0OeI2u8xAdZ7+DsNIDvJM+CcsEIr
	 nebCfGFZIM0MSeFKUDFm53A4suJmko33ZDEEawihKyjmRZ60KRka2p2mIEmr49KurCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223618;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WqQmGkue8OCDkssQlYvROgmQp1Pq3VFfvueaG+POklI=;
	b=d8PXb7vWDcKAGVLeJa5w6qqNZK20nJAEMMqZr1rrfYuh2M6JLq3syXW5BJt1DVuTmY2R
	 ET5+gCKopyNK2N1SbcBOuuQ070UNycBXWSl3iXiZ9LNNJQW2Z7pvllI6t3JJ1exQ/VhiY
	 0KCXr01XVSs6fb2pexY06YKuIJVQZFbohdvQ8UWYEvTcMlL6AfjUh5HzddqlqHfcERO1Y
	 JD9wAdsLmRXE1WgT/TBN/Re8dEvmU+uYU1lSimiMJIILl47aey8ZKOa2Ulo/5XW+buwom
	 zbYzz/rDIbzLJq5KzCTGCMxJLpz8WrK8KtOQ6wt5grO0sniSf9m67txh2wqtCZuWRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCnReNMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFC6606A333
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 15:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCnReNMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C401F000C1;
	Wed,  2 Dec 2026 15:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223617;
	bh=WqQmGkue8OCDkssQlYvROgmQp1Pq3VFfvueaG+POklI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fCnReNMXmUvZ1ePyPlSWERjgwwLGR3WYUBOxRl/3U7OtxsGxiLpFbBArZpieFsQAw
	 xTERcmJwF/RFFhIpTz2PntG31kq2+Brt+Kg74udmSb3EUXxBxebFSv6l1jy7TqltTZ
	 J/cLnpWVdJ4Y2VglcnVRctopDXLoxUUSeUu4U91dbvWpCplIy3WmcDLcjAcwO8J7uP
	 ZniPn6xjnJxbXELjXGNnnviDxRQaBk/tLj7F0icSCHVweKSvbV7DGJmB3/lw3jkDOC
	 keYve7HudXexztRopmtc3udJqdfyexNNglLI881Q/LeYC5RksGMrX8bNaXeIEL9DC8
	 nNCpZwDCSYu9A==
Message-ID: <0493a4cf-937d-447a-8132-ff84e2f7b7d8@kernel.org>
Date: Wed, 2 Dec 2026 16:00:14 +0100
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
Subject: Re: [RFC] Media Summit 2027: one or two days?
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Linux Media Mailing List <linux-media@vger.kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
References: <adeb9e3e-ba93-420f-a9c6-f56a7d3b6bbf@kernel.org>
 <20261111142158.GA192350@killaraus.ideasonboard.com>
 <2bf4e131-d44f-4d5c-b251-5d25d0a7b1ab@kernel.org> <axAnZxWe3MbYMiiD@zed>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <axAnZxWe3MbYMiiD@zed>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 15:19, Jacopo Mondi wrote:
> Hi Hans sorry if I reply just now
> 
> On Wed, Dec 02, 2026 at 02:44:58PM +0100, Hans Verkuil wrote:
>> On 11/11/2026 15:21, Laurent Pinchart wrote:
>>> Hi Hans,
>>>
>>> On Wed, Nov 11, 2026 at 11:12:00AM +0100, Hans Verkuil wrote:
>>>> Hi all,
>>>>
>>>> I propose to again co-locate the Media Summit 2027 with Embedded Recipes:
>>>
>>> Thank you for taking the lead in organizing the media summit once again.
>>>
>>>> https://embedded-recipes.org/2027/
>>>>
>>>> That conference is on May 27-28 (Thursday and Friday), again in Nice, France, but at a
>>>> different venue.
>>>>
>>>> I have three questions:
>>>>
>>>> 1) Should we use the same meeting room again in hotel Campanile? I really liked that meeting
>>>> room, and the price was reasonable. It is a 20 minute bus ride from the new ER venue, so
>>>> that's not too bad.
>>>
>>> It was convenient. The main downside was the very limited interesting
>>> lunch options around, so we may end up in the same restaurant again.
>>> It's not a good enough reason to move to a different venue, so no
>>> objection against the Campanile.
>>>
>>>> 2) Should we do a two day summit? The Media Summit from this year really had too many
>>>> topics and we had to rush at the end. So either we stick to one day and I have to be
>>>> more strict with regards to the number of topics, or we expand to two days, but keep it
>>>> shorter (e.g. start at 10 AM, stop at 17 AM or earlier). Stopping earlier also makes
>>>> it possible to split off in smaller groups if there are specific issues (not directly
>>>> part of the Summit) that people want to discuss.
>>>
>>> This is a more tricky question. Two days is a lot in a crowded week. I
>>> understand that Embedded Recipes will be part of an "Embedded Week"
>>> again next year (and this overlaps with the third point below).
>>>
>>> We definitely ran out of time last year.  I'd argue it was caused by not
>>> just the number of topics, but also their nature. There were quite a few
>>> topics that were of interest to only a very limited number of people in
>>> the audience. Part of the trouble is that there are a few core people
>>> who are interested in most topics, so splitting in two groups for half
>>> of the day would likely not be a great solution either.
>>
>> It's unavoidable, I think, given that the media subsystem consists of
>> multiple sub-subsystems that are quite specialized and with little or no
>> overlap with the other parts of the subsystem. Even though not all topics
>> are of interest to everyone, it is still good to learn what is happening
>> in other parts.
>>
>>>
>>> I wonder if we should try the LPC style, where sessions focus on
>>> discussions instead of presentations. Some of the topics this year had a
>>> long presentation for limited discussions. This would require topic
>>> leads to submit the presentation ahead of time (with a very strict
>>> deadline of at least a week before the event) in order for all attendees
>>> to have a chance to read through presentations.
>>>
>>> This wouldn't forbid presentations completely, I think there's still a
>>> need for them for topics that aim at informing the audience, not
>>> gathering feedback.
>>
>> If we decide to have only a single day, then this is probably the way to
>> go.
>>
>>>
>>>> 3) When do we hold the summit? I.e. for a one-day summit do we pick May 25 or 26? For a
>>>> two-day summit that would be May 24-25 or 25-26. I suspect there may be workshops on the
>>>> Wednesday (May 26), so keeping the Wednesday free might be better. Nice is not the worst
>>>> place to spend a day :-)
>>>
>>> Yes, there will most likely be workshops, and we need to avoid
>>> conflicting with them. I expect we'll organize a libcamera workshop
>>> again. We need to align the agenda with the Embedded Recipes organizers.
>>>
>>
>> My preference is to have a 2 day summit: see how that goes. But I will talk to the
>> organizers first to make sure it fits with what their plans are.
>>
>> Please, if anyone else wants to pitch in to this discussion, then just reply!
>>
>> I didn't get much feedback, and I'm late following up to this myself since I was
>> ill. So more feedback is very much appreciated.
> 
> Part of the reasons I didn't reply is that I would very much welcome a
> 2 days media-summit, but at the same time I understand it will be a
> very busy week and the risk of overlaps with other workshops is high.
> 
> As it was mentioned, linux-media has many sub-projects and not
> everyone needs to be involved in all discussions but a few people.
> 
> If we split the discussion in 2 days, it would be useful to try to
> split the days per topic ?
> 
> It could be vertical:
>   - in example one day codecs one day camera

This might not be a bad idea. Codecs and cameras are by far the most active
areas. And smaller topics can be 'sprinkled' over both days.

> 
> It could be horizontal:
>   - in example one day developments, one day process and maintainership
> 
> I guess it will depend on what the proposed topics are.

I've sent off an email to the ER organizers to get an idea of what their
plans are.

Regards,

	Hans

> 
>>
>> Regards,
>>
>> 	Hans
>>
> 

