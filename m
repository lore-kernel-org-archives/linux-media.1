Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621548;
	b=4HT5TQs/Kaelzwe5cgLgq7H+byZCz6kEykHaj47oQxo6lb8XHu2i+2LBc1BXiRW5C6xj
	 x9p7zCt8veBhjRhzL8wTpP8oDvNdHOlUB8Gk85ugZpdQvysPEPurtFjEGIzkPEUDdPB/k
	 R5VhEQoXRF1zaPO+S1bH1ApcGXgB/C2lvXeURaMu0gIfhkcjseAV1s9LEiImMMgic42fI
	 Q75UCNQcwbPBpZrhz9rJiKEMCJcu1GffehWAy0vFDATQQo+1qYe5Nbjr4GPacz0iiziLu
	 PVcuA1reMW913jr1M/zFEsax095VITzoRXKgiGVy0hZFR38toH57KNtGk5oUXYrTatg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lVoqKUYvRqFfmxP0fBECU8R9C99AjonwHKHUjgcCnyI=;
	b=CJl3AkSDnmUVpOWPZvGe9lG2qwI5Xqrs8rIvS5aHj997tMqKQAGX6EC+DE+DUhV7lkgj
	 1hkllObwZQ9I5b5VH/NXodkwAZWGnfqPpe50nQxbdwAgC/5VbaYhOt9xKwEFEsggiOKhx
	 gdFU23dOI3wphPbzGnkUXc3VaGg70zJQiFd15SdWfZqMeVkSzMQmm//CARJ9USL0Lvrf7
	 O+e5ob8h+39PFEJbtzh8mSGGyf2f58iKigjj7Km/nRne8z1oJVMSuVtdskugGm4K4U8Eh
	 Z694w0cU9gI4vf7bIm0W85+npaIiVzKqCmNph4PLaZ1xoEcsAaWuLxuYKshpSdTfnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzpRT7Jh;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A179B606A32D;
	Fri, 18 Dec 2026 19:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A179B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EzpRT7Jh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797621547; x=1829157547;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lVoqKUYvRqFfmxP0fBECU8R9C99AjonwHKHUjgcCnyI=;
  b=EzpRT7JhNsqm8GtxGHlre49GWNxiVsZvP44mrvAaA4pDgGu9bjuCadW2
   kE6zO+k1UntEU2v5TheiPFdc/ii/T6KC62LK8rRg1n5cJzxyhmX9nBZoU
   81RK2Wo53JgvXNW9uidir1PXTJVH4BzxiRAn82k8/Y7kKeeVWkK3nl+Cf
   JHUur819j1kOGIjXDnj+DYa6ni+NBa7/tjBsA9tA4E0B34wkcL4WbZILL
   VADtgGP5uhRG4DS1xHnYj/NDIaKmHNZq8dTMzlOzzyY2WQFsrsEho/Y1S
   sITPjsnkLvBqhQ56QAd7YVzTpTvFzsj5Eh8AGiuZMaf8x9O+/3/9mj6Ho
   w==;
X-CSE-ConnectionGUID: x6IDFgCcSIan0SyFqNKn+Q==
X-CSE-MsgGUID: Gdg5AUbRQUmmKA1jT0Et0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6787915"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6787915"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:19:07 -0800
X-CSE-ConnectionGUID: 6ze00zphSMKo1LDcWj2UWA==
X-CSE-MsgGUID: L9dZfgN9TYqfct9t9SzotA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18822455"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 18 Dec 2026 11:19:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xedTr-000000004gT-0qOg;
	Fri, 18 Dec 2026 19:19:03 +0000
Date: Fri, 18 Dec 2026 20:18:19 +0100
From: kernel test robot <lkp@intel.com>
To: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Jialin Yang <zeshimengxin71453@gmail.com>
Subject: Re: [PATCH v2 1/2] media: i2c: ov13b10: implement get_selection pad
 op
Message-ID: <20261218201050.TBGoKGFg-lkp@intel.com>
References: <20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5@gmail.com>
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
In-Reply-To: <20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5@gmail.com>

Hi Jialin,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa]

url:    https://github.com/intel-lab-lkp/linux/commits/Jialin-Yang-via-B4-Relay/media-i2c-ov13b10-implement-get_selection-pad-op/20261218-182121
base:   fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
patch link:    https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-1-c137ffb247a5%40gmail.com
patch subject: [PATCH v2 1/2] media: i2c: ov13b10: implement get_selection pad op
config: mips-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218201050.TBGoKGFg-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218201050.TBGoKGFg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218201050.TBGoKGFg-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov13b10.c:1434:19: error: incompatible function pointer types initializing 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' with an expression of type 'int (struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' [-Wincompatible-function-pointer-types]
    1434 |         .get_selection = ov13b10_get_selection,
         |                          ^~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +1434 drivers/media/i2c/ov13b10.c

  1429	
  1430	static const struct v4l2_subdev_pad_ops ov13b10_pad_ops = {
  1431		.enum_mbus_code = ov13b10_enum_mbus_code,
  1432		.get_fmt = ov13b10_get_pad_format,
  1433		.set_fmt = ov13b10_set_pad_format,
> 1434		.get_selection = ov13b10_get_selection,
  1435		.enum_frame_size = ov13b10_enum_frame_size,
  1436	};
  1437	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
