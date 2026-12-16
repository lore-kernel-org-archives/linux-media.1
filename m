Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393854;
	b=wjM7M4fk0pOk2tPyyLI4ISO2jcgJAeyPKbiPNArKInsEOBEOCcQlco/Rdy8/AYqrRtMu
	 NA3pbOO5xtQg+Of+Wqwa5LuopgNit8Lpa2oSxmpmvX7KyszO7IWaVMxdkSfNlZGtKbv4y
	 zHOnDG+BgLf4HsIJE5ywvpAIaDBLCetv5Xn6tOIWsmQg8PHTMTnLP0k4fNKFOTRtTcQJD
	 H7eTRGCtusA47OmTekmMK2QlvEKNfJCEleo9eScwM3XOCR8vv9o66WJ6xhQFQN4QztrBX
	 4wr8Z067YjSbXuXJ+llBGH/wgJWyGERFsGDqxIpq6sv2h36PkDguyEj4WluNpVa5HYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1HR/K1Mx4af8P1fZecKnprL5oRnlHJb4FtjKujle83o=;
	b=0ta/cEzqGHzbPCZINdtNNzAJiEvOoFz3HQYVwrC0GF3iv1gG4yLYupKIRwIC/6Kt0fSR
	 m4hWCj/oqd57VXexprHwHvMC0DoG3xfB4OakvrC/Qv1RrF9rKjObneqbTUjts1FzFqUxW
	 8SkxP6Zmi2FkSzNNxrfG+qluju0F9fHCYfAFapW5qoFMSv08wwTSbnIBT85lmkPNAfcmo
	 Uo9mJ2rWNNJG9BpFg6lwXWLkdGdXmjgq8xt8UN2AqiyvtA9R0Ac2vSAVtZIh34bzpk29H
	 eI4Zx+3WEjvpKHmvrUq31XTAW2yKOiGtETw1coFAn7k4TQGilDuA23phd5aidkvyakg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="O1xX/A7X";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0795A606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 04:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0795A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1xX/A7X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797393855; x=1828929855;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=1HR/K1Mx4af8P1fZecKnprL5oRnlHJb4FtjKujle83o=;
  b=O1xX/A7XodEVilU+FrjBWCop21gBM5oDNRDfs3f9l1ZgPmPhpIpGhPKn
   o3YuxjamSSuTaZlrU2tDZfmnVUWIw7ch3g1czQWY6hheDV7D6sN+iBhJf
   dEUF55KBbcglrMcfVvymOpje0OtYgxGB+75gZRuXZ1czskDI4dmmTmZhh
   VjkWtOnT2xizeu7Hl9OXiTclUo2cHJ1IH8ovk4DMnNmnXBxA7x2LbULYX
   34VG/nPzpYwsC+KOKlgsn8ei1UEKrGvyPQPMBLoiLq9S0sewVie/6tN1s
   ltiyiX57fswYxKoM9nccUA2SFMnfgHvnGnMXft6XPLtt9UQ1U3e0Z1Jb1
   g==;
X-CSE-ConnectionGUID: HZx1P8w7TTy1B1qr32XVJA==
X-CSE-MsgGUID: nM5K/j8fTVey01VH8TLhog==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6394154"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6394154"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:04:14 -0800
X-CSE-ConnectionGUID: v4WEKP9wTeeWPjZTg2TEKA==
X-CSE-MsgGUID: xGm98ZuDS+2dP2ofJXGctQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19214508"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 20:04:11 -0800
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
Subject: [PATCH v2 0/2] media: i2c: maxim-serdes: fix format and status handling
Date: Wed, 16 Dec 2026 10:09:32 +0800
Message-ID: <20261216020934.3000866-1-vunny.sodhi@intel.com>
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

This series fixes two issues in the Maxim serializer/deserializer
drivers:

- Correct the MAX9296A video pipe status register offset.
- Resolve V4L2_FIELD_ANY in set_fmt.

Regarding MAX96714 not defining 0x1dc: it only has video pipe Y, which
the driver describes with pipe_hw_ids = { 1 }. The register index is the
hardware pipe ID, as for the other per-pipe registers (e.g.
MAX9296A_RX50(p) = 0x50 + p). The MAX96714 data sheet lists VPRBS, with
PATGEN_CLK_SRC as bit 7, at 0x1FC and does not define 0x21C, so with
this patch its VPRBS access moves from 0x21c to 0x1fc.

Changes in v2:
- Patch 1: reference the public MAX9296A and MAX96714 data sheets
  (title, document number, revision and sections) with Link tags,
  describe the impact on MAX96714, and add a Fixes tag.
- Patch 2: add Andy's Reviewed-by.

v1: https://lore.kernel.org/linux-media/20261204033050.1188750-1-vunny.sodhi@intel.com/

Khai Wen Ng (1):
  media: i2c: max9296a: fix video pipe status register offset

Sodhi, Vunny (1):
  media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt

 drivers/media/i2c/maxim-serdes/max9296a.c | 2 +-
 drivers/media/i2c/maxim-serdes/max_des.c  | 3 +++
 drivers/media/i2c/maxim-serdes/max_ser.c  | 3 +++
 3 files changed, 7 insertions(+), 1 deletion(-)

-- 
2.43.0

