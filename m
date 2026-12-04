Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361042;
	b=yrteTQd+DrXf3VxHWLfO3+LQyDlkeHUXO+/6j+cQY4cfNgw94lCAOE5vPSFBOoCnB2qK
	 OT9Ngfd5WxcafxQ2pskI5DODg1X+XoCNUAtzCP0RXpcuZeZ22VMylK39zWy3tDrKnLubt
	 OhKpsHmz/qJA/Ewjt96vq9i531Kv54IzK9OWU9UjuYSRWquzBT14JhSH2tQuucuQb8/N4
	 BjI+OijI3K1zizcmHy7QFmkYULoRuBHur0sjwja5aJUX3Lb6LgS7aVxOtPbgeujpzISC2
	 S5bQrQfRniHdHotFdrJcBYgNb/6EysQ7QHVQpL1qoJQarhLSLmO6lzRqyLGNl6ME16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
	b=w9WDUTyqF6L+YCCDgTh5jFlEd7VjX9GlYxkqcHA95xDX818/9QG5sVVNNtD7jZFXF193
	 ztco95FjuNanNIL9woDXC3aNSegM4AJpC2lcd4gz+Vld1fbTte0BH5yWh/eaDFZiaTGN+
	 n9A0P3YiYK79OaU+rbqpso6ekzQ28ZsNne43YPrtfTJ2d7U8H8b02gGE6HMF+D8UIGH36
	 CZgYS1fIYrr4F1Vi803AqDMbBs3sFNm26CiE0+X9FBMutW7FxGqbGrXfWwQ3ubFLVtVD2
	 2h82Cr7D4T0rkWnE32IkpaQ8najTPhwVhwlbNuBpFBeq/iRF1oWG6RmXopoTYB1WnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n/DqUQdn";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7504606A332
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7504606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n/DqUQdn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796361042; x=1827897042;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0Li2yxmQZTSs8xy5abVLcw6JObC9D13nNdhhquVr3I8=;
  b=n/DqUQdnT5eDzRolCyRa4cGAEVs3Z/b0w7lHHnaWlq/RpW1cmyY5z428
   s/a2r1DDavL7VMK3ulqUmYN9TsrTHtElkWcTxYKtE7jhgx9V4NE9gIIjS
   YCLB7NrWoIm7qBYP6QHyybn225N3pkfXZLN1+YVdpwXKGOf2T6T9Yfzml
   J8RtzDWGJ4w7UOrap/B2PUJgT582lDMh4g2divdBCPxumlWQHAmF1wFRX
   3GIlwBH2iA2OMPwxjUelDb8rSBi5tC47gg3nMuBTE9jEYe8vy/NyZAlLF
   b9E0hOszi69L9QDXOko55sqPUYSvlF/O1NPdUqJtOaPFyqIMuNvyHJmy8
   Q==;
X-CSE-ConnectionGUID: Hck0USX4RxKf8w0xS1hMRg==
X-CSE-MsgGUID: DvHSkP5ySAaJRKNesI89Og==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5348105"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5348105"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:10:41 -0800
X-CSE-ConnectionGUID: kNoS618hRpKf7obRt3gLVQ==
X-CSE-MsgGUID: 73gKhgfjT4CCdkE/i7XrFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15961384"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa013.fm.intel.com with ESMTP; 03 Dec 2026 21:10:41 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org,
	dave.stevenson@raspberrypi.com
Subject: [PATCH v6 1/2] media: ipu-bridge: add INTC113C for the ISX031 sensor
Date: Fri,  4 Dec 2026 11:16:04 +0800
Message-ID: <20261204031605.1187181-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204031605.1187181-1-vunny.sodhi@intel.com>
References: <20261204031605.1187181-1-vunny.sodhi@intel.com>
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

