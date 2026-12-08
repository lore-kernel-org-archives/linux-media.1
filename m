Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769637;
	b=l5T0wNX5fr/Ise3uPjLv4y/p12KO2kji7kMDzgbHECTXfbSGnVoh32F45vtZ/MlieTti
	 EDruhIQ/nq/hy5u1aa2pwN/35oRT4MfXLqnrKflZPv+jWl+7fp6qfX/Otd/FVi+Toas4A
	 3xE3RXtXdgojEDqNnGut8Saa1QiZFQv2zsZRHOVitZj83ERC26Rk0en2916oRdkuSsXQy
	 BJvKnglTA3AffmoSN+lMpEfs3fmeSR4sn/NvxUJ75EjIYJKHcfwf1R9aGYBGte9A/Netz
	 O0zcz0QwwwcTyhx9ty88MgK+V0rIex4PBumoeu85vKsRRXOwvNlWX1LZ6pR71f8QfIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Yk/33XSs4O7Mm9seFCK5AUSx2UTsHrPRJ0ZSGbiXUN0=;
	b=zseaY+IQj7hfqtsdFG0uKklfjEsYG0AWUwUG/WhooQcAE2lDmCwx5454Vwv2tio5Coq9
	 /aZKnqd30WT4nje0/N//QB3cARJdtkbu30VCI7GL17xreiqXV0T5xI6D2WvpFBPB5+EQS
	 KP+6FbgIOOXiCis0GnJ+4hBlRAMsipkKxih8g1sFAwhFO5Xh4B3TQBcUuIglJK1daehpx
	 O0fvZxtxBD4c4aiOeUCkoR0ScWVsm+7q/7gNm+ha/M3jP0SZhNpQuq6jV3BYl5eLbvWGi
	 Zlzbmr0Nr0fJRrdNDdIvJlrIqgx05Ns1Nz9EAL7s4+YC+ClzlkK9XW/9nJCYPaSUO0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k93DVtp7;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2862606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 22:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2862606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k93DVtp7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796769638; x=1828305638;
  h=date:from:to:cc:subject:message-id;
  bh=68LZZR1GWCwmNNGeKIu4zmMDL/wjShW9GzLFDjPbIkM=;
  b=k93DVtp7kndTETZejs3FqlBf5vZNVpV4qYebqSyg6k9TtvGhAfQbLJOQ
   rNpNEdRsH9zJWz/aTlD7bAy08mhRuC/mtFnp4ZIYZcTuJkaTXn10quS/D
   Opopifs3Kv02torLkMci+PSt+D8FkdAbbZSpI9dAcp22ut8g38o7NdQxO
   FWufkYrFvOKiyRBMkgoFSgDwCF763L2exLh8fCl4MtHMw81g88yEYg+IK
   OG2iR6+feuLX9rZFt06Dvtf2htQAHrdQS3lStJ4zHEA1toK+Ql05qHd1q
   XRSa9oqRJYTn1EW1tTDIGooLyy096Y7/lv/7fjWpzlGxVLHpAUj+N1F9l
   Q==;
X-CSE-ConnectionGUID: 46Q2XZF1RnyVtsWrO0QATw==
X-CSE-MsgGUID: gLt4b2ZRT52te4wsWNGPJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="275114"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="275114"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 14:40:38 -0800
X-CSE-ConnectionGUID: nSZe51+8RYuoJVCJh+HE/w==
X-CSE-MsgGUID: 4G6WC/nqTWGBJBh6KwBxwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15706424"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 08 Dec 2026 14:40:35 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb3rM-000000001Jv-2QcT;
	Tue, 08 Dec 2026 22:40:32 +0000
Date: Wed, 09 Dec 2026 06:39:43 +0800
From: kernel test robot <lkp@intel.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [linuxtv-media-pending:next] BUILD SUCCESS
 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
Message-ID: <20261209063943.PnZsv5yI-lkp@intel.com>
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
branch HEAD: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606  media: mali-c55: Keep IRQ requested during suspend

elapsed time: 2093m

configs tested: 318
configs skipped: 8

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261207    gcc-10.5.0
alpha        randconfig-2000-20261208    gcc-8.5.0
alpha        randconfig-2001-20261207    gcc-10.5.0
alpha        randconfig-2001-20261208    gcc-8.5.0
alpha        randconfig-2200-20261207    gcc-10.5.0 smatch
alpha        randconfig-2200-20261208    gcc-9.5.0  smatch
alpha       randconfig-r2101-20261208    clang-22   cocci
alpha       randconfig-r2105-20261207    gcc-10.5.0 cocci
alpha       randconfig-r2110-20261207    gcc-11.5.0 cocci
alpha       randconfig-r2309-20261207    gcc-14     sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261207    gcc-12.5.0
arc          randconfig-2000-20261208    gcc-8.5.0
arc          randconfig-2001-20261207    gcc-12.5.0
arc          randconfig-2001-20261208    gcc-8.5.0
arc          randconfig-2002-20261207    gcc-12.5.0
arc          randconfig-2002-20261208    gcc-8.5.0
arc          randconfig-2003-20261207    gcc-12.5.0
arc          randconfig-2003-20261208    gcc-8.5.0
arc          randconfig-2004-20261207    gcc-12.5.0
arc          randconfig-2004-20261208    gcc-8.5.0
arc          randconfig-2005-20261207    gcc-12.5.0
arc          randconfig-2005-20261208    gcc-8.5.0
arc          randconfig-2006-20261207    gcc-16.2.0
arc          randconfig-2006-20261208    gcc-15.3.0
arc          randconfig-2007-20261207    gcc-16.2.0
arc          randconfig-2007-20261208    gcc-15.3.0
arc          randconfig-2200-20261207    gcc-8.5.0  smatch
arc          randconfig-2200-20261208    gcc-9.5.0  smatch
arc         randconfig-r2111-20261207    gcc-11.5.0 cocci
arc         randconfig-r2310-20261207    gcc-14     sparse
arm                         defconfig    gcc-16.2.0
arm                 nhk8815_defconfig    clang-24
arm          randconfig-2000-20261207    clang-24
arm          randconfig-2000-20261208    gcc-15.3.0
arm          randconfig-2001-20261207    clang-24
arm          randconfig-2001-20261208    gcc-15.3.0
arm          randconfig-2002-20261207    clang-24
arm          randconfig-2002-20261208    gcc-15.3.0
arm          randconfig-2003-20261207    gcc-16.2.0
arm          randconfig-2003-20261208    gcc-15.3.0
arm          randconfig-2004-20261207    gcc-16.2.0
arm          randconfig-2004-20261208    gcc-15.3.0
arm          randconfig-2005-20261207    gcc-16.2.0
arm          randconfig-2005-20261208    gcc-15.3.0
arm          randconfig-2006-20261207    gcc-16.2.0
arm          randconfig-2006-20261208    gcc-15.3.0
arm          randconfig-2200-20261207    clang-24   smatch
arm          randconfig-2200-20261208    gcc-8.5.0  smatch
arm         randconfig-r2107-20261208    gcc-11.5.0 cocci
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261207    clang-24
arm64        randconfig-2000-20261208    gcc-15.3.0
arm64        randconfig-2001-20261207    clang-24
arm64        randconfig-2001-20261208    gcc-15.3.0
arm64        randconfig-2002-20261207    clang-24
arm64        randconfig-2002-20261208    gcc-15.3.0
arm64        randconfig-2003-20261207    gcc-8.5.0
arm64        randconfig-2004-20261207    gcc-8.5.0
arm64        randconfig-2005-20261207    gcc-8.5.0
arm64        randconfig-2006-20261207    gcc-8.5.0
arm64        randconfig-2200-20261207    gcc-8.5.0  smatch
arm64        randconfig-2200-20261208    gcc-10.5.0 smatch
arm64       randconfig-r2307-20261207    gcc-14     sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261207    clang-17
csky         randconfig-2001-20261207    clang-17
csky         randconfig-2002-20261207    gcc-8.5.0
csky         randconfig-2003-20261207    gcc-8.5.0
csky         randconfig-2200-20261207    gcc-14.4.0 smatch
csky         randconfig-2200-20261208    gcc-13.5.0 smatch
csky        randconfig-r2301-20261207    clang-21   sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261207    clang-17
hexagon      randconfig-2001-20261207    clang-17
hexagon      randconfig-2002-20261207    gcc-8.5.0
hexagon      randconfig-2003-20261207    gcc-8.5.0
hexagon      randconfig-2200-20261207    clang-17   smatch
hexagon      randconfig-2200-20261208    clang-24   smatch
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261208    gcc-14
i386         randconfig-2001-20261208    gcc-14
i386         randconfig-2002-20261208    gcc-14
i386         randconfig-2003-20261208    gcc-14
i386         randconfig-2004-20261208    gcc-14
i386         randconfig-2005-20261208    gcc-14
i386         randconfig-2006-20261207    gcc-14
i386         randconfig-2007-20261207    gcc-14
i386         randconfig-2008-20261207    gcc-14
i386         randconfig-2009-20261207    gcc-14
i386         randconfig-2010-20261207    gcc-14
i386         randconfig-2011-20261207    gcc-14
i386         randconfig-2012-20261207    gcc-14
i386         randconfig-2100-20261207    clang-22   cocci
i386         randconfig-2101-20261207    clang-22   cocci
i386         randconfig-2102-20261207    clang-22   cocci
i386         randconfig-2103-20261207    clang-22   cocci
i386         randconfig-2104-20261207    clang-22   cocci
i386         randconfig-2105-20261207    clang-22   cocci
i386         randconfig-2200-20261207    clang-22   smatch
i386         randconfig-2200-20261208    clang-22   smatch
i386         randconfig-2300-20261207    clang-22   sparse
i386         randconfig-2301-20261207    clang-22   sparse
i386         randconfig-2302-20261207    clang-22   sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261207    gcc-16.2.0
loongarch    randconfig-2000-20261208    gcc-16.2.0
loongarch    randconfig-2001-20261207    gcc-16.2.0
loongarch    randconfig-2001-20261208    gcc-16.2.0
loongarch    randconfig-2002-20261207    gcc-8.5.0
loongarch    randconfig-2003-20261207    gcc-8.5.0
loongarch    randconfig-2200-20261207    clang-24   smatch
loongarch    randconfig-2200-20261208    clang-21   smatch
loongarch   randconfig-r2105-20261208    clang-22   cocci
loongarch   randconfig-r2302-20261207    clang-21   sparse
m68k                        defconfig    clang-24
m68k         randconfig-2000-20261207    gcc-10.5.0
m68k         randconfig-2000-20261208    gcc-8.5.0
m68k         randconfig-2001-20261207    gcc-10.5.0
m68k         randconfig-2001-20261208    gcc-8.5.0
m68k         randconfig-2200-20261207    gcc-11.5.0 smatch
m68k         randconfig-2200-20261208    gcc-8.5.0  smatch
m68k        randconfig-r2102-20261207    gcc-10.5.0 cocci
m68k        randconfig-r2103-20261207    gcc-10.5.0 cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261207    gcc-10.5.0
microblaze   randconfig-2000-20261208    gcc-8.5.0
microblaze   randconfig-2001-20261207    gcc-10.5.0
microblaze   randconfig-2001-20261208    gcc-8.5.0
microblaze  randconfig-r2104-20261208    clang-22   cocci
mips                   ci20_defconfig    clang-24
mips                 cobalt_defconfig    clang-24
mips         randconfig-2000-20261207    gcc-16.2.0
mips         randconfig-2001-20261207    gcc-16.2.0
mips         randconfig-2002-20261207    gcc-16.2.0
mips         randconfig-2200-20261207    gcc-8.5.0  smatch
mips         randconfig-2200-20261208    clang-24   smatch
mips        randconfig-r2101-20261207    gcc-10.5.0 cocci
mips        randconfig-r2106-20261207    gcc-11.5.0 cocci
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261207    gcc-16.2.0
nios2        randconfig-2000-20261208    gcc-16.2.0
nios2        randconfig-2001-20261207    gcc-16.2.0
nios2        randconfig-2001-20261208    gcc-16.2.0
nios2        randconfig-2002-20261207    gcc-8.5.0
nios2        randconfig-2003-20261207    gcc-8.5.0
nios2        randconfig-2200-20261207    gcc-8.5.0  smatch
nios2        randconfig-2200-20261208    gcc-11.5.0 smatch
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261207    gcc-16.2.0
openrisc     randconfig-2001-20261207    gcc-16.2.0
openrisc     randconfig-2002-20261207    gcc-16.2.0
openrisc     randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc               virt_defconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261207    gcc-16.2.0
parisc       randconfig-2000-20261208    gcc-16.2.0
parisc       randconfig-2001-20261207    gcc-16.2.0
parisc       randconfig-2001-20261208    gcc-16.2.0
parisc       randconfig-2002-20261207    gcc-14.4.0
parisc       randconfig-2002-20261208    gcc-13.5.0
parisc       randconfig-2003-20261207    gcc-14.4.0
parisc       randconfig-2003-20261208    gcc-13.5.0
parisc       randconfig-2200-20261207    gcc-16.2.0 smatch
parisc       randconfig-2200-20261208    gcc-8.5.0  smatch
parisc64                    defconfig    clang-24
powerpc           bluestone_defconfig    clang-24
powerpc      randconfig-2000-20261207    gcc-8.5.0
powerpc      randconfig-2001-20261207    gcc-8.5.0
powerpc      randconfig-2002-20261207    gcc-8.5.0
powerpc      randconfig-2003-20261207    gcc-14.4.0
powerpc      randconfig-2003-20261208    gcc-13.5.0
powerpc      randconfig-2004-20261207    gcc-14.4.0
powerpc      randconfig-2004-20261208    gcc-13.5.0
powerpc      randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc      randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc64    randconfig-2000-20261207    gcc-8.5.0
powerpc64    randconfig-2001-20261207    gcc-8.5.0
powerpc64    randconfig-2002-20261207    gcc-8.5.0
powerpc64    randconfig-2003-20261207    gcc-14.4.0
powerpc64    randconfig-2003-20261208    gcc-13.5.0
powerpc64    randconfig-2004-20261207    gcc-14.4.0
powerpc64    randconfig-2004-20261208    gcc-13.5.0
powerpc64    randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64   randconfig-r2103-20261208    clang-22   cocci
powerpc64   randconfig-r2107-20261207    gcc-11.5.0 cocci
powerpc64   randconfig-r2306-20261207    gcc-14     sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261207    gcc-13.5.0
riscv        randconfig-2000-20261208    clang-24
riscv        randconfig-2001-20261207    gcc-13.5.0
riscv        randconfig-2001-20261208    clang-24
riscv        randconfig-2002-20261207    gcc-13.5.0
riscv        randconfig-2002-20261208    clang-24
riscv        randconfig-2003-20261208    clang-24
riscv        randconfig-2004-20261207    gcc-13.5.0
riscv        randconfig-2004-20261208    clang-24
riscv        randconfig-2005-20261207    gcc-13.5.0
riscv        randconfig-2005-20261208    clang-24
riscv        randconfig-2006-20261208    gcc-11.5.0
riscv        randconfig-2007-20261208    gcc-11.5.0
riscv        randconfig-2200-20261207    gcc-8.5.0  smatch
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261207    gcc-8.5.0
s390         randconfig-2000-20261208    clang-17
s390         randconfig-2001-20261207    gcc-8.5.0
s390         randconfig-2001-20261208    clang-17
s390         randconfig-2002-20261207    gcc-8.5.0
s390         randconfig-2002-20261208    clang-17
s390         randconfig-2003-20261207    gcc-8.5.0
s390         randconfig-2003-20261208    clang-17
s390         randconfig-2004-20261207    gcc-8.5.0
s390         randconfig-2004-20261208    clang-17
s390         randconfig-2005-20261207    gcc-8.5.0
s390         randconfig-2005-20261208    clang-17
s390         randconfig-2006-20261208    gcc-11.5.0
s390         randconfig-2007-20261208    gcc-11.5.0
s390         randconfig-2200-20261207    gcc-11.5.0 smatch
s390         randconfig-2200-20261208    clang-24   smatch
s390        randconfig-r2109-20261207    gcc-11.5.0 cocci
s390        randconfig-r2111-20261208    gcc-11.5.0 cocci
s390        randconfig-r2305-20261207    clang-21   sparse
sh                          defconfig    gcc-14
sh           randconfig-2000-20261207    gcc-16.2.0
sh           randconfig-2000-20261208    gcc-11.5.0
sh           randconfig-2001-20261207    gcc-16.2.0
sh           randconfig-2001-20261208    gcc-11.5.0
sh           randconfig-2002-20261207    gcc-16.2.0
sh           randconfig-2002-20261208    gcc-11.5.0
sh           randconfig-2003-20261207    gcc-16.2.0
sh           randconfig-2003-20261208    gcc-11.5.0
sh           randconfig-2004-20261207    gcc-16.2.0
sh           randconfig-2004-20261208    gcc-11.5.0
sh           randconfig-2005-20261207    gcc-16.2.0
sh           randconfig-2005-20261208    gcc-11.5.0
sh           randconfig-2006-20261208    gcc-11.5.0
sh           randconfig-2007-20261208    gcc-11.5.0
sh          randconfig-r2108-20261207    gcc-11.5.0 cocci
sh          randconfig-r2109-20261208    gcc-11.5.0 cocci
sh          randconfig-r2110-20261208    gcc-11.5.0 cocci
sh          sh7785lcr_32bit_defconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261207    gcc-14
sparc        randconfig-2001-20261207    gcc-14
sparc        randconfig-2002-20261207    gcc-16.2.0
sparc        randconfig-2003-20261207    gcc-16.2.0
sparc        randconfig-2200-20261207    gcc-14.4.0 smatch
sparc       randconfig-r2108-20261208    gcc-11.5.0 cocci
sparc64                  alldefconfig    clang-24
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261207    gcc-14
sparc64      randconfig-2001-20261207    gcc-14
sparc64      randconfig-2002-20261207    gcc-16.2.0
sparc64      randconfig-2003-20261207    gcc-16.2.0
sparc64      randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64      randconfig-2200-20261208    clang-24   smatch
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261207    gcc-14
um           randconfig-2001-20261207    gcc-14
um           randconfig-2002-20261207    gcc-16.2.0
um           randconfig-2003-20261207    gcc-16.2.0
um           randconfig-2200-20261207    clang-24   smatch
um           randconfig-2200-20261208    gcc-14     smatch
um          randconfig-r2100-20261207    gcc-10.5.0 cocci
um          randconfig-r2100-20261208    clang-22   cocci
um          randconfig-r2106-20261208    gcc-11.5.0 cocci
um          randconfig-r2300-20261207    clang-21   sparse
um          randconfig-r2311-20261207    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261208    clang-22
x86_64       randconfig-2001-20261208    clang-22
x86_64       randconfig-2002-20261208    clang-22
x86_64       randconfig-2003-20261208    clang-22
x86_64       randconfig-2004-20261208    clang-22
x86_64       randconfig-2005-20261208    clang-22
x86_64       randconfig-2006-20261207    gcc-12
x86_64       randconfig-2007-20261207    gcc-12
x86_64       randconfig-2008-20261207    gcc-12
x86_64       randconfig-2009-20261207    gcc-12
x86_64       randconfig-2010-20261207    gcc-12
x86_64       randconfig-2011-20261207    gcc-12
x86_64       randconfig-2100-20261207    gcc-13     cocci
x86_64       randconfig-2100-20261208    gcc-14     cocci
x86_64       randconfig-2101-20261207    gcc-13     cocci
x86_64       randconfig-2101-20261208    gcc-14     cocci
x86_64       randconfig-2102-20261207    gcc-13     cocci
x86_64       randconfig-2102-20261208    gcc-14     cocci
x86_64       randconfig-2103-20261207    gcc-13     cocci
x86_64       randconfig-2103-20261208    gcc-14     cocci
x86_64       randconfig-2104-20261207    gcc-13     cocci
x86_64       randconfig-2104-20261208    gcc-14     cocci
x86_64       randconfig-2105-20261207    gcc-13     cocci
x86_64       randconfig-2105-20261208    gcc-14     cocci
x86_64       randconfig-2200-20261207    gcc-14     smatch
x86_64       randconfig-2200-20261208    gcc-14     smatch
x86_64       randconfig-2300-20261207    clang-22   sparse
x86_64       randconfig-2301-20261207    clang-22   sparse
x86_64       randconfig-2302-20261207    clang-22   sparse
x86_64      randconfig-r2104-20261207    gcc-10.5.0 cocci
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261207    clang-17
xtensa       randconfig-2001-20261207    clang-17
xtensa       randconfig-2002-20261207    gcc-16.2.0
xtensa       randconfig-2003-20261207    gcc-16.2.0
xtensa       randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa       randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa      randconfig-r2102-20261208    clang-22   cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
