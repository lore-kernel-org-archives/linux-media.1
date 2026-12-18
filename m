Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626470;
	b=mN1qf+haIO0jRuxzopClW6fsMrqvgc/2cNWdq0qNgesCUh22yecf1dKo4AWsTjXWpbBS
	 8Kkx9bqJUQFhY5y1dJEPWoTLr44FHL3ZaVnqFfk0HDhJK+6vmVsbhF49z0ioJ9O1MdRL6
	 XVM1ShREKVqpialqum6wK85pCTNFqLOnYbzZwqIl0nYU+nPvMhu8b3kGnZn8MtGhBAhP+
	 cxm4PgyYGARUdP36P80pvnkD9joDatMjcYf+ot6TQ5/NQOMpKZY5rIMYLQztSLhUmhn5J
	 A9rO9a6gcX1en/BUIkw8dmrK01jGJ0BLYoV0OgFcUg6fq5/dTD+YyUlpG/P9W6HX7Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626470;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qN/BavKo2Yewfr1sihFuTBbk+VeG6DVILoqtIegw5L8=;
	b=I6HDc2oIfp6WAocQkWNWJanv/wkKQ4tNCiXXBNbt7jDy5lRD8ACz2+5n56HbpscSOw3h
	 hbcqIwp2F5TTMX9FcYVCVJHeJXrEIYVarL3oOFWmmiTY6i3XqYC2t+uyu/ELZ12bzW/da
	 sgdryTLcAx4gUmhFc9QaLlF5JuWtZ0okUXrlUr+7QCeCkFJbsnYmqvSfoQUNoD4ob/Vfy
	 LFLPXSp5FdF+QLt+S1R9HKX1f/9XY4uBVcvtQQTVlNqLxO0wvSnRBR+DP/rKufnKaRu8t
	 /6XH5flMpooby9bVLpEN9OQUjLZP8RaBb0gI+5nnFMnb2WiR9GYBPSWLlmCNdE6Pejw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SNPMaZG4;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46ED606A334;
	Fri, 18 Dec 2026 20:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46ED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SNPMaZG4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797626469; x=1829162469;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=qN/BavKo2Yewfr1sihFuTBbk+VeG6DVILoqtIegw5L8=;
  b=SNPMaZG4RnMxMxTUnEEtuSgEB83KTPV9CKDXThyXF3Q46lyUo8aZ1hXz
   bOof0smw9f8cTIwUr22Fg2looOnAN5piA9aH4vr0RKvUbocVqcgrFPkV7
   Ps2vocscsedcuOTXlXijKEkkXbfhqCSl/NcZUeolUklmdYXSeFaXr+ofL
   MMpSLN0bv51W7MmVf4aOQjwHkBNT5h7o33qIIDhozJY4NiUw23zoW+66z
   uH6oMEfABUiieKRsQ2jXdsku+RjcLausBLx0iONDbwz4H2qYFiAOWx7Kw
   ywXUevi6j5TVjzF3YFfeovMBNyfDYi1i820SxO+VQWn0g9LTk7eouA1u4
   A==;
X-CSE-ConnectionGUID: KfQxDhEhSTK/poDmObvU9g==
X-CSE-MsgGUID: zmlLc/9wQGuEZZ6FaSuwkw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6737797"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6737797"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 12:41:09 -0800
X-CSE-ConnectionGUID: YiqCSnm8TwCcoVOEHFwI2g==
X-CSE-MsgGUID: U5YXgMIBSrKOkP6woyVjZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18606500"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 12:41:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeelE-000000004hJ-1uDQ;
	Fri, 18 Dec 2026 20:41:04 +0000
Date: Fri, 18 Dec 2026 21:40:51 +0100
From: kernel test robot <lkp@intel.com>
To: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
	Jialin Yang <zeshimengxin71453@gmail.com>
Subject: Re: [PATCH v2 2/2] media: i2c: ov8856: implement get_selection pad op
Message-ID: <20261218213519.7lBgOLkb-lkp@intel.com>
References: <20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5@gmail.com>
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
In-Reply-To: <20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5@gmail.com>

Hi Jialin,

kernel test robot noticed the following build errors:

[auto build test ERROR on fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa]

url:    https://github.com/intel-lab-lkp/linux/commits/Jialin-Yang-via-B4-Relay/media-i2c-ov13b10-implement-get_selection-pad-op/20261218-182121
base:   fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
patch link:    https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-2-c137ffb247a5%40gmail.com
patch subject: [PATCH v2 2/2] media: i2c: ov8856: implement get_selection pad op
config: mips-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218213519.7lBgOLkb-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218213519.7lBgOLkb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218213519.7lBgOLkb-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/i2c/ov8856.c:2333:19: error: incompatible function pointer types initializing 'int (*)(struct v4l2_subdev *, const struct v4l2_subdev_client_info *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' with an expression of type 'int (struct v4l2_subdev *, struct v4l2_subdev_state *, struct v4l2_subdev_selection *)' [-Wincompatible-function-pointer-types]
    2333 |         .get_selection = ov8856_get_selection,
         |                          ^~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +2333 drivers/media/i2c/ov8856.c

  2329	
  2330	static const struct v4l2_subdev_pad_ops ov8856_pad_ops = {
  2331		.set_fmt = ov8856_set_format,
  2332		.get_fmt = ov8856_get_format,
> 2333		.get_selection = ov8856_get_selection,
  2334		.enum_mbus_code = ov8856_enum_mbus_code,
  2335		.enum_frame_size = ov8856_enum_frame_size,
  2336	};
  2337	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
