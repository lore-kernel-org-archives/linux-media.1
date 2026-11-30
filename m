Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024086;
	b=2WdwfNLC7XjsXN8bNx/kJ4nbTRy0K1ZSmBN8TGqH4nbAhIIdqQ5PBcIFKT17+psd5ALo
	 AQUcxwUsjSVvYLrHkVMH2sIBZBu40UTt3btpL/Svrqdh+KRVWjPEO5uTvdvaCaTL3uK1O
	 /MjPnrLDNSXJt+3YEBHLnMvqXqW74GwRZgORI07rKpZIivwYjhhzWibgihxBXaLERSrs9
	 vXqwgHi9lRdDhuUdPosKSv37rYuj/9kSKZgOeIg/jz6urxCcx8EYhcEGe9hoT7KGMTRwc
	 tY/Z1GAt7yuGq0jNd60WEn1jsT8253U6IYACmmTtcGoL5Bbl1+Jqpuj5gq9xf5LDHKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024086;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=oe10SU/gP2wj0OIOjyCovKt8/yjCiXGUPBIXF3ywDRA=;
	b=R0gTBMIf44V4TnZNDWj72iMx1P+lNr2pTifXdtb9C/mjUIc1Kra/6pL/H9AJig0YSjns
	 Tp4lJAAa/SoG9BPtPRonfsFiAK7ThzJZtcjKENhECYT5xcSHEYy4rCaf78egtprA436z2
	 kyPbvlKjtoBpkdWTOc3pP10XYdg5nvpCgSAghewrPsJbdClzcyQOgQfIKN9LdVfG3M1eE
	 soGYtrssfBqi5Cwp/XqleyfG+Sy0xyaAoKP8RRD8Mz1Cd8H189UrNjEosWFEnJIN1Rgak
	 i8kNXlO1lMvcJc1fXZVlPyIVba6fTUAO4y3RlTTHz+gVtTeikVdcUq9oNCCElOvk+Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lq0ac0Xq;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB1C606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB1C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lq0ac0Xq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796024086; x=1827560086;
  h=date:from:to:cc:subject:message-id;
  bh=oe10SU/gP2wj0OIOjyCovKt8/yjCiXGUPBIXF3ywDRA=;
  b=lq0ac0Xqswy+ANFRH/PICOhAT4xFlONt1KjkffBJxPKNCY1HYJyysL7G
   lAXW+KleAZU6U41anioldK6eIufdg/pwQKrU5zvG9dL7hRbStTt6Vedor
   eH9RSYDlB7wZgTMRhCuoLm1zKCV2H93oLOp7Th9iQCXE9pQwUzMO/tofA
   XthZddnU42AxM9iGBzivLEg4MKk7pWRxQFXP8iaHuHOFVCbQCyd1ZeCv4
   ESRK3/4O8OrXSxXttF7FkGVkIabnx4QU0OINGLFrx8kD8nMebnpdTfFVT
   7jJT9p9ywubCJm0MJLhhYRb8wO6hvC16VL5nitPJD23rWEPs3UdFR5uyF
   g==;
X-CSE-ConnectionGUID: 91/oVzieTV+TdY6uZgl0vg==
X-CSE-MsgGUID: BmuMe0RpSeCktyXusG76Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4741564"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4741564"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:34:45 -0800
X-CSE-ConnectionGUID: Lcd7PeqhTDGIxdsiXTHbyg==
X-CSE-MsgGUID: djEFPnVVSrKzgCzWlYIP4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13115678"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 29 Nov 2026 23:34:44 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXvuL-00000001aER-3FwS;
	Mon, 30 Nov 2026 07:34:41 +0000
Date: Mon, 30 Nov 2026 15:34:06 +0800
From: kernel test robot <lkp@intel.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [linuxtv-media-pending:next] BUILD REGRESSION
 fb8b2c10a588f1384b98280b1c32307da9db4747
Message-ID: <20261130153406.cdLUiuER-lkp@intel.com>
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
branch HEAD: fb8b2c10a588f1384b98280b1c32307da9db4747  media: mali-c55: Serialise the ISP enable in the params and stats paths

Error/Warning (recently discovered and may have been fixed):

    https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp@intel.com
    https://lore.kernel.org/oe-kbuild-all/20261129061752.3Cv0RBwL-lkp@intel.com

    ERROR: modpost: drivers/media/platform/qcom/camss/qcom-camss.ko: symbol 'clk_set_rate_range' undefined!
    camss-vfe.c:(.text+0x1394): undefined reference to `clk_set_rate_range'

Error/Warning ids grouped by kconfigs:

recent_errors
|-- sh-allmodconfig
|   `-- ERROR:drivers-media-platform-qcom-camss-qcom-camss.ko:symbol-clk_set_rate_range-undefined
`-- sh-allyesconfig
    `-- camss-vfe.c:(.text):undefined-reference-to-clk_set_rate_range

elapsed time: 1478m

configs tested: 144
configs skipped: 0

tested configs:
alpha        randconfig-2000-20261128    gcc-13.5.0
alpha        randconfig-2001-20261128    gcc-8.5.0
alpha        randconfig-2200-20261128    gcc-11.5.0 smatch
alpha       randconfig-r2107-20261128    gcc-8.5.0  cocci
alpha       randconfig-r2300-20261128    gcc-8.5.0  sparse
arc          randconfig-2000-20261128    gcc-9.5.0
arc          randconfig-2001-20261128    gcc-11.5.0
arc          randconfig-2002-20261128    gcc-13.5.0
arc          randconfig-2003-20261128    gcc-11.5.0
arc          randconfig-2004-20261128    gcc-13.5.0
arc          randconfig-2005-20261128    gcc-15.3.0
arc          randconfig-2200-20261128    gcc-15.3.0 smatch
arc         randconfig-r2103-20261128    gcc-8.5.0  cocci
arc         randconfig-r2305-20261128    gcc-10.5.0 sparse
arm          randconfig-2000-20261128    clang-21
arm          randconfig-2001-20261128    clang-24
arm          randconfig-2002-20261128    gcc-11.5.0
arm          randconfig-2200-20261128    clang-24   smatch
arm         randconfig-r2302-20261128    clang-22   sparse
arm64        randconfig-2000-20261128    gcc-10.5.0
arm64        randconfig-2001-20261128    gcc-16.2.0
arm64        randconfig-2002-20261128    clang-24
arm64        randconfig-2200-20261128    clang-24   smatch
csky         randconfig-2000-20261128    gcc-9.5.0
csky         randconfig-2001-20261128    gcc-16.2.0
csky         randconfig-2200-20261128    gcc-11.5.0 smatch
hexagon      randconfig-2000-20261128    clang-24
hexagon      randconfig-2001-20261128    clang-17
hexagon      randconfig-2200-20261128    clang-24   smatch
i386         randconfig-2000-20261128    gcc-14
i386         randconfig-2001-20261128    gcc-14
i386         randconfig-2002-20261128    clang-22
i386         randconfig-2003-20261128    clang-22
i386         randconfig-2004-20261128    gcc-14
i386         randconfig-2005-20261128    clang-22
i386         randconfig-2100-20261128    gcc-14     cocci
i386         randconfig-2101-20261128    gcc-14     cocci
i386         randconfig-2102-20261128    clang-22   cocci
i386         randconfig-2103-20261128    gcc-14     cocci
i386         randconfig-2104-20261128    gcc-14     cocci
i386         randconfig-2105-20261128    gcc-14     cocci
i386         randconfig-2200-20261128    gcc-14     smatch
i386         randconfig-2300-20261128    clang-22   sparse
i386         randconfig-2301-20261128    gcc-14     sparse
i386         randconfig-2302-20261128    gcc-14     sparse
i386        randconfig-r2304-20261128    clang-22   sparse
loongarch    randconfig-2000-20261128    clang-18
loongarch    randconfig-2001-20261128    clang-19
loongarch    randconfig-2200-20261128    clang-22   smatch
loongarch   randconfig-r2110-20261128    gcc-16.2.0 cocci
loongarch   randconfig-r2311-20261128    gcc-16.2.0 sparse
m68k         randconfig-2000-20261128    gcc-16.2.0
m68k         randconfig-2001-20261128    gcc-8.5.0
m68k         randconfig-2200-20261128    gcc-8.5.0  smatch
microblaze   randconfig-2000-20261128    gcc-8.5.0
microblaze   randconfig-2001-20261128    gcc-11.5.0
microblaze   randconfig-2200-20261128    gcc-11.5.0 smatch
mips         randconfig-2000-20261128    gcc-15.3.0
mips         randconfig-2001-20261128    gcc-13.5.0
mips         randconfig-2002-20261128    gcc-15.3.0
mips         randconfig-2200-20261128    clang-17   smatch
nios2        randconfig-2000-20261128    gcc-11.5.0
nios2        randconfig-2001-20261128    gcc-11.5.0
nios2        randconfig-2200-20261128    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261128    gcc-10.5.0 cocci
nios2       randconfig-r2106-20261128    gcc-11.5.0 cocci
openrisc     randconfig-2000-20261128    gcc-13.5.0
openrisc     randconfig-2001-20261128    gcc-16.2.0
openrisc     randconfig-2002-20261128    gcc-16.2.0
openrisc     randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc    randconfig-r2306-20261128    gcc-12.5.0 sparse
parisc       randconfig-2000-20261128    gcc-8.5.0
parisc       randconfig-2001-20261128    gcc-9.5.0
parisc       randconfig-2200-20261128    gcc-9.5.0  smatch
parisc      randconfig-r2111-20261128    gcc-9.5.0  cocci
powerpc      randconfig-2000-20261128    clang-24
powerpc      randconfig-2001-20261128    clang-24
powerpc      randconfig-2002-20261128    clang-24
powerpc      randconfig-2200-20261128    clang-24   smatch
powerpc     randconfig-r2309-20261128    clang-24   sparse
powerpc64    randconfig-2000-20261128    gcc-8.5.0
powerpc64    randconfig-2001-20261128    gcc-8.5.0
powerpc64    randconfig-2002-20261128    gcc-10.5.0
powerpc64    randconfig-2200-20261128    clang-22   smatch
riscv        randconfig-2000-20261128    clang-24
riscv        randconfig-2001-20261128    clang-24
riscv        randconfig-2002-20261128    clang-24
riscv        randconfig-2003-20261128    clang-24
riscv        randconfig-2004-20261128    clang-24
riscv        randconfig-2005-20261128    clang-24
riscv        randconfig-2200-20261128    clang-24   smatch
riscv       randconfig-r2108-20261128    clang-24   cocci
riscv       randconfig-r2307-20261128    clang-24   sparse
s390         randconfig-2000-20261128    clang-17
s390         randconfig-2001-20261128    clang-24
s390         randconfig-2002-20261128    clang-17
s390         randconfig-2003-20261128    gcc-10.5.0
s390         randconfig-2004-20261128    clang-24
s390         randconfig-2005-20261128    clang-21
s390         randconfig-2200-20261128    clang-24   smatch
sh           randconfig-2000-20261128    gcc-13.5.0
sh           randconfig-2001-20261128    gcc-15.3.0
sh           randconfig-2002-20261128    gcc-16.2.0
sh           randconfig-2003-20261128    gcc-15.3.0
sh           randconfig-2004-20261128    gcc-13.5.0
sh           randconfig-2005-20261128    gcc-16.2.0
sh           randconfig-2200-20261128    gcc-11.5.0 smatch
sparc        randconfig-2000-20261128    gcc-13.5.0
sparc        randconfig-2001-20261128    gcc-11.5.0
sparc        randconfig-2200-20261128    gcc-8.5.0  smatch
sparc       randconfig-r2102-20261128    gcc-13.5.0 cocci
sparc64      randconfig-2000-20261128    gcc-16.2.0
sparc64      randconfig-2001-20261128    gcc-10.5.0
sparc64      randconfig-2200-20261128    clang-24   smatch
sparc64     randconfig-r2104-20261128    clang-20   cocci
sparc64     randconfig-r2105-20261128    clang-20   cocci
sparc64     randconfig-r2109-20261128    clang-24   cocci
sparc64     randconfig-r2310-20261128    gcc-8.5.0  sparse
um           randconfig-2000-20261128    gcc-14
um           randconfig-2001-20261128    gcc-14
um           randconfig-2200-20261128    gcc-12     smatch
um          randconfig-r2301-20261128    clang-17   sparse
x86_64       randconfig-2000-20261128    clang-22
x86_64       randconfig-2001-20261128    clang-22
x86_64       randconfig-2002-20261128    gcc-14
x86_64       randconfig-2003-20261128    clang-22
x86_64       randconfig-2004-20261128    gcc-14
x86_64       randconfig-2005-20261128    clang-22
x86_64       randconfig-2100-20261128    gcc-12     cocci
x86_64       randconfig-2101-20261128    clang-22   cocci
x86_64       randconfig-2102-20261128    clang-22   cocci
x86_64       randconfig-2103-20261128    clang-22   cocci
x86_64       randconfig-2104-20261128    gcc-14     cocci
x86_64       randconfig-2105-20261128    clang-22   cocci
x86_64       randconfig-2200-20261128    clang-22   smatch
x86_64       randconfig-2300-20261128    gcc-14     sparse
x86_64       randconfig-2301-20261128    gcc-14     sparse
x86_64       randconfig-2302-20261128    clang-22   sparse
x86_64      randconfig-r2308-20261128    gcc-14     sparse
xtensa       randconfig-2000-20261128    gcc-8.5.0
xtensa       randconfig-2001-20261128    gcc-13.5.0
xtensa       randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa      randconfig-r2100-20261128    gcc-14.4.0 cocci
xtensa      randconfig-r2303-20261128    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
