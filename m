Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123064;
	b=D4/lXF/+ybRsbzslqkiOsMw1cARyrvMl8D3/mCkLVGN4CpsrytGUw5YzZvxpzk4uGIFU
	 S+Azze890tJiC91QbbbiwQDnqFwi7iBsklPy/GIoGnniW7gUUgjjLV6TTegHzVjx0CzHX
	 dgQFwBsqSC2iPJAXRRgh7AV9HzoRUjNzxtrQqkw/tDJFcEwyTiG1aS2zdROZJA5ZL3JX+
	 +qHAw6gFPK7EmYqusBkRBnBZtaXAlg6BWjFPOehMrymE0tD0HqGcZIdHPKtWdb+MaktW/
	 /jwEO3KJL1RHEF7GxBziAALfhUeCYmeTDrOrJbM2rpFFCCohK4qvc2X4DJs/X0JWREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123064;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=btdTYaF2lAce6MbgE+wGdlGl0pyTlaaEQSC8FSKZdiY=;
	b=xDd/+2iv3lxb0ecUvEstYvJlzthG9EpkNdyEsEwFAK+BErWiQ5RnDQNLvYlOOIsfE7fe
	 xGTXxvZNX5GeYWN9I3BR2VqUv0GcDClCC/2KNfl3PD/hVN2iftqcboYM0uAy1wQ61Q4jH
	 q5m+TmCh5ltr5neq8zgCJ+8i1rXqKSwE9DE6b14Q0hptcbbD3+CH+kVIrMlkZzwf+VKJo
	 VZXm/dNqByFy4l9Zefmjw9fV6bDam7URaDRdQbqiSH2kR6lpiCRGpuML8YYmlTDiCF3C9
	 ZZx8LQbWkB2XnSAUg5bUz3DH+T2uxzBYW5wpC6w7rdhH1CR48SaQ+PHNsU1sa1FwoYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=deGvmpiU;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694EF606A332
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694EF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=deGvmpiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796123064; x=1827659064;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=btdTYaF2lAce6MbgE+wGdlGl0pyTlaaEQSC8FSKZdiY=;
  b=deGvmpiUc+8CnENke/vzwHG+kORbrnxsXgzPrsmQa6Hhc9G78H+JP5wI
   PT/B4+MfVL0MX797n6dsfMKhW5n8hhQpsS9179Js1FC6epvelA+LAZwtJ
   kacZm6Pq9x6uNIwWi0uQ1ieSD+HzrwP2JXUTBZ3FrCjUrvwsBZ9NuhIwm
   bp0jyOB4Q0wLMQh+B4YakALUJE6OKBkeV7Gu2D/lVLiQSP6OLVLgHiVAa
   QJJWHuxCyhh2nT4bMh6pm7tS0taGj+ZUpmK5D/qsyzXnarAUtskxJY9Mc
   PyU9g91UulnM7U+eHsj+55L8/908e7cqyPFRnELHa/ki9BfNTxapCDPf6
   A==;
X-CSE-ConnectionGUID: X7URK+cATZG8xT38bzqYFg==
X-CSE-MsgGUID: mZey7citT4yVfHIzzY3vJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5091015"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5091015"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:04:23 -0800
X-CSE-ConnectionGUID: ZEooTsFURQ+qmyLFcsqk8w==
X-CSE-MsgGUID: 0kaqHjxARTioo5B6ba0Unw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13155552"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 03:04:22 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org
Subject: [PATCH v3 0/2] media: Add ISX031 sensor support
Date: Tue,  1 Dec 2026 17:09:32 +0800
Message-ID: <20261201090934.2921462-1-vunny.sodhi@intel.com>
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

Changes since v2:
- Add ISX031 to MAINTAINERS.
- Simplify mode selection for the supported 4-lane, 30-fps configuration.
- Read the OTP type-name register as little-endian 16-bit data and mask it.
- Update exposure handling and co-development/review trailers.

Kris Pan (1):
  media: ipu-bridge: add INTC113C for the ISX031 sensor

Yew, Chang Ching (1):
  media: i2c: add isx031 sensor driver

 MAINTAINERS                          |    7 +
 drivers/media/i2c/Kconfig            |   11 +
 drivers/media/i2c/Makefile           |    1 +
 drivers/media/i2c/isx031.c           | 1047 ++++++++++++++++++++++++++
 drivers/media/pci/intel/ipu-bridge.c |    2 +
 5 files changed, 1068 insertions(+)
 create mode 100644 drivers/media/i2c/isx031.c

-- 
2.43.0

