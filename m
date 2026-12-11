Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028872;
	b=rhMe4hR/CeRZdy/8tbib+uuCuJ7aCFmo1zsEB5f41MWFLyNpOc5S1xNdfT3aAUSnT8C8
	 PuYioqF4NGNER9yh6v/lYlzBcznc5nnSmNeDZQjJiVWw9a+Z9sPH7L8EaQMxCttMUyFrm
	 H2oPUdbwA+e9PXDmJ9w/x4KSa5HOmJ5sEU94yel6J4CsWwrPITdidT5guqGftFyx5IQfa
	 rr9owXIdybnoUEgDxR1zV7befsKmSs5rxTFZaO8YwV7oQy4Nvl5QjSV/821fZRXwKJOeC
	 vPNzoMz27Z81/DqWQmqNPhWXBXU/bqQp9n5vEprIy00JJAb6olMDKerzRWGdZDDmSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028872;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=J7+1KwJliAgWXlbBtbRSCjYjKZgTd3aZ3ticDD8xebY=;
	b=BUiQc0sV6WsZxvKulIDYL94U2YvDxzelmqfxQ6QqySC6zIc4qMgHvV755UJ+Mswrhtn2
	 ke2yoMWZFlYFnEwQIaR3CEpXEShTcIG/s1qxQy0Cd3hlbeeyAx7fqEKIKKz6VlMRAMBGD
	 qFEIftAXB5aHHm4nHqlYBjPLJfXKP8GFdD5tbOfyTyWLVtLG2salWZzyCw6vK1XhqGdo4
	 VEqaKoKTb/hSUqyIFHT+jMCfG/MjxDBt+1kfdi7SUEopxtwsmRzSYah6dO2//FlxsUPxf
	 GHSunsSmJw5uMQkTn2L6V6vWIKWAho6i3C9o6YCaA7dWWfvpkPGafgMK+byuKVKWCPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+FgnGT3;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A79606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 22:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A79606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G+FgnGT3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797028871; x=1828564871;
  h=date:from:to:cc:subject:message-id;
  bh=J7+1KwJliAgWXlbBtbRSCjYjKZgTd3aZ3ticDD8xebY=;
  b=G+FgnGT3mPp1hHywziC5/BuJpFAGJkrex+WGvtrQla/MKMBFOWIIzrfG
   Ri61oSuDIgepu4Yq/YUncG0/k8D7H8EQoVAv9ZRWi0CYduzVEC2Ck3KY3
   Els+xpKldXzoDsv5mNHJ0sMOtdw185k1KsKJ4S9Qzs7H6PMJpdyIJIqwJ
   f0c26bRLkT7wFcg588rUdnXJ88k+WNoQm+aW7hSCCZ0TK63QbRHg1OjTy
   Thcp/Zwyi899WtDQKG4Zqlbw9izUVrdlQlLxQY04uIs86Rasw+ZrIO/TT
   +MRGoTM40LuIQF4+DvixUg2SVHscVJ6XgzQRydzFs2bCMGwO6Tgae/XOF
   g==;
X-CSE-ConnectionGUID: XQlqh7gnS7CtR4cifCcnBA==
X-CSE-MsgGUID: hw0dli3MSyGGxaAwiFbaXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6064436"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6064436"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:41:11 -0800
X-CSE-ConnectionGUID: RKOuH7SIS96uDHtVWwKimQ==
X-CSE-MsgGUID: KijQ96CDTh+14nrGXxTxAg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16179293"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 14:41:10 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc9IZ-00000000BMl-3YaW;
	Fri, 11 Dec 2026 22:41:07 +0000
Date: Sat, 12 Dec 2026 06:40:14 +0800
From: kernel test robot <lkp@intel.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [linuxtv-media-pending:next] BUILD SUCCESS
 fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
Message-ID: <20261212064014.GVDggkmt-lkp@intel.com>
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
branch HEAD: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa  media: rcar-fcp: Request the shared reset control

elapsed time: 1699m

configs tested: 337
configs skipped: 10

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261210    gcc-12.5.0
alpha        randconfig-2001-20261210    gcc-12.5.0
alpha        randconfig-2200-20261210    gcc-16.2.0 smatch
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261210    gcc-16.2.0
arc          randconfig-2000-20261211    gcc-8.5.0
arc          randconfig-2001-20261210    gcc-16.2.0
arc          randconfig-2001-20261211    gcc-8.5.0
arc          randconfig-2002-20261210    gcc-16.2.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2003-20261210    gcc-16.2.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2004-20261210    gcc-16.2.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2005-20261210    gcc-16.2.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2006-20261210    gcc-16.2.0
arc          randconfig-2006-20261211    clang-19
arc          randconfig-2007-20261210    gcc-16.2.0
arc          randconfig-2007-20261211    clang-19
arc          randconfig-2200-20261210    gcc-12.5.0 smatch
arc          randconfig-2200-20261211    gcc-9.5.0  smatch
arc         randconfig-r2101-20261210    gcc-16.2.0 cocci
arc         randconfig-r2103-20261210    gcc-16.2.0 cocci
arc         randconfig-r2311-20261210    gcc-14     sparse
arm                         defconfig    gcc-16.2.0
arm          randconfig-2000-20261210    clang-24
arm          randconfig-2000-20261211    clang-24
arm          randconfig-2001-20261210    clang-24
arm          randconfig-2001-20261211    clang-24
arm          randconfig-2002-20261210    clang-24
arm          randconfig-2002-20261211    clang-24
arm          randconfig-2003-20261210    gcc-16.2.0
arm          randconfig-2003-20261211    clang-19
arm          randconfig-2004-20261210    gcc-16.2.0
arm          randconfig-2004-20261211    clang-19
arm          randconfig-2005-20261210    gcc-16.2.0
arm          randconfig-2005-20261211    clang-19
arm          randconfig-2006-20261210    gcc-16.2.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2200-20261210    gcc-14.4.0 smatch
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm         randconfig-r2107-20261211    gcc-11.5.0 cocci
arm         randconfig-r2304-20261210    clang-19   sparse
arm                   tegra_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261210    clang-24
arm64        randconfig-2000-20261211    clang-24
arm64        randconfig-2001-20261210    clang-24
arm64        randconfig-2001-20261211    clang-24
arm64        randconfig-2002-20261210    clang-24
arm64        randconfig-2002-20261211    clang-24
arm64        randconfig-2003-20261210    gcc-16.2.0
arm64        randconfig-2003-20261211    gcc-9.5.0
arm64        randconfig-2004-20261210    gcc-16.2.0
arm64        randconfig-2004-20261211    gcc-9.5.0
arm64        randconfig-2005-20261210    gcc-16.2.0
arm64        randconfig-2005-20261211    gcc-9.5.0
arm64        randconfig-2006-20261210    gcc-16.2.0
arm64        randconfig-2006-20261211    gcc-9.5.0
arm64        randconfig-2200-20261210    gcc-8.5.0  smatch
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261210    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2001-20261210    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-11.5.0
csky         randconfig-2002-20261210    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-9.5.0
csky         randconfig-2003-20261210    gcc-16.2.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2200-20261210    gcc-16.2.0 smatch
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261210    gcc-16.2.0
hexagon      randconfig-2000-20261211    gcc-11.5.0
hexagon      randconfig-2001-20261210    gcc-16.2.0
hexagon      randconfig-2001-20261211    gcc-11.5.0
hexagon      randconfig-2002-20261210    clang-24
hexagon      randconfig-2003-20261210    clang-24
hexagon      randconfig-2200-20261210    clang-17   smatch
hexagon      randconfig-2200-20261211    clang-20   smatch
hexagon     randconfig-r2306-20261210    gcc-14     sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261210    gcc-14
i386         randconfig-2001-20261210    gcc-14
i386         randconfig-2002-20261210    gcc-14
i386         randconfig-2003-20261210    gcc-14
i386         randconfig-2004-20261210    gcc-14
i386         randconfig-2005-20261210    gcc-14
i386         randconfig-2006-20261210    gcc-14
i386         randconfig-2007-20261210    gcc-14
i386         randconfig-2008-20261210    gcc-14
i386         randconfig-2009-20261210    gcc-14
i386         randconfig-2010-20261210    gcc-14
i386         randconfig-2011-20261210    gcc-14
i386         randconfig-2012-20261210    gcc-14
i386         randconfig-2100-20261210    gcc-14     cocci
i386         randconfig-2100-20261211    clang-23   cocci
i386         randconfig-2101-20261210    gcc-14     cocci
i386         randconfig-2101-20261211    clang-23   cocci
i386         randconfig-2102-20261210    gcc-14     cocci
i386         randconfig-2102-20261211    clang-23   cocci
i386         randconfig-2103-20261210    gcc-14     cocci
i386         randconfig-2103-20261211    clang-23   cocci
i386         randconfig-2104-20261210    gcc-14     cocci
i386         randconfig-2104-20261211    clang-23   cocci
i386         randconfig-2105-20261210    gcc-14     cocci
i386         randconfig-2105-20261211    clang-23   cocci
i386         randconfig-2200-20261210    gcc-12     smatch
i386         randconfig-2301-20261210    gcc-14     sparse
i386        randconfig-r2108-20261210    gcc-9.5.0  cocci
i386        randconfig-r2108-20261211    gcc-11.5.0 cocci
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261210    gcc-8.5.0
loongarch    randconfig-2000-20261211    gcc-9.5.0
loongarch    randconfig-2001-20261210    gcc-8.5.0
loongarch    randconfig-2001-20261211    gcc-9.5.0
loongarch    randconfig-2002-20261210    clang-24
loongarch    randconfig-2003-20261210    clang-24
loongarch    randconfig-2200-20261210    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261211    clang-21   smatch
loongarch   randconfig-r2109-20261211    gcc-11.5.0 cocci
loongarch   randconfig-r2302-20261210    clang-19   sparse
m68k                        defconfig    clang-24
m68k               m5275evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261210    gcc-12.5.0
m68k         randconfig-2001-20261210    gcc-12.5.0
m68k         randconfig-2200-20261210    gcc-13.5.0 smatch
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k        randconfig-r2101-20261211    gcc-9.5.0  cocci
m68k        randconfig-r2106-20261211    gcc-11.5.0 cocci
m68k        randconfig-r2300-20261210    clang-19   sparse
m68k                   virt_defconfig    gcc-16.2.0
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261210    gcc-12.5.0
microblaze   randconfig-2001-20261210    gcc-12.5.0
microblaze   randconfig-2200-20261210    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze  randconfig-r2102-20261211    gcc-9.5.0  cocci
microblaze  randconfig-r2104-20261211    gcc-9.5.0  cocci
mips             cu1000-neo_defconfig    gcc-16.2.0
mips                   ip27_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips         randconfig-2000-20261210    gcc-8.5.0
mips         randconfig-2001-20261210    gcc-8.5.0
mips         randconfig-2002-20261210    gcc-8.5.0
mips         randconfig-2200-20261210    gcc-8.5.0  smatch
mips         randconfig-2200-20261211    clang-18   smatch
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261210    gcc-8.5.0
nios2        randconfig-2000-20261211    gcc-9.5.0
nios2        randconfig-2001-20261210    gcc-8.5.0
nios2        randconfig-2001-20261211    gcc-9.5.0
nios2        randconfig-2002-20261210    clang-24
nios2        randconfig-2003-20261210    clang-24
nios2        randconfig-2200-20261210    gcc-11.5.0 smatch
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
openrisc                 alldefconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261210    gcc-8.5.0
openrisc     randconfig-2001-20261210    gcc-8.5.0
openrisc     randconfig-2002-20261210    gcc-8.5.0
openrisc     randconfig-2200-20261210    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc    randconfig-r2103-20261211    gcc-9.5.0  cocci
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261210    gcc-8.5.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2001-20261210    gcc-8.5.0
parisc       randconfig-2001-20261211    gcc-9.5.0
parisc       randconfig-2002-20261210    gcc-15.3.0
parisc       randconfig-2003-20261210    gcc-15.3.0
parisc       randconfig-2200-20261210    gcc-8.5.0  smatch
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc      randconfig-r2301-20261210    clang-19   sparse
parisc64                    defconfig    clang-24
powerpc           currituck_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261210    gcc-10.5.0
powerpc      randconfig-2001-20261210    gcc-10.5.0
powerpc      randconfig-2002-20261210    gcc-10.5.0
powerpc      randconfig-2003-20261210    gcc-15.3.0
powerpc      randconfig-2004-20261210    gcc-15.3.0
powerpc      randconfig-2200-20261210    clang-17   smatch
powerpc     randconfig-r2102-20261210    gcc-16.2.0 cocci
powerpc     randconfig-r2109-20261210    gcc-9.5.0  cocci
powerpc     randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc     randconfig-r2307-20261210    gcc-14     sparse
powerpc64    randconfig-2000-20261210    gcc-10.5.0
powerpc64    randconfig-2001-20261210    gcc-10.5.0
powerpc64    randconfig-2002-20261210    gcc-10.5.0
powerpc64    randconfig-2003-20261210    gcc-15.3.0
powerpc64    randconfig-2004-20261210    gcc-15.3.0
powerpc64    randconfig-2200-20261210    gcc-11.5.0 smatch
powerpc64    randconfig-2200-20261211    clang-24   smatch
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261210    gcc-13.5.0
riscv        randconfig-2001-20261210    gcc-13.5.0
riscv        randconfig-2002-20261210    gcc-13.5.0
riscv        randconfig-2003-20261210    gcc-13.5.0
riscv        randconfig-2004-20261210    gcc-13.5.0
riscv        randconfig-2005-20261210    gcc-13.5.0
riscv        randconfig-2006-20261210    clang-24
riscv        randconfig-2006-20261211    clang-24
riscv        randconfig-2007-20261210    clang-24
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2200-20261210    clang-24   smatch
riscv        randconfig-2200-20261211    gcc-12.5.0 smatch
riscv       randconfig-r2105-20261211    gcc-9.5.0  cocci
riscv       randconfig-r2106-20261210    gcc-9.5.0  cocci
s390                     alldefconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261210    gcc-11.5.0
s390         randconfig-2000-20261211    gcc-14.4.0
s390         randconfig-2001-20261210    gcc-11.5.0
s390         randconfig-2001-20261211    gcc-14.4.0
s390         randconfig-2002-20261210    gcc-11.5.0
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2003-20261210    gcc-11.5.0
s390         randconfig-2003-20261211    gcc-14.4.0
s390         randconfig-2004-20261210    gcc-11.5.0
s390         randconfig-2004-20261211    gcc-14.4.0
s390         randconfig-2005-20261210    gcc-11.5.0
s390         randconfig-2005-20261211    gcc-14.4.0
s390         randconfig-2006-20261210    clang-24
s390         randconfig-2006-20261211    clang-24
s390         randconfig-2007-20261210    clang-24
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2200-20261210    clang-17   smatch
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390        randconfig-r2107-20261210    gcc-9.5.0  cocci
sh                          defconfig    gcc-14
sh                  kfr2r09_defconfig    gcc-16.2.0
sh           randconfig-2000-20261210    gcc-10.5.0
sh           randconfig-2000-20261211    gcc-16.2.0
sh           randconfig-2001-20261210    gcc-10.5.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2002-20261210    gcc-10.5.0
sh           randconfig-2002-20261211    gcc-16.2.0
sh           randconfig-2003-20261210    gcc-10.5.0
sh           randconfig-2003-20261211    gcc-16.2.0
sh           randconfig-2004-20261210    gcc-10.5.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2005-20261210    gcc-10.5.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2006-20261210    clang-24
sh           randconfig-2006-20261211    clang-24
sh           randconfig-2007-20261210    clang-24
sh           randconfig-2007-20261211    clang-24
sh           randconfig-2200-20261210    gcc-16.2.0 smatch
sh           randconfig-2200-20261211    gcc-13.5.0 smatch
sh          randconfig-r2100-20261210    gcc-16.2.0 cocci
sh          randconfig-r2110-20261210    gcc-9.5.0  cocci
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261210    gcc-11.5.0
sparc        randconfig-2000-20261211    clang-24
sparc        randconfig-2001-20261210    gcc-11.5.0
sparc        randconfig-2001-20261211    clang-24
sparc        randconfig-2002-20261210    clang-17
sparc        randconfig-2003-20261210    clang-17
sparc        randconfig-2200-20261210    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261211    gcc-9.5.0  cocci
sparc       randconfig-r2104-20261210    gcc-16.2.0 cocci
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261210    gcc-11.5.0
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2001-20261210    gcc-11.5.0
sparc64      randconfig-2001-20261211    clang-24
sparc64      randconfig-2002-20261210    clang-17
sparc64      randconfig-2003-20261210    clang-17
sparc64      randconfig-2200-20261210    clang-24   smatch
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64     randconfig-r2105-20261210    gcc-16.2.0 cocci
sparc64     randconfig-r2303-20261210    clang-19   sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261210    gcc-11.5.0
um           randconfig-2000-20261211    clang-24
um           randconfig-2001-20261210    gcc-11.5.0
um           randconfig-2001-20261211    clang-24
um           randconfig-2002-20261210    clang-17
um           randconfig-2003-20261210    clang-17
um           randconfig-2200-20261210    clang-24   smatch
um           randconfig-2200-20261211    gcc-14     smatch
um          randconfig-r2111-20261210    gcc-9.5.0  cocci
um          randconfig-r2111-20261211    gcc-11.5.0 cocci
um          randconfig-r2310-20261210    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261210    gcc-14
x86_64       randconfig-2000-20261211    gcc-14
x86_64       randconfig-2001-20261210    gcc-14
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2002-20261210    gcc-14
x86_64       randconfig-2002-20261211    gcc-14
x86_64       randconfig-2003-20261210    gcc-14
x86_64       randconfig-2003-20261211    gcc-14
x86_64       randconfig-2004-20261210    gcc-14
x86_64       randconfig-2004-20261211    gcc-14
x86_64       randconfig-2005-20261210    gcc-14
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2006-20261210    clang-22
x86_64       randconfig-2007-20261210    clang-22
x86_64       randconfig-2008-20261210    clang-22
x86_64       randconfig-2009-20261210    clang-22
x86_64       randconfig-2010-20261210    clang-22
x86_64       randconfig-2011-20261210    clang-22
x86_64       randconfig-2100-20261210    clang-22   cocci
x86_64       randconfig-2101-20261210    clang-22   cocci
x86_64       randconfig-2102-20261210    clang-22   cocci
x86_64       randconfig-2103-20261210    clang-22   cocci
x86_64       randconfig-2104-20261210    clang-22   cocci
x86_64       randconfig-2105-20261210    clang-22   cocci
x86_64       randconfig-2200-20261210    gcc-14     smatch
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2300-20261210    gcc-14     sparse
x86_64       randconfig-2301-20261210    gcc-14     sparse
x86_64       randconfig-2302-20261210    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa          cadence_csp_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261210    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261210    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2002-20261210    clang-17
xtensa       randconfig-2003-20261210    clang-17
xtensa       randconfig-2200-20261210    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261211    gcc-8.5.0  smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
