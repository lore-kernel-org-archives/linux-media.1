Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362030;
	b=3NQOc1GjK8dOe6D0eeEmZsxYl8DkP6JEJ9rI7zNjUHxASk1IlJAZ69wtv9OH0VYzi3IM
	 AbM6JtMFX/PsuA/+YunlkN8dNTEC7apX2aJGWd4FJ9QxUHdIyH62AxIhtwK3EOEovCSHP
	 B40xVJ8v9JodIsfi2qzn5Ho+IrjjoOR8pcgD1Hsyu4fEvwT9cVaX4D5d9Q1y7N46KAHFJ
	 n0LU50htE4XdqDkPsqIiaMe+tlbTfGKkLf2r8V6HtLI+mWufrdAfCgApJU0g0N7co28L5
	 DSqeNM/2UzQyHImtlc3QZKxIYcvVfx0MmEz0faBsx3FctndonrpqkVqgiRSErR0iX+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
	b=BuMkne1mgZsCcCjCHOb2wOlLSf0zmzbuVqek75n3a3tAXB5pJtjD9tDDGmtaQyYfNlog
	 mOyW0FCx7WdcleyuQGh1MmWmuKY52nr13WfDdE3dx/bSlpnLAFXaSuaYg/Spq+GyG94tW
	 pi+HcZBHZT32PlR+4gBrLKVMj46sLJeOQ49/fpdP7uffViN8Jj2uvN/RBp1k2NvlsLY03
	 Jwq06wGjboS7DtJU0ERbH1Tul/xAUA5NlBpuVzHyWPj1HykrAKRQBLLXMrsG8DzycTB3S
	 ikSw+O5ROnuvpfBVEeXOgP1f3A+dcIt5ZE+qw9VDyghAwigpaixHzIE85ibIz1OspoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cx17S1to;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29738606A333
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29738606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cx17S1to
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362031; x=1827898031;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
  b=cx17S1to2QFk+2xAf20wSIgvhV747QjQp7P48bvnpxe7Dy1BwcoF9yE+
   tVCB11TZJwFarOCuOTXMBvJKiNNjBoJ+Ncm9hSA85XViaoxximOLan2iq
   957CorzjJiFinT+JxbbvULkIPa8ni2Fg67xzCyda5T4kuKjc/CWvQ6/kp
   IX9rda+QgX/INAK2jFoMaTzKC32DfsNtGR71iVH7VGX4q2VV+p8Om9DKH
   9pJN+2dBBezhJWi3s1LnkzH4t71w8eNewa0PCad10IMyZA4w+htcVyGi3
   9yb/ec7ujGKVrHCx8YYq61vi7slQ1roK9C5m5m5yZlE5bQHXW8t4U8xAs
   Q==;
X-CSE-ConnectionGUID: Njr808j7QEC4RLHc7ZmqNA==
X-CSE-MsgGUID: enl9EeG5QMCSCQ1B18EYEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5347629"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5347629"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:25:28 -0800
X-CSE-ConnectionGUID: WRjdRSAtTzCd/2LHtVJtGQ==
X-CSE-MsgGUID: CtDdO72OQNmIkNyAOacKKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14278790"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 21:25:26 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 1/2] media: i2c: max9296a: fix video pipe status register offset
Date: Fri,  4 Dec 2026 11:30:49 +0800
Message-ID: <20261204033050.1188750-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204033050.1188750-1-vunny.sodhi@intel.com>
References: <20261204033050.1188750-1-vunny.sodhi@intel.com>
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

Correct the VPRBS base address used for pipe 0 status reads.

The MAX9296A datasheet specifies 0x1DC as the base address for pipe 0's
video pipe status registers. The register blocks are spaced 0x20 bytes
apart, so pipe 1's base address is 0x1FC. Using 0x1FC for pipe 0 reads
the wrong pipe.

Signed-off-by: Khai Wen Ng <khai.wen.ng@intel.com>
Reviewed-by: Kris Pan <kris.pan@intel.com>
Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
---
 drivers/media/i2c/maxim-serdes/max9296a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/maxim-serdes/max9296a.c b/drivers/media/i2c/maxim-serdes/max9296a.c
index abc2a0f03a8c..081f7ca2ec65 100644
--- a/drivers/media/i2c/maxim-serdes/max9296a.c
+++ b/drivers/media/i2c/maxim-serdes/max9296a.c
@@ -65,7 +65,7 @@
 #define MAX9296A_VIDEO_PIPE_SEL_STREAM(p)	(GENMASK(1, 0) << ((p) * 3))
 #define MAX9296A_VIDEO_PIPE_SEL_LINK(p)		BIT(2 + (p) * 3)
 
-#define MAX9296A_VPRBS(p)			(0x1fc + (p) * 0x20)
+#define MAX9296A_VPRBS(p)			(0x1dc + (p) * 0x20)
 #define MAX9296A_VPRBS_VIDEO_LOCK		BIT(0)
 #define MAX9296A_VPRBS_PATGEN_CLK_SRC		BIT(7)
 #define MAX9296A_VPRBS_PATGEN_CLK_SRC_150MHZ	0b0
-- 
2.43.0

