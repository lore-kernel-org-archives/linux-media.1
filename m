Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576210;
	b=G1efAOstJyrPVojp9wDEETqU69jWFomQwen0AW5lINTV12BEDwu8Y4i5nzGpyRi3obg4
	 tzJNDKpbc33p0iiQhJH485ia254zvK4EpuGBOP+0cQH5MBVhbM16+LvSB+ij7ZheeEMKw
	 /KntKfh/1pznqNI+oGtnTY3MvkAf1/+XzlDYlyS0kCatVPORIOs4gq2VSMUO3vm0mWZ6Z
	 03DBpExV4PGLE9Oo5OcuGb3Qohkd0BBiy2GAVx2HIr8HwsF/Uear/hD9nJsPi/BI+IOJu
	 44Q30ZL6Tq7eh3GvZuHn1O0vyOA3I0dsv3r3C233S/MrZdpyiIFXvAE7lbKsYOMPOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=L6YkmwVVQbiIKiTp4AaurMPrnMa/KFmcOWKPVcJTivg=;
	b=TJZ/qJUQC/byaTyNnc2fguO1yr4RhzXLP6i2euZU4vA8LyJywUb9oxP/vBItY1ffiTdU
	 u2hC1I1VZS9xiTSBM6z8W3LO6gxQ2G3tuVjUVbNUeQxSyK70DR554ekdJtyeo6SWT+ZOZ
	 0O/BB4JTMYDyPC9/cUDYxhI4YhMuNIQYt4Bv7oLpeCBkZfDX3Df6PP+aqyOzZ8d5sAHMy
	 uEVeVdqmEttKxLny//tzy2KlO6R0pnnJaUnLEYKcunN5y3mM6WrMlYTEUbDsC2051HwmI
	 ocPUXpcH3+bEgsLWFnaUIeEofvWy7TwHybzhP8qHnlaxFLRD1Q1HrJv/ymUctnC+xOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKG4HByo;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953D9606A335;
	Tue, 29 Dec 2026 20:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 953D9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RKG4HByo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798576209; x=1830112209;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L6YkmwVVQbiIKiTp4AaurMPrnMa/KFmcOWKPVcJTivg=;
  b=RKG4HByooPJUe+lj0R42yXRtlLaymUxk/gb7LuT+ncK/axljqQndJtNl
   BQcAqPOgsMhpquZlnX/ra3D8NLa8DQ3KZ/LmzM8Ci373STwhs/iiDHXv1
   5X5E3dMOjmj2x/PcMMXTJHalD2JR/1qzBM1B1HDUYSObBThl6h1MB2Eyd
   3lrSHtcPsqeYorEIWwX6zXG9kKFQfQAyS3CzH35t/1/8ZDsWSqpC8gBAs
   0y5yoMFVPfDnGxTDyC3XmaTf4stH2yIHcpISepIBu3dfBRe+jeyq6/9y9
   4+4f/mDgXmJBEN+qmX0zyTsCB8w1R6+1pXkuUMLaZW1bcCXlLYRjX1Pk2
   A==;
X-CSE-ConnectionGUID: lME27sJVQo6wvDmm596nWQ==
X-CSE-MsgGUID: 0B+58ziHS7io0qDI8/UFnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7530140"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7530140"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:30:09 -0800
X-CSE-ConnectionGUID: uidvzmGdR1WKd4yMOvVzZw==
X-CSE-MsgGUID: s2tSsw8xQbCC6r5ZKHx+QQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20517733"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 29 Dec 2026 12:30:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xidpc-000000004L5-15Yu;
	Tue, 29 Dec 2026 20:30:04 +0000
Date: Tue, 29 Dec 2026 21:29:31 +0100
From: kernel test robot <lkp@intel.com>
To: Mathesh Velayudan <123v.mathesh@gmail.com>, mchehab@kernel.org,
	sakari.ailus@linux.intel.com, dan.scally@ideasonboard.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, git@apitzsch.eu,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: Re: [PATCH 6/6] media: i2c: ov13358: Add OmniVision OV13358 sensor
 driver
Message-ID: <20261229212222.Wa7VeuS0-lkp@intel.com>
References: <20261229091725.345469-6-123v.mathesh@gmail.com>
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
In-Reply-To: <20261229091725.345469-6-123v.mathesh@gmail.com>

Hi Mathesh,

kernel test robot noticed the following build errors:

[auto build test ERROR on robh/for-next]
[also build test ERROR on linuxtv-media-pending/master linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-6-123v.mathesh%40gmail.com
patch subject: [PATCH 6/6] media: i2c: ov13358: Add OmniVision OV13358 sensor driver
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261229/20261229212222.Wa7VeuS0-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229212222.Wa7VeuS0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229212222.Wa7VeuS0-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov13358.c:2746:20: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' [-Wincompatible-pointer-types]
    2746 |         .set_fmt = ov13358_set_pad_format,
         |                    ^~~~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov13358.c:2746:20: note: (near initialization for 'ov13358_pad_ops.set_fmt')
   drivers/media/i2c/ov13358.c:2505:12: note: 'ov13358_set_pad_format' declared here
    2505 | static int ov13358_set_pad_format(struct v4l2_subdev *sd,
         |            ^~~~~~~~~~~~~~~~~~~~~~


vim +2746 drivers/media/i2c/ov13358.c

  2742	
  2743	static const struct v4l2_subdev_pad_ops ov13358_pad_ops = {
  2744		.enum_mbus_code = ov13358_enum_mbus_code,
  2745		.get_fmt = ov13358_get_pad_format,
> 2746		.set_fmt = ov13358_set_pad_format,
  2747		.enum_frame_size = ov13358_enum_frame_size,
  2748	};
  2749	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
