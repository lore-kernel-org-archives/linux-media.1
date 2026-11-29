Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929913;
	b=qqM/e0ySMDn3UYVjqlYt5c/hINzYmTB6P6UwqQk4eqsq1cejnW1YYPFFDJbbvXe/qYCo
	 fc5EdDwhZr5dBbv9tqFgRa2cPE2auMSjymsP+anRKlyTjaVy/tH6CI7cGr94TPdHhSB6N
	 WdO87qYKcYO6TAmqau6OMuygpCtFjIGoARnhVn8W0sGIB0kKvlgKxzuTMCm4tBIMFQn6n
	 rBNcziv73a0uGKMsKIVbHBIIWjNHDOM11wLdbkBy9E2JVabeJ+iZ91UkaYD7BmrBh1C7h
	 Bvg73CZrCaszwOufZ4O0g2Eh8fmoiCqWMgNE1zj53UwZomWR5eqSDvg4nOPYR9AFBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929913;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=80lARTAJyCVwuNpMU/MpH5FKwmvS+7HVMgnHcjfxGpQ=;
	b=BCbV+s6Sj8IH4crekVppCkP/IZqxUnIqV/r8QkxHVNQW8DeowrRcOhMpHsbrO+Q48ScS
	 shl4IxaL6jiwvLRVJBVKO0nl1M5NOTTBYEm8lI9iHT3XZjiGDCQDaSAGsTvHqVsjxtmEd
	 nXcqJSZSHtHLUF0BaWI66JHWxDOpwLA/F0lqooDmxs9/7W0zx8mNULZOEOhwipXd1JEtX
	 tR/D0hi4/8d797HgQXhkZ6aZnNX2BLkC1NRGYrcpbJEv8ivyHJCMvRuY8PR5mIIO7X7UJ
	 c9qwk18ozXXR01XMMtgtr8bVRePjMwB6oFetDXGR04VNzNmSYHHecSQbh0L6Odu2GKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeDz7m+7;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBAC606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 05:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBAC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MeDz7m+7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795929911; x=1827465911;
  h=date:from:to:cc:subject:message-id;
  bh=OQ4OxSJU1L9781dYnYVX11Lm/n+shrCap0qfELtNyyk=;
  b=MeDz7m+7bOI910Q04fjcFqykrINx9sRkiK6Vo0UyeOW3E1hC/4x//cLr
   Cf15o2PyMfD60VLJkWErq2g1o/tKMEAmmnWGlV+dBG3j9wuKJCk3zM/Tv
   Hr05liTEMTGTqTIJ710GREaqgdZKkyFrMYyCdfbugatJaz1uCjQn9WcVz
   r7TsgeYtXHwbDssSYOoGADBnpipEtoV0HvtO5zsGx/mqQQdhZE2BJYVCd
   E70W+Xasc9cBtJGW0WmGVe0wGkHEKNMbSnp2F6duNf3CC5CkHXYDMgxVX
   lq/RJCQXo1CUHeOmBBYeda2IX0Zy1CrQYcsE3vsVGk0+ULti78VsMf9zk
   Q==;
X-CSE-ConnectionGUID: 3D1Jz2GUTsapIq2SlJaUbQ==
X-CSE-MsgGUID: 4zY9wH79RkWctucoTN/OSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4683136"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4683136"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 21:25:10 -0800
X-CSE-ConnectionGUID: RJQDCKlIQsuNnoO91TEDIg==
X-CSE-MsgGUID: Ec4Q2LaCREGlSoAAKmhLcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12921665"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 28 Nov 2026 21:25:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXXPO-000000000wc-1u4R;
	Sun, 29 Nov 2026 05:25:06 +0000
Date: Sun, 29 Nov 2026 06:24:42 +0100
From: kernel test robot <lkp@intel.com>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [linuxtv-media-pending:next 235/284] ERROR: modpost:
 drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range'
 undefined!
Message-ID: <20261129061752.3Cv0RBwL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

tree:   https://git.linuxtv.org/media-ci/media-pending.git next
head:   fb8b2c10a588f1384b98280b1c32307da9db4747
commit: b3c9799138d8b822b49fee12dce25a6a605ffb5c [235/284] media: qcom: camss: share VFE clock sources by the highest rate
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261129/20261129061752.3Cv0RBwL-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129061752.3Cv0RBwL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129061752.3Cv0RBwL-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/net/mdio/mdio-cavium.ko: symbol '__delay' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_of_clk_add_hw_provider' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'devm_clk_hw_register' undefined!
ERROR: modpost: drivers/media/i2c/tc358746.ko: symbol 'of_clk_hw_simple_get' undefined!
>> ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
