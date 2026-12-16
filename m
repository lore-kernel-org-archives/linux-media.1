Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393863;
	b=fxm+QcrFVHxCZ6CUHYTY3Eb4ozqpAlES9OKwDKOUZ9BA3quqgDLkzz9n8CtX7B9prZoE
	 RIWPrTq2eLVk0sivr12Eh7/K8b4lvGomdOvoibcXdr5uwc5Eaq6pdykaaS+EIxIeHqNOw
	 YwNDVlZLY2bRxzVdRxwV9Ango1Vk86rBLNQ+od3LJ+N7HZv5rLZwyzwrpaymfs24/8igE
	 ctgTdjkqfcn7mtRCCuiPWOGCHntJRm26xpvdq13zQ+GCBfODwB9rJ207hw9Q7bw82SXbu
	 lDdwQhC2w7EAKH3KEnZWIsFwzCSlmqGJSLu5Z+E2NSyzVuZBgb74wfMhn6MxSwBxmHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PiFUO8v8Uv/ExoGWV0Q/ELjNl2PEACC5p3AgFriiNgY=;
	b=b7zcvNpqnNBgngJfVfihdxUe/1ij+hz1HE+x3GONX86kWgCQr61QAoI6TbRoYRugTAUm
	 3vIv2umIr34uGJsTJWfF/ZwYM9r8qOjuc21zPKsrboPqiOi4SCOp7dQZHVxc0dyJayPnA
	 YWUTbhQlkg7LMUhhAMLTjJK0vDUiOpPCuBVBO1HezgIWL0xJUsiz4oKjZHL0DMFRQolf3
	 hX/50/n6lri+7duCJhAPVK0t/8SZbEzO4MwfzRRV1TQ5KfRiXXzYiH1Pa1/6wHeNdCN6g
	 sRGT2Xdku3l/uXR45V8+FIgD3bsK4ct9ywtqSo98plkIDhQ2QMjcgz/H0PH4Uadl3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+DGNVq6;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6DE606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 04:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A+DGNVq6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797393864; x=1828929864;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=PiFUO8v8Uv/ExoGWV0Q/ELjNl2PEACC5p3AgFriiNgY=;
  b=A+DGNVq65wPrEGj2xwVu1i6+T/30oAjgyQaF7KakOrzFeGOF1ReK9MKA
   8DOgj/7aeqUYAg9+PJh1L+YcjqEcTkjI/W3nzQTZNxvbvH9GHuwO8MYb6
   PbhS9cnsSV3oiAe9gia6DawS3wUuLKHgJ/AvPcv/JzIUhOJucjSYSLaR/
   GNZHO3t2b8CFJghaWKAMntrizd8v/EruhE6x5CUqeuKDUpmneXFZ8AqH9
   4IMrpLZFVaZBpRU/BTEVyeuuou7y7yQ9pul0805h4SDVMqgW5KqYKD7l4
   2dj4rY4zXUrmyZprHALf2lpr+Gc2FKpPP2lavqmJOHodPgfIOaotPLidh
   A==;
X-CSE-ConnectionGUID: jMp0LSH/Rjm6YjztZAFhpw==
X-CSE-MsgGUID: j18/AItDREitRW4UKzs/sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6394178"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6394178"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:04:24 -0800
X-CSE-ConnectionGUID: s4ABZ9EjQWKUSVR7hIgGaA==
X-CSE-MsgGUID: Zi3FnjjFQcOYgPftCxG/fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19214525"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 20:04:13 -0800
From: vunny.sodhi@intel.com
To: demonsingur@gmail.com,
	dumitru.ceclan@analog.com,
	nuno.sa@analog.com
Cc: kris.pan@intel.com,
	linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	andriy.shevchenko@intel.com,
	chang.ching.yew@intel.com,
	ong.hock.yu@intel.com,
	vunny.sodhi@intel.com
Subject: [PATCH v2 1/2] media: i2c: max9296a: fix video pipe status register offset
Date: Wed, 16 Dec 2026 10:09:33 +0800
Message-ID: <20261216020934.3000866-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216020934.3000866-1-vunny.sodhi@intel.com>
References: <20261216020934.3000866-1-vunny.sodhi@intel.com>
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

MAX9296A_VPRBS(p) is indexed by the hardware pipe ID, like the other
per-pipe registers (e.g. MAX9296A_RX50(p)), but its base is 0x1fc, the
VPRBS register of pipe Y, instead of 0x1dc, the one of pipe X.

The data sheet "MAX9296A Dual GMSL2/GMSL1 to CSI-2 Deserializer"
(19-100424, Rev 0, 11/18), Appendix A "Register Map and Tables", lists
VPRBS at 0x1DC, 0x1FC, 0x21C and 0x23C in the VRX X, VRX Y, VRX Z and
VRX U tables of section "Register Map", and in section "Register
Details".

The MAX96714 only has video pipe Y (pipe_hw_ids = { 1 }). Its data
sheet "MAX96714/MAX96714F/MAX96714R Single GMSL2/GMSL1 to CSI-2
Deserializer" (19-101134, Rev 3, 10/25) lists VPRBS at 0x1FC in the
VRX Y table of section "Register Map", with PATGEN_CLK_SRC as bit 7 in
section "Register Details". The current base resolves it to 0x21C,
which that data sheet does not define.

As a result, max9296a_log_pipe_status() reports the VIDEO_LOCK bit of
the wrong pipe, and the test pattern generator clock source is
programmed in the wrong register. Use 0x1dc as the base.

Link: https://datasheet.lcsc.com/datasheet/pdf/02275ad672baf206e37e1fccbd8e4fbe.pdf
Link: https://www.analog.com/media/en/technical-documentation/data-sheets/max96714.pdf
Fixes: 64f76d5d9fd1 ("media: i2c: maxim-serdes: add MAX9296A driver")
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

