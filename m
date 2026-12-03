Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282664;
	b=lYLXNXl86VLuvnxLbIdnz6CDYcx8mEnWKDH82fDfGvpa6DMoUebFV2R6cFLqvP8UL1i5
	 oYr0AfFKSyD12oz1QIjlu8FjwqIq9a2uz32mSF+NifV1ncUYaRKb/qf1+1A/arNZsj0RH
	 xCKBFAwn0X1EGoeJiM72Fr0MkIa/04UF67sgz4g0zdVkCZJGavkpg2Z2plnx7QGvrMfXP
	 bF9OeQyyHM+Q4TwPmcT4cO1UCcH1dIA8Bk/KcCjhjuv+OmmgoP8R4jNSmk2y+U1ImowBP
	 uOBDIQ9sXzXgybU68gy+KXDGYuM5lb6AzbqZZU293mFw1CMi3+bE+LfoSrOAAjYmdpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282664;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
	b=rIRirJKBms3dMFei3WSDKAsqh6+2LCZYvCWt2l98thmdv4UoV8yl48N6glsW/FFs/XrC
	 d+hX+V5MGXKytvejwfQfYtLZxKElE+qF9r7wjDYr+rNSwcGae4vkG763QlWYj8fWj0GRJ
	 xlZYYyEoQRNtqkmiWOW4oo5Z1euMcyy3l99Sf8YxuadzVzcKqv5YMI6PwR2LkYINCmE27
	 K+7I1TSwHMX3MmEHFsOYuiaICm5ENQrAp7h0zcm3KH0YeVH8SMtk6Ql8kMApzpUULMa1J
	 aHBYaybrsohOHPPUBEQE4U9NxaBoPFclPFKb4SEQQJwaTQXnS9WhztXwrAWoq75KaBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CuQa8Gn2;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E34606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 07:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15E34606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CuQa8Gn2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796282664; x=1827818664;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
  b=CuQa8Gn2gdn7a/ovEGffyqU51Ex3c3SzHOIcUDjqM8CIfmNSILiCOE7q
   k06cnDIzMnTuS5ZauFC6sqfkZHm1b5z8U7GMOqZN2yR1Ug1rkF3nL5E99
   MEe6ql3IOidvxR0dtG7LwPXR1l1vUT2He0Rlrn4ZEgu9nxyNC2CqU4uuT
   GoEfd+4vC4X/f+/8U1wPlOcM50GNeZ0VkcS+EMvvja9x0KZf4jE/4w5tq
   Nd6aRW/wA7hfgHP8wmzkMaECXkeEXkgEzCrKyMmlgCCcp6kDxSbj/Fm9y
   kbTnJdN2MCntaFd2lr3RYcE4insZgz+VBNQurxXxz3Fz/BKHthqZBntoX
   w==;
X-CSE-ConnectionGUID: 4NQP02WDSzK6DKg7ng2E9A==
X-CSE-MsgGUID: xSf6xSK5RWCJulvuQSYINQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5137719"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5137719"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:24:24 -0800
X-CSE-ConnectionGUID: ZR1VSvkFSjmToDrNux2WNQ==
X-CSE-MsgGUID: feQge0odS6mEblSTdCx2PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14134635"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 23:24:21 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org,
	dave.stevenson@raspberrypi.com
Subject: [PATCH v5 1/2] media: ipu-bridge: add INTC113C for the ISX031 sensor
Date: Thu,  3 Dec 2026 13:29:43 +0800
Message-ID: <20261203052944.1059314-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203052944.1059314-1-vunny.sodhi@intel.com>
References: <20261203052944.1059314-1-vunny.sodhi@intel.com>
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

