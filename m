Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221202;
	b=lLYHCKrLG3H/os1FDsFDZnuvstySnOZQgLlRb8Cy0QPFUrvqOcideF/xOTeOYuTBKb9I
	 9ix6fe5cX9a5t8NDtP/oBXuUyWiFuLm7UDv3TsfN3gPxOOUBDuDSUPVRQD5PQGFZ7WJxS
	 vdBfBLXfHl8gjAlictAt5eNWVSnJf4rrPS6SqtgqRd7XrRmvuAihBrATB5MgQ/IVeCoQz
	 koNwqSZcYW8mxxsVGpMhlsgRyDSWMmaS+3EWBPGlAdAYCjyK+mtbcYqc1jCxhA0cfMLwA
	 k4ox1A6n6N2ku0ySBn+T6sX19zbj0eNyCINncyZEQjxXIFCnpAMXxHLMktQLbe6EJCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221202;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5B8WN+cdXJIaFtERXef+jEpONgZ84BLmGFkzLjRV2rY=;
	b=qAxnUnJA1Oln5ZbIJC2W9D8aHdSH5DVNA2Pn0rkqyi/9tyTB/6qnSuGa7Cqtr1ivUFLB
	 yMQrC+cQa7eM/4VdSSS3Z5fO4sItp2W+Z+M/D9cKfvrX8yBrCgDteSP2WsjAv2a1jkYOq
	 OTo5Zs1zHKT6WiLlBQhOp0LL2hu/nifLpRHv9LbPFNJy9oFe8S+l4FKj1uiThVxd4RHgm
	 Svf36zX+D3TwW0wTONb/2Mgv9mb2KimfeM4FsMi3R9HPT9ROQ5eU5NI0q/UtBxRDw8k+S
	 89zi5xrZH7N+ukXSAkxkH3a2o37OcoHZV1CEYg/UAvonDSoCVSICA83DWbpkxPa83GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=uEwDvYRH;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C507606A332
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 14:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C507606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=uEwDvYRH
Received: from ideasonboard.com (93-46-82-201.ip106.fastwebnet.it [93.46.82.201])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 1EE3D3A4;
	Wed,  2 Dec 2026 15:17:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796221042;
	bh=E2TOdr7HSA7TlJjWi3TQheUFt9Gljc5hDWuT0eT3nME=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=uEwDvYRH8zRAK+xAEDRHJeB3vbs3KfRNHpByn97aa6gnw+AJO0SiUhuKM0X8eiVmY
	 dnXnHXbzvts/gqOkELjJGHJQb9y0HsSnOW4jcbIurNYHrveSnROCg1Hp0QxGjKJtf8
	 OJZIKRZsGxVV7uBgm/RtkHJDYbpRuvQxIb/Ijsfo=
Date: Wed, 2 Dec 2026 15:19:57 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Linux Media Mailing List <linux-media@vger.kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [RFC] Media Summit 2027: one or two days?
Message-ID: <axAnZxWe3MbYMiiD@zed>
References: <adeb9e3e-ba93-420f-a9c6-f56a7d3b6bbf@kernel.org>
 <20261111142158.GA192350@killaraus.ideasonboard.com>
 <2bf4e131-d44f-4d5c-b251-5d25d0a7b1ab@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2bf4e131-d44f-4d5c-b251-5d25d0a7b1ab@kernel.org>

Hi Hans sorry if I reply just now

On Wed, Dec 02, 2026 at 02:44:58PM +0100, Hans Verkuil wrote:
> On 11/11/2026 15:21, Laurent Pinchart wrote:
> > Hi Hans,
> >
> > On Wed, Nov 11, 2026 at 11:12:00AM +0100, Hans Verkuil wrote:
> >> Hi all,
> >>
> >> I propose to again co-locate the Media Summit 2027 with Embedded Recipes:
> >
> > Thank you for taking the lead in organizing the media summit once again.
> >
> >> https://embedded-recipes.org/2027/
> >>
> >> That conference is on May 27-28 (Thursday and Friday), again in Nice, France, but at a
> >> different venue.
> >>
> >> I have three questions:
> >>
> >> 1) Should we use the same meeting room again in hotel Campanile? I really liked that meeting
> >> room, and the price was reasonable. It is a 20 minute bus ride from the new ER venue, so
> >> that's not too bad.
> >
> > It was convenient. The main downside was the very limited interesting
> > lunch options around, so we may end up in the same restaurant again.
> > It's not a good enough reason to move to a different venue, so no
> > objection against the Campanile.
> >
> >> 2) Should we do a two day summit? The Media Summit from this year really had too many
> >> topics and we had to rush at the end. So either we stick to one day and I have to be
> >> more strict with regards to the number of topics, or we expand to two days, but keep it
> >> shorter (e.g. start at 10 AM, stop at 17 AM or earlier). Stopping earlier also makes
> >> it possible to split off in smaller groups if there are specific issues (not directly
> >> part of the Summit) that people want to discuss.
> >
> > This is a more tricky question. Two days is a lot in a crowded week. I
> > understand that Embedded Recipes will be part of an "Embedded Week"
> > again next year (and this overlaps with the third point below).
> >
> > We definitely ran out of time last year.  I'd argue it was caused by not
> > just the number of topics, but also their nature. There were quite a few
> > topics that were of interest to only a very limited number of people in
> > the audience. Part of the trouble is that there are a few core people
> > who are interested in most topics, so splitting in two groups for half
> > of the day would likely not be a great solution either.
>
> It's unavoidable, I think, given that the media subsystem consists of
> multiple sub-subsystems that are quite specialized and with little or no
> overlap with the other parts of the subsystem. Even though not all topics
> are of interest to everyone, it is still good to learn what is happening
> in other parts.
>
> >
> > I wonder if we should try the LPC style, where sessions focus on
> > discussions instead of presentations. Some of the topics this year had a
> > long presentation for limited discussions. This would require topic
> > leads to submit the presentation ahead of time (with a very strict
> > deadline of at least a week before the event) in order for all attendees
> > to have a chance to read through presentations.
> >
> > This wouldn't forbid presentations completely, I think there's still a
> > need for them for topics that aim at informing the audience, not
> > gathering feedback.
>
> If we decide to have only a single day, then this is probably the way to
> go.
>
> >
> >> 3) When do we hold the summit? I.e. for a one-day summit do we pick May 25 or 26? For a
> >> two-day summit that would be May 24-25 or 25-26. I suspect there may be workshops on the
> >> Wednesday (May 26), so keeping the Wednesday free might be better. Nice is not the worst
> >> place to spend a day :-)
> >
> > Yes, there will most likely be workshops, and we need to avoid
> > conflicting with them. I expect we'll organize a libcamera workshop
> > again. We need to align the agenda with the Embedded Recipes organizers.
> >
>
> My preference is to have a 2 day summit: see how that goes. But I will talk to the
> organizers first to make sure it fits with what their plans are.
>
> Please, if anyone else wants to pitch in to this discussion, then just reply!
>
> I didn't get much feedback, and I'm late following up to this myself since I was
> ill. So more feedback is very much appreciated.

Part of the reasons I didn't reply is that I would very much welcome a
2 days media-summit, but at the same time I understand it will be a
very busy week and the risk of overlaps with other workshops is high.

As it was mentioned, linux-media has many sub-projects and not
everyone needs to be involved in all discussions but a few people.

If we split the discussion in 2 days, it would be useful to try to
split the days per topic ?

It could be vertical:
  - in example one day codecs one day camera

It could be horizontal:
  - in example one day developments, one day process and maintainership

I guess it will depend on what the proposed topics are.

>
> Regards,
>
> 	Hans
>
