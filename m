Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220624;
	b=Ws+Ec37gkjcvO9NIq7iIkGE8EgLHelG1AUaDHvhGy1nDYPykNd0WnjYOTHXADjdOI4mS
	 +vetBf7kQGTQnaQFPQ/JKFEUuIjO6voneowUUYNO4/cE8d9FgiaGNec4A0UUJxHIWOxYD
	 0yuoaANsV/y1R0Osr87QvyrT4RB6ptDz5Qte+uxuAx2x0CrJvFfoS/CZhVuE6n6JoMcyn
	 NPGGSEgz+ClejHaYlnFJfPth2kmdk7HTOsnZ3cjv9+HWTn39OUQf/734/WYUYT7XKrP+1
	 cvNDbWUUI4nYf1UP0nZtsIDVxUMxRKkeCRdOU31RxGmvx13ohfYU1+IavijXaMLTwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=R2iQLpq5fctR38oy1GDGT4od/OPw5Q6AtO9Hq9TFv+M=;
	b=gdpE20P0Zyn7zxagzDaP+Djm6XaZAgqharfMfxTANeC5Bl95ZmfzfXGVESZOYk/tvgmF
	 vhCi3PCo3Ad/jA8xEPAe8my66fqSpm7E+6dBtZR1EyKTROItnYqnR+MlyUS9BkIP9PlDa
	 yPXlu3F5ZhoBznhbE2Di0a/ibpDghSONUYOecUAV2H/4Uoa4mpcQNdWmW/hJGRsGo9Krv
	 EOx4jllBApLkgPmDwMBA8QDzfPPdiAaNjNTOZQUnc2ZysPaAtpgqP5EtgQoafZw7jFmYt
	 PAHnXDEWPfH7ZYa3KkewW2BEDuSUbnOVOlRyw1EsjQ2BXv/rCEHk/JA+ildxjcNAkNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cTRzIjQc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7290B606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 14:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7290B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cTRzIjQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796220623; x=1827756623;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=R2iQLpq5fctR38oy1GDGT4od/OPw5Q6AtO9Hq9TFv+M=;
  b=cTRzIjQcrXWZaUptMAFS7SdRCfZ9Vzkf8g0tpVSbdP1hCG2zGPOAiKU+
   fAA34WTH/mXyAay8N3cqhHAtP23aCxJqIHS7KxmCn0Uou+JDa+1L2vShF
   Rfz72P/YCaxj1bfIZe3A45Gno409ERmNZpTMx0wE6vMB2oSaOe68TzZgO
   O8wwdsSEg15LeWx7R5L5Sd0Nnh8y6aWDuTb536DMkO8neQdqk9w6dg2+6
   7Y3abueTZuui+qRhwjjBwkePMJr56BblkcJj6TPOq+c3ows+5btfjKRqP
   oWuuuvC3cDPbC3ALbvHPfhld4clKr4o/+TBMpGKOd5IX4kUPRqv+RSzC9
   Q==;
X-CSE-ConnectionGUID: jwz8kJH1R6iN+J6RLM21IQ==
X-CSE-MsgGUID: neem6besQ7Kzuwq5y4D/Aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5042993"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5042993"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:10:20 -0800
X-CSE-ConnectionGUID: 6ixgPTJfSJSMcUk/dk/0Hw==
X-CSE-MsgGUID: kHOpSqI9TUuv8UBSCRjobw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14058136"
Received: from unknown (HELO localhost.png.intel.com) ([10.221.250.51])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:10:18 -0800
From: "Yew, Chang Ching" <chang.ching.yew@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	"Sapre, Sarang" <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8
Date: Thu,  3 Dec 2026 13:44:04 +0800
Message-ID: <20261203054404.688784-1-chang.ching.yew@intel.com>
X-Mailer: git-send-email 2.54.0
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

Set the CSI-2 port count to three for IPU7.5 and IPU8 instead of
four, so the driver registers only the available CSI-2 ports.

Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
---
 drivers/media/pci/intel/ipu6/ipu6.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6.c b/drivers/media/pci/intel/ipu6/ipu6.c
index 09e6d2a4e2a0..2e0b78fe6220 100644
--- a/drivers/media/pci/intel/ipu6/ipu6.c
+++ b/drivers/media/pci/intel/ipu6/ipu6.c
@@ -399,10 +399,13 @@ static void ipu6_internal_pdata_init(struct ipu6_device *isp)
 		isys_ipdata.csi2.nports = 4;
 	}
 
+	if (IS_IPU7P5(isp))
+		isys_ipdata.csi2.nports = 3;
+
 	if (IS_IPU8(isp)) {
 		isys_ipdata.csi2.gpreg = IPU8_IS_IO_CSI2_GPREGS_BASE;
 		isys_ipdata.csi2.gpreg_stride = IPU8_IS_IO_CSI2_GPREGS_STRIDE;
-		isys_ipdata.csi2.nports = 4;
+		isys_ipdata.csi2.nports = 3;
 	}
 }
 
-- 
2.54.0

