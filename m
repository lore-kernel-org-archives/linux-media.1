Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123064;
	b=WtYx6iw631xvaHqptxUuE8JaGQzFtPgxOPGdgx69Rul0wR/0Kx9l32IqrcK83cyqM4Sm
	 imW7l/wNPBF1YfIgjQsIXolfFClhNiRvkGq++/0OOP+3EA0Arcgey2rOKTNIT3QTzSGHp
	 BO+jLWCHrjaFkdhYg7v8lQDXelbJ8j2sFKfBZKLkxp3pxC0hwo/J1EE4S3lEds4k+UBWf
	 S8sMeQnQAu2RWNbdtkDzppmbNWirt+jaKbZXOBmTC6c2twPe11JAe1Y7suDsUjcHG3bQQ
	 mXw6Tpd1mZcf3FJQezb2JCl24qctpRcNAMr1fIe4y/5ZgVbnzByRz1vIYOtVMt2DUzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123064;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
	b=q9xP/cxbpZR+12LPrRSPZ7Hki7buMa7OeBZm1jgdoSIISzxlP2H4bOBDnlgI2BISQWsl
	 y3c/9iwZjDisdwFSqJ+VJQ4LNbtC5CPmtprC23nqHf2ayGoB1UoVGfXUa5e9paOswD5Y0
	 D4sXlobfV2TW+1NjQc8ix2sDct/j6Oahwuhda1qGwl5oheRdZimnctvCUmokHgVKLlJA5
	 4UnqGfv+RU7t/57L+lABX/b0x/xl8PGnC+qlSgy5qx5fa15NF7u6UcUkxOKoLhjYpHDi1
	 Kkw1kE8/vF+1sY8q/T05uJcOtNgZvzyH15cLYekC/jek/quvlSO7ruElxTHZicDK4HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AIWgymGG;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755D0606A330
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 755D0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AIWgymGG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796123065; x=1827659065;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
  b=AIWgymGGMq3qfDvl9/uMfZ/dqiMURlG/JR4mBg+2TZoEo6/ALuDtyyin
   IhgspCvS7dITeVJUm+YCLIRK3RAIaHQ+CBSgbg6jCroFsv6WDCAgNo6V1
   3vFZRcjgolJBqmVjCxevuHfclxd7i+d0QxXfJrZ7zFXA8gLZs9yUlyGD0
   qFL1OSmAmuTxJ5T0/ZRUvBTZ2Age1m+UYtiZaCsTuNh4QX0fdMJXDI3md
   uKtkr5AO3bUFnLfixlDJnvA6BepgfQm07Dg61E12JKB4zIGK/e9rDMz85
   EZK3pw15KIhp+iaYnEcEnZ2thn7+DJKN+MyzjdExG19gt3GNyUFTj1Idk
   Q==;
X-CSE-ConnectionGUID: QkmykXVFTQiWoNA6YH/wOw==
X-CSE-MsgGUID: PZYuMJsHQYqVj3J42MWPbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5091022"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5091022"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:04:24 -0800
X-CSE-ConnectionGUID: FSeUwwA3SV+wPvoWZO5j/A==
X-CSE-MsgGUID: aL2geDoZQXuUmlx+fTFYgA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13155561"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa004.fm.intel.com with ESMTP; 01 Dec 2026 03:04:24 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org
Subject: [PATCH v3 1/2] media: ipu-bridge: add INTC113C for the ISX031 sensor
Date: Tue,  1 Dec 2026 17:09:33 +0800
Message-ID: <20261201090934.2921462-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201090934.2921462-1-vunny.sodhi@intel.com>
References: <20261201090934.2921462-1-vunny.sodhi@intel.com>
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

From: Kris Pan <kris.pan@intel.com>

The ISX031 sensor driver binds through the ACPI HID INTC113C and needs
the IPU bridge to create its software node and endpoint. Add the HID to
ipu_supported_sensors[] with a 288 MHz link frequency, matching the
driver's V4L2_CID_LINK_FREQ menu.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 3739c4a2a8c4..8020bcf00dc1 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -90,6 +90,8 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	IPU_SENSOR_CONFIG("INT3537", 1, 437000000),
 	/* Lontium lt6911uxe */
 	IPU_SENSOR_CONFIG("INTC10C5", 0),
+	/* D3 Embedded ISX031 */
+	IPU_SENSOR_CONFIG("INTC113C", 1, 288000000),
 	/* Omnivision OV01A10 / OV01A1B / OV01A1S */
 	IPU_SENSOR_CONFIG("OVTI01A0", 1, 400000000),
 	IPU_SENSOR_CONFIG("OVTI01AB", 1, 400000000),
-- 
2.43.0

