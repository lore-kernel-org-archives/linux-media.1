Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211726;
	b=FRm3cbVDYU5pMXC1FJoFHPjSIrrXL4xIU/bzZ/aMsQMGW5xstflfP/6yCbA8Usv7Riw2
	 LvNKgIkHF5dSIkqWu9ybxOoNu8DBfGlmZwGU36tzl/RJ21dKPo9jOdyW4+6sB0vIAD7O0
	 nXrP023sa+ew+u/fjiNyE91KhbWVg5cG7+M8BFBFekALHuD6x34gilOJGCcfpgPuFXrHs
	 lzH9kUSz3agUfPWb/VM8Lv7ZNRUENjG7UWKAFp7bCECYvCZeCXbx6n7CWtf7Ub1BX4YFp
	 xpcm1jvw7t1Hluj2y5fI17Z/f/cJZLINhuKVjgbi/ey3KFjLfygr9X2NFSn61FfKfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
	b=KHLf7eJbqeJtNl+sJPuxpHxlLPu5v/fqkZgZgq84GUHCEbTfvu3ZaGmPb5Qve+AIGJl3
	 vMvc1wfripGgniFSmVgcgMpMNn7HCXE9m46S5VaeuNA4bNsKvix556w3REZLXQj4cwxhJ
	 KIIk+zJu2oASJyneujtko5faDFaEySaigeSLfl7z4MrlmwAu6EMQxcQauP6wLUmgI8WNR
	 t2cKJtrmrJdXUoSrRGPdCkT5JvU8rzDAcUv1iyad/rWmzKzjfjVFhxpq02sZsf/C7TrFT
	 xCQ5z1PofomX7mmvTOkWHwa2jbDp+AmdFf8Dy2sSUzF+N2A3zjBX5d8cXHfkF2t1B2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="EVu/8k/7";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21968606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:42:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21968606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EVu/8k/7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211726; x=1827747726;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
  b=EVu/8k/7SLh7n6E9j1+q2u+Q66/CxKd8MpKy6gUt88k8YKQDSbp5CVKu
   tT3r0M0c35TBwWrQ9xPSJci9N9kWRKQ4dWBbXY9dk7kmQCEQgsy5uWWkk
   a/fXrjpzINeZ2R32GhmcqTKFBZRHPB3MPfF1+3H0sos6VPXvOMtKFkl1Y
   syiAZ4oIXmQmMSzBFtgiYZxMn+uaw3ypM3ParCZicjQzyjVBKcpECbDax
   LdSQASe5XbRlUBh/WeMF/IkgMbeb1sJU6iHGm0hVSf9eNloFJ7qmqxEHh
   vPiZCBwdNM3PVQyxfyiPOg+LVSJq4OIG32JxKqwnXRnW8hDuw84HNhxLJ
   Q==;
X-CSE-ConnectionGUID: eA/LvuFlQ3+M/CdgQHQblQ==
X-CSE-MsgGUID: rbrLW2UyTeCmUd+bl79IRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5095519"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5095519"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:42:06 -0800
X-CSE-ConnectionGUID: udbLySlVT5GxkdUcpBpXqg==
X-CSE-MsgGUID: 8KwLz1d/QqGXqC/1gkTp1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13605338"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 03:42:05 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 1/2] media: i2c: max9296a: fix video pipe status register offset
Date: Wed,  2 Dec 2026 17:47:28 +0800
Message-ID: <20261202094729.3847088-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202094729.3847088-1-vunny.sodhi@intel.com>
References: <20261202094729.3847088-1-vunny.sodhi@intel.com>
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

