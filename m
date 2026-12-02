Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204181;
	b=LVidKnY5iqbsDlPIthBIGhCLFYtwoHymDv1ZowcBCEj/bbQgcMnJ9dE+OvDq22EHQ5EG
	 HJbjJTX2kGVztknwSAENypDDfoHU6Z4VUs3j1ZcnlMZW05Outb8ApbTS4+eDT11RhKJG3
	 4R1X/Izpylp5MG2kCSeSEx/JV/psFNncizzNJIkjV5q/xa6RPa2a3k837i3q+Rpl8C1Ta
	 N5BasteWeJSVnHeIWoV1N4j1JrjThSgfIdiEwBE+hJ/3dam3hHK+s/LGyRALZAv6A2vjY
	 fsW9jc9vU4Nmps/s1Fb5aiuodEmiJh5A8j3H4Gf2Lxw6KNB8NPZ7vNdJ4RWbPZoyaLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204181;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
	b=ItxOHQSd7m1O5ENZn/aUEJSeHsjG1odt6MYKx7Mcoic/neirov2qcr7gkx0btC1Otofo
	 Kp/NKPdXf4jVkh1/sO4gUea/opo2Lz3Cq6/H2/BrprwkWnwKnk6gwr0kaZ87kV881MI54
	 KEXtUKCV3NsF0P9P8pyUaYNTbgtJiOF7zMxXcKZ48Expijt3b1uIxSWHaDZXRhjGS9pJ2
	 5N0O6Nt+DPuia+/npGht4dM13X4DS2D9gOW24H4UN8SOdDx7q5w3cOzhNwMlQJ7Sv3jTy
	 BW0I4DcHpjp26EeqjYj5gwaMM+Z7UACbQM6ETC8slPdYW69jnhPhOVRG6qL5E72UxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akHiM4BH;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA55606A32F
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=akHiM4BH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796204181; x=1827740181;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
  b=akHiM4BHA8dzFFZO2nDAAjvr824P+mQbnIzQ9Are4hw6rR6JrLKPwYM2
   FQNzCf/tx1iYuLidC+CzSt9i9cjEJ41c+RStgJNu6QTcphQsYNJ9zOSOY
   HcgSRnOUzps7uFArDQ93fkX/5m1wj9fCjxwqgZDLleFUyfhyrRINqaVy9
   GMNZb1vudZRnQeSkTlpAPAHfgsNWV9SMGdoKqzxmTkZSm2JlVaTMdkXiz
   O4JTT/ozAVa7WL+dO9FHy6NT+Ci41d1wq72qwGISdPO6wNL6fGcxuzfp9
   oIgRH1VGjI2NPYLu6JbSdaFhlGsLrzsYWuwbbjZYiNIQgQD0YT2+MZobZ
   w==;
X-CSE-ConnectionGUID: 0UKaqMUvTsWVbmYVrU9LPA==
X-CSE-MsgGUID: 6Z/N6rkfTR6dzbvoxJl2/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5112808"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5112808"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:36:21 -0800
X-CSE-ConnectionGUID: LuaoXMAwQn29eHHU8jK6yA==
X-CSE-MsgGUID: ynE+ipZtT/+DT9kqWKFm8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13710985"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 01:36:21 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org
Subject: [PATCH v4 1/2] media: ipu-bridge: add INTC113C for the ISX031 sensor
Date: Wed,  2 Dec 2026 15:41:42 +0800
Message-ID: <20261202074143.3830501-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202074143.3830501-1-vunny.sodhi@intel.com>
References: <20261202074143.3830501-1-vunny.sodhi@intel.com>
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

