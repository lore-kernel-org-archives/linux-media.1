Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211394;
	b=EbzVUNUQl0lX9kPnA3ibqZLdR6+Lu6nLiXhQ/1knFgt7Zy7HGNmawTcAoUG7xNN1dgSa
	 ZRkfAaimcOppCo2z1BLzCBhOhEl6FOXljQl3YvndjqURaS6ZvygG6LpnHcwdfkerFiMTJ
	 U9QZr5pAWeqqlGmifh3AHlq5m3RdgmDq2tOmKJ2fdC9A3IPplHCKve3C+NhZh126PX61q
	 q3N4EMEOIWT9OF27H0gUL/qRRzpx+pzmsqniG+z+m6Nis7bVX4KQRUp4YTCxlcZbMwQ5+
	 fQuBk4ZhzNJnluBg2UO/qYK3pKYLGbsus/Fh9+cKnRBnfOYeYZ5O0VM/n4eaDzQ2diA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
	b=BfJNqLe+Vb3gHJIzAV5Ao84Apxjg1Vq4Y3mcC+v+B1ggT+q+B9UABczP4ee2lZfdVzdt
	 btTYicPdrIU9VL0Z8P9AMo3HYdrBAlEnEHhekJwW4MpmLbG08xFfeaykdJSzvwxyGDFsK
	 N+P6GFlIOA9/fDrA5mdYzsZq8gfEUDmIYNdjkcKh33uJTRFOM80FKr2RvfflynajDrduL
	 LGm7u61ZtDD3C+7PaJoDfoNTZz2+aLpWb9Nz5dxphek9iAVSIq4NaMnVKJpxiGir+PAIb
	 27cT4qK4MXiDQaKZ1VMuizpJjlzMkVWQ0QpFFD+ruP8lDA5084dP1PHtoIPHEc/yNjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYgOftNZ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37074606A33B;
	Wed,  2 Dec 2026 11:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37074606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IYgOftNZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211394; x=1827747394;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
  b=IYgOftNZUE4t9ufZXprqIHzePukITxW8TTJZYvmwCtRhiMHVqPPT4w3g
   oRchxnTFe7Bjhl/6G3vFJuzeion/60s3gqHuABeZGgas+AIJbnxu+3k7n
   jseG2koH0lUmElBe8ziy0n9EdvTkTtY9dS5Xzsd47ReKHUwplnd8B1B+J
   qq4oAsfrpnQHCLPuIg1cVPdiAAAPzl4QMj+a7wbMJytcxT7tAFgsP55ih
   wuYITGjhwe/QaEZW3kZgVc6s066N24wBXsTVrnr/28B6tWJgOGjX6aPcQ
   eOR671azKJ3uSbj/ijqpCJbKDBxWvFMXDJPlOBPnDHVVaIMxegLX80j0z
   A==;
X-CSE-ConnectionGUID: l1vp/70kTpGowml2NmrPZQ==
X-CSE-MsgGUID: pUPz9p5WQSGSQhtfBkg7dg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5171580"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5171580"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:36:34 -0800
X-CSE-ConnectionGUID: rWjUcTzhRdu76tD8V1xoJQ==
X-CSE-MsgGUID: LrEG68J4TPyRaqtVESuchQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13868252"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 03:36:32 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cosmin Tanislav <cosmin.tanislav@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 1/2] media: i2c: max9296a: fix video pipe status register offset
Date: Wed,  2 Dec 2026 17:41:56 +0800
Message-ID: <20261202094157.3843305-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202094157.3843305-1-vunny.sodhi@intel.com>
References: <20261202094157.3843305-1-vunny.sodhi@intel.com>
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

