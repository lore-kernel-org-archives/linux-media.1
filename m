Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798471471;
	b=2a4pRbYHNj8gfur/wpajKEr/dNBU8QwCbWjk6E+8ZWd5I1TIjGVEgHqJTYhRXQPWPtj8
	 4Hmw/+Ma/NV28B+kAtrn4Gis0skBTyG55wEMAjP15F3Zs0Cb0/SQkNxc0GJC4ilqTPcZs
	 537hwPYyNQQXnURbTYk+S5TVBqAUFa1l/q9Mm/xyOku9OCRD0PIQsLIWK0/lpLw8XXjk8
	 84qe1gp8Sxx3l1IIHw+0PlPb9ZLcNepDCRKzCT3SrDMWsYeluNlw3GQ0Fb/ZeTsdiXMki
	 amyA66hkskdBPHdHpBoYfXK1LADOKZr5cvyZFYsYo65T184aetJCfgjPADmLKbYrSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798471471;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WtVZkWf07TaUJnYLr1ITVBzyIEq+rtmW4Im4JB2Y2BQ=;
	b=OU+vGmHvRG3jhTQiW+2L8oskRadPrQuvYnys78iEroLPuWK89Ii0iPjvknx5zYHEgakq
	 WikcRy+9jMBwYQqsoyOd/SHiL8Fe0XU05Kv8pOrtTFEX1IktXkEWaSBZMDM27qfkE+PSC
	 I1cTf1xT//R+xMahG4NDLqsNyAf9Uzk+lQoW0h6QtEAtMegGDn95Pgs74+JexphETCTpZ
	 La18GqR+u+63Jxk8WvIIDl2MSksiOzoXdO23EybI9RT77DanhoOzc+WDv7MWLLPrNaBgT
	 5yLdrpjnLBCC9zl91HpI29E0FwWfQ45hB4ALlBSYVWDBzvkCLSRxickXweYcq1sjvCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4GzOqPD;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E334606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 15:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E334606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4GzOqPD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798471470; x=1830007470;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WtVZkWf07TaUJnYLr1ITVBzyIEq+rtmW4Im4JB2Y2BQ=;
  b=J4GzOqPDvwgaXv1JODz8Dv8Tyie5W1YFDbUzHnvcrFtd4FuRrjBknmSL
   6MjgmCI6F7q6pNJZfGJIFEhBja9IOAQbrzZ2QMWjlVkkubJFBFXDxrLUo
   wjzqxV5Oj7CWlR3rrOahehyTUsbEC1Ak2xDf2Xc0MTCdc7lIKYvv/nvc5
   BmK8CLiKePt4XebrhnJ6FTdOVtPA8P2EdLMr+ObAtnU7SU568Dipds4aw
   ug4yASsTDj+OOYXoowMokVgmPQD/Py6Y2IfotnTyfkC1IWab0lBPnbiyB
   jDXBCovysqKI9SCpQ+ikT8/lm9JiRTHfjdhnJKgik8RnZ6Axxe1tfv0m4
   w==;
X-CSE-ConnectionGUID: p8QNcNq9SSi4D5tT80H7lg==
X-CSE-MsgGUID: Kef8PkDUQzG3M9v7jxk5Tw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7412364"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7412364"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:24:30 -0800
X-CSE-ConnectionGUID: K6on3gzzSYS1Ww6bC+8IAQ==
X-CSE-MsgGUID: Cjton8dnQ9CZwHuqAaILvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20192891"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.165])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 07:24:28 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id DFE47121B03;
	Mon, 28 Dec 2026 17:24:33 +0200 (EET)
Date: Mon, 28 Dec 2026 17:24:33 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
Message-ID: <azJ_MSRnHfCDtwIY@kekkonen.localdomain>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>

Hi Hans,

Thank you for the patchset.

On Sat, Dec 26, 2026 at 12:41:35PM +0100, Hans de Goede wrote:
> Hi All,
> 
> Ideally sensor drivers should support arbitrary output resolutions through
> optional binning + setting a crop window. But in pratice most vendor
> written sensor drivers use an approach with a fixed mode list.
> 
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
> 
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

Some of this is driver specific so code changes would be needed either way.

> * Sensor drivers based on/moved to this always use the newest v4l2-core
>   functionality, like:
>   * Use sd_state + active-sd-state locking instead of DIY locking
>   * Use [en|dis]able_streams ops instead of the deprecated s_stream op
>   * Proper runtime-pm, with 1 second autosuspend to avoid needless
>     power-cycles on quick stream stop + start

Most of sensor drivers we have today are indeed mode based, but a number of
mode based drivers have been since improved to allow dynamic configuration
of cropping and PLL, for instance.

What concerns me most in the approach taken in this set is that it makes
multiple assumptions on how the sensors work. For drivers to gain more
capabilities or that if something in the framework doesn't fit for the
driver (there are often subtle differences here and there), they cannot
use, either right from the beginning, or no longer use the framework. Sure
you could add more capabilities to the framework, but it'd probably become
rather hairy quickly.

What I think could be done is

1. Add helpers that do not make assumption on features. There may still be
some room for this.

2. Add helpers that work on a single property of sensors, so we could
potentially have multiple such helpers drivers could pick one of to
implement a particular feature.

As Laurent noted, the metadata series (nor the CRSM in it) do not address
the UAPI issues some mode based sensor drivers have, in particular
selecting a mode when it e.g. assumes certain cropping or binning
configuration. V4L2 API assumes these configurations are independent and
(virtually) always that is the case in hardware, too.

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

The metadata series makes cropping freely configurable in the imx219 driver
so I understand it's already out of scope here.

-- 
Kind regards,

Sakari Ailus
