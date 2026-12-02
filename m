Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204180;
	b=ScvZ3JTcHdF1vAvt50XdOiPK93tYYFDeUkL6RNVOTio9MSWUEnRXR6/6K3lNRfCCAjRv
	 mEbxcJ3DAmKj9SUPCz7u9kye7+t7pxqf1M6Emg5HauWo/GaLN8T3T3/IEl6TQ/IvYPeUS
	 BoSCNrL8ZIfq7jJXM4X8K1NFJJgMjtfc/3girn7YKRmwg1qriBRzXJZ9Y0XTkYT6An36n
	 b/ouKulw+LxEu8fajR2jE/EAlMprd8z3Jg4OY/CgYSMMz7ZrDPGv0K3e3yVO9AOasR877
	 7/Df5sCGHq0ihjGmPRS2SgohwrlLv68n6XOPmFcdLv7KZqqcjgwfUDJzRYvxjdjlMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=H2CZ/Jvfe0k0Bnj0HVCFgaFt+QhTGMkJliuUmb85cr4=;
	b=lWq5ARvGLQCUhlbKzkuM8KavPg3SKimyX0cZwArER/sq4DfkULrYNE/8AN6rdw5UfeaW
	 KoI+xzyekKvotaFn2/iVfsGvzWuni1Y97p2KeubTrLADJp88ltbION1vjrN+URUEUwAmJ
	 3a2SgXykqqxb7IeLclON6isqGwOIR4EbZ09QTFQoinJSk9UEFcCPvQQg++GULYeCWQ0VD
	 kv2zF0ZqaRyR7ypqX0px1OePTkhXYJXZGAQ5rFhEOynQosqHxWni4T2RXCZrXBsDghJX1
	 XpLGCN/2FwLg689P/C0wA1gwVnanJCU/JxyeLkfnFevcs5eDSDzA9Cqo3o9YV4o6/Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJtUKMxh;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0CF606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E0CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJtUKMxh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796204180; x=1827740180;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=H2CZ/Jvfe0k0Bnj0HVCFgaFt+QhTGMkJliuUmb85cr4=;
  b=ZJtUKMxhUWsVkDt5ZDKPwW/QcQ3Y21MvwWI1dRbNy/LeoB3JdTWfXu1W
   nB8UbYWl8XkNH7ueEFNbjjniWrx2fSdG8c5n9HkuKfi+gXAwGjOZPrW3o
   DzzMXa/7zcw0+8hHdrb+nn1YbOdhUWTq7ZlOHC8zTnkerMsDwXutvRc1M
   fT6PsYHarfeLFbGEktXuiQkLvXwaAlMAAIIsnO+NHHAmnxOZXjB/tGAHR
   UW44dg8N+wqTG0vzaB+AIUTXhA9G0nfN7+6P8AzTO8uXu/8BH49//QEuw
   VpD+b5ZnhiIRad0nSM1FcvFcx31OfwwApZ25a1Ym4MhzXwfOHg8mklvV1
   A==;
X-CSE-ConnectionGUID: oQdchTpBRweatyzLe31hVw==
X-CSE-MsgGUID: lznM5z+NTxGknoh5E2F3FA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5112807"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5112807"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 01:36:19 -0800
X-CSE-ConnectionGUID: F6SCzSjqRNOgBWB1ATkIJA==
X-CSE-MsgGUID: nTKWkW4BTJuIZvNfGNIXHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13710970"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa002.fm.intel.com with ESMTP; 02 Dec 2026 01:36:19 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org
Subject: [PATCH v4 0/2] media: Add ISX031 sensor support
Date: Wed,  2 Dec 2026 15:41:41 +0800
Message-ID: <20261202074143.3830501-1-vunny.sodhi@intel.com>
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

Changes since v3:
- Add the driver to MAINTAINERS.
- Get and validate the 24-MHz sensor input clock.
- Reset and power up the sensor explicitly during probe, with cleanup on
  failure.
- Disable external frame-sync property handling.

Kris Pan (1):
  media: ipu-bridge: add INTC113C for the ISX031 sensor

Yew, Chang Ching (1):
  media: i2c: add isx031 sensor driver

 MAINTAINERS                          |    7 +
 drivers/media/i2c/Kconfig            |   11 +
 drivers/media/i2c/Makefile           |    1 +
 drivers/media/i2c/isx031.c           | 1052 ++++++++++++++++++++++++++
 drivers/media/pci/intel/ipu-bridge.c |    2 +
 5 files changed, 1073 insertions(+)
 create mode 100644 drivers/media/i2c/isx031.c

-- 
2.43.0

