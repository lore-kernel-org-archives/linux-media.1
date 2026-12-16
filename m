Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437839;
	b=UTx68Qpwt+32Kzuv2Tetsk/gvWnWN+iE5v/M1qo3lvZTBXzrmtoN8tfadqr2ffer877U
	 ML4wW8ucvvvAZRYgvf091AjVee3MsfyubSIgjzkk6bjvARYjF7pWzT70T4XVdVL5glJd1
	 Toq5cQOjcNtsUlBat//91mQ4yaisSNihY17dTMnVEBoFBlvcBWhRsm9DZtr4UwCzD1v1/
	 iX8KgXpjZ39lhhFHcOfDpoKvUt3t84z4cS6TZtkP9zAuoevvOS3O0AzRfLdRQfB+Uyxa2
	 3YLvqbPVC33LZP4cWLTQm0cf0to5DtzpDmSghXechZ3jHe/7nSvOxoaI6MCHXC3B72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=CUoX+qf7gEQL8DThkncE7OKtEi6zkrouOllV9ULSDw4=;
	b=oSS1UBjzhyu8IoY/4OLQucbzwlx9BmhzsDNLV/IaqgEozd+aJ1DuezhL+lW4DVKdo1Cf
	 YlSzwhZSDb16PjN0BKuoNv9k8hq9i/tC9Y4V5zyhT3UmKr7l3oGUGkbZAj1rrcMeZDgk5
	 U3xfWUoskthUBeFcuc2JxYVGAcak8CXc8tVkccD8snVeqGMT8HHo8Yhsm8/CSJhhMXP2/
	 8dQ0RRjpsuye0ZpQT/br87R64qD5FtiRQbJWUMtvOA93Y5TRlilheO4tXOOKgFAJJZHFM
	 bIRhCUxBV3YvCdJYlcj1jF1FPW8ahjk5BdFMFm56ZKTtmjhj14baldq/8sTkVq6dT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkKPq7Pv;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B34606A31D;
	Wed, 16 Dec 2026 16:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkKPq7Pv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797437840; x=1828973840;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CUoX+qf7gEQL8DThkncE7OKtEi6zkrouOllV9ULSDw4=;
  b=OkKPq7PvJyvs0YKd1JH5P6ob843eQaQWQyddQZBNx/xxiz/V0XK6XCRf
   uOEhzT9XoxCvBrlQn14Ngb2G0x5xqmIaAerpBZBz3x2ads+quEqM50IUT
   pu0kFED0eHtrOoQZZkOwAHAg88ykUJbKlTfh2KsMzmR657LW+36/GUgtZ
   7u9TEroGCJT/8WQ5dkKdbbrpKnOafJnZKgKaAOzPr0p0cGAFTAN06eYwv
   c7uTZlqa6o8Utdw6tlt2kHe7H8Bk1nM3i9vi8Y51ngIgauyL5hLc3A6bV
   /GTyisXTcJP1toj2rcPBPlxQajuE3JuU19VDbYzX9zCLOu/tV7XIO1jlp
   g==;
X-CSE-ConnectionGUID: DQ+TnMfgQViOEhAeQ7n6fQ==
X-CSE-MsgGUID: Yv0OuiPwS4eRPm04co+Dog==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6553274"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6553274"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:17:19 -0800
X-CSE-ConnectionGUID: AOgbPjpwTEu7w/dOtWE1OQ==
X-CSE-MsgGUID: 63AwrNmlSqaRmizESUR2jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17628843"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:17:15 -0800
Date: Wed, 16 Dec 2026 18:17:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Feng Ning <feng@innora.ai>
Cc: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>, andy@kernel.org,
	hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com,
	gregkh@linuxfoundation.org, ~lkcamp/patches@lists.sr.ht,
	linux-kernel-mentees@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
Message-ID: <ayK5iUtjGJReJr2E@ashevche-desk.local>
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
 <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
 <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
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
In-Reply-To: <hJsjct8uKjt_k5D8QCtv-ehNFlwZBuNa6jN2XRATHaddC-8jg0knSrcF834j0vhtOAmqOhYkEADxbl8knwuk_I1bZOUcc3nR-oTLIr5L388=@innora.ai>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 02:58:02PM +0000, Feng Ning wrote:
> On 12/7/26 20:48, Rodrigo Gobbi wrote:
> > Please go ahead with the rebase onto the current media tree and the
> > v5, if one is needed. I'm fine with you taking the series from here,
> > as I'm short on time at the moment.
> 
> Thanks, Rodrigo. I'll take it from here. I'll check the series against
> the current media tree and either resend it or send a v5 if it needs a
> rebase, keeping the existing authorship and tags.

Thanks! Will wait for a new version.

-- 
With Best Regards,
Andy Shevchenko


