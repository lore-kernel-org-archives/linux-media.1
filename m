Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674232;
	b=THJr2iXuetJbU4/Rz9CN1YnMr1aYEBrYnv1nxriRbxyhl174ffftSo8FfwAdFWCHp6fk
	 cLW2fYefXgzhTwpb/H8gEc8DV7flMvijc7OBE1/YPtSHxcEu2LAxlgdJSO5CkyxFjxyud
	 45O+6X0KhGikXPs9BGTIP5oegwz/JmlPDMgNFkDCljw3EhvCR48BmMmInJ98ABBDSnTUT
	 4hjcKCA57o8CeyWLh9a99ZSq8kRQrDS2OTum3FVlPpiMkrvPm9wqJUtIWkcfPxDFDQmpi
	 Thvd5PhQXJF3+s9ffMUmxvYfMHJ1AjaO7zKd6kc1GvCXmvptbD0oE332BJqsW31tTcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674232;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Nqb4QvGT9BYOV4w68UJzKqmZt86igPt0C+sJWPjOVj4=;
	b=ZtETWvQjAPEWHMq+79eG/ZUH2yhw7xzRy7DzD46sL6qZfhIVC4kBTo1NlYEZknqZlXnm
	 VGUR/AfT9NtQhBXXEFhQZGilMl8VvJTlTD2dVQVahj8mPqsjFzK6ZIvD2qtVKyEZtLKO7
	 5ZHjHZYfoJk3mNXc2iuxsKYLHZYOoGs/fsKzTJJr8t3pFGoa2gRMG68ee9dAsqmLfDK8a
	 xsET6juGSX1t79i8liP9P3tHVJ+3y+R949CbmnNFYuVU51r8aPdQqZrSknfNHxiav6iwN
	 pbSejh6C9maqguVku7j58EGHFauYez5YaJ+aPoUPvuAMr/cNX8P+Q4K6E5JakUmWu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOIi4K+4;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D71B606A31C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 20:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D71B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QOIi4K+4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796674232; x=1828210232;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Nqb4QvGT9BYOV4w68UJzKqmZt86igPt0C+sJWPjOVj4=;
  b=QOIi4K+4v+2Ev2aFflVARW14iJfeqrgn8RFD4/58eDOClDv/yPnRiT5t
   e8S4hRqtjWZ5cVruAupI+TTT08DKen5r5W/X3qd45A70yoL6Rpkj50yAb
   S+UfdbwHgfdv5e+ZI4eyOJEgGGamDeR5YGgme4DMVzdImFCr9j5MjCIbV
   BsQxxTG33tee9NCNktT5hOFgFEPCvVlLHeRXo7bP2kgwCL7c9M5qciZRA
   qdXgVCFBdyqc6KZs4v0IkQweDKuYXOTduQE4it4igM2o/IMSFeKHanF4G
   svkSao8NdiYEA5uHoGP0QttGi7W+vcyb2BLgaRe+lA67Vue3q/FEc8V6p
   g==;
X-CSE-ConnectionGUID: Sxy8kzHkSOqmmssAF2rfhw==
X-CSE-MsgGUID: P/Dy2piGQCGQgPuYwZbeEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5502482"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5502482"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:10:31 -0800
X-CSE-ConnectionGUID: b/h6lecCQLqmaXsx+0EyEg==
X-CSE-MsgGUID: 9dGWMJYNTcu/R9gDrseU8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14800505"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:10:29 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 782E91204F2;
	Mon, 07 Dec 2026 22:10:28 +0200 (EET)
Date: Mon, 7 Dec 2026 22:10:28 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Petr Kracik <petrkr@petrkr.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Gerald Loacker <Gerald.Loacker@wolfvision.net>,
	libcamera devel <libcamera-devel@lists.libcamera.org>
Subject: Re: [PATCH RFC] media: i2c: imx415: Add V4L2_CID_DIGITAL_GAIN
Message-ID: <axcStL73tfEcAPFf@kekkonen.localdomain>
References: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net>
 <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com>
 <CAC+H8Q7S6D9zwUpNbOo+2H+PpxmcVe7gXTCnEHhdesBEARgKLQ@mail.gmail.com>
 <179622421102.265547.1211070921473397333@ping.linuxembedded.co.uk>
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
In-Reply-To: <179622421102.265547.1211070921473397333@ping.linuxembedded.co.uk>

Hi Kieran, others,

On Wed, Dec 02, 2026 at 03:10:11PM +0000, Kieran Bingham wrote:
> > > > 1) DIGITAL_GAIN applies only at full analogue gain, inactive below
> > > >    (this patch).
> > >
> > > Makes sense to me, especially because this provides some backwards
> > > compatibility.
> > 
> > Yes, for actual user-space nothing changes...  Who wants to use only
> > analog gain, still have only 0..30dB available and rest can do other
> > way.. Who wants to use digital gain, this adds the ability to do so.
> 
> This sounds the best to me. It's clear what digital gain will be
> available and applied, and that it can only be applied after the
> analogue gain is at max.
> 
> That's something we can manage in libcamera at least.

Looks good to me, too!

-- 
Regards,

Sakari Ailus
