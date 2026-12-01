Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117702;
	b=oE16O9pGJH4pWowFpCj7YutIkjwC0Vgx54B73awZv+Z7LQjSD/Cmr3XBeMhZyhRK0IyB
	 zgjH1N5pBwUBfPkJrpwpZpQHclUt6b3VulTXM6K6xDoF+YHJD9lOgmLa3AycVKg4bMP+L
	 +TQigxMgg4BmxAQ2bCmsMz444jesGCgxwLqNtWf96shjCzZz8DxZZBkC2BkXLA7NmKCXv
	 1Bh14m/0sBRTSntnYJlO+MXOXjZfMW0aaQW7wIwM6HCGOBz2qA8RwaqJUKXE3985JuSP+
	 au01jym13AyIxoMk8v+Q7QEkiqQPwkBB1RgAK0k/+orcBBvInZOa7Pe6/XyGV29eTaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117702;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l4/2GiIIQAeP4Tul2e51vCo/IF8x+sOSoX5wntZGJv0=;
	b=TAtH4/oIAtgvL2KcTp1+ANdxdl1FvN1XtRpY8uPAAxRI+eKDi6r8LlScLeREN67N/g//
	 d5l7oaLAgLbgoQWscSs7T2CFFq5nZwJb6YZbeeOjus9U4rPTlpGZPiFsMlQdJWYiC1czu
	 miOLPXtn7Gp6pCNXUynUBYLHVbsGgJBe1VuiX0wfkCvgOGo1zvAPQkC3lXYVm4qiyFNbv
	 8J+9GKno5RaW2Mmj6iPftvOfmjEms9eKayejkcCA6iNlUd7duJf4Y5cfHZXJl4RrOdWJ3
	 TQOftRTlDubatT3RQxVSJWWwGYGduoEftwoLuRRRioEGOsQjryHxSt1bfv/y/R2MAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W/owH/Iz";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9484606A33B
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 09:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9484606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/owH/Iz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796117701; x=1827653701;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=l4/2GiIIQAeP4Tul2e51vCo/IF8x+sOSoX5wntZGJv0=;
  b=W/owH/IzBxqLuYvtAef3a1hv91E4Nqw7QXDThia/7AtdMAv957B0Ogn9
   liwqjxmG1tAkvLgtvspHRMhlwBO6EcbqRLHGVI04IlW9V/pWO6IVurlfm
   yXwsxIME1h5nZDfElhYWM4xtL4d8TreTXsMlH8PhFIZp1EqiahF83ng1X
   flX00sy6RbMXZA/Cn+rYrsfzaf11dNifTADvnz2LBGWgmPB1xszFxzfSP
   hSnT/q9gwbDgvebCSoKPd5/kI2+dW+ifmIS7HiCsgTZDMMiuzCih9FacG
   ZCkiagKzbdvx7njxBquslTL5T3uyyyDpVPi+b2DhhU+LGH4+9GBHniEk+
   g==;
X-CSE-ConnectionGUID: u1W2AwQkRfmHVPn0NKEA9w==
X-CSE-MsgGUID: pE0qhEjES6CAiXgBtbkZBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4992455"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4992455"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 01:35:00 -0800
X-CSE-ConnectionGUID: fMHj4ooZR9aEokDIs8Ix5g==
X-CSE-MsgGUID: zvv7sJr3Rb2p1IvcpkVY5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13499284"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa008.fm.intel.com with ESMTP; 01 Dec 2026 01:34:58 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	vunny.sodhi@intel.com,
	kris.pan@intel.com,
	chang.ching.yew@intel.com
Subject: [PATCH v3 1/1] media: v4l2-subdev: match secondary fwnode in 1-to-1 pad lookup
Date: Tue,  1 Dec 2026 15:40:24 +0800
Message-ID: <20261201074024.2853606-1-vunny.sodhi@intel.com>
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

From: Khai Wen Ng <khai.wen.ng@intel.com>

v4l2_subdev_get_fwnode_pad_1_to_1() only matches the endpoint's
port-parent fwnode against the subdev device's primary fwnode. When the
subdev's fwnode has a secondary fwnode (e.g. a software node attached to
an ACPI device), the port parent may be that secondary node and the
lookup fails with -ENXIO.

Also match the port-parent fwnode against sd->fwnode->secondary, with
NULL checks before dereferencing.

Signed-off-by: Khai Wen Ng <khai.wen.ng@intel.com>
Co-developed-by: Yew, Chang Ching <chang.ching.yew@intel.com>
Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
Co-developed-by: Sodhi, Vunny <vunny.sodhi@intel.com>
Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index ca77aebcd8fe..d914f6df96e2 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -1317,6 +1317,10 @@ int v4l2_subdev_get_fwnode_pad_1_to_1(struct media_entity *entity,
 	if (device_match_fwnode(sd->dev, fwnode))
 		return endpoint->port;
 
+	if (sd->fwnode && sd->fwnode->secondary &&
+	    sd->fwnode->secondary == fwnode)
+		return endpoint->port;
+
 	return -ENXIO;
 }
 EXPORT_SYMBOL_GPL(v4l2_subdev_get_fwnode_pad_1_to_1);
-- 
2.43.0

