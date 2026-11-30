Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046152;
	b=4nP4BEg0c+9V6ukNmaRmsDohFYpSG/y5jQh6uap3JLQ9biHlEfvzCHhUjF6fHCcAMHdZ
	 ghfXLNnehEESHGjlC/f+KRY/gRl1S0AGAUc+vVDn3wLjvrG2Ps2srgP2uZbbuDcoX0/QU
	 VawefMmeXbDZytfIFRyk3DN+aWen2ZVbKCMSg1r7+FTRxt8Z9DD9gBXT5jwJHvVNb+imI
	 X7tfW7JZB+tAe/l/Q14qoWwuNTNVkY+DOhjzd75DvnUBOOdlRRF6TrGMMSD5RYbDIK1aY
	 S/cr2wmnmuhRMZ8fH3rV7M7rfYGzDPN8uE2lhxqqQ00FqNcpNyLgd2GU61AvUuKX5IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046152;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Gb/rC6GNRbn4m05TgvH/TyHmVI/I0pg0DpYxFAo7NRM=;
	b=Sj/bS8/38u/gLDMLJKfqd4oFlLBeH/Wjfeg3FPUy6UvdkZtpyYXqTrvUF83vyc3l2qkj
	 NjB4efb5/yNyUbogLmPRsLEpd9opRXL8bc3zt+EScd9DyTw5hm+sfOZIdsEr9uKfd1e04
	 5wiRd4X7ZU2NhWxj6VLk6b1pV7PlYItfVTaDxmz/BFYgh4eKMNLlW0CaFieqyIgfKJhR4
	 Fi772zVmZWPIn73wW9F+zG/Nt1F5vwbN+gHt1ebkRhENaef+rSmRK+6dxh/qPyonJdURN
	 dp1Y/lrnabbcJAD9QP9qyNQW60k7WnEHMr2A8h4zY/UUCw0DqcUc8aNvi2KatvctRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7VCW98v;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C7C606A325
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7VCW98v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796046152; x=1827582152;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Gb/rC6GNRbn4m05TgvH/TyHmVI/I0pg0DpYxFAo7NRM=;
  b=T7VCW98vMF7g9wv9dzM5f9xJZ4Y7Ew2oxByf2sNTZBWPlcOFKyA7KB2c
   45Zu0MLvSirk2umacEwT8ZonqUtxcrNkml0okIY5icByz7AEsoiE2IXYt
   vUpbRSYY6/XubMepiMA+Le+ggoLMGX/9xdpGdMqRSWI8j2Vf1gDtHFgrU
   Zccd6CXZL+3rtEm2OXPEQ1ljln1rVA0cVy9pK1FGD7hNsD+Djk9QPbqMt
   Ri/PDjMrJhil5X2LPW9Ui230jNyiD6z+iA2SsPS67p09Ya+gXWq2NaNT5
   PLePmkwIFGHTW0CUn6/102Ka2IjoAkLxvHxKwg5zUBzoqftUfjrRFndJx
   A==;
X-CSE-ConnectionGUID: BP4ZDpubQ/26KyFr9TNHAA==
X-CSE-MsgGUID: 6oSHP47US7GCE+wLUxEjhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4864797"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4864797"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:42:31 -0800
X-CSE-ConnectionGUID: HftkEVw5TWKFYRRYHon1tQ==
X-CSE-MsgGUID: bJC10Jm3Q/qEwSNoaA3fvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12793204"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.121])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:42:29 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 476B1123268;
	Mon, 30 Nov 2026 15:42:26 +0200 (EET)
Date: Mon, 30 Nov 2026 15:42:26 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-media@vger.kernel.org, laurent.pinchart@ideasonboard.com,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Mattijs Korpershoek <mkorpershoek@kernel.org>
Subject: Re: [PATCH v3 19/29] media: nxp: imx8-isi: Use
 v4l2_subdev_get_frame_desc()
Message-ID: <aw19QsJyqKYVfv1v@kekkonen.localdomain>
References: <20260824121451.3348583-1-sakari.ailus@linux.intel.com>
 <20260824121451.3348583-20-sakari.ailus@linux.intel.com>
 <CAD++jLmJUvYUSf0_TKPOW69UKhsEPRtO19=M8whkTnDHFLyOTw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmJUvYUSf0_TKPOW69UKhsEPRtO19=M8whkTnDHFLyOTw@mail.gmail.com>

Hi Linus,

On Fri, Sep 04, 2026 at 02:44:59PM +0200, Linus Walleij wrote:
> Hi Sakari,
> 
> thanks for your patch!

Thanks for the review.

> 
> On Mon, Aug 24, 2026 at 2:15 PM Sakari Ailus
> <sakari.ailus@linux.intel.com> wrote:
> 
> > Call v4l2_subdev_get_frame_desc() to obtain the frame descriptor. This is
> > preferred over calling the get_frame_desc() pad operation directly.
> >
> > Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> > Reviewed-by: Frank Li <Frank.Li@nxp.com>
> 
> This patch is affected by the feedback I already provided on patch 10/29,
> that the i.MX8 crossbar isn't just selecting CSI2 inputs but also some
> other stuff. Different "gaskets" as it calls it.
> 
> Other than that it looks fine.

The driver doesn't appear to determine the type of the interface in
question, apart from using frame descriptor type.

I'm leaning towards trying both when the interface isn't known.

-- 
Regards,

Sakari Ailus
