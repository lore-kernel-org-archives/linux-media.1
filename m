Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534985;
	b=AwboAoPcUJ4qRT+rTaukd+DFwiZQC/3SoR0erpMLnLD05DWcDvsK3O7UcobpPm+pgsq9
	 2bAFPWm68kXhjYoJSKTPoXu7EMaNAluiZu275pvonSeqiOSwZtSWHbSfcLpWDnYF6s1bo
	 4pGBihUozTL4qc9bFfRQ7BvG67smQAjWeG2CfZg8Scafbeaj6DfhAE8Vkt/bGjeBGvFUJ
	 PUd6buPMA+gRvumr/tT0A//3CswTGVuowXLhRtPWqtzEIPWYGJdGs+EtCigaWKg5uhF/N
	 F0Y/keVb++e9fwj/B7YpCEKcTN7VNUZQtTJVpoHbrVzXSMXijrLwJ3UUgLrQgiYeJOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534985;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2scjnKdWf3iODdP+DXUpSbsG1MqDMRIkVQaWgkVKbvg=;
	b=olvYgACaiwHF4wnKXw9Xft6Nkz1b549ZRXg3Mh6dSkMq4AOTl/0TUe6KCieH95uW1AzW
	 f9UCM+r+E/IUiKCU+tu+P/W9JGYubK7aYqaf+YahkCJ/4umLjaFRW6A8XeJKhrtefs2ui
	 cidHA8u7YpvQjYpwWmIS+QaZAt6vrc0R8cXcu61mTV3agmhvypuRx5cVnNEJR/F2Bq/75
	 cu49p3mg7ji9IXTuy90phFsYWQHKfzVFKlt+TwA/EKdj9ObG6WAhPn/QU3PCR/C0EXT3K
	 nsec8KPuYmNLGtGZKCC1oykJun4rZ5NiJvAlbqmPGFgBy3S9+wCWUwKHNqpUu5NDg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lWUMkb0y;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE05C606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 09:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE05C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lWUMkb0y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798534984; x=1830070984;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2scjnKdWf3iODdP+DXUpSbsG1MqDMRIkVQaWgkVKbvg=;
  b=lWUMkb0yP1Sv0pjWjgjGC2dNT9xajmCcATJtQDhwhkHSlwY7PYVJbvn+
   m4Nlc8ihbyQ+S8oKNvHEeQ0ZFFov8rfbURa0/TBsBglqvf6Wh6dEeJWQP
   DW9TsiPj5aOvzKc7gLqjkcm2uqlwF7xLNEcg5/XH4GIpA2Wd6a4jgyz/l
   T72tsecDBlIWfmXQ1XyOh5ZG4w1UxooYnolwZCa7hTMEO3oZNvFj1i6xO
   Fu9+mlVo7xUmhw9b/E0rjFbvA/fFa+pBM7VToopG3ioz98fcTJouC/Ppl
   O55pCjOkBfrQWtq9Zur7AoBCbBg8b2py16KIrwNH5sEiENlkMIRDHXbgS
   A==;
X-CSE-ConnectionGUID: W/MeWDPgS7ynXjuCJq0//Q==
X-CSE-MsgGUID: qSoVvvpvRxGuJE5/znNZAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7406598"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7406598"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:03:04 -0800
X-CSE-ConnectionGUID: tEDVB1k4TiunjGEjuZGpYw==
X-CSE-MsgGUID: bUx2yXNsTbehq2Nt+EfHqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20101504"
Received: from jimmy-x299-aorus-gaming-7.itwn.intel.com ([10.225.65.17])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 01:03:03 -0800
From: Jimmy Su <jimmy.su@intel.com>
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	jimmy.su@intel.com,
	serin.yeh@intel.com,
	vicamo@gmail.com,
	sarang.sapre@intel.com
Subject: [PATCH v2 1/2] media: ipu-bridge: extend upside-down matching with DSM module IDs
Date: Tue, 29 Dec 2026 17:01:14 +0800
Message-Id: <20261229090115.834970-2-jimmy.su@intel.com>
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

The existing upside-down sensor detection relies on sensor HID matching.
However, some platforms may use camera modules from multiple vendors.
While the sensor HID remains the same, camera modules from different
vendors may be mounted in different orientations.

Extend the upside-down matching mechanism to support ACPI _DSM module
identifiers. The driver retrieves the module ID from the sensor device
and applies a 180-degree rotation quirk when a matching module ID is
found.

This allows platform-specific rotation handling for camera modules that
cannot be distinguished by sensor HID alone.

Link: https://github.com/intel/ipu6-drivers/pull/445
Link: https://bugs.launchpad.net/bugs/2155837
Co-developed-by: Vicamo Yang <vicamo@gmail.com>
Signed-off-by: Vicamo Yang <vicamo@gmail.com>
Signed-off-by: Jimmy Su <jimmy.su@intel.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 134 ++++++++++++++++++++++-----
 1 file changed, 109 insertions(+), 25 deletions(-)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 2a38c4bd8c23..c1f9ed908e84 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -38,6 +38,15 @@
  */
 #define IVSC_DEV_NAME "intel_vsc"
 
+/*
+ * 822ace8f-2814-4174-a56b-5f029fe079ee
+ * This _DSM GUID returns a string from the sensor device, which acts as a
+ * module identifier.
+ */
+static const guid_t sensor_module_guid =
+	GUID_INIT(0x822ace8f, 0x2814, 0x4174,
+		  0xa5, 0x6b, 0x5f, 0x02, 0x9f, 0xe0, 0x79, 0xee);
+
 /*
  * Extend this array with ACPI Hardware IDs of devices known to be working
  * plus the number of link-frequencies expected by their drivers, along with
@@ -138,6 +147,51 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	IPU_SENSOR_CONFIG("XMCC0003", 1, 321468000),
 };
 
+/*
+ * Upside-down orientation can be determined by the Sensor HID or module ID.
+ * Camera modules from different vendors may be mounted in opposite
+ * orientations.
+ */
+enum upside_down_match_type {
+	UPSIDE_DOWN_MATCH_HID = 1,
+	UPSIDE_DOWN_MATCH_DSM,
+};
+
+struct upside_down_match_info {
+	enum upside_down_match_type type;
+	const char * const ids[2];
+};
+
+static struct upside_down_match_info ov02c10_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "OVTI02C1" },
+};
+
+static struct upside_down_match_info ov02e10_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "OVTI02E1" },
+};
+
+static struct upside_down_match_info ov08x40_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "OVTI08F4" },
+};
+
+static struct upside_down_match_info ov5693_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "OVTI5693", "INT33BE" },
+};
+
+static struct upside_down_match_info ov13858_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "OVTID858" },
+};
+
+static struct upside_down_match_info imx471_match = {
+	.type = UPSIDE_DOWN_MATCH_HID,
+	.ids = { "SONY471A" },
+};
+
 /*
  * DMI matches for laptops which have their sensor mounted upside-down
  * without reporting a rotation of 180° in neither the SSDB nor the _PLD.
@@ -148,70 +202,70 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 13 9340"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 13 9350"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 (Dell 14 Premium) DA14250"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 9440"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 16 9640"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 16 (Dell 16 Premium) DA16250"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell Pro 14 Premium PA14260"),
 		},
-		.driver_data = "OVTI08F4",
+		.driver_data = &ov08x40_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell 14 Premium DA14250"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Dell 16 Premium DA16250"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 16 DA16260"),
 		},
-		.driver_data = "OVTI08F4",
+		.driver_data = &ov08x40_match,
 	},
 	/*
 	 * The first four characters of DMI_BOARD_NAME identify the Lenovo
@@ -226,7 +280,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_BOARD_NAME, "21QA"),
 		},
-		.driver_data = "SONY471A",
+		.driver_data = &imx471_match,
 	},
 	{
 		/* Lenovo X9-14 */
@@ -234,7 +288,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_BOARD_NAME, "21QB"),
 		},
-		.driver_data = "SONY471A",
+		.driver_data = &imx471_match,
 	},
 	{
 		/* Lenovo X9-15 */
@@ -242,7 +296,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_BOARD_NAME, "21Q6"),
 		},
-		.driver_data = "SONY471A",
+		.driver_data = &imx471_match,
 	},
 	{
 		/* Lenovo X9-15 */
@@ -250,7 +304,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
 			DMI_MATCH(DMI_BOARD_NAME, "21Q7"),
 		},
-		.driver_data = "SONY471A",
+		.driver_data = &imx471_match,
 	},
 	{
 		.matches = {
@@ -258,7 +312,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME,
 					"Surface Pro for Business 11th Edition with Intel"),
 		},
-		.driver_data = "OVTID858",
+		.driver_data = &ov13858_match,
 	},
 	{
 		/* Samsung Galaxy Book5 Pro 360 */
@@ -266,7 +320,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "960QHA"),
 		},
-		.driver_data = "OVTI02E1",
+		.driver_data = &ov02e10_match,
 	},
 	{
 		/* Samsung Galaxy Book3 Ultra */
@@ -274,7 +328,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "960XFH"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		/* Samsung Galaxy Book3 Pro */
@@ -282,7 +336,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "960XFG"),
 		},
-		.driver_data = "OVTI02C1",
+		.driver_data = &ov02c10_match,
 	},
 	{
 		/* Microsoft Surface Pro 9, front sensor */
@@ -290,7 +344,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Surface Pro 9"),
 		},
-		.driver_data = "OVTI5693",
+		.driver_data = &ov5693_match,
 	},
 	{
 		/* Microsoft Surface Pro 9, rear sensor */
@@ -298,7 +352,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Surface Pro 9"),
 		},
-		.driver_data = "OVTID858",
+		.driver_data = &ov13858_match,
 	},
 	{
 		/* Microsoft Surface Pro 8, front sensor */
@@ -306,7 +360,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Surface Pro 8"),
 		},
-		.driver_data = "INT33BE",
+		.driver_data = &ov5693_match,
 	},
 	{
 		/* Microsoft Surface Pro 8, rear sensor */
@@ -314,7 +368,7 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Surface Pro 8"),
 		},
-		.driver_data = "OVTID858",
+		.driver_data = &ov13858_match,
 	},
 	{} /* Terminating entry */
 };
@@ -508,9 +562,39 @@ static u32 ipu_bridge_parse_rotation(struct acpi_device *adev,
 
 	/* A machine may have one entry per sensor, so check all matches. */
 	for (dmi_id = dmi_first_match(upside_down_sensor_dmi_ids); dmi_id;
-	     dmi_id = dmi_first_match(dmi_id + 1))
-		if (acpi_dev_hid_match(adev, dmi_id->driver_data))
-			return 180;
+	     dmi_id = dmi_first_match(dmi_id + 1)) {
+		const struct upside_down_match_info *match =
+			dmi_id->driver_data;
+		union acpi_object *obj;
+		size_t i;
+
+		switch (match->type) {
+		case UPSIDE_DOWN_MATCH_HID:
+			for (i = 0; i < ARRAY_SIZE(match->ids) && match->ids[i];
+			     i++)
+				if (acpi_dev_hid_match(adev, match->ids[i]))
+					return 180;
+			break;
+		case UPSIDE_DOWN_MATCH_DSM:
+			obj = acpi_evaluate_dsm_typed(adev->handle,
+						      &sensor_module_guid, 0x00,
+						      0x01, NULL,
+						      ACPI_TYPE_STRING);
+			if (!obj)
+				break;
+
+			for (i = 0; i < ARRAY_SIZE(match->ids) && match->ids[i];
+			     i++)
+				if (!strcmp(match->ids[i],
+					    obj->string.pointer)) {
+					ACPI_FREE(obj);
+					return 180;
+				}
+
+			ACPI_FREE(obj);
+			break;
+		}
+	}
 
 	switch (ssdb->degree) {
 	case IPU_SENSOR_ROTATION_NORMAL:
-- 
2.34.1

