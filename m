Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211393;
	b=eIks8QxbD3CZZE8QlXTpjlPWZLfqOs/Qx2sXBKVzREDdum8b9PSzFgA2Yo6mQiPKjIMW
	 twaf7ed1aYI0Lg0Tuvy+iB32xFwrEvJtPgSPXkjB9wBGvKST5Wkc9KtX79qm9C2htvEtk
	 vOMObHUxjovwaloYnVGLnbRfq4Uq8ORM5zQAMEn0g7nVSYAnZlkIfc42J9KSWeHUiicxW
	 6OgzpBdj95oAsoSLTJL1YFCyAK7xFK0wsh2GylxL5oU222vCwoVLSYNxp2n4VMKFKkK08
	 o1TBAkVEa0vDyGn0irlZkiXnP4/7YZD+CnM5mRBxKK9SoQSSjFA8R1YZa7YqVlUYmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211393;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AI6r4WvqpeX+Za98Q8RmhrmymDvKGObxTZAH0ROB1po=;
	b=ScfuB15pXLujjmRrQo2mnMUbfHOkeQkLyKqky0mqrjDD5gdnXMyROOH3wAXFFtoDN2pp
	 y4oM4kGiL0y3hHRPnwI7zfz97W5Fnns6B/o2oVMvFjbebN3ZJW/PrBF2EJnEevvStzptq
	 BLI0qNzUSGE/szoAqzte/hqGQ0k0LEgXMO9ECt1IG5Iq9w3zY2bk3141nL957hhZ/xgTI
	 Gm9LvX1NLpBVzgRORef1C2x4ihaz2rItWNDvwUvAjrlCqm18qb7DCHU/dvMYevzppeaDw
	 Un46B0ij+Pd6TAP8BkNzoEUPZIC/idBgoi7rq/iq0GBbYg/dmZ5iBUT8iFyl9dy4XKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h9iL9G7T;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2E0606A685;
	Wed,  2 Dec 2026 11:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2E0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h9iL9G7T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211393; x=1827747393;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=AI6r4WvqpeX+Za98Q8RmhrmymDvKGObxTZAH0ROB1po=;
  b=h9iL9G7T2fu0IWEGaSSNubg3QWxp2ed1FYnFKUCR8S3lDe1EuSer1Cbi
   kuuI9Qdbl9wDV2edZ/8ZIttie+58Q3qH7ht862THZrNdugQCmZRLEJo+G
   BzXG1AB55An0Npnq3lcjdaXBd8RJR52Zes17d3k0mFMMDyfyi9vW4MSQ3
   hrob6auh9RKj8mBGZjz7grxx6apAqMY7OX6ZIMycLJf32xjuqVNHcMjEJ
   0hmCQFo6GaatvYLBO8Y1V0IHafa4D3aI+g8cwzpoLHvBvcdEmcs2L5UoS
   wiv2f3w3AnBKFxl7SAPZ5b5UfoCYqKcSObqobSXZFwvPeNAIxJXCb0zCq
   w==;
X-CSE-ConnectionGUID: X7FMhlWOT++CmGbp6D1acg==
X-CSE-MsgGUID: EQixuQ8SSbaEuqj9RP5u9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5171577"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5171577"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:36:32 -0800
X-CSE-ConnectionGUID: Oyrb+GwSSBqpVFUXFseuYA==
X-CSE-MsgGUID: Rpy38Fh7SvGRjOZU9arsyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13868246"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 03:36:30 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cosmin Tanislav <cosmin.tanislav@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 0/2] media: i2c: maxim-serdes: fix format and status handling
Date: Wed,  2 Dec 2026 17:41:55 +0800
Message-ID: <20261202094157.3843305-1-vunny.sodhi@intel.com>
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

Resending with Cosmin Tanislav, the MAXIM GMSL2/3 driver maintainer,
in Cc. No changes.

This series fixes two issues in the Maxim serializer/deserializer
drivers:

- Correct the MAX9296A video pipe status register offset.
- Resolve V4L2_FIELD_ANY in set_fmt.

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

