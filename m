Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499011;
	b=Vjq64xAQ3yj6f9AxpgV/NWDHPP3dzu169Ym/X7ETzNSfJeiP01wgJ/cjOGXn9P6auUs4
	 Yyc1CSag4yYFkFLbY11FVg6jB2KMYHNE65xHYnHxy5wh04CIHkzbHRAV5uC8e+CedOZxG
	 HAQTK+SHJlEXdQZK28ov40CI4hyaTIxgqROQ6DUF6Y49gk7Qx8cJ4klKqHmlOpuONlbLl
	 KhAue0pSdGja/027zy6J8+DTkbodQzRhC+uDLmu6FiUtxF45YRQLeXdEbtU64HIe73LPT
	 7d5TbXwszC6a4o6P/fDfVuvZXeP2WYlREvkfplhd0P6lrwVmQB+MJ4QoM2almsWmBuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499011;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ixg4Pdc29mi1c2oHWeMfRBoDEs+pdPSxZlTcb6msnUg=;
	b=YQS3TKS7JF5LkoFMG9GuOET0+5Kt6slqYu+3Th2d6eAPSKi8xxSr3frZ8cvHcSfaxrJl
	 L3wNWM4a1YmDBeZl0yMuba/JEY/ueOypGeU7RxlwcWmyLUKCdNNcj3JiYE5lQGUYm2hN2
	 OlHBXkUaeXhSlEC4pOrLt8s7CoSIm6IImsDBLQ9THohNCPdQyPly83szuqhzRSWd5ONxI
	 nUTU6Cgf7ixgNzTpgfsbVYUr5/TnKSijKmJ7lvolLzKG2Q1Ls/NIbTEe47oVOv7jbs3Os
	 GRcg1R/I55fNq1cwAzAlrqyLsEXjLRMZs9y7f6jyHVRRNLZhi1JjgjnXn4wCARcL9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="dmIm8/+L";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7CB606A335
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 23:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7CB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dmIm8/+L
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 698612082;
	Tue, 29 Dec 2026 00:00:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798498829;
	bh=tWhLNGem7UsHZZKpdI4q20rkZWGYcrflxMjqy0Bzwio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dmIm8/+L9VsSkd5+t/G9IURsuAgqnJpCcTIRYOjhJ92/G+w0SxU8zjfN5N5g7YBr/
	 +TetcS1H6Z+pD6Ywy4cEWqwyuPefwPiDQSWGgRv2FlwJR5YJGVlg3Qx9MJXfOL3KLv
	 FNaDENDWvfXPJ+gtL0EcC1P6o682wRmG0wfuH1mo=
Date: Tue, 29 Dec 2026 01:03:26 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
Message-ID: <20261228230326.GA2438565@killaraus.ideasonboard.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
 <azJ_MSRnHfCDtwIY@kekkonen.localdomain>
 <342fcd07-3516-4e10-bdf2-f44121633f8b@oss.qualcomm.com>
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
In-Reply-To: <342fcd07-3516-4e10-bdf2-f44121633f8b@oss.qualcomm.com>

On Mon, Dec 28, 2026 at 09:41:06PM +0100, Hans de Goede wrote:
> On 28-Dec-26 16:24, Sakari Ailus wrote:
> > On Sat, Dec 26, 2026 at 12:41:35PM +0100, Hans de Goede wrote:
> >> Hi All,
> >>
> >> Ideally sensor drivers should support arbitrary output resolutions through
> >> optional binning + setting a crop window. But in pratice most vendor
> >> written sensor drivers use an approach with a fixed mode list.
> >>
> >> Recently we are seeing the community upstream support for more and more
> >> camera models on phones / tablets / laptops based on out of tree mode-list
> >> based sensor drivers. This is a good thing, but there is a lot of boiler-
> >> plate being copy pasted in all these new drivers and often this is gotten
> >> wrong or deprecated functionality is used.
> >>
> >> This series introduces a set of v4l2 mode-list sensor helpers which contain
> >> all the common/duplicated code between sensors allowing the driver to only
> >> contain the really hw-specific bits like mode register lists and setting
> >> controls.
> >>
> >> Advantages of this are:
> >> * Avoid duplication of the same hard-to-get-right boilerplate over and over
> >> * Making it much easier to review new drivers, since most of the problems
> >>   are often in the boilerplate code or using deprecated ways to do things
> >>   which will now all be gone
> >> * When the new "Common Raw Sensor Model" lands, support for this can be
> >>   added to the new v4l2-ml-sensor helpers, making all sensor drivers
> >>   converted to the helpers support the new model in one go
> >> * Instead of extending drivers to support the new "Common Raw Sensor
> >>   Model", they can be converted to the new helpers reducing the amount of
> >>   code and often fixing a bunch of subtle bugs at the same time.
> > 
> > Some of this is driver specific so code changes would be needed either way.
> > 
> >> * Sensor drivers based on/moved to this always use the newest v4l2-core
> >>   functionality, like:
> >>   * Use sd_state + active-sd-state locking instead of DIY locking
> >>   * Use [en|dis]able_streams ops instead of the deprecated s_stream op
> >>   * Proper runtime-pm, with 1 second autosuspend to avoid needless
> >>     power-cycles on quick stream stop + start
> > 
> > Most of sensor drivers we have today are indeed mode based, but a number of
> > mode based drivers have been since improved to allow dynamic configuration
> > of cropping and PLL, for instance.
> 
> Right, but for every driver improved to add dynamic config, 2-3 mode-list
> based drivers get submitted in the same time frame.
> 
> In the end a mode-list based approach is what out of tree sensor drivers
> use and this is the biggest source of new sensor drivers. And there
> is a lot of copy paste going on there, with all kinda subtle issues.
> 
> This series attempts to offer these drivers an upstream path, which
> reduces maintainer effort to review / maintain these (no more pesky
> probe-error-path cleanup LLM fixes) while at the same time improving
> the quality of these drivers by offering a robust framework for them.

I'm not sure I agree with that. People taking out-of-tree drivers,
putting them through a coding agent, and posting the result, isn't great
for upstream maintenance regardless of whether or not helpers are used.
There will be nobody with enough knowledge to maintain those drivers.
The situation is of course not new, there are many mode-based sensor
drivers upstream that are in practice not maintained. That doesn't mean
this is a desired path that should be encouraged.

As I wrote separately, efforts to get better drivers are starting to
bear fruits, and that's the direction I want to take. We can't really
reject all mode-based drivers yet, but maybe we could restrict
mode-based support to a single, full resolution mode as a middleground
approach.

> I replied to 4 pending mode-list drivers asking their authors to take
> a look at this framework as an alternative to base their patches on
> and that is just the tip of the iceberg.
> 
> > What concerns me most in the approach taken in this set is that it makes
> > multiple assumptions on how the sensors work. For drivers to gain more
> > capabilities or that if something in the framework doesn't fit for the
> > driver (there are often subtle differences here and there), they cannot
> > use, either right from the beginning, or no longer use the framework. Sure
> > you could add more capabilities to the framework, but it'd probably become
> > rather hairy quickly.
> 
> I don't disagree there are certain assumptions in the framework. But in
> the end 90% of all the drivers do everything the same way. We may need
> to add some exceptions (flags and/or offer custom callbacks) but I really
> do believe there is a lot of value in significantly reducing the duplication.
> 
> Also this is all internal API we can always change things or if it turns
> out necessary for some drivers go back to 
> 
> > What I think could be done is
> > 
> > 1. Add helpers that do not make assumption on features. There may still be
> > some room for this.
> 
> The problem with this approach is that some of the value of the framework
> comes from having all the helpers combined in a single place.
> 
> E.g. things like taking care of adjusting the exposure value limits when
> changing vblank requires using both the ctrls part as well as the mode
> struct of the framework.
> 
> > 2. Add helpers that work on a single property of sensors, so we could
> > potentially have multiple such helpers drivers could pick one of to
> > implement a particular feature.
> 
> For the next version I'll try to separate out various helpers into
> more standalone helpers, with some data put into separate structs,
> so that e.g. all the power-sequencing functions can also be used
> standalone instead. But I plan to also keep the do almost everything
> helpers as helpers on top of that approach as I still believe there
> is value there.

One thing I learnt from DRM/KMS is that helpers are often better than
midlayers. Instead of trying to standardize a one-size-fits-them-all
midlayers, a set of helpers that drivers can pick from would be better.
They can then easily implement custom version of some operation
handlers, and use helpers for others, depending on the needs of the
device.

There are areas where a midlayer approach makes sense, when we can
really guarantee that 100% of sensor drivers will behave the same way.

> Note I'm working on converting more drivers and I expect most of these
> to work well with the framework. I hope you can agree that if say
> 5 different drivers can use this without needing any custom handling
> that the lines-of-code reduction that gives alone is enough to at least
> give this a try?

Please don't put too much time and effort converting many drivers before
we agree on the architecture, otherwise you may need to redo quite a bit
of work.

> > As Laurent noted, the metadata series (nor the CRSM in it) do not address
> > the UAPI issues some mode based sensor drivers have, in particular
> > selecting a mode when it e.g. assumes certain cropping or binning
> > configuration. V4L2 API assumes these configurations are independent and
> > (virtually) always that is the case in hardware, too.
> 
> Right, I was sorta expecting the the CRSM to already take care of this
> for mode-list based drivers too. When I can make some time I'll take
> a look at this and see if we can extend the API docs there with how
> the CRSM will behave for mode-list based sensors.
> 
> I don't see why the CRSM model would not work for mode-list based drivers,
> mode-list drivers will just only accept certain combo's of crop + binning.
> I definitely am expecting mode-list drivers to also move to the internal-
> pads design. As stated I actually want this mode-list based sensor
> framework to make it easier for existing mode-list drivers to move to
> supporting the CRSM.

What really matters to me here is to standardize the userspace API, and
document it. We don't necessarily need to depend on internal pads if we
want to merge helpers before Sakari's series gets upstreamed. That being
said, I think that the last step to get it merged is for Hans Verkuil to
review the patches, so I have good hopes we'll target v7.6.

> I expect that even real drivers will not accept any random combos because
> of hw-limitations.
> 
> I do agree that nailing down a proper userspace API for this is important.
> 
> Regards,
> 
> Hans
> 
> >> This v1 series only converts the ov2740, which might not be the best choice
> >> because that is also one of the sensors getting metadata support in the
> >> "Generic line based metadata support, internal pads" series (1).
> >>
> >> For v2 I plan to also convert the ov02c10, ov08x40 and gc0310 drivers.
> >>
> >> Eventually I want to also support sensors which support arbitrary output
> >> sizes though set_selection with the crop-tgt.
> >>
> >> But one thing at a time for now I would really like to see the current
> >> helpers (patches 1-3) landed + a couple of conversions as examples (1),
> >> so that we can start telling people who submit new drivers to use these
> >> helpers instead of adding even more duplication of all the boilerplate.
> >>
> >> So I hope we can get this reviewed and merged into next during the 7.5
> >> cycle.
> >>
> >> Note this series is based on "Merge tag 'media/v7.5-1' of 
> >> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media" rather
> >> than on media-committers/next .
> >>
> >> Regards,
> >>
> >> Hans
> >>
> >>
> >> 1) I don't want to get in the way of the metadata series making progress,
> >> so I'm fine with only converting the ov2740 driver over to the helpers
> >> after that lands. OTOH it might also be interesting to directly add
> >> metadata support to the helpers as part of that series (behind a flag) to
> >> make it easier to add support for metadata to more sensors. Either way
> >> works for me.
> >>
> >> Converting the imx219 driver should also be doable and that is one of
> >> the drivers the design tries to take into account, but that is the other
> >> driver supported in the metadata series...
> > 
> > The metadata series makes cropping freely configurable in the imx219 driver
> > so I understand it's already out of scope here.

-- 
Regards,

Laurent Pinchart
