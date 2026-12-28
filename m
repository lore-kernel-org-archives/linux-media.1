Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466767;
	b=Ezn0d26FVQ+ve25OuMs47cMtkGa0qQ3GlAysU7JDlF/bp9QGj63aQJy6+p761NOj/30q
	 KsrkgS0q2EDGB8FYjGcTu07YOfpvYwlxAibGbDQfJuJ0hhlP2YYI2aohPAf3noKDBnD4h
	 1E2xcTHRqIcKZtM8ooQhZ0x6A8yN30SeGYuS1+y0AwLe2KG9jYokhU1gwwTxCqbVeooYq
	 f3tcDkNly7eSQLe4fLbygyYJVYgkjeCN2DBDrZ3XH2g3Nt/BEy53XnDGD9x6xjJYkrPya
	 AddNnLE9u4v2GDRsDbS6kCsNfOUPj7nPYWqghDsU6wCsoatOIDmCjYikvt03HdPsZog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466767;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=anmbzZnqH5RTauTl3Ze9Q40lNDVZa50Bw15LUKobMkE=;
	b=4z6Cb5edvJMDUcybPSBWEpde3Y/WBBT0VfZoIUVqHNzuedpdkFmM6KwQjR5eIDbcjU9u
	 x8rIteo4m25/Qb9UICmQKUyT1EG1AWC6DjcZEzVIoXChadLhn2GLn5z398SZ4DhnoiGqr
	 Xqjjc2K0M17dWYmFJPllp4AjVJFVhN+v4CqJjx6mZ3FIDWHXkKic/G5yV4YfTZNON18c0
	 TMQrOZyH7rgZ1y53m17ArP4mAerplu7J8wba3xaQV8i733JqorhObz4D7xs2paHgXtrei
	 OE7DsyXhtDTGUDVv4N9KCGAQeX5LiSCQutGibS5ye6EA0nc7MyPdIsC6q5xHYdfM16A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tVdfoXy6;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB37606A68A
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 14:06:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB37606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tVdfoXy6
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 6025724A;
	Mon, 28 Dec 2026 15:03:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798466586;
	bh=hzrlB8GswKPjAAWdm84HW/FmExQu76r33eH/Csm1NUk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tVdfoXy6CJfKCDgoVPbHfu/vMIFGUKLM/aWAgLS+wmeHVzDD8AbEgpYsj6A9g5/Sl
	 IR6+TmMMij2Fs3715Xap7jO2m6PGXvTsXK62j/CeNqh3NwodxDEZhkOXF1n7MPTkBN
	 BpZJr3/IJ8OJgMtWhC7k3sUVzlsXupUFMGkIuv+E=
Date: Mon, 28 Dec 2026 16:06:03 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
Message-ID: <20261228140603.GA1993524@killaraus.ideasonboard.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>

Hi Hans,

On Sat, Dec 26, 2026 at 12:41:35PM +0100, Hans de Goede wrote:
> Hi All,
> 
> Ideally sensor drivers should support arbitrary output resolutions through
> optional binning + setting a crop window. But in pratice most vendor
> written sensor drivers use an approach with a fixed mode list.

And that should stop :-) We have engaged with vendors over the past
years, and positive results are starting to show. I want to continue in
that direction and slowly start pushing back on mode-based drivers.

> Recently we are seeing the community upstream support for more and more
> camera models on phones / tablets / laptops based on out of tree mode-list
> based sensor drivers. This is a good thing, but there is a lot of boiler-
> plate being copy pasted in all these new drivers and often this is gotten
> wrong or deprecated functionality is used.
> 
> This series introduces a set of v4l2 mode-list sensor helpers which contain
> all the common/duplicated code between sensors allowing the driver to only
> contain the really hw-specific bits like mode register lists and setting
> controls.

Before doing that, you need to define a clear API. The common raw sensor
model defines how V4L2 API elements map to sensor features. It only
supports dynamically-configurable drivers at the moment. Standardizing
the API for mode-based drivers is a prerequisite, we can't define
helpers without a defined behaviour.

> Advantages of this are:
> * Avoid duplication of the same hard-to-get-right boilerplate over and over
> * Making it much easier to review new drivers, since most of the problems
>   are often in the boilerplate code or using deprecated ways to do things
>   which will now all be gone
> * When the new "Common Raw Sensor Model" lands, support for this can be
>   added to the new v4l2-ml-sensor helpers, making all sensor drivers
>   converted to the helpers support the new model in one go
> * Instead of extending drivers to support the new "Common Raw Sensor
>   Model", they can be converted to the new helpers reducing the amount of
>   code and often fixing a bunch of subtle bugs at the same time.
> * Sensor drivers based on/moved to this always use the newest v4l2-core
>   functionality, like:
>   * Use sd_state + active-sd-state locking instead of DIY locking
>   * Use [en|dis]able_streams ops instead of the deprecated s_stream op
>   * Proper runtime-pm, with 1 second autosuspend to avoid needless
>     power-cycles on quick stream stop + start
> 
> This v1 series only converts the ov2740, which might not be the best choice
> because that is also one of the sensors getting metadata support in the
> "Generic line based metadata support, internal pads" series (1).
> 
> For v2 I plan to also convert the ov02c10, ov08x40 and gc0310 drivers.
> 
> Eventually I want to also support sensors which support arbitrary output
> sizes though set_selection with the crop-tgt.
> 
> But one thing at a time for now I would really like to see the current
> helpers (patches 1-3) landed + a couple of conversions as examples (1),
> so that we can start telling people who submit new drivers to use these
> helpers instead of adding even more duplication of all the boilerplate.
> 
> So I hope we can get this reviewed and merged into next during the 7.5
> cycle.
> 
> Note this series is based on "Merge tag 'media/v7.5-1' of 
> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media" rather
> than on media-committers/next .
> 
> Regards,
> 
> Hans
> 
> 
> 1) I don't want to get in the way of the metadata series making progress,
> so I'm fine with only converting the ov2740 driver over to the helpers
> after that lands. OTOH it might also be interesting to directly add
> metadata support to the helpers as part of that series (behind a flag) to
> make it easier to add support for metadata to more sensors. Either way
> works for me.
> 
> Converting the imx219 driver should also be doable and that is one of
> the drivers the design tries to take into account, but that is the other
> driver supported in the metadata series...

The imx219 driver should instead become freely-configurable.

> Hans de Goede (5):
>   v4l2: Add v4l2 mode-list sensor helper
>   media: v4l2-ml-sensor: Add flip support
>   media: v4l2-ml-sensor: Add get_selection support
>   media: ov2740: Convert to CCI register access helpers
>   media: ov2740: Convert to use v4l2-ml-sensor helpers
> 
>  MAINTAINERS                              |    6 +
>  drivers/media/i2c/Kconfig                |    2 +-
>  drivers/media/i2c/ov2740.c               | 1035 ++++------------------
>  drivers/media/v4l2-core/Kconfig          |    5 +
>  drivers/media/v4l2-core/Makefile         |    1 +
>  drivers/media/v4l2-core/v4l2-ml-sensor.c |  990 +++++++++++++++++++++
>  include/media/v4l2-ml-sensor.h           |  215 +++++
>  7 files changed, 1406 insertions(+), 848 deletions(-)
>  create mode 100644 drivers/media/v4l2-core/v4l2-ml-sensor.c
>  create mode 100644 include/media/v4l2-ml-sensor.h
> 
> 
> base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
> -- 
> 2.56.1
> 
> 

-- 
Regards,

Laurent Pinchart
