Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669093;
	b=mX2a1bBFxlij4QHvUWdXzn39bgqds1D5hygOf2dWgsSi3Z4J7xoXchZFVyfRbCaS3yHl
	 Y0ibI0dV3lmVPhE8mFyCMHslsnNMicRQw5WZg0P+7oA4WQ+xdC7b+MrT6M/LgdR+A3gp3
	 Iz9erBaV29uRtaDHn0A/7a7KftZiu3IMm0g3oVYA0DJOVqs2d8vwhK7yxqoivzx0RkD7o
	 E2j8cd9rPVvFO270S/dB8HSmj8agFB65C+4yn9uf0EmYMKEjXZjyiyiOtjDf4oJ7athe5
	 gvyCXYs3PS4SK2RfBxYF/1oBAqjWThIcDjCpyNNxKGtYb7hwwR8vMlodjgAfS/n6V7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=r2jjQ2hYA357Z7sgthpH70AjjXwCeHF0ozWJVzk3Tbw=;
	b=fXHzujpi9r5QIibhEXLl3La394rLc5OZvPyM5tpVuE2XvXwDHpZdioztE2eoYpOIM5Nb
	 PnMjtUfr4LHvX6OTVREXcMUNc1tBvc5kBp4mqeDbfuzrWwjSBsAkoModyDC5+4yZAuFoP
	 7hIJNOFYzEjwCRjS3AVVtnqR8DmTSS/GTjphzugTYon4nuYwmZUBtYys+oC8vOrT7acyh
	 XpEhBwHa+gxOekNuZX89OqF4go6ABag1pVYg4/2dMMLdohYMVJswN82qTkbyLn8b9DosP
	 J9HgERZyQqiVa4wwd8L6Wu/AdQZfR7r7POMjkKIw5Cvxb48pfM0kZ0Wt78qKOSP0/UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="GWa/jzUQ";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C12EB606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 18:44:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C12EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GWa/jzUQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796669093; x=1828205093;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=r2jjQ2hYA357Z7sgthpH70AjjXwCeHF0ozWJVzk3Tbw=;
  b=GWa/jzUQpzqlxmqiaLNh2kJyu/TMwXnjMqiJvbGX36t6TtmLTsWSm7MP
   lquJFmI13xQUMXkXRYZgk2MIxTAZaoro3ElG9hw9eq/j0KfgarZttBHJa
   u/+I8o6rgMMpTHXorJD7kjmjOgG9ZuIrIbcyUVzOeUpJfzgI8UIQmxXV2
   OrP+yFGy+BDUEcRfYkKfywBWa7qLiV+DiMHwKCetSH8pVaKGjfK2IqHRp
   it+kjcZ2rKrK7hxZ6yDk+FSQ6P6h/fPBrrpBT7ND0hCdkuvxM4orukuva
   i27dv1gfTRTIN4QcxZQA+nTTjPHpmV780w5nW2Vb1wHcjVa7iVy8PFF1l
   w==;
X-CSE-ConnectionGUID: fZchKvb9Rs2RwkJJdTaF/A==
X-CSE-MsgGUID: nu9WB0HSRoOGyM3k9uw+9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5671022"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5671022"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:44:52 -0800
X-CSE-ConnectionGUID: PrlcQPAURGWhd0s6LQhL/g==
X-CSE-MsgGUID: kU8bC0DURZyWhnjtPUAPYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14697333"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 07 Dec 2026 10:44:50 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 0EFB398; Mon, 07 Dec 2026 19:44:49 +0100 (CET)
Date: Mon, 7 Dec 2026 19:44:49 +0100
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: vunny.sodhi@intel.com, Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-media@vger.kernel.org, Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	sakari.ailus@linux.intel.com, chang.ching.yew@intel.com,
	kris.pan@intel.com
Subject: Re: [RESEND PATCH 1/2] media: i2c: max9296a: fix video pipe status
 register offset
Message-ID: <axb-oRlgoWn9_hVM@black.igk.intel.com>
References: <20261204033050.1188750-1-vunny.sodhi@intel.com>
 <20261204033050.1188750-2-vunny.sodhi@intel.com>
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
In-Reply-To: <20261204033050.1188750-2-vunny.sodhi@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - Westendinkatu 7, 02160 Espoo

On Fri, Dec 04, 2026 at 11:30:49AM +0800, vunny.sodhi@intel.com wrote:
> 
> Correct the VPRBS base address used for pipe 0 status reads.
> 
> The MAX9296A datasheet specifies 0x1DC as the base address for pipe 0's
> video pipe status registers. The register blocks are spaced 0x20 bytes
> apart, so pipe 1's base address is 0x1FC. Using 0x1FC for pipe 0 reads
> the wrong pipe.

You need to refer to the document. Without that it's yours word against anybody
else's. How can I be sure that you are correct? How the history of the Git will
remember the grounds of this? Without a reference to the document and
chapter/table/et cetera this one is harder to proceed.

Nuno, is there a possibility to check with a datasheet or do you have it
available without NDA?

-- 
With Best Regards,
Andy Shevchenko


