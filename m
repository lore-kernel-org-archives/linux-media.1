Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361041;
	b=03lQKgU4Xe3cM+DrDM3k+07U/+CGkQ/xZdYA8BbkzTmuxctT07mzkOCHGn5nGkd3/320
	 eM+LmAOW1Y4Wp761riPvR+uVFC99VQ6bKplnCeWEr4Vhw3isuypVWsJ/Bk0fYZbo3AUKW
	 CvS5riwiDBVmPVyt6vwRDAtIuINzpEfi7aXNKHPkzxau/cO5tsnyrkZUR1sqa60FpRLEY
	 qjq7nL/T065XN/9WvcCxCQqiRAn2RbvhjEaTjz4w+wbRtxRaDwjKO7wa/c6on42z7DZO0
	 /EJGJ3r5hetlaCPGXaMdetRzEynq2V08vsEbmyjbFb2GroGHmaYbGFV74Lld11hMUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361041;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vG/nEExy7wcvIvKZTrX+TMvUGMDdkpS2JtweCzOm32Q=;
	b=tnXcqRI4ZKn1EdO43kNU43hgTpJe7iossF3V+mlBN55KeCKSOh7o1jDfxj0JlJ031XoQ
	 IniGAuQBMyjffc5iBVD/IVUVe4k8X8do6j2S065UA9UUhypSnnyZQekM0n7HGHUHUHzu+
	 ENKYASsaT+QxCp8ZGIJ7eM9amhZ3FGM11r4xwNTNTwHfef0Z7HczYbGqxXb9zH2Za8Gz1
	 gbnvs54er/iQrKKF2cXop84xkAs6RoVjyzM/ipJ7OuX5bXmyUbu9aeL3Mvm1gpqkXCf4h
	 nDn1+3j+34VxtYhOcZacXFlJzb5qXjqEsjfGg8AnYQ2neyHHw3i6LadvrR0HEANC2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PRc9BsAn;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CD4606A32D
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CD4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PRc9BsAn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796361041; x=1827897041;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vG/nEExy7wcvIvKZTrX+TMvUGMDdkpS2JtweCzOm32Q=;
  b=PRc9BsAnsksGU82KzFaEK8O6x59TLHOs6VmdEDxH6mCq//FS4zkKbGS9
   rEWCtc+SHM241UMCi/3jZX2TnhY/j8prDq5+aQTvOONokZuLqgrDdGe5g
   P8IpgOvjl4Cdn+A9+lOb8BGdsHxdLQEnks6bKoX0kOI/tfH/2XrwDN5Xj
   c6A6+T7MWtZSO8qlobyxJbkM3Znm6D9v+1Nf1Pw3Rk1KBwLIRLZkN8bbp
   gcbsmt/i8RrpKjEca2TRWXZCju7r7hd6e9MBed/Lpaap7TWJEKwtZKJ5O
   zxCZw3UIvJ+lHB83j1uGYXAjJyIJb+Na1P+n9g/W0lTQti0stlbRImlT3
   w==;
X-CSE-ConnectionGUID: auSRkN0NTeCG0Gfd8/G8FA==
X-CSE-MsgGUID: QuCg2v9HTLeSByDsaLILNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5348104"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5348104"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:10:40 -0800
X-CSE-ConnectionGUID: BvOod0qkShKcP/m5QUHhOQ==
X-CSE-MsgGUID: wUVun5RpSji7e7soBPilDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15961383"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 21:10:40 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org,
	dave.stevenson@raspberrypi.com
Subject: [PATCH v6 0/2] media: Add ISX031 sensor support
Date: Fri,  4 Dec 2026 11:16:03 +0800
Message-ID: <20261204031605.1187181-1-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "Sodhi, Vunny" <vunny.sodhi@intel.com>

This series adds INTC113C support to ipu-bridge and a V4L2 driver for
the Sony ISX031 sensor. The driver is ACPI-only and does not add a
Device Tree binding; it relies on ipu-bridge for endpoint properties.

Changes since v5:
- Update sensor power-on and power-off callbacks and initialization.
- Revise exposure control handling and firmware-property error checking.
- Remove FSIN GPIO handling and adjust endpoint parsing.

Changes since v4:
- Replace fixed crop register tables with crop-register programming.
- Remove the remaining external frame-sync code.
- Simplify the sensor driver in response to review comments.

Changes since v3:
- Get and validate the 24-MHz sensor input clock.
- Reset and power up the sensor explicitly during probe, with cleanup on
  failure.
- Disable external frame-sync property handling.

Changes since v2:
- Add ISX031 to the media sensor MAINTAINERS file pattern.
- Simplify mode selection for the supported 4-lane, 30-fps configuration.
- Read the OTP type-name register as little-endian 16-bit data and mask it.
- Update exposure handling and co-development/review trailers.

Changes since v1:
- Update the sensor driver, including OTP register access, exposure
  limits and mode state handling.
- Update the sensor driver attribution and review trailers.

Kris Pan (1):
  media: ipu-bridge: add INTC113C for the ISX031 sensor

Yew, Chang Ching (1):
  media: i2c: add isx031 sensor driver

 MAINTAINERS                          |   7 +
 drivers/media/i2c/Kconfig            |  11 +
 drivers/media/i2c/Makefile           |   1 +
 drivers/media/i2c/isx031.c           | 919 +++++++++++++++++++++++++++
 drivers/media/pci/intel/ipu-bridge.c |   2 +
 5 files changed, 940 insertions(+)
 create mode 100644 drivers/media/i2c/isx031.c

-- 
2.43.0

