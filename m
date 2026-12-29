Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569308;
	b=svKfy2icoRGM4fSvILj+EH+zzxjeqvUXFRvaIskv8fxALNPndonADjjBdywFmiKrg8wF
	 +5OAKxMw1Yyv5JqOQa2YMw4FRi8IV2qqrk28FCyGMDVvXSUz0YdkbvzzSJijhwC6/92Pr
	 1hF9D4ATUVnFDCTYZxFbxU5kWfJE93jDAB52Xji04dh7aK/0yRhNkcFNXFb5nl2cEsGQt
	 Bw91sJRPNrZYqtfhEFS2W6ejtjrpbWsUnGo5zHrsGvlEOJO4Ya+JkurAHX81GUYjKFD+d
	 FzVnSlhnVBHlaA0uRlO+fZHY5jiXS98HJ+uz1/woztKcT//AySmz3eiRj8/OB9X4DYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569308;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Gj8Hq4zGCJ8CjRab95s5++TtQWmlaZqWnhX7qa9IQKc=;
	b=tqf0BLReBgLkgGAeNeLrAjoGh7TE5X7ozDNNOXZ6WhFnSPdeTgUNMziytwSl/Pf6kgmH
	 uwPFz9AQaZzHA9AjhQULRmU3K/5YUaCsY+OY2o9eTAM0y25freOJXe7faWoxXv4QnVjie
	 C/FmcWp0Ju5TW7yAlRY+0s1P/9bszvQtYbCZPBF7dBp6Nf7YLGtTpED5G/AHc4N/e8EjM
	 O9AgTi9rz3futmnfsb+5q7PbxmK4w9ucOjlMXaX3FUty9hl/n2mjd3ynrC+xQ5YGETTft
	 lW92Y0VKMsPEW5AZ0BtheuRhB5Zg65t0Z7xmdnbuREM/pHq2B+8XEbJqYQ5aWIutWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T52ibEvZ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221B3606A683;
	Tue, 29 Dec 2026 18:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T52ibEvZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798569308; x=1830105308;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Gj8Hq4zGCJ8CjRab95s5++TtQWmlaZqWnhX7qa9IQKc=;
  b=T52ibEvZfygX2c2yjApBh88EehjXjRP51hkcAumHJHg9CQICiPUsSyET
   uuWFwHwZ1VP/A2PwV3xlcyYNHt/0iLxH3oK9OPfg2WAGG5YN7p5jFzHqo
   V8VRJG8i255V7Uq52YI/neUob7NAdLCfHk1gcM75DvprdusDrmyhpbHEz
   hVHihkiVoxvAtH8puCncAVJ7g2GuWXaeWND3hMmy3/EOnZzBwr06DbCy/
   488keNSvyBjD1oR5BoNvfDCaWFLepCBEUoWvpuRi0RKpmNwXkMPdYNTgZ
   WLOO2jIX1lS19/RINB80NkAtoarsCYTHn8oI3ZzRY/pl0y5YhkVnhz0sc
   w==;
X-CSE-ConnectionGUID: L9uju8ERT/upNrj0GmrF3g==
X-CSE-MsgGUID: etiAyLUaQQupyduoAph69Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7511098"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7511098"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 10:35:08 -0800
X-CSE-ConnectionGUID: zD29Xtg3TlSKeA8Ph7PCkQ==
X-CSE-MsgGUID: Ly0/y1KRSb6+Vu3zCiUDqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="20368781"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 10:35:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xic2I-000000004J9-3IVl;
	Tue, 29 Dec 2026 18:35:02 +0000
Date: Tue, 29 Dec 2026 19:34:10 +0100
From: kernel test robot <lkp@intel.com>
To: Mathesh Velayudan <123v.mathesh@gmail.com>, mchehab@kernel.org,
	sakari.ailus@linux.intel.com, dan.scally@ideasonboard.com,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, git@apitzsch.eu,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: Re: [PATCH 4/6] media: i2c: ov13855: Add OmniVision OV13855 sensor
 driver
Message-ID: <20261229193235.XNd2vRos-lkp@intel.com>
References: <20261229091725.345469-4-123v.mathesh@gmail.com>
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
In-Reply-To: <20261229091725.345469-4-123v.mathesh@gmail.com>

Hi Mathesh,

kernel test robot noticed the following build errors:

[auto build test ERROR on robh/for-next]
[also build test ERROR on linuxtv-media-pending/master linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-4-123v.mathesh%40gmail.com
patch subject: [PATCH 4/6] media: i2c: ov13855: Add OmniVision OV13855 sensor driver
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261229/20261229193235.XNd2vRos-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229193235.XNd2vRos-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229193235.XNd2vRos-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov13855.c:2697:20: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' [-Wincompatible-pointer-types]
    2697 |         .set_fmt = ov13855_set_pad_format,
         |                    ^~~~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov13855.c:2697:20: note: (near initialization for 'ov13855_pad_ops.set_fmt')
   drivers/media/i2c/ov13855.c:2456:12: note: 'ov13855_set_pad_format' declared here
    2456 | static int ov13855_set_pad_format(struct v4l2_subdev *sd,
         |            ^~~~~~~~~~~~~~~~~~~~~~


vim +2697 drivers/media/i2c/ov13855.c

  2693	
  2694	static const struct v4l2_subdev_pad_ops ov13855_pad_ops = {
  2695		.enum_mbus_code = ov13855_enum_mbus_code,
  2696		.get_fmt = ov13855_get_pad_format,
> 2697		.set_fmt = ov13855_set_pad_format,
  2698		.enum_frame_size = ov13855_enum_frame_size,
  2699	};
  2700	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
