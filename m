Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534989;
	b=PO9T7vNYU1ach0pV6RpA9rQbq+6K4aVwWagThMs8jWg9uZgjKu2F3qZkY0YvZYpoyRtP
	 MWQECUtjKeihN618EG01rzDj21NWvfKof+FC7cGbyosOXnn3oY+IGnErmVWtOG1tmCmGh
	 TJxOxRWJqG0TlVkPGJynsjZSLxFeOcCtn2yS5WtG5zsGZCpbAXrvP/qyNmVLeFETeJuRg
	 bTwa9nqsjIcl6mICR5fu4cMX0UwP++uxVHhGtk/xDRvIHgFpvehhGRGoSRSTYSYiWach8
	 5wFp1iNvL9yHHzD95qB5sst6Gvp/e0OwgdhkbHbRN2/K6TJ2FgPHC2OHSpLT3lhgwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534989;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xi+7BpUHt4ZevcYGlUGlN77RSwjU2AC059q9wRz9bNs=;
	b=oqXOWbPMIb7WGm1kTYOgL3dvAfiOICvBK62bNk9IF+POU86MWeC+FWwXW2ngpPlga16g
	 U2RPchU/D1bBoxsFEF6BXXI134kna9QC1tWRwozCShWaTyVM03GxzxbryKOA1H8tl7MG2
	 0ibM+zc/qQlxqTzLkSidihpdcn2RuzlGcgEmHaOARUPt6/jGV/8HZyO3kOWBhSvm5f9qH
	 /oEo10MwDQ7BjIa/ffHfsG4l9Fwz2sHyhlqeSjceAQLuCjugVWCOjjmjymOVI1fAWZHqA
	 r3r1px5msFEAMbhlBtAZidocar8YdGsF57v3FRVMS3FMlp+lz8V72s2uiREWUCMYeWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iL0mC8ob;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6361F606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6361F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iL0mC8ob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798534989; x=1830070989;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xi+7BpUHt4ZevcYGlUGlN77RSwjU2AC059q9wRz9bNs=;
  b=iL0mC8ob8xhPvLs7hmfm33TKI3LPQJk60qB6wX66+2P91ULFGiUwHMAi
   VWEPc2YJzzbQYo5e30tnqk1DeV0Gd31WrIry0G039IC/LJA0pLgCWjSst
   oz2tUL4DgWEXr+mqaq38CwxS6pNqo0aguMSMHdC6nQx08JH4JZd1wDRiZ
   rQnL+Ije3NU3cz1CmW8KVibEKpGo/Bh1yL0nQckQCCHylJDb0fO2TO8uH
   yqaCRnKeaOEcAi68Svy9RK2jKyVeTCLPrDozXb1F3NmhcjEFePLDOoiF9
   wICXnbbQwspFnF72ugeKxJUHxTkKG1vprQfIgFXpk3ZxdrRGJKLjYJ9J0
   A==;
X-CSE-ConnectionGUID: M1rQgry0Q5+CepSUeMsa+g==
X-CSE-MsgGUID: GVIRdkyWTRSkoTpLwQQloQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7406601"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7406601"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:03:09 -0800
X-CSE-ConnectionGUID: 02RSRlggSyq6TEFxmn3ebA==
X-CSE-MsgGUID: bI6FG3uARV2ceZZDNNjs6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20101515"
Received: from jimmy-x299-aorus-gaming-7.itwn.intel.com ([10.225.65.17])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 01:03:08 -0800
From: Jimmy Su <jimmy.su@intel.com>
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	jimmy.su@intel.com,
	serin.yeh@intel.com,
	vicamo@gmail.com,
	sarang.sapre@intel.com
Subject: [PATCH v2 2/2] media: ipu-bridge: add upside-down quirks for Dell PA14260 & DA14260
Date: Tue, 29 Dec 2026 17:01:15 +0800
Message-Id: <20261229090115.834970-3-jimmy.su@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229090115.834970-1-jimmy.su@intel.com>
References: <20261229090115.834970-1-jimmy.su@intel.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add rotation quirks for two Dell platforms:

- XPS 14 DA14260, which uses an OV08X40 sensor and can be identified
  through its sensor HID.
- Dell Pro 14 Premium PA14260, which may use camera modules sharing
  the same sensor HID as other systems but requiring a different
  orientation. Match these modules using ACPI DSM module identifiers
  and apply a 180-degree rotation override when a matching module is
  detected.

Co-developed-by: Vicamo Yang <vicamo@gmail.com>
Signed-off-by: Vicamo Yang <vicamo@gmail.com>
Signed-off-by: Jimmy Su <jimmy.su@intel.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index c1f9ed908e84..25e4939a98d1 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -192,6 +192,11 @@ static struct upside_down_match_info imx471_match = {
 	.ids = { "SONY471A" },
 };
 
+static struct upside_down_match_info pa14260_match = {
+	.type = UPSIDE_DOWN_MATCH_DSM,
+	.ids = { "CJFOE90_B", "BBG809N3A_B" },
+};
+
 /*
  * DMI matches for laptops which have their sensor mounted upside-down
  * without reporting a rotation of 180° in neither the SSDB nor the _PLD.
@@ -225,6 +230,13 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 		},
 		.driver_data = &ov02c10_match,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 DA14260"),
+		},
+		.driver_data = &ov08x40_match,
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
@@ -244,7 +256,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell Pro 14 Premium PA14260"),
 		},
-		.driver_data = &ov08x40_match,
+		.driver_data = &pa14260_match,
 	},
 	{
 		.matches = {
-- 
2.34.1

