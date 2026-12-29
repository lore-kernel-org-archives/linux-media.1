Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584313;
	b=Dnromi2UTxsXBsL+nw1CbjeQGn9TOtysIalh0n848QWOcqDzNwQPZjQxz2TIXmwBYRgr
	 fMyRNjq70zvzFkQaFpX1hY51oEsdP2BhkXziOn+72MypiVzo+pVsxcuD0TEiUu50hXLzQ
	 Wp3ybPB3FiEPjX+IqQ0VF6HQ/AbcrjH5EqfvkR1+Vi4LvF+1B+QTAwtkaMKDZYmUcTFlQ
	 jIouvQQki/mnqbyc9YLduJ0+EE+QVrgaoI5cYMj50GdLRT1J3u+/HJMd1h3zKRRVMux3Q
	 FFfOa1g5iPI3ZD0zNwUVp3qDCzf1vAStsZe/m6v0TghQfRGzx7NxSoLYgqGJwX2TdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584313;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=0NuxZ/+rl2vW1Q526J2fBSrsqirpQ9gZWCnhcZSEiDw=;
	b=wWrwzfV1abdjOZAPBaPXV3JqTFdpLlWQK/bV1jd0+UclE4ZyrufrSIrVygA8GAFAPd1/
	 0pvjTuBXYGZlHebBnncnNyWRfXXFJRI6TZMuMghiCDRkE/3FneBSlb9cp0+TIbaXJ2t5F
	 LlWD8RlG/SO/yqVyyHfpWhPcsBvKjE5v1LHOa+oEKgGuO5DTbyj4TLi2V8C4NhFypY18M
	 D+Qtc2bWn7N+ttSw0Aq5Sa/qI0U8/t+XrmL6VJZEU9sWaUKAG95s9SeEbhk5ugD1RTmV3
	 NGUSNmGoFdIWENKnZwU81El4bFSg1XqJ1W/ii3jpNVejf1iJv+ULJIY3c1c+wMLYV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gcl7bGtR;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A80B606A31F;
	Tue, 29 Dec 2026 22:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A80B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gcl7bGtR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798584312; x=1830120312;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0NuxZ/+rl2vW1Q526J2fBSrsqirpQ9gZWCnhcZSEiDw=;
  b=Gcl7bGtRDG8H+x21Zre9DYkBs+k0yPLjKor4Zw7PFsFwlEMWLrez2tld
   XF177fCgdh18AaC4H222mXTSU7tgAfVOTcxri7MC7IUcGl2V6y0c3TZHR
   PrykRGwnuUXgu9UHtLS4vSjzsQbSzHxvrHgplmPpxM2rEfEUjSyceqc01
   Ue6e1EE6Z7aZsw9GRngldvCroPlV2zhHvdZrc5jx1pip8Qx8adEDiFp/w
   6Y06xRvKADhL+HUkFOaDRDtmD3+76oS+HBL0cgNfbNdzMVD9/+LXhVtzA
   By3VxRAPH9Qg7DmT7/AS5ILu7oiNmUJsJU7e815a1Z6T7jq/1D4/lYdf1
   w==;
X-CSE-ConnectionGUID: 634dk1PoTGeVCotxy4ANsg==
X-CSE-MsgGUID: 0vHEy9LwRMCbehiruVdp5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7516576"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7516576"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:45:12 -0800
X-CSE-ConnectionGUID: kaPBMwt0QxSNYYekhmC/Yw==
X-CSE-MsgGUID: jOwa7G1hQgGAhweVFec8YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="21074684"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 14:45:09 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xifwI-000000004N9-14cL;
	Tue, 29 Dec 2026 22:45:06 +0000
Date: Tue, 29 Dec 2026 23:44:57 +0100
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
Message-ID: <20261229233418.eIGF6wCN-lkp@intel.com>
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

kernel test robot noticed the following build warnings:

[auto build test WARNING on robh/for-next]
[also build test WARNING on linuxtv-media-pending/master sailus-media-tree/master linus/master v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mathesh-Velayudan/media-i2c-dw9719-Add-support-for-DW9800W/20261229-144719
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261229091725.345469-6-123v.mathesh%40gmail.com
patch subject: [PATCH 6/6] media: i2c: ov13358: Add OmniVision OV13358 sensor driver
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261229/20261229233418.eIGF6wCN-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229233418.eIGF6wCN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229233418.eIGF6wCN-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/media/i2c/ov13358.c:2746:20: error: initialization of 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' from incompatible pointer type 'int (*)(struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_format *)' [-Wincompatible-pointer-types]
    2746 |         .set_fmt = ov13358_set_pad_format,
         |                    ^~~~~~~~~~~~~~~~~~~~~~
   drivers/media/i2c/ov13358.c:2746:20: note: (near initialization for 'ov13358_pad_ops.set_fmt')
   drivers/media/i2c/ov13358.c:2505:12: note: 'ov13358_set_pad_format' declared here
    2505 | static int ov13358_set_pad_format(struct v4l2_subdev *sd,
         |            ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/media/i2c/ov13358.c:2718:12: warning: 'ov13358_runtime_suspend' defined but not used [-Wunused-function]
    2718 | static int ov13358_runtime_suspend(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~~
>> drivers/media/i2c/ov13358.c:2709:12: warning: 'ov13358_runtime_resume' defined but not used [-Wunused-function]
    2709 | static int ov13358_runtime_resume(struct device *dev)
         |            ^~~~~~~~~~~~~~~~~~~~~~


vim +/ov13358_runtime_suspend +2718 drivers/media/i2c/ov13358.c

  2708	
> 2709	static int ov13358_runtime_resume(struct device *dev)
  2710	{
  2711		struct i2c_client *client = to_i2c_client(dev);
  2712		struct v4l2_subdev *sd = i2c_get_clientdata(client);
  2713		struct ov13358 *ov13358 = to_ov13358(sd);
  2714	
  2715		return ov13358_power_on(ov13358);
  2716	}
  2717	
> 2718	static int ov13358_runtime_suspend(struct device *dev)
  2719	{
  2720		struct i2c_client *client = to_i2c_client(dev);
  2721		struct v4l2_subdev *sd = i2c_get_clientdata(client);
  2722		struct ov13358 *ov13358 = to_ov13358(sd);
  2723	
  2724		ov13358_power_off(ov13358);
  2725	
  2726		return 0;
  2727	}
  2728	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
