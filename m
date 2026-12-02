Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183566;
	b=TuwbbJG0pBuz3Sm0H65lE667QUuyP2Q/A6OMtcOQYZfTbJ13j2UIBs0q0ZxzaP55kTo8
	 d1PY2tc4o/p/ErKnVPuXtaf9DZbsYUAI7TxMQvZ8HwUy9eNnY84RdEkPuC3SpzGi0hF7p
	 YVLLYKPu9yaf2JGe2yHQHCyix8y65GgONneuf5KWRvezA3aod7cLCzE29ar9tpIW/M+dE
	 JUASn0vgUQIxs+B8DXuNPdKZe0ziCeltp0kzsY+3N8K/ZU0lyuV+wI3C71GzNqxe2d3JS
	 bK/Bw7F23s/RYXYyiEW5QI2gq5WPJsqVkZ1hV99GRiurZApcIx2M+T5dizCzo8cioMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
	b=3Ft1aRghLwy7wnHzVC1Wj8hJaOrmZFv+8D9txAKe4bu/4I3z5Y/26ikOGNnGguh1+gvo
	 RBS8ExrizlbXlXDAlek8dcAsNwLAoX+1EStPaGQaWGxUTPNsPKdo0zjUfeplQmy1YbnyP
	 QwV/aMQZL6Za5sWFkE48acrlSwBmbAtzdu+gWEkoODhbp3JhSpKQVdmMHR7PIi+H7SFCn
	 V4jyikW+CT8QkI11irYtARyjoa/JmI0DBwHldHxkkIV8zuXn8RU+iWEsrG/JdW5WyjOf4
	 3tW2fYDX4D48KoE6HMD0mCO0h8UPZPOrB6pKmgPx1/hJwIkQpWvwoR/wubLhZXOt7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gs2gmh8a;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E2A606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 03:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gs2gmh8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183566; x=1827719566;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SGC5owBEUsM2HwaUrKETv3x7eEHs6d0vU/xyd6YNJMU=;
  b=Gs2gmh8ajEhrdnTkPQ/79I5shot/B6sfbWeMWnRl1Gi27zbOyOLd88Bw
   O2iX/8/DJ0DjicPQVtvDGyu7d8IMWOH9B9O83rZSKAJ3RjNiv8+xqlTzo
   YB3YmOHUNSiCgUEuH6eV/+24UQdDS2XbVXLo8lz4LlJjSkWNrFR9nQvJY
   sDuSt9CBTK7tL+Q1WsUPPFTObad/29VWKq15eaWbaY5vvR9+SDTlP+RU3
   RLnQu5ZD67o1unLSN+UKyoCm4BuiwAqGXKq7okP4wWAOcbPRRKG/7iQdM
   Q+C8scysSoJFwcciyQna5noibEHrrepOR740vkySo4OFjKhhwfcxQaEHS
   Q==;
X-CSE-ConnectionGUID: 1SlXqOzOTc+JHM7G+3tfmg==
X-CSE-MsgGUID: T8LdcQq0Q+Ks84KP1GpFxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974368"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4974368"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:52:42 -0800
X-CSE-ConnectionGUID: PWb0l3yjS5m0pJuqemEkgQ==
X-CSE-MsgGUID: HyswB8wORQ6sE8RaXv1/7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13910285"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 19:52:41 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [PATCH 1/2] media: i2c: max9296a: fix video pipe status register offset
Date: Wed,  2 Dec 2026 09:58:04 +0800
Message-ID: <20261202015806.3283319-2-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202015806.3283319-1-vunny.sodhi@intel.com>
References: <20261202015806.3283319-1-vunny.sodhi@intel.com>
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

