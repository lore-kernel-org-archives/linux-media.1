Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917126;
	b=4Ub63Rc22SvhhMnPSKdYvAixQI1BMlMQXhJmD0trEhOSTJ98N46Sjdkgqf6+aoLETsgP
	 vFaNLCAVUkYP7lLCfxEmnPEMvWMJvnj+lXg6WZhWssaHwlZY0+xhuFqUOC0+83REpzMPG
	 w9UlKYEXHjMjMyNJuE81QvW5Scrc1QUcXK9nBJ1lhpyVHzAHiDOQve3eAQxWTDH91OnHe
	 Cq/uKtmG1gpQzPXoI1xIOX0JAsG81YzsD1QccNoSZUqLmai7rFFOnj5a4V5wbFhwluZTf
	 HH+vZ66MT7DvNVG4oB9qLh6eDLstv6v90PJnh/ufCRxoVtaLLV2QE2qdjIGG0arOgiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bKrGWhaQK5z61v5BX1x0ZjRpTah8RiL9sBrP0IV56Ds=;
	b=Z6HwYFWIK+v+c6DbygQbxebCfXif0JaRKZqNbk1OtP+duBflgayuRriGwQ9NffidllCk
	 +3lwTi/CCpzcyMRlLbFNF6mSMABaXn2+cIZbA4y5ABsecmRiVOpbMeaSgJNulFIAmXpTZ
	 MKBu7R+t/sbKc741l7EOKSCyc46R/MjTu1AojL1fu/jhhed3Z2ohnRAhy5JzKHXTp6mGx
	 0wxcNz+U1VOAVPWrw0cNZf9OZC2VO+w7+kK8p7uD9c1iMimnQe1NGIGPc+l+qvjlAnZU7
	 NGFEO5VjxBr+/KWNvzVM/Z4EqEPDMNdfv9cjAKWMW6VxOMbCjfDtupIOaPzv8ufWJeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAbFAtRX;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C80D606A32A
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 01:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C80D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAbFAtRX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795917126; x=1827453126;
  h=date:from:to:cc:subject:message-id;
  bh=ZkCzM8cevkA0j0kgRXD5IjufDA4+NcoqFmAgSodsz04=;
  b=cAbFAtRXj2v/GS/F9iqmcrQHV4uQuKigs8DkI7+MBmo1zaeS7vucS+22
   XikRpmoS7ujvkuGbpbdwHt+N/pGZixQuY/1gQ2oBbN1D3qER2aINkK0Ae
   uoeGBwR3RtKAoq9dG9jxCoW2bsmnArTRiHWtwnBkQIszOaPTsIFy1ivwV
   /PFEks4qwwq9syDNLYUECtvEu6ZjP5Fp/EHYOtbW24rMTniHOq0fGwlel
   CyR+IVBSjqf5IkG4Ue6KO5kFlQJxcd4ONRCRrxfa8foSOe43OIGN4UPGr
   bHODzt5PrxBWwjRAlSkhUYLpTbOj3kIINpOfYlJhpyD+QUuIgDoFHQJUv
   Q==;
X-CSE-ConnectionGUID: pOIUydXfQ+KhfwR/8aYNfA==
X-CSE-MsgGUID: ccUcPWDRRqSHlz9Q6hWBwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4702925"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4702925"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 17:52:06 -0800
X-CSE-ConnectionGUID: yIhibjStRLevxbBUmRIrsg==
X-CSE-MsgGUID: nPaerW+lQWywrd3SBFPrsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="13188200"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 28 Nov 2026 17:52:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXU5B-000000000u2-1neV;
	Sun, 29 Nov 2026 01:52:01 +0000
Date: Sun, 29 Nov 2026 02:51:09 +0100
From: kernel test robot <lkp@intel.com>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-media@vger.kernel.org,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [linuxtv-media-pending:next 235/284] camss-vfe.c:undefined
 reference to `clk_set_rate_range'
Message-ID: <20261129024745.kWnbfDxS-lkp@intel.com>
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
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261129/20261129024745.kWnbfDxS-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129024745.kWnbfDxS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'
   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_set_clock_rates':
>> camss-vfe.c:(.text+0x1394): undefined reference to `clk_set_rate_range'
   sh4-linux-ld: drivers/media/platform/qcom/camss/camss-vfe.o: in function `vfe_release_clock_rates':
   camss-vfe.c:(.text+0x1478): undefined reference to `clk_set_rate_range'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
