Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796440475;
	b=kbKVb+fvkmDtWfFYUdcUAi0GKsvSvI1bdbHmjaZMMiXfDQbJaiuBkVr5uceipSSyClzw
	 QxbQO113nQsYlR1f/fh9Z+NeWaz3NxFm1Lj9xMY9hgYoQCPRq7FuNJfvjrEG2Pit0XMzT
	 kmPG2OLPIkPZU4P/UXnv9UQIUYYRB2J7ld1J17XpCmmNn1fIo8XUhVv3M9YMY+Z913X11
	 kct0h7kYanojyEihsZCCuDeD1DN6TnicjdYni05oLD79oV1N/E8cx0TVHq1Uh79QbWnjF
	 7cVfMaFNupxfpH6IiL+YVYn6x1mnCaOb46qAul8OivVGeTXSB6mv2GGUs8Dtz/T0NOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SrHphbrEsuBFtsyZzmy6EDA+HxILhjShcqv9/sd5VL0=;
	b=5D6WxkuOyhblcJFVx5+jUozyEFW+bTkG5XG/1Qv9i4Lrid2FtSEd1SiENUJYmIePob7i
	 ppWIA57apIFVHrrtkeGJAHmv44M3vdgHUJOQDYZlouqvE1tqKuYqQSEVNc41Xnq5k2z+n
	 roZDoeFLEtVMbJ/hQnoos0plxiQ82yh5DIwDMVEDcoI0eUp9O5d9GRsJVSdWHLndDIao/
	 pUk+HqDhz+vwgj8/Cc9YvRW98Ae7mh1qIWOllq2eqQsQZtiU2E1nv23c/2SUPbgC2apiP
	 h0BQ3RGhNv/zQ+YrqZY8LLHTaij/lxIf6tsL/fc6IgiSEEfKvO5zxZKsIfBoyErDwyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYbxcBfe;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF83606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 03:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF83606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hYbxcBfe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796440473; x=1827976473;
  h=date:from:to:cc:subject:message-id;
  bh=SrHphbrEsuBFtsyZzmy6EDA+HxILhjShcqv9/sd5VL0=;
  b=hYbxcBfem0zAb+vxrPp7vUJjL7Abel+qZTJSWpXN92LklGRdZJlmAZMW
   SqPm77WEoUrCTh5Dw48MlGy9N+tQBx+7j65P0AEw8IQMYMU3QAWXayUSR
   pVzO8zmeFGUEtQUgAqCmK5QNHhyFZDMV+yrzs+svSTqR3QScOKnNRrCY3
   U/9+X8eZQuL7eM8S77+YRGhHq2CJompo/oCEiFjg4yStWPGYyECmsZB9c
   rMbbAD0XtWjB+m5S7aH767pJADEL9WsUcMYrpDOAgmPfSM+pOPonMw534
   QeiQ6ig13ffpREW74f5fDYbh/jaS8hy6blj+tPQ8Rqc9mKhvyGxa0vCas
   w==;
X-CSE-ConnectionGUID: GUfXSbbiT5W2GmaiGV9F7A==
X-CSE-MsgGUID: fpt7RwlZTPOkKfCtr/D6TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5505380"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5505380"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 19:14:33 -0800
X-CSE-ConnectionGUID: L+6tputTTQWNw90ibFTcSg==
X-CSE-MsgGUID: 6uJw/ff7TR6xmFIeYjiMBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15868908"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 04 Dec 2026 19:14:31 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZgEG-00000001lZ5-30Pj;
	Sat, 05 Dec 2026 03:14:28 +0000
Date: Sat, 05 Dec 2026 11:13:47 +0800
From: kernel test robot <lkp@intel.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [linuxtv-media:next] BUILD SUCCESS
 50d38f9c1359c0bd13963cc6bc09f4323ee212a2
Message-ID: <20261205111347.o1tbXZYw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.linuxtv.org/media.git next
branch HEAD: 50d38f9c1359c0bd13963cc6bc09f4323ee212a2  media: amphion: handle debug runtime resume failure

elapsed time: 5227m

configs tested: 300
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261201    gcc-8.5.0
alpha        randconfig-2000-20261204    gcc-8.5.0
alpha        randconfig-2001-20261201    gcc-8.5.0
alpha        randconfig-2001-20261204    gcc-8.5.0
alpha        randconfig-2200-20261201    gcc-16.2.0 smatch
alpha        randconfig-2200-20261204    gcc-8.5.0  smatch
alpha       randconfig-r2102-20261204    gcc-15.3.0 cocci
arc          randconfig-2000-20261201    gcc-8.5.0
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261201    gcc-8.5.0
arc          randconfig-2001-20261204    gcc-8.5.0
arc          randconfig-2002-20261201    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261201    gcc-8.5.0
arc          randconfig-2003-20261204    gcc-9.5.0
arc          randconfig-2004-20261201    gcc-8.5.0
arc          randconfig-2004-20261204    gcc-8.5.0
arc          randconfig-2005-20261201    gcc-8.5.0
arc          randconfig-2005-20261204    gcc-9.5.0
arc          randconfig-2200-20261204    gcc-8.5.0  smatch
arc         randconfig-r2104-20261201    gcc-8.5.0  cocci
arc         randconfig-r2104-20261204    gcc-16.2.0 cocci
arc         randconfig-r2108-20261204    gcc-16.2.0 cocci
arc         randconfig-r2300-20261204    gcc-10.5.0 sparse
arc         randconfig-r2309-20261204    gcc-16.2.0 sparse
arm          randconfig-2000-20261201    gcc-10.5.0
arm          randconfig-2000-20261204    gcc-13.5.0
arm          randconfig-2001-20261201    gcc-10.5.0
arm          randconfig-2001-20261204    gcc-15.3.0
arm          randconfig-2002-20261201    gcc-10.5.0
arm          randconfig-2002-20261204    gcc-8.5.0
arm          randconfig-2200-20261201    clang-24   smatch
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm64        randconfig-2000-20261201    gcc-10.5.0
arm64        randconfig-2000-20261204    clang-24
arm64        randconfig-2001-20261201    gcc-10.5.0
arm64        randconfig-2001-20261204    clang-24
arm64        randconfig-2002-20261201    gcc-10.5.0
arm64        randconfig-2002-20261204    clang-20
arm64        randconfig-2200-20261201    gcc-8.5.0  smatch
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
arm64       randconfig-r2307-20261201    gcc-15.3.0 sparse
csky         randconfig-2000-20261202    clang-24
csky         randconfig-2000-20261204    gcc-11.5.0
csky         randconfig-2001-20261202    clang-24
csky         randconfig-2001-20261204    gcc-9.5.0
csky         randconfig-2200-20261201    gcc-16.2.0 smatch
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2106-20261204    gcc-16.2.0 cocci
csky        randconfig-r2108-20261201    gcc-11.5.0 cocci
hexagon      randconfig-2000-20261202    clang-24
hexagon      randconfig-2000-20261204    clang-24
hexagon      randconfig-2001-20261202    clang-24
hexagon      randconfig-2001-20261204    clang-24
hexagon      randconfig-2200-20261201    clang-24   smatch
hexagon      randconfig-2200-20261204    clang-17   smatch
hexagon     randconfig-r2101-20261204    clang-24   cocci
hexagon     randconfig-r2103-20261201    clang-24   cocci
hexagon     randconfig-r2302-20261201    gcc-13.5.0 sparse
i386         randconfig-2000-20261201    gcc-14
i386         randconfig-2000-20261204    gcc-14
i386         randconfig-2001-20261201    gcc-14
i386         randconfig-2001-20261204    gcc-14
i386         randconfig-2002-20261201    gcc-14
i386         randconfig-2002-20261204    clang-22
i386         randconfig-2003-20261201    gcc-14
i386         randconfig-2003-20261204    gcc-14
i386         randconfig-2004-20261201    gcc-14
i386         randconfig-2004-20261204    gcc-14
i386         randconfig-2005-20261201    gcc-14
i386         randconfig-2005-20261204    gcc-13
i386         randconfig-2100-20261201    gcc-14     cocci
i386         randconfig-2100-20261204    clang-22   cocci
i386         randconfig-2101-20261201    gcc-14     cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261201    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261201    gcc-14     cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261201    gcc-14     cocci
i386         randconfig-2104-20261204    clang-22   cocci
i386         randconfig-2105-20261201    gcc-14     cocci
i386         randconfig-2105-20261204    gcc-12     cocci
i386         randconfig-2200-20261204    gcc-14     smatch
i386         randconfig-2300-20261201    clang-22   sparse
i386         randconfig-2300-20261204    gcc-14     sparse
i386         randconfig-2301-20261201    clang-22   sparse
i386         randconfig-2301-20261204    clang-22   sparse
i386         randconfig-2302-20261201    clang-22   sparse
i386         randconfig-2302-20261204    gcc-14     sparse
loongarch    randconfig-2000-20261201    gcc-16.2.0
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261201    gcc-16.2.0
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261201    clang-19   smatch
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2100-20261201    clang-24   cocci
loongarch   randconfig-r2100-20261201    gcc-16.2.0 cocci
loongarch   randconfig-r2103-20261201    clang-24   cocci
loongarch   randconfig-r2105-20261204    clang-24   cocci
loongarch   randconfig-r2301-20261201    gcc-13.5.0 sparse
loongarch   randconfig-r2302-20261204    clang-20   sparse
loongarch   randconfig-r2309-20261201    gcc-15.3.0 sparse
m68k         randconfig-2000-20261201    gcc-8.5.0
m68k         randconfig-2000-20261204    gcc-8.5.0
m68k         randconfig-2001-20261201    gcc-8.5.0
m68k         randconfig-2001-20261204    gcc-8.5.0
m68k         randconfig-2200-20261201    gcc-9.5.0  smatch
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
m68k        randconfig-r2305-20261204    gcc-8.5.0  sparse
microblaze   randconfig-2000-20261201    gcc-8.5.0
microblaze   randconfig-2000-20261204    gcc-15.3.0
microblaze   randconfig-2001-20261201    gcc-8.5.0
microblaze   randconfig-2001-20261204    gcc-8.5.0
microblaze   randconfig-2200-20261201    gcc-12.5.0 smatch
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2101-20261201    clang-24   cocci
microblaze  randconfig-r2308-20261204    gcc-9.5.0  sparse
microblaze  randconfig-r2310-20261204    gcc-8.5.0  sparse
mips         randconfig-2000-20261201    gcc-16.2.0
mips         randconfig-2000-20261204    clang-20
mips         randconfig-2001-20261201    gcc-16.2.0
mips         randconfig-2001-20261204    gcc-11.5.0
mips         randconfig-2002-20261201    gcc-16.2.0
mips         randconfig-2002-20261204    gcc-13.5.0
mips         randconfig-2200-20261201    clang-24   smatch
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
mips        randconfig-r2104-20261201    clang-24   cocci
mips        randconfig-r2305-20261201    gcc-13.5.0 sparse
mips        randconfig-r2308-20261201    gcc-15.3.0 sparse
mips        randconfig-r2311-20261204    clang-22   sparse
nios2        randconfig-2000-20261201    gcc-16.2.0
nios2        randconfig-2000-20261204    gcc-11.5.0
nios2        randconfig-2001-20261201    gcc-16.2.0
nios2        randconfig-2001-20261204    gcc-9.5.0
nios2        randconfig-2200-20261201    gcc-8.5.0  smatch
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
nios2       randconfig-r2103-20261204    gcc-11.5.0 cocci
nios2       randconfig-r2306-20261204    gcc-11.5.0 sparse
openrisc     randconfig-2000-20261201    gcc-16.2.0
openrisc     randconfig-2000-20261204    gcc-15.3.0
openrisc     randconfig-2001-20261201    gcc-16.2.0
openrisc     randconfig-2001-20261204    gcc-13.5.0
openrisc     randconfig-2002-20261201    gcc-16.2.0
openrisc     randconfig-2002-20261204    gcc-16.2.0
openrisc     randconfig-2200-20261201    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc    randconfig-r2101-20261201    gcc-15.3.0 cocci
openrisc    randconfig-r2110-20261204    gcc-15.3.0 cocci
parisc       randconfig-2000-20261201    gcc-16.2.0
parisc       randconfig-2000-20261204    gcc-9.5.0
parisc       randconfig-2001-20261201    gcc-16.2.0
parisc       randconfig-2001-20261204    gcc-8.5.0
parisc       randconfig-2200-20261201    gcc-10.5.0 smatch
parisc       randconfig-2200-20261204    gcc-11.5.0 smatch
parisc      randconfig-r2100-20261204    gcc-10.5.0 cocci
parisc      randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc      randconfig-r2110-20261201    gcc-11.5.0 cocci
parisc      randconfig-r2303-20261201    gcc-13.5.0 sparse
parisc      randconfig-r2303-20261204    gcc-10.5.0 sparse
powerpc      randconfig-2000-20261201    clang-24
powerpc      randconfig-2000-20261204    gcc-14.4.0
powerpc      randconfig-2001-20261201    clang-24
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261201    clang-24
powerpc      randconfig-2002-20261204    clang-18
powerpc      randconfig-2200-20261201    gcc-13.5.0 smatch
powerpc      randconfig-2200-20261204    clang-24   smatch
powerpc     randconfig-r2102-20261201    gcc-9.5.0  cocci
powerpc     randconfig-r2107-20261201    gcc-11.5.0 cocci
powerpc64    randconfig-2000-20261201    clang-24
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261201    clang-24
powerpc64    randconfig-2001-20261204    gcc-8.5.0
powerpc64    randconfig-2002-20261201    clang-24
powerpc64    randconfig-2002-20261204    gcc-12.5.0
powerpc64    randconfig-2200-20261201    gcc-15.3.0 smatch
powerpc64    randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64   randconfig-r2300-20261201    gcc-13.5.0 sparse
powerpc64   randconfig-r2304-20261204    clang-24   sparse
riscv        randconfig-2000-20261201    gcc-8.5.0
riscv        randconfig-2000-20261204    clang-24
riscv        randconfig-2001-20261201    gcc-8.5.0
riscv        randconfig-2001-20261204    gcc-8.5.0
riscv        randconfig-2002-20261201    gcc-8.5.0
riscv        randconfig-2002-20261204    clang-24
riscv        randconfig-2003-20261201    gcc-8.5.0
riscv        randconfig-2003-20261204    gcc-8.5.0
riscv        randconfig-2004-20261201    gcc-8.5.0
riscv        randconfig-2004-20261204    clang-17
riscv        randconfig-2005-20261201    gcc-8.5.0
riscv        randconfig-2005-20261204    clang-24
riscv        randconfig-2200-20261201    gcc-8.5.0  smatch
riscv        randconfig-2200-20261204    gcc-8.5.0  smatch
riscv       randconfig-r2111-20261204    clang-24   cocci
riscv       randconfig-r2301-20261204    gcc-8.5.0  sparse
riscv       randconfig-r2304-20261201    gcc-13.5.0 sparse
s390         randconfig-2000-20261201    clang-24
s390         randconfig-2000-20261204    clang-24
s390         randconfig-2001-20261201    clang-24
s390         randconfig-2001-20261204    gcc-16.2.0
s390         randconfig-2002-20261201    clang-24
s390         randconfig-2002-20261204    gcc-8.5.0
s390         randconfig-2003-20261201    clang-24
s390         randconfig-2003-20261204    gcc-8.5.0
s390         randconfig-2004-20261201    clang-24
s390         randconfig-2004-20261204    gcc-10.5.0
s390         randconfig-2005-20261201    clang-24
s390         randconfig-2005-20261204    clang-24
s390         randconfig-2200-20261201    clang-19   smatch
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2102-20261201    clang-24   cocci
s390        randconfig-r2107-20261204    gcc-8.5.0  cocci
s390        randconfig-r2111-20261201    gcc-11.5.0 cocci
sh           randconfig-2000-20261201    gcc-14.4.0
sh           randconfig-2000-20261204    gcc-11.5.0
sh           randconfig-2001-20261201    gcc-14.4.0
sh           randconfig-2001-20261204    gcc-16.2.0
sh           randconfig-2002-20261201    gcc-14.4.0
sh           randconfig-2002-20261204    gcc-16.2.0
sh           randconfig-2003-20261201    gcc-14.4.0
sh           randconfig-2003-20261204    gcc-13.5.0
sh           randconfig-2004-20261201    gcc-14.4.0
sh           randconfig-2004-20261204    gcc-11.5.0
sh           randconfig-2005-20261201    gcc-14.4.0
sh           randconfig-2005-20261204    gcc-9.5.0
sh           randconfig-2200-20261201    gcc-16.2.0 smatch
sh           randconfig-2200-20261204    gcc-9.5.0  smatch
sh          randconfig-r2109-20261201    gcc-11.5.0 cocci
sh          randconfig-r2311-20261201    gcc-15.3.0 sparse
sparc        randconfig-2000-20261201    gcc-13
sparc        randconfig-2000-20261204    gcc-8.5.0
sparc        randconfig-2001-20261201    gcc-13
sparc        randconfig-2001-20261204    gcc-8.5.0
sparc        randconfig-2200-20261201    gcc-8.5.0  smatch
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64      randconfig-2000-20261201    gcc-13
sparc64      randconfig-2000-20261204    clang-24
sparc64      randconfig-2001-20261201    gcc-13
sparc64      randconfig-2001-20261204    clang-24
sparc64      randconfig-2200-20261201    gcc-9.5.0  smatch
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2105-20261201    gcc-8.5.0  cocci
sparc64     randconfig-r2306-20261201    gcc-15.3.0 sparse
sparc64     randconfig-r2310-20261201    gcc-15.3.0 sparse
um           randconfig-2000-20261201    gcc-13
um           randconfig-2000-20261204    gcc-14
um           randconfig-2001-20261201    gcc-13
um           randconfig-2001-20261204    gcc-14
um           randconfig-2200-20261201    gcc-14     smatch
um           randconfig-2200-20261204    clang-21   smatch
um          randconfig-r2105-20261201    clang-24   cocci
um          randconfig-r2106-20261201    gcc-11.5.0 cocci
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261201    gcc-14
x86_64       randconfig-2000-20261204    clang-22
x86_64       randconfig-2001-20261201    gcc-14
x86_64       randconfig-2001-20261204    clang-22
x86_64       randconfig-2002-20261201    gcc-14
x86_64       randconfig-2002-20261204    gcc-14
x86_64       randconfig-2003-20261201    gcc-14
x86_64       randconfig-2003-20261204    clang-22
x86_64       randconfig-2004-20261201    gcc-14
x86_64       randconfig-2004-20261204    gcc-14
x86_64       randconfig-2005-20261201    gcc-14
x86_64       randconfig-2005-20261204    gcc-14
x86_64       randconfig-2100-20261201    clang-22   cocci
x86_64       randconfig-2100-20261204    gcc-14     cocci
x86_64       randconfig-2101-20261201    clang-22   cocci
x86_64       randconfig-2101-20261204    gcc-14     cocci
x86_64       randconfig-2102-20261201    clang-22   cocci
x86_64       randconfig-2102-20261204    clang-22   cocci
x86_64       randconfig-2103-20261201    clang-22   cocci
x86_64       randconfig-2103-20261204    clang-22   cocci
x86_64       randconfig-2104-20261201    clang-22   cocci
x86_64       randconfig-2104-20261204    clang-22   cocci
x86_64       randconfig-2105-20261201    clang-22   cocci
x86_64       randconfig-2105-20261204    gcc-14     cocci
x86_64       randconfig-2200-20261201    gcc-14     smatch
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261201    clang-22   sparse
x86_64       randconfig-2300-20261204    gcc-14     sparse
x86_64       randconfig-2301-20261201    clang-22   sparse
x86_64       randconfig-2301-20261204    gcc-14     sparse
x86_64       randconfig-2302-20261201    clang-22   sparse
x86_64       randconfig-2302-20261204    gcc-14     sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261202    clang-24
xtensa       randconfig-2000-20261204    gcc-8.5.0
xtensa       randconfig-2001-20261202    clang-24
xtensa       randconfig-2001-20261204    gcc-8.5.0
xtensa       randconfig-2200-20261201    gcc-10.5.0 smatch
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2307-20261204    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
