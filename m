Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752122;
	b=thqES86mfLCIy1TzSbE0UOjiiyNzwnU/aJbZqkANepCrF/L05Q7UW0pudclIs1poIcJb
	 2KYMdXEvFkGvfFGHdePVUd7LVl6UyNajHmjLyE1HDJQiwfud7BagwS7r8cmcqHP/qg0nv
	 R3nynx0QHE/HFEYuNMqRlUJWjiz4ml9m5vqfB/SXaJTk5Vh8SyFf5UxgMH96xSfBi9OjM
	 9Tfe6LNpMVbIKajWfa8tmnvdXr9eiVuWCKnWFIVG9LZH2uqtyaV60qp/r+9YlfFiNxbTk
	 nZCTDr3pki4PSNnfCfMfRmcFQ/4KpKdmdDZiE1j9QhB7BkG/3BmGmV/Qt9oDEJ+Iw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ksDeI/tvk5r/NxwYkON5S5JgoAF/TwB7eWxNt1bv2pg=;
	b=5GxZHvuFQDW3ueb2G71ZGH5EDYbehznbiAIi7CfdLYita86tViozjXeXZeGeuvefbqN3
	 iK5GrhDdRZkLJRT70bVJVzxt9YXI3SrgLlpMmg7rzDadeUZgNSAKpu6+yfV6imOuR5n4Z
	 Gz369UpclkS84huo5P/Ge+WgrsDTEHAKZacVvOgx1wWdIfuu74hmwAnrrsxTUuGaxN144
	 +92W3rDgV8E+R7NBwlUHkgtiSiHlfbgjgO9blVoDcSzSrrxhJdYD838TMOsIhwsksvy8n
	 F7CfvYboaN8iOhibenAni7vfa+2DrukaWOa2Pwd6DgxoHtxT0hEu/VACYJT01on2KkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edOjABeF;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3DD606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 17:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=edOjABeF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796752121; x=1828288121;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=ksDeI/tvk5r/NxwYkON5S5JgoAF/TwB7eWxNt1bv2pg=;
  b=edOjABeF/dJbJfig2SHYX9e2Ci8DeddoIprCDzRuWJ6G2AKb7YxyYZLq
   ZKkdzkyjVdftq4oTnStopzkyfEaJ0r/L+GPSgtvfhgQKcZWQYv6ktIjC1
   lVDBWwThqMfxN112L1YGvuAsk/qBnZmPGMLR2i+XbQ0xxiWSAz6u5QYyz
   pKN2ShzDr/tQjW3XbNULUrTTIntfYdqtRUZVe3uIRRPU+30tGQ4/I0w3o
   8mo+z6wZTBTEtqIPBaxsO1ifLX8dfA5xkC8nwdBJQocWfanPepXdN4sC2
   X3CiW1OLaPB92StlzB+BCg7BXCmU5S0ZKt92zZL86ajX17zKntahwrGaF
   g==;
X-CSE-ConnectionGUID: nbvt2nZ3Q1G+kaPUD1+APQ==
X-CSE-MsgGUID: Mba+4M3UQ/WT05HjCm3NBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5813767"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5813767"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:48:28 -0800
X-CSE-ConnectionGUID: nvNkDsLqQYqi418BSpAEZg==
X-CSE-MsgGUID: 6AQopfbDRAe2c2Qr3l13EQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15247247"
Received: from mkosciow-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.245])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:48:27 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id E0E501229A3;
	Tue, 08 Dec 2026 19:48:23 +0200 (EET)
Date: Tue, 8 Dec 2026 19:48:23 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
	linux-media@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: Re: [PATCH raw2rgbpnm v2] Fix sign-compare warnings on 32-bit
 platforms
Message-ID: <axhC54a3xey1SR7w@kekkonen.localdomain>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
 <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
 <20261206174822.GA1344126@ragnatech.se>
 <008cdb02-c41c-44d8-ae8a-4a6a6ec9b43b@benettiengineering.com>
 <b5c0aea9-6c55-44da-9c35-d39cd578d97e@benettiengineering.com>
 <20261208144946.GB2085107@ragnatech.se>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208144946.GB2085107@ragnatech.se>

Hejssan,

On Tue, Dec 08, 2026 at 03:49:46PM +0100, Niklas Söderlund wrote:
> On 2026-12-08 15:12:45 +0100, Giulio Benetti wrote:
> > On 12/8/26 3:02 PM, Giulio Benetti wrote:
> > > Hi Niklas,
> > > 
> > > On 12/6/26 6:48 PM, Niklas Söderlund wrote:
> > > > Hi Giulio,
> > > > 
> > > > On 2026-12-06 17:43:03 +0100, Giulio Benetti wrote:
> > > > > On 32-bit platforms long and unsigned int have the same size, so
> > > > > comparing the long file_size with an unsigned int value triggers
> > > > > -Wsign-compare, which breaks the build as werror is enabled by default:
> > > > > 
> > > > > raw2rgbpnm.c:173:36: error: comparison of integer expressions of
> > > > > different signedness: 'unsigned int' and 'long int'
> > > > > [-Werror=sign- compare]
> > > > > raw2rgbpnm.c:185:23: error: comparison of integer expressions of
> > > > > different signedness: 'long int' and 'unsigned int'
> > > > > [-Werror=sign- compare]
> > > > > 
> > > > > Check the value returned by ftell() against UINT_MAX right after
> > > > > getting it, and store it in an unsigned int variable, so that the later
> > > > > comparisons are between unsigned values and the casts can be dropped.
> > > > 
> > > > This is reworked, and also addressed, in a series fixing NV formats [1].
> > > 
> > > I've completely missed it. Thanks a lot, going to use that one and send
> > > a new iteration to Buildroot.
> > NAK: The series drops one of the two original errors, but get_file_size()
> > still declares long file_size and keeps the > UINT_MAX check, so the other
> > one now lives in the helper. So I'm going to keep
> > my patch as is and once you release a new version of raw2rgbpnm I will
> > rebase.
> > 
> > Problem is that you still need:
> > ```
> > --- a/raw2rgbpnm.c
> > +++ b/raw2rgbpnm.c
> > @@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
> >  	if (fseek(f, 0, SEEK_SET))
> >  		error("fseek");
> > 
> > -	if (file_size > UINT_MAX)
> > +	if ((unsigned long)file_size > UINT_MAX)
> 
> Ahh, cool thanks. I will update my patches.

I'm afraid I just applied them as they seemed fine. :-) Please post patches
on top!

-- 
Sakari Ailus
