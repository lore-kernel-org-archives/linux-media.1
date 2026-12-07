Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609254;
	b=lg7faL30dVMHcHcyyHJG+e5cFhn/KgIlPQ54G0PvKFHgxKTotN5Q39AEsppxWoJapqN3
	 BJe8T4Z15H2Pdy2xKiNNvGqU8PTTSx+xBdFQd1y0BXhKYGaTzXF9OfZijBbdFdNmV80Wr
	 HTi35BJpMA1rfCj2/Cf9Jz82Y6a8wdGXkYqBPWON6wFJM3A/ydBqXSiinD/sk91Vuk8Cf
	 uLJN1aBrCPzPE6OqtiHyN1S+w8eeRy5eQZvq1R8/pU3+NaoszbzZMZQnhiptsy9tdMd+Z
	 miyWEGdQabJyNIcEVdW953lRMo+3F40NnEXAX3c2eUv7KUKJBJswvCCgPpYzMNY/6YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nClis4EgcYTQjfvDdbfXdH7F1hFo+4yNCSDzBn8xOjM=;
	b=fY3PysLHxfPJBlP8F73E/hyOofVxRvTRi0BJKexcd0B2ajl2hlALyvkrWldiQhOigAmO
	 e5ZDUDtmuloEYuz/oREUI4FhlLRp4HlO7P2+Oq6pWFhifZhJm+hhCIlUEEiv3lalm0NZp
	 Rkx3cg8aUEHvPOYFQ80alTmKiaLV1ISE++mtzi3UAvjBQmx+Q3HtVof30DSoY7wxFy0W7
	 92mOmqU7KSyblpfT0DoOHHbLFbp25H6NaCW9Ep0LYrqmMbIQjhYCuWLa6akB9q7FdIOxd
	 t7aiBZkCFUQK7cwmOXajHIWlPQ1KUtTRqA8JnfZTijReZHIPM3PGNUMs6DCpORg042g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+zgzO5I;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D5D606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 02:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D+zgzO5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796609254; x=1828145254;
  h=date:from:to:cc:subject:message-id;
  bh=nClis4EgcYTQjfvDdbfXdH7F1hFo+4yNCSDzBn8xOjM=;
  b=D+zgzO5ICh6yPxwWHzpyCq+plSsUhfh5ETp19YJu9ZVCzQWObjpY8JXV
   zyS+vDfQQkwxc11qP8JL/2QXWjvTMuOCLFgPYr37i2Gmy/3yVUX+2biI/
   cJVT+YT83v/4LcydWr8PzGVbEhNsDfcRtCxDB46tZRp4AkPUtRMRBNbqp
   s85cecUEQhIqQ7+19OxkV1jFZ3aDatFYBZyOmX1d5+06D3ifwWGTq3dhR
   guc00vRr5eifkji4l83TU2sZOsVenE81sGC9Ay8MyQoD7+pEfFn5SwVJ+
   MkhBlT3/VYhCY7TZzMBGJcW9OECX9NbQy+FPGjsSQa0tKZuwgXbUV1DHS
   w==;
X-CSE-ConnectionGUID: 2vAz5LsWTs67M6OiQuGONA==
X-CSE-MsgGUID: YxvBe0j9T1C3AF862Qk12w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5585984"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5585984"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 18:07:34 -0800
X-CSE-ConnectionGUID: DDXW5PjbTLuJXwcZPaCrUQ==
X-CSE-MsgGUID: mm12bpFDRt2kHSfAF/NYpw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14612435"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa005.fm.intel.com with ESMTP; 06 Dec 2026 18:07:32 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaO8X-00000001oij-36j3;
	Mon, 07 Dec 2026 02:07:29 +0000
Date: Mon, 07 Dec 2026 10:06:55 +0800
From: kernel test robot <lkp@intel.com>
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [sailus-media-tree:next] BUILD SUCCESS
 c0aa6ecff92a8ec912bcc57c13982f8339def315
Message-ID: <20261207100655.JHI50Efn-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

tree/branch: git://linuxtv.org/sailus/media_tree.git next
branch HEAD: c0aa6ecff92a8ec912bcc57c13982f8339def315  media: venus: venc: avoid modulo by zero when computing B-frames

elapsed time: 765m

configs tested: 148
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                randconfig-r2100-20261206    gcc-8.5.0  cocci
alpha                randconfig-r2105-20261206    gcc-8.5.0  cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-2000-20261206    gcc-8.5.0
arm                   randconfig-2001-20261206    clang-17
arm                   randconfig-2002-20261206    gcc-11.5.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261206    gcc-11.5.0
arm64                 randconfig-1001-20261206    gcc-11.5.0
arm64                 randconfig-1002-20261206    gcc-11.5.0
arm64                 randconfig-1003-20261206    gcc-11.5.0
arm64                 randconfig-2001-20261206    gcc-16.2.0
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                randconfig-r2101-20261206    gcc-10.5.0 cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc             randconfig-r2103-20261206    gcc-12.5.0 cocci
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                         icon_defconfig    clang-17
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-17
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261206    gcc-16.2.0
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2200-20261206    gcc-15.3.0 smatch
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261206    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261206    clang-17
um                   randconfig-r2104-20261206    clang-17   cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261206    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
