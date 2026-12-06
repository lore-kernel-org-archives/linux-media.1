Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546027;
	b=p0Mj3iTFuQUkGkXrkJT3wgEA+Lfta7vthuYWIzhqctegY+X+Zg+YVEwNGv1qAGM4WSr0
	 zOTxHVyo02UndgKNTWV7qXPlIqS4ph6arLfoDHIsLZrE0yoF31IeR3nFr/IpEyQkatXq8
	 pFFVzAAkDkkaJrLcmJmk0D3sSAbCl+ETWjmh48aOUkB/RQ10v4FgIowb7ivwwCLAttOh8
	 bMyVk2NLPGzdYSizFcS/CW9e6g6PClHgGxOsYV1xCO3wvhMvSEcuS8JUDwURlWPwj3Jdj
	 h+/Tszja88kh5fRnKXNxDbkAm2v4cO9deARsmVeMVK1gXniSCAlArggypVKiM++SClQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=p1xm1653ejbMsbgY/F7DF15PQwETt+/Yov9ehgsZAoE=;
	b=aB/r6+Owzubk2byMZBv2qeuOwl5l4ZZNXkFLDYV2mH81eyqo0HXkHoCkvbu8DWMqX7ec
	 htsPEKl2lcnN5T4UghLSfqcWDNs/xyzMuux/qDBQTOoF7Q7kQNlPMX60RM3eoSo0Ftx4h
	 68I8mGenA/TH+O2l3B0fFDGeQdwsUz1sW0I4+XaOR5Ryk/8wYKNpvs0ORoeWuZHmZep3x
	 wLQE/k0d7Cq6QfdPltq5aDna2R24Uxr0P7chOZ9384CBf/xsv1YWJXsdHusuKi9gJMOe7
	 vYP7S2by0iVtIx6DIWZBzbv1LMmbfv4tXSZNW031BjW9IeVKg6ta1BS0/9Hn74frTQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVvVIDRS;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AADF606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 08:33:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AADF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVvVIDRS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796546025; x=1828082025;
  h=date:from:to:cc:subject:message-id;
  bh=p1xm1653ejbMsbgY/F7DF15PQwETt+/Yov9ehgsZAoE=;
  b=UVvVIDRSpNUsXyelyPPh0f88oZFYmxOhHQtrHSh1xROT+mlQYOuouZXH
   2phoZh4hFo8ziy98y5XUGQlh6PEeGgf79tgoFeOsbHHCv2ZXrK6u7egqs
   rpJCiGtAV1ZL0FRCEykaWWJgZnRlQQh8D97bKs7CQ8KnmO/fZV7Bfo9ZN
   kyvtwLQ9N/4uyzGka/Sz2DyDmAFh5J4GRQnac0lQtOG4PKf6n5/X2+UMr
   +Tn/JuYwLM7dCMIyoQFBxoyVM5Y9ecpWmlU1i9Qg9aNqWTJ04FktoJjYX
   IBty9iG5O671W9noyDkh+mb9/uqPnJBK1Lwg1c+Jzzw+CalfGHz0ck1/U
   A==;
X-CSE-ConnectionGUID: LSpKvDHDS0uGS413V0Sskw==
X-CSE-MsgGUID: hwfMH1CfQcyxKhfHdfyR9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5519490"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5519490"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 00:33:44 -0800
X-CSE-ConnectionGUID: oOLqKUf7TzuTQwCQM1r26Q==
X-CSE-MsgGUID: AZ4ULn+CTVmjdteH/mX1vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="15004748"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 06 Dec 2026 00:33:43 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa7gj-00000001ncT-0EMe;
	Sun, 06 Dec 2026 08:33:41 +0000
Date: Sun, 06 Dec 2026 16:33:09 +0800
From: kernel test robot <lkp@intel.com>
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [linuxtv-media-pending:next] BUILD REGRESSION
 fd568e1139cc43b39fad1108463d1f7681d82ce2
Message-ID: <20261206163309.DPBGitMY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.linuxtv.org/media-ci/media-pending.git next
branch HEAD: fd568e1139cc43b39fad1108463d1f7681d82ce2  media: qcom: camss: Add Glymur-specific resources

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261129061752.3Cv0RBwL-lkp@intel.com

    ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!
    camss-vfe.c:(.text+0x13d4): undefined reference to `clk_set_rate_range'

Error/Warning ids grouped by kconfigs:

recent_errors
|-- sh-allmodconfig
|   `-- ERROR:drivers-media-platform-qcom-camss-qcom-camss.ko:symbol-clk_set_rate_range-undefined
`-- sh-allyesconfig
    `-- camss-vfe.c:(.text):undefined-reference-to-clk_set_rate_range

elapsed time: 1508m

configs tested: 178
configs skipped: 3

tested configs:
alpha        randconfig-2000-20261204    gcc-8.5.0
alpha        randconfig-2001-20261204    gcc-8.5.0
alpha        randconfig-2200-20261204    gcc-8.5.0  smatch
alpha       randconfig-r2307-20261204    clang-22   sparse
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261204    gcc-15.3.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261204    gcc-15.3.0
arc          randconfig-2004-20261204    gcc-15.3.0
arc          randconfig-2005-20261204    gcc-15.3.0
arc          randconfig-2200-20261205    gcc-12.5.0 smatch
arc         randconfig-r2105-20261204    gcc-10.5.0 cocci
arm          randconfig-2000-20261204    gcc-13.5.0
arm          randconfig-2001-20261204    gcc-15.3.0
arm          randconfig-2002-20261204    gcc-8.5.0
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm         randconfig-r2109-20261204    gcc-8.5.0  cocci
arm         randconfig-r2110-20261204    clang-24   cocci
arm         randconfig-r2300-20261204    clang-20   sparse
arm64        randconfig-2000-20261204    clang-24
arm64        randconfig-2001-20261204    clang-24
arm64        randconfig-2002-20261204    clang-20
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2109-20261204    gcc-12.5.0 cocci
csky         randconfig-2000-20261205    gcc-16.2.0
csky         randconfig-2001-20261205    gcc-16.2.0
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2101-20261204    gcc-16.2.0 cocci
csky        randconfig-r2303-20261204    gcc-9.5.0  sparse
hexagon      randconfig-2000-20261205    clang-24
hexagon      randconfig-2001-20261205    clang-17
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon     randconfig-r2101-20261204    clang-24   cocci
hexagon     randconfig-r2107-20261204    clang-24   cocci
hexagon     randconfig-r2107-20261204    gcc-12.5.0 cocci
hexagon     randconfig-r2308-20261204    clang-24   sparse
i386         randconfig-2000-20261204    gcc-14
i386         randconfig-2001-20261204    gcc-14
i386         randconfig-2002-20261204    clang-22
i386         randconfig-2003-20261204    gcc-14
i386         randconfig-2004-20261204    gcc-14
i386         randconfig-2005-20261204    gcc-13
i386         randconfig-2100-20261204    clang-22   cocci
i386         randconfig-2100-20261204    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261204    clang-22   cocci
i386         randconfig-2104-20261204    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-12     cocci
i386         randconfig-2105-20261204    gcc-14     cocci
i386         randconfig-2200-20261204    gcc-14     smatch
i386         randconfig-2300-20261204    gcc-14     sparse
i386         randconfig-2301-20261204    clang-22   sparse
i386         randconfig-2302-20261204    gcc-14     sparse
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2102-20261204    clang-24   cocci
loongarch   randconfig-r2311-20261204    clang-22   sparse
m68k         randconfig-2000-20261204    gcc-8.5.0
m68k         randconfig-2001-20261204    gcc-8.5.0
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
m68k        randconfig-r2309-20261204    gcc-11.5.0 sparse
microblaze   randconfig-2000-20261204    gcc-15.3.0
microblaze   randconfig-2001-20261204    gcc-8.5.0
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze  randconfig-r2305-20261204    gcc-9.5.0  sparse
mips         randconfig-2000-20261204    clang-20
mips         randconfig-2001-20261204    gcc-11.5.0
mips         randconfig-2002-20261204    gcc-13.5.0
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2105-20261204    gcc-16.2.0 cocci
mips        randconfig-r2304-20261204    clang-22   sparse
mips        randconfig-r2306-20261204    clang-22   sparse
nios2        randconfig-2000-20261204    clang-24
nios2        randconfig-2000-20261204    gcc-11.5.0
nios2        randconfig-2001-20261204    clang-24
nios2        randconfig-2001-20261204    gcc-9.5.0
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
nios2       randconfig-r2305-20261204    gcc-11.5.0 sparse
openrisc     randconfig-2000-20261204    gcc-15.3.0
openrisc     randconfig-2001-20261204    gcc-13.5.0
openrisc     randconfig-2002-20261204    gcc-16.2.0
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc    randconfig-r2104-20261204    gcc-16.2.0 cocci
openrisc    randconfig-r2301-20261204    gcc-16.2.0 sparse
parisc       randconfig-2000-20261204    clang-24
parisc       randconfig-2000-20261204    gcc-9.5.0
parisc       randconfig-2001-20261204    clang-24
parisc       randconfig-2001-20261204    gcc-8.5.0
parisc       randconfig-2200-20261204    gcc-11.5.0 smatch
parisc      randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc      randconfig-r2302-20261204    gcc-9.5.0  sparse
powerpc      randconfig-2000-20261204    clang-17
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261204    clang-17
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261204    clang-17
powerpc64    randconfig-2002-20261204    clang-17
powerpc64   randconfig-r2106-20261204    gcc-10.5.0 cocci
riscv        randconfig-2000-20261204    clang-24
riscv        randconfig-2001-20261204    gcc-8.5.0
riscv        randconfig-2002-20261204    clang-24
riscv        randconfig-2003-20261204    gcc-8.5.0
riscv        randconfig-2004-20261204    clang-17
riscv        randconfig-2005-20261204    clang-24
riscv        randconfig-2200-20261204    gcc-8.5.0  smatch
riscv       randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv       randconfig-r2108-20261204    gcc-12.5.0 cocci
s390         randconfig-2000-20261204    clang-24
s390         randconfig-2001-20261204    gcc-16.2.0
s390         randconfig-2002-20261204    gcc-8.5.0
s390         randconfig-2003-20261204    gcc-8.5.0
s390         randconfig-2004-20261204    gcc-10.5.0
s390         randconfig-2005-20261204    clang-24
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2301-20261204    gcc-9.5.0  sparse
sh           randconfig-2000-20261204    gcc-11.5.0
sh           randconfig-2001-20261204    gcc-16.2.0
sh           randconfig-2002-20261204    gcc-16.2.0
sh           randconfig-2003-20261204    gcc-13.5.0
sh           randconfig-2004-20261204    gcc-11.5.0
sh           randconfig-2005-20261204    gcc-9.5.0
sh           randconfig-2200-20261204    gcc-9.5.0  smatch
sh          randconfig-r2104-20261204    gcc-16.2.0 cocci
sh          randconfig-r2300-20261204    gcc-9.5.0  sparse
sparc        randconfig-2000-20261204    gcc-14
sparc        randconfig-2001-20261204    gcc-14
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64      randconfig-2000-20261204    gcc-14
sparc64      randconfig-2001-20261204    gcc-14
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2108-20261204    clang-20   cocci
sparc64     randconfig-r2308-20261204    clang-22   sparse
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261204    clang-21   smatch
um          randconfig-r2100-20261204    clang-24   cocci
um          randconfig-r2103-20261204    gcc-14     cocci
um          randconfig-r2307-20261204    clang-24   sparse
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261204    clang-22
x86_64       randconfig-2001-20261204    clang-22
x86_64       randconfig-2002-20261204    gcc-14
x86_64       randconfig-2003-20261204    clang-22
x86_64       randconfig-2004-20261204    gcc-14
x86_64       randconfig-2005-20261204    gcc-14
x86_64       randconfig-2100-20261204    gcc-14     cocci
x86_64       randconfig-2101-20261204    gcc-14     cocci
x86_64       randconfig-2102-20261204    clang-22   cocci
x86_64       randconfig-2103-20261204    clang-22   cocci
x86_64       randconfig-2104-20261204    clang-22   cocci
x86_64       randconfig-2105-20261204    gcc-14     cocci
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261204    gcc-14     sparse
x86_64       randconfig-2301-20261204    gcc-14     sparse
x86_64       randconfig-2302-20261204    gcc-14     sparse
x86_64      randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64      randconfig-r2111-20261204    gcc-14     cocci
x86_64      randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64      randconfig-r2310-20261204    clang-22   sparse
x86_64      randconfig-r2311-20261204    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261205    gcc-16.2.0
xtensa       randconfig-2001-20261205    gcc-14.4.0
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2110-20261204    gcc-12.5.0 cocci
xtensa      randconfig-r2303-20261204    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
