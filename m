Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862477;
	b=EKOKPuLwS94CfoAAmnqnkPb9HZ3Cp3UsjYDYlHGsFVEMSLwucwi6tR3X49siQnbmN3Nn
	 qayOiZH0y9XTWaMTuTgQtcNW0UNOI4qLnp+VR6Si1IfRSDICH19X8ahqBMGfUo9N5iUnc
	 4Qz8BCpU+LMlPUR5ugRLIbctYHCKD0ovFHQFKSgfs9FneDunmbw7qElyovhg/RHenx2xK
	 27qaYKxpEQaN6xqlSnmaL06cDYkaTqk4vclSMoOe5X2HJvwOVOPjXGsKem/+alXJR4BcP
	 Spmjn+7J6Rc/vTaKjahRw+3LqdZiGAB8v6yaWzaK3+M5vslVMV7Gjr3XTG43L1kfjug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=kz0A9ex3kYQQ80Vo3vG86bLTSR0MMcHCiRmtJz0ahno=;
	b=HVzU+qbv6ybL4z6YC7oumcvJttVrqANnGb+75Dh37PgDx9OE157UXTx/8Ocy4oIFrT+d
	 IWfH6K9fUMVKaCWbka1Vy+8YxH2k/+PvrczDPb0V26PoKWtf37sbBInIgBV/OBVuWXU3c
	 tG0q9sJsXxqiggo3iLMvRy4jrnlAaDbOR9SvxWo1y4hwP53vnOdXWpAyBngGffhoPhIrf
	 JNU8twxitFmZ5lZIVlXIDJKu4dtqjSmDzoIBtKMyT8eoHnzVOGzbr3XRivR7LLMD/moiE
	 wHx7DTqjHVR9HIiKqnd6Myhz/1vUYLr/1TzTyM1N1AyKUSd0CkCNFr7lj7vhg5qZrpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="f/4adA5O";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD518606A333;
	Mon, 21 Dec 2026 14:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD518606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f/4adA5O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797862477; x=1829398477;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=kz0A9ex3kYQQ80Vo3vG86bLTSR0MMcHCiRmtJz0ahno=;
  b=f/4adA5ORP7AUpwC154Uboh0gL4wBiYDjyy0NdjfVSK/lGhOaG3m9bT2
   CyRhaagTN10FaBHdV95tW+WyA6H3B3yFbECtb6FCwOk8o4GMMK3gIHlYv
   AIm9ejoCa/FxgPfZwUkZNk6i7C30SmqEhOVqO/NZ/TipVE2v6/cvoCrfz
   VdA95k4iV7XUvX+1ws6/FN7GBlcaDPedvzwuLPsiscQRzsoklqAWhGvO+
   /IKloeLsHNEE9rnKB00C+nsr2vgW0Mg55nRnBR7VHW3dJotEF2/F+kX5S
   Ln4vZbhyiWHLf+g9jAz6EjkT7YaYPx7UACzkQdfmWdCoM9pyPgNXvLHoA
   A==;
X-CSE-ConnectionGUID: veFFrA7KT2qO/ff0VmB1ug==
X-CSE-MsgGUID: uNjjFPClSLK8Q0qHuqbsyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6960356"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6960356"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:14:36 -0800
X-CSE-ConnectionGUID: 0lZwVi9qTzyF1CKm0Hjxcg==
X-CSE-MsgGUID: HmORb1koQ22e4ibITEYJlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18641081"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 06:14:33 -0800
Date: Mon, 21 Dec 2026 16:14:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: "Jessica H." <thedirtypanda001@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: media: atomisp: remove unnecessary return
 statements
Message-ID: <ayk0Rg6tLAiWnx6-@ashevche-desk.local>
References: <20261221-kernel-fix-atomisp-remove-redumdamt-return-v1-1-a9c9fa1d67bf@gmail.com>
 <aykb7183Iea3GYBf@ashevche-desk.local>
 <CACm3iL27Zf5A5JtoJ4Pu-GLeuHD-aBk-NwEv6NQMy5TGU9VL4A@mail.gmail.com>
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
In-Reply-To: <CACm3iL27Zf5A5JtoJ4Pu-GLeuHD-aBk-NwEv6NQMy5TGU9VL4A@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 02:41:48PM +0100, Jessica H. wrote:
> Thanks for the review!
> 
> No, it does not cover the entire driver yet. I kept the first patch
> smaller to make it easier to review.

OK.

> I can drop the file list from the commit message and send a v2 covering
> the rest of the driver (or send it as a follow-up patch), whichever you
> prefer.

Please, cover the entire driver.
In such a case we can get rid of all of them at once.

> On Mon, 21 Dec 2026 at 13:30, Andy Shevchenko
> <andriy.shevchenko@intel.com> wrote:
> >
> > On Mon, Dec 21, 2026 at 01:06:03PM +0100, Jessica Höck via B4 Relay wrote:
> > >
> > > Remove redundant return statements at the end of void functions in
> > > frame.c, event_fifo_private.h and pci/hive_isp_css_common/host/.
> >
> > No need to list the files. Does this patch cover the entire driver?
> > If not, why not?

-- 
With Best Regards,
Andy Shevchenko


