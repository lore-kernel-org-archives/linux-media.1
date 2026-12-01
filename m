Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124530;
	b=RlqHIGAiZ08uZeHFvva/EJ82UAnTnuiRXwpWCxptWUPqz6ZM5rdpydsDxYN9AjqhO88+
	 ZRphlD/jU31fQkY1zWNRxdpUId7QRJFSvnYhrcCe//nqEv2r+FzCWqMTo7aNystS1Jp4n
	 xy6G7D6/XKsD7BZmBO5aGX8s5kUICFwJgc2fkcaHyEJr+8ddGW/CkEYFKUEsCZ6oa1pJP
	 ZrEoux5EvCtgvEkEoad1J50cmvLNVxOMIz9D61yuzkOnFXcfG6wPC6fE9RCtMVdF4PSWP
	 T88fEcoC0SnXt0mLSWaPsUDpPgT6wAyjQ/0P79dibBpufjK10jh4ZNKe31WkBdQPtdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124530;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l4/2GiIIQAeP4Tul2e51vCo/IF8x+sOSoX5wntZGJv0=;
	b=EVaFM8s2p0ngpyvChv6m9nNs95HS03j5oU0wa8pUqmNBFtd6JE51WRQG7KQPaQmoDfuW
	 2DRvilYkogG/juYbmTOs3NL573tNG0RBYrABDlQuoIrun/0kJVaQXA9gkUldv/h1rAk0I
	 wpeSRgCuFjbI64veUmZQ+0/z/MoeDmSd+w8GmrH0+Lp87oegaZqQeTIJo0uALYG5Q0T32
	 VNCH/FjFgGpmNizGCQrBu/Ffpk1B2vsEBqF8rqkCA0L3krXNz3PcsLZ2g6afwCtVQIZ3m
	 A6EKz3K9Itd2IXT5hfPYR5gBvG0gmAfZPX0UzFt16M4T7SS4c5X/OyjqUHP5sTc2dgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ITZErG4A;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FBC606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 11:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ITZErG4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796124530; x=1827660530;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=l4/2GiIIQAeP4Tul2e51vCo/IF8x+sOSoX5wntZGJv0=;
  b=ITZErG4AA3vzzIXoAgyCZ03cX3v8KDLfvzyRCrs9ZRHD4cM2eR+ANT8f
   HvHkwjeVBuFG+fhq6KJapKoLUnJZ/ZgwgajWTE1DdLzs1UtMZDko2rEoO
   rcZwVRe4sUt4dRszJzxPd7gCj+6UP17EzLJIYw5wZcl2CGdEWt8Jcq0m3
   wlSS3Vjok8AcvnuydiLyu3Pxv6YZkAX5iwDx9kyXTRg3/qorViTn6yMna
   yimF7HlgPTBKuvP9HPCFPfhutY6DzBD0otaK9xwAVncxkiJT9tXqqtLLA
   zNgLjXOjLz5NTZZT27cQ1yfra5M8aetBPAJGCLiK2qq/B8lXckWXKt2LO
   w==;
X-CSE-ConnectionGUID: XZnk9LTSR5iNlkmjbobVDg==
X-CSE-MsgGUID: FaUmmyZfQjmixzIuIMotwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4881336"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4881336"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:28:49 -0800
X-CSE-ConnectionGUID: nXUENqFcSKyMlp+/aUsurA==
X-CSE-MsgGUID: QyenPljLQdWNl8dQzAU6HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13197314"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa006.jf.intel.com with ESMTP; 01 Dec 2026 03:28:47 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [PATCH v4 1/1] media: v4l2-subdev: match secondary fwnode in 1-to-1 pad lookup
Date: Tue,  1 Dec 2026 17:34:12 +0800
Message-ID: <20261201093412.2927187-1-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201074024.2853606-1-vunny.sodhi@intel.com>
References: <20261201074024.2853606-1-vunny.sodhi@intel.com>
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

v4l2_subdev_get_fwnode_pad_1_to_1() only matches the endpoint's
port-parent fwnode against the subdev device's primary fwnode. When the
subdev's fwnode has a secondary fwnode (e.g. a software node attached to
an ACPI device), the port parent may be that secondary node and the
lookup fails with -ENXIO.

Also match the port-parent fwnode against sd->fwnode->secondary, with
NULL checks before dereferencing.

Signed-off-by: Khai Wen Ng <khai.wen.ng@intel.com>
Co-developed-by: Yew, Chang Ching <chang.ching.yew@intel.com>
Signed-off-by: Yew, Chang Ching <chang.ching.yew@intel.com>
Co-developed-by: Sodhi, Vunny <vunny.sodhi@intel.com>
Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index ca77aebcd8fe..d914f6df96e2 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -1317,6 +1317,10 @@ int v4l2_subdev_get_fwnode_pad_1_to_1(struct media_entity *entity,
 	if (device_match_fwnode(sd->dev, fwnode))
 		return endpoint->port;
 
+	if (sd->fwnode && sd->fwnode->secondary &&
+	    sd->fwnode->secondary == fwnode)
+		return endpoint->port;
+
 	return -ENXIO;
 }
 EXPORT_SYMBOL_GPL(v4l2_subdev_get_fwnode_pad_1_to_1);
-- 
2.43.0

