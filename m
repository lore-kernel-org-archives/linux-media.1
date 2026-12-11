Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986511;
	b=dukQWqCx5teZKBydtLt5NusXg3WJbohREWtxUryZEv2UXiws7YUmB5p6luicp2S0L4uN
	 koKXn3NlAkN+2p4qq6khu8B2/ZBqPjZXoPxKPAg5duu/a+80o/yb/aZ/QPvYKGYgtML3c
	 JzptYQ6ppTMgQSy5Q/Ti8aYdCFmNuYRRo5B+6y0uXcrOGwfJ66IidtSPqg4WpIiTH8QRL
	 QU9A5/E6UfZLa3A3C1q1yw7fPtVPgEueAXeYq4eJRoK5n7YkRCZK4YR6/+jZUbAacMAdW
	 HPFtgmMNnD4gLD2ArfSb1EipYk2GV3YThFJnRGQ0pIgas/XXte0+YnoPGH10XBW+8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986511;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IhHau5gl/GtYbxY6FBC2j3jcdukHNZ9IcOdZMYAasN4=;
	b=yx7ufGNteRRFkY/ImyL0m0hA+7J6AsFT3xA/eLGYfgmVxQQzKaaH+Nhd+bUySEiU6k4J
	 /ArjiMUXynfnrvDLrzB6Y6ueE1tsi5W60FpQmfoy/FXME0LBHo1QDe2GGYx1Y/eXy8bHB
	 vGIQAsJFYi0GIap+OcAtPOFZHxpK+4Tanx8g9EDTaWDwsT0f0QMeP0C/RwDaq+69GIsle
	 T3oaC63Tz4uC0x9DYlpN/+cSv/XOerbdUmOIKFyK5NwrjaUp9SxAdu6pg0Mi84w9Eu+Cq
	 EdJGEuYvhhGaH1Bu6QjiCck2jgfwpy1PiTVfUyzYMZ19DhE/nWPYSZEMUyZuyjybqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lzQq5UVf;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43945606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 10:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43945606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lzQq5UVf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796986510; x=1828522510;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=IhHau5gl/GtYbxY6FBC2j3jcdukHNZ9IcOdZMYAasN4=;
  b=lzQq5UVfm8r1z8Dij0KtyF1lHfIP3fL1JVQyl4bG3DfjWBYxo+iweOfH
   iB0Ou6XaRIf0HVsDv8zfvoYKSnu6EQH6YXjgJFODLrTuJDvG2+/iVOASS
   C3ck0oUQGvq8MjnA/OopbLoUl1O6L5JNJASjGYEcZpUKm7rEe+2SJx2eu
   +Py21An6JPFviCz6Zw5z/1pafgT4PdmGEBOPrypcAYUPkzT5Ux5F6c5Av
   DqNhgjAjkt5Kt18JfsQaO5gtRPeAvlqEOujYwpCHDeX0cvsX5XCKAvbxs
   GIod8If83h85ONA4Y3kRptk3dV7fAorDFLseVN6p9cvC4qIq1Umv0s3ld
   A==;
X-CSE-ConnectionGUID: 8SZQBP7UTlSSxNOAd8UX3w==
X-CSE-MsgGUID: W8DvqLNPSCCc9bR87vMmdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6004011"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6004011"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:55:09 -0800
X-CSE-ConnectionGUID: n5GVs29sSC2M4qhPjEG1Dw==
X-CSE-MsgGUID: njON/7D4QXKWdlgwjfNTPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17487814"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.180])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 02:55:08 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 6820B12073A;
	Fri, 11 Dec 2026 12:55:03 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xby9e-00000001n9r-3led;
	Fri, 11 Dec 2026 12:47:10 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: Miguel Vadillo <miguel.vadillo@intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>
Subject: [PATCH 1/1] media: cvs: Drop IPU7 PCI ID table
Date: Fri, 11 Dec 2026 12:47:10 +0200
Message-ID: <20261211104710.427284-1-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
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

The IPU7 PCI IDs are now included in ipu6_pci_tbl so the local IPU7 PCI
IDs and the related table can be now removed. Remove the IPU7 PCI ID table
and the related code.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/i2c/cvs/core.c | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/drivers/media/i2c/cvs/core.c b/drivers/media/i2c/cvs/core.c
index dedd79d2dbd7..a7dda4352541 100644
--- a/drivers/media/i2c/cvs/core.c
+++ b/drivers/media/i2c/cvs/core.c
@@ -41,21 +41,6 @@
 #define ICVS_NVM_MIN_SIZE	SZ_4K
 #define ICVS_NVM_MAX_SIZE	SZ_4M
 
-#define PCI_DEVICE_ID_INTEL_IPU7		0x645d	/* MTL / LNL */
-#define PCI_DEVICE_ID_INTEL_IPU7P5		0xb05d	/* ARL / PTL */
-#define PCI_DEVICE_ID_INTEL_IPU8		0xd719	/* NVL */
-
-/*
- * IPU7 PCI device IDs not covered by ipu6_pci_tbl in ipu6-pci-table.h.
- * Once the IPU6 driver gains support for IPU7, this table can be dropped.
- */
-static const struct pci_device_id icvs_ipu7_tbl[] = {
-	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7) },
-	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU7P5) },
-	{ PCI_VDEVICE(INTEL, PCI_DEVICE_ID_INTEL_IPU8) },
-	{ }
-};
-
 static const struct acpi_gpio_params gpio_wake = { 0, 0, false };
 static const struct acpi_gpio_params gpio_rst  = { 1, 0, false };
 static const struct acpi_gpio_params gpio_req  = { 2, 0, false };
@@ -1117,9 +1102,6 @@ static int cvs_core_probe(struct device *dev, struct i2c_client *i2c)
 
 	/* Locate IPU device */
 	ipu = ipu_bridge_get_ipu6();
-	for (unsigned int i = 0; !ipu && icvs_ipu7_tbl[i].vendor; i++)
-		ipu = pci_get_device(icvs_ipu7_tbl[i].vendor,
-				     icvs_ipu7_tbl[i].device, NULL);
 	if (!ipu)
 		return -ENODEV;
 
-- 
2.47.3

