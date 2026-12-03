Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282661;
	b=3FBt78vhPWKguWOy+Tw0TAwzJl59eFhMWEGCeuCM8lreFDDlUVzz4qNasguNmiVjzyfF
	 kNhJPBxqpxS/IX1rrSKlSUfhtcUW3erKqj7qG7KG0opFwJtea+0kv/2CM87U7Urk4G4XA
	 yznL7Q3iG3pBc6Ba+mW0deFBIrTF+TYHZIrHWa2lfK8BXs2K1gm+ei6jrEdUCYT6RZQgi
	 c5PRQENxJ9szBzzEer7EzfXtBnA3DjQ6DKbO/hvBDC6ALqhmL+BiYIe2Yf9jI4RfQpNnJ
	 51V2i79qgymnZuvP8ISnRgBMct6US54hBdVReK4Dp0MAcsffYzeTEvtz2hMEpc2vMgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282661;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=n075j0vVBJ0wlRoQq9096XCe8+mqfZi+somnPzvdD8w=;
	b=fNM6DGmvusl5CYWA+INyuz16G6yV6cTkCXxIZEWPIEy1FmYS8FdvbqQaXbkH3UdhtTo0
	 nCRJXJY1qKT4vcVzLVsQzsrStis722lG2p8dyzpZYWHc0TKlzZTnB42ko6hWdRH39oYOS
	 tzpVj4VjjT9K66IB9gtnbgGQrMcmuBqztw7C0X/LayHs4B1ptHoASqaIIyCg51u1h/ATW
	 KcCrpXFwM0W81E7K3rZVY6J4NWB7iy82qW+zkp3YaL/J3gVQ48wnw14N+8C2M/vyG4aRr
	 Ea1JgYvs52cFR3M5J9VVUhyqpCkYsCkKqfXWlECNS/KyN9j9i1KNho4NtRUqz0W3JJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="er/xBNlY";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D3F606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 07:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D3F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=er/xBNlY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796282661; x=1827818661;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=n075j0vVBJ0wlRoQq9096XCe8+mqfZi+somnPzvdD8w=;
  b=er/xBNlYIWum7AQTdiJyUYeNX0dymy/RjSDREyrr8rYDU16VFFbufkRz
   lzzUUD1p0RDJ8msCNTx89mI7Jk5l6+QPmtHc1jYSvh/lEkWJPUY4KA5Z+
   Nrcadhax9sja47mvphobO5TEemE8pV7Z4FqWPdI+/bB8u0Jal+rr2TJa+
   ov6CcOYCnYbHQPTV9JNnUU1jn0ALnmmH9ic3K4Gk8YACxju0BbqO7YFqW
   aaXNn7uKBY5woqPTQvuidh48qV/FMRQPlaocobXRGyUwnTa3JSlVoDR/F
   FrmMUZnG6lGKYVRLj1zuHhkM7x8KFHlBFDKpiOp6q0H1VvoQlOJ3agCZn
   g==;
X-CSE-ConnectionGUID: 0XncPNw1R6OPaWf/vu3hQQ==
X-CSE-MsgGUID: kGh+tRdrSkqThkBb/YXu0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5137709"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5137709"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:24:21 -0800
X-CSE-ConnectionGUID: ResiEBF3Rk+Kg4xe2nZIsg==
X-CSE-MsgGUID: H8QgvqCgRHC3yK6wQzV93A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14134624"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 23:24:19 -0800
From: vunny.sodhi@intel.com
To: sakari.ailus@linux.intel.com
Cc: linux-media@vger.kernel.org,
	dave.stevenson@raspberrypi.com
Subject: [PATCH v5 0/2] media: Add ISX031 sensor support
Date: Thu,  3 Dec 2026 13:29:42 +0800
Message-ID: <20261203052944.1059314-1-vunny.sodhi@intel.com>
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

Changes since v4:
- Replace fixed crop register tables with crop-register programming.
- Remove the remaining external frame-sync code.
- Simplify the sensor driver in response to review comments.

Changes since v3:
- Get and validate the 24-MHz sensor input clock.
- Reset and power up the sensor explicitly during probe, with cleanup on
  failure.
- Disable external frame-sync property handling.

Changes since v2:
- Add ISX031 to the media sensor MAINTAINERS file pattern.
- Simplify mode selection for the supported 4-lane, 30-fps configuration.
- Read the OTP type-name register as little-endian 16-bit data and mask it.
- Update exposure handling and co-development/review trailers.

Changes since v1:
- Update the sensor driver, including OTP register access, exposure
  limits and mode state handling.
- Update the sensor driver attribution and review trailers.

Kris Pan (1):
  media: ipu-bridge: add INTC113C for the ISX031 sensor

Yew, Chang Ching (1):
  media: i2c: add isx031 sensor driver

 MAINTAINERS                          |   7 +
 drivers/media/i2c/Kconfig            |  11 +
 drivers/media/i2c/Makefile           |   1 +
 drivers/media/i2c/isx031.c           | 953 +++++++++++++++++++++++++++
 drivers/media/pci/intel/ipu-bridge.c |   2 +
 5 files changed, 974 insertions(+)
 create mode 100644 drivers/media/i2c/isx031.c

-- 
2.43.0

