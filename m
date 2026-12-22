Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946380;
	b=eij5mev5GSe6JDpt4qADlEqP9FBEO9UyN7YHzQe5g5e+EDOh9XoSVokNf3+eeA9UUPRM
	 ivb87FSOFU6PxPKvVL2u8sTlR+3osH+WPtRuFSWETPRyoniWYDDsEOnA04JsOtei23P/F
	 rLHSrstfkrx3SlbCU1TqBD2MEAqsUEIjSuPW61XkBNSSeS/WJInopVnK7RAE4G4IwI+BM
	 5ngHUIewyjAIDn6jgoxF7PUyMRHy7FEURDs9U0MxrB0sasr2EaVd5+lN/mlm0+m4BD23o
	 mAku4s0v82Yd+BPZgDfjlZU0simenJCKR7NP1lFHAGf0xxqM4U4YsXC58T1UKIwe7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=08wAl1mhKdHfSDAUgiUe2N3GbFymcAvKCW1B5vVd1NE=;
	b=iflQK++gmCXttAiY5hEYzmOOo4IPviEJVUoB2ghoVTjDh/vjxU+EH2kCwxDO1//uOAgY
	 1exd7yft9nWWRCekalwNHfEAQ2h9CtxBo4crwZq/sBK9a6hVt0vbuLsdgkScfbHkb0SDI
	 fToe3/gzdot9inrr/qlyyKdd5hR6zdrcNTrhabUSfqiMLP1alfsiLQnDaTLbbkuUnpbva
	 2tlsE4Ww6d4IxmIDIzmLVaAjIWgOzNx4wZvQesNO76/LcXVEO3EdKrjX7AwAeGrw4lwgX
	 wBOunjJpZctemwvDebaS/Cy7UljuTVWvDz3vfmNDmy0CM8mmy+1M1tqAuLSn8yPIxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ls5Iozfp;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA28606A31A;
	Tue, 22 Dec 2026 13:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ls5Iozfp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797946379; x=1829482379;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=08wAl1mhKdHfSDAUgiUe2N3GbFymcAvKCW1B5vVd1NE=;
  b=Ls5IozfptZAWPsQjF7Zw5vdr5/0RXyOhCSWadDkRon9RgDiuD3+Fg2t3
   QYRT66rQVRlmQi7Cxm0t7OE3QYXY97/IPAwFbuXYpd9HgrC3eBBWm9sLU
   7YP1tAc5b+joEfqYVlv72oH50V+7H08A1dqptv6nMiVADIgp6x26JcXIw
   4v5A+z1MWqs3mCYxrowD9naSumBsde9iK4YHzDk4w7aPrtUPVLsSqjlpy
   0Grpg8vFF1gMHmXcAW1+u9ghcVsmXtbtVQmU0aavFNvXohmeH9aIXuZhQ
   LVEMWRCFyygTD52hlkYxxiGTItftur7pYncTZcLV/9Jn+fZ66J7ZrBjEg
   w==;
X-CSE-ConnectionGUID: 9UzYVdW1Tm+z0frG9mVGKw==
X-CSE-MsgGUID: q7ik4/OuSMGyQ7ZvaXdBmg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6953046"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6953046"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:32:59 -0800
X-CSE-ConnectionGUID: vMGtZjwgQf+p47ONzIwlDw==
X-CSE-MsgGUID: PtZgmtbiR2iktNGdPoaYsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20995883"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 05:32:57 -0800
Date: Tue, 22 Dec 2026 15:32:54 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: error27@gmail.com, dawei.feng@seu.edu.cn, hansg@kernel.org,
	mchehab@kernel.org, sakari.ailus@linux.intel.com, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v3 2/2] media: atomisp: Name the remaining ERR labels in
 sh_css.c
Message-ID: <ayp8Bl2GmiG3FLcS@ashevche-desk.local>
References: <20261222014728.2002253-1-202635561@mail.sdu.edu.cn>
 <20261222014728.2002253-2-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261222014728.2002253-2-202635561@mail.sdu.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 09:47:28AM +0800, Guanxin Li wrote:

Btw, you forgot a cover letter?

> Several functions in sh_css.c jump to ERR to trace the return value.
> The YUV post-processing loader also cleans up the scaler descriptor
> when scaling is enabled. Stream creation registers a working stream
> on success or destroys it on the other paths through its final block.
> 
> Name these labels after the work performed at each exit.

...

> +out_cleanup_scaler_desc:
>  	if (need_scaler)
>  		ia_css_pipe_destroy_cas_scaler_desc(&cas_scaler_descr);

I would revisit this and check if we can use more than a single label to have
less twisted cleanup flow.

...

> -		goto ERR;
> +		goto out_register_or_destroy_stream;

Especially in this case, try to split that label to have a better granularity
of a cleanup.

-- 
With Best Regards,
Andy Shevchenko


