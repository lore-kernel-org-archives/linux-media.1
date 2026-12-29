Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530234;
	b=D+evt7PAqNAAfI4DxeLIksYl5D0G9f7k7Ydyjuev6yN5Iff8YAQbZaw0vnDWFbeoE6A/
	 obpeLmugL6/gON+G2IB+9UsI+jS2qnmRuRGrl0vaIS5ntP2dlzKwJoi+wUF/9moZtcNUm
	 HT8hq8KiKEwZj7oSZBImz7JvbC8gfmZAtRRM1RSQgKbCEZco9kmqt5qfC31pyr4fhJFeZ
	 swgYxc/yzId5ct7HaDEkZ0ZHKDUTr561ZXtEorOxvHuKebkmQlLOY74rmwewrQ5kkYilx
	 X7+s8lT5tVrIpd1KlEIGDoPa2/aPQXg4/mPO0VWgsMCu5VlJdjsfUPSyaaxFsBsezfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bRw3bXtQKOcXv1YKcdhfpPWQintzyAhJpUAqnEB4nQ4=;
	b=ASWJkLbWm0fVZ0z82Y7wiCLFu6/g4/sbqlQfsWf+AEpY2GevqBoYJLJxfIeS/M68K1/7
	 v2bHFCpW7VLZCRm+G/hPgn6Vq5B2fP2FNOOcKe2lRj+RJb6WDIAVvD9GRsmE4Jj+c56bE
	 Li40D5oB11lWFbc+wSBh246t91TNeRPPyhvWK0sakQ1BrtuFsZCC26vzn6lm9XG3VGepL
	 vz4Wu1EEReByCsnF+22dBP8D/p69T05qSmCl45w4sS2BsslySsdk8/kPqh8/VLkBXw9tY
	 1CVClZwfaQp9WYnQZvb1bL8OUFy1Qi7YdZhLABna4VMEe5jx+KoKr1s3D3brrvxFUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUNcsrf8;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD0E606A68A
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 07:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD0E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUNcsrf8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798530234; x=1830066234;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bRw3bXtQKOcXv1YKcdhfpPWQintzyAhJpUAqnEB4nQ4=;
  b=jUNcsrf8j9zOWX2AmGWTwE/VI6xpDFIXvqo/Le6J7Ta2URY9KgKAbjJi
   KsY28FntDRx79QPbjbRWTEwXdqQOCvOoU6HSPnBC3WaRjZ1zqpPt9NF/R
   EB18m2yxNdIa6ARCpOZsdGtX+hWShzW4QOa9wOWC6TFBkxVvm5Ik2WHmG
   bSpXXfRwGQzZTh2znajgFgNzl+DA0oFKighnWlFHIiY5g/GS5RBeJGCP/
   tmc8Cx5ndSAug0rOZ/RLwJdDLP+wF1cUOjvt0LBMX3q3Y1vcIJpiySVRW
   6pLTg08PUcwXvLRKWbuiY1e1Zo4MuI3UweHO8wozX17Qp96IReSLyS8Li
   g==;
X-CSE-ConnectionGUID: FrBblDHdQa6qII0MgRLY/g==
X-CSE-MsgGUID: UsnCz9DdRVyi5/tr/vkH+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7357720"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7357720"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:43:53 -0800
X-CSE-ConnectionGUID: pdzo1lsgREij9wzd3WOA2w==
X-CSE-MsgGUID: ADQCGuKbQsKbqvmE3KgrgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="21098445"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 28 Dec 2026 23:43:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRs5-0000000047z-1337;
	Tue, 29 Dec 2026 07:43:49 +0000
Date: Tue, 29 Dec 2026 08:43:37 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: oe-kbuild-all@lists.linux.dev,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org, Heiko Stuebner <heiko@sntech.de>,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] media: verisilicon: validate AV1 input tile ranges
Message-ID: <20261229084026.41S7g2xL-lkp@intel.com>
References: <20261224073554.1581766-1-shawnq1@163.com>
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
In-Reply-To: <20261224073554.1581766-1-shawnq1@163.com>

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on next-20261221]
[cannot apply to rockchip/for-next pza/reset/next pza/imx-drm/next v7.4]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/media-verisilicon-validate-AV1-input-tile-ranges/20261224-073554
base:   linus/master
patch link:    https://lore.kernel.org/r/20261224073554.1581766-1-shawnq1%40163.com
patch subject: [PATCH] media: verisilicon: validate AV1 input tile ranges
config: riscv-randconfig-r2306-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229084026.41S7g2xL-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229084026.41S7g2xL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229084026.41S7g2xL-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: kunit_binary_assert_format
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced 19 more times
--
>> ld.lld: error: undefined symbol: __kunit_do_failed_assertion
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a
   >>> referenced 8 more times
--
>> ld.lld: error: undefined symbol: __kunit_abort
   >>> referenced by hantro_av1_test.c
   >>>               drivers/media/platform/verisilicon/hantro_av1_test.o:(hantro_av1_input_buffer_params_test) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
