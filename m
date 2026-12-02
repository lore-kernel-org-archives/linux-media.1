Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219102;
	b=4EbweFyD88yGTRBS9pWDOvZHpCx/uxk5Xp17SpN3on8Q370Q+Oi628nZotl/6m7ygpuk
	 HJ6YqHbf9oc4XCfIhcGHaqf6Rub8z9IFBFufOYN8ta8ZimorEbYBmR4csyYO5iffv4e8p
	 2E8dUhcp1KHaxfxVdnMjVwvxbp+bwJEuWwXVfqHdBXUcG/JdVVsU90S+1aJW3zbn6zzeB
	 UWvYR5YH1qdJ9yQVKStHfDHhAHaroeyLqBg6gD/x3fvKWyHxESVfRMhuNGqNUbgQ7iNX3
	 0Igv/gAqeXmZ/HpGtZ8OvqVQJqnAFB5C2fCFgaPM7A1ayBd3HpJHS1blJ5ZqfZtsS1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219102;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=h5vIWLlSbKTxXVyubEyYOTJMyjIlGIBFbWFIQiNSyFM=;
	b=CPfzPOOHbqYZkKpJucdmOIK2VlkOy1UMhUhmvMIpE/zWaFONsgXN3c90F4AOxPIL2kJP
	 8Z/ICr+Lc5xq1V8LZsJagPAWCadneIrD2Ibhr2IMp9sj7PVxeHIjH5hgkQVcEy1dGZL0X
	 NFI1k6g7mZwuvJm8IqQgWEWQAxFFOy1bcr2vU69RjPFIiz03oSqbn3ueujCf0saMs4lHY
	 EySvU+xtj2ufh9KVeVY2RR4d2ifmllXibJuRgUcea17YRF9iraUFI//qG8a5bFD3jV3jy
	 l3Pl089MaK9QkS+NdkO69xoVajuDmbXPrR7Oa4qHwP0E4siLU+5FRgq7MybYCTUVEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB9NTKa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1160A606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 13:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB9NTKa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8CBB1F000C1;
	Wed,  2 Dec 2026 13:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219101;
	bh=h5vIWLlSbKTxXVyubEyYOTJMyjIlGIBFbWFIQiNSyFM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=fB9NTKa8PC0iQN74OtYWDnM4usQjdESwwD/jrVax/JfuLcdb3wFmcWbn/S6r9qQYt
	 Iml3iiOtAcBtUYv4R/uhTqkybOo+jwkVumBrK/3hVweAlwFhCaEV/c8YAIWX9rXm/V
	 5DWbUltm7l7me9crd5oPb3RXEI9rSCErb2mekgXTg8d5U75yoc+k7sbOETiqlojzjQ
	 fLmpcTAzjIbcINDsqngsRp8fDUrkLcKpNiyL1IOWm/HVs2Oy3XlfxnpeM1Q8MfotK9
	 sHCLlolt903WdDAUiBcr5smj2TZRq909j9yKbyE/cU9pC3VQa/2JEHkdbsmURrDW0E
	 1lepIwbJqNi7A==
Message-ID: <2bf4e131-d44f-4d5c-b251-5d25d0a7b1ab@kernel.org>
Date: Wed, 2 Dec 2026 14:44:58 +0100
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
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Linux Media Mailing List <linux-media@vger.kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
References: <adeb9e3e-ba93-420f-a9c6-f56a7d3b6bbf@kernel.org>
 <20261111142158.GA192350@killaraus.ideasonboard.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261111142158.GA192350@killaraus.ideasonboard.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/11/2026 15:21, Laurent Pinchart wrote:
> Hi Hans,
> 
> On Wed, Nov 11, 2026 at 11:12:00AM +0100, Hans Verkuil wrote:
>> Hi all,
>>
>> I propose to again co-locate the Media Summit 2027 with Embedded Recipes:
> 
> Thank you for taking the lead in organizing the media summit once again.
> 
>> https://embedded-recipes.org/2027/
>>
>> That conference is on May 27-28 (Thursday and Friday), again in Nice, France, but at a
>> different venue.
>>
>> I have three questions:
>>
>> 1) Should we use the same meeting room again in hotel Campanile? I really liked that meeting
>> room, and the price was reasonable. It is a 20 minute bus ride from the new ER venue, so
>> that's not too bad.
> 
> It was convenient. The main downside was the very limited interesting
> lunch options around, so we may end up in the same restaurant again.
> It's not a good enough reason to move to a different venue, so no
> objection against the Campanile.
> 
>> 2) Should we do a two day summit? The Media Summit from this year really had too many
>> topics and we had to rush at the end. So either we stick to one day and I have to be
>> more strict with regards to the number of topics, or we expand to two days, but keep it
>> shorter (e.g. start at 10 AM, stop at 17 AM or earlier). Stopping earlier also makes
>> it possible to split off in smaller groups if there are specific issues (not directly
>> part of the Summit) that people want to discuss.
> 
> This is a more tricky question. Two days is a lot in a crowded week. I
> understand that Embedded Recipes will be part of an "Embedded Week"
> again next year (and this overlaps with the third point below).
> 
> We definitely ran out of time last year.  I'd argue it was caused by not
> just the number of topics, but also their nature. There were quite a few
> topics that were of interest to only a very limited number of people in
> the audience. Part of the trouble is that there are a few core people
> who are interested in most topics, so splitting in two groups for half
> of the day would likely not be a great solution either.

It's unavoidable, I think, given that the media subsystem consists of
multiple sub-subsystems that are quite specialized and with little or no
overlap with the other parts of the subsystem. Even though not all topics
are of interest to everyone, it is still good to learn what is happening
in other parts.

> 
> I wonder if we should try the LPC style, where sessions focus on
> discussions instead of presentations. Some of the topics this year had a
> long presentation for limited discussions. This would require topic
> leads to submit the presentation ahead of time (with a very strict
> deadline of at least a week before the event) in order for all attendees
> to have a chance to read through presentations.
> 
> This wouldn't forbid presentations completely, I think there's still a
> need for them for topics that aim at informing the audience, not
> gathering feedback.

If we decide to have only a single day, then this is probably the way to
go.

> 
>> 3) When do we hold the summit? I.e. for a one-day summit do we pick May 25 or 26? For a
>> two-day summit that would be May 24-25 or 25-26. I suspect there may be workshops on the
>> Wednesday (May 26), so keeping the Wednesday free might be better. Nice is not the worst
>> place to spend a day :-)
> 
> Yes, there will most likely be workshops, and we need to avoid
> conflicting with them. I expect we'll organize a libcamera workshop
> again. We need to align the agenda with the Embedded Recipes organizers.
> 

My preference is to have a 2 day summit: see how that goes. But I will talk to the
organizers first to make sure it fits with what their plans are.

Please, if anyone else wants to pitch in to this discussion, then just reply!

I didn't get much feedback, and I'm late following up to this myself since I was
ill. So more feedback is very much appreciated.

Regards,

	Hans
