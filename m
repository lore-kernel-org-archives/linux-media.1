Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362029;
	b=OSDCr8iXDfPpDzhGwgHinoOFhNwiQkgNoKsC6ZSlORFW5B9X7i73Ns4h8XOeQFC5QZP8
	 +6PeSPoWYVFxAyLpV54keagQSCEyaaBIzVAdHEoFxC305T5QaN7DjUwzzO6qOWlPnNRbC
	 dfpn8pe037pWPFfK9S1GT4BNdnDoQPTWEUGlkcHSNPiU1QssdO04BzQc4WIBqh9n/GlWF
	 5jojaZ4OjAuqNP9uaa6UlVbXro7I6MApBSi8YE4yO1elfWZQSR8KQPQXC7q2RN/C0UC5U
	 dEF8d7EKfpXGwZ17SY+pYkyJzDMwbgKrv/xgwAPA8KQEV0FvoWROL4mELdoEm3gzAmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362029;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XHfr7BMC0h4NFxnSRmrELml+EQXUJl/IKJWQ9ZMVJ8U=;
	b=vesFtnfXABFUMiFuMuwvAFzIfjhc/0zD7kdXQ84s5Baj7ldHWH8rLiOTd7jZdkNq49j1
	 Im3uWJ0lbeabPs7zWROuDngTbuN5cLb17Kf/QWyx4fZOyC46j8pWWNcHCEfDrOj0Uf8lk
	 L12cW6xMF3lCbsuffIJSuKOhyPoOX1d0j2ZXZHviDoJs7YVSWFPh12tAgdBGxjKyN2dUh
	 IZauc41Z6u00EHTvVwlPSQOKyRGkvwLYpOAI6UP0uwq23auaptWtKEh+dtZofSgKVKm5K
	 dGuLRH3zK1jc4g3F642nIEvNHN028eE+310eZLXkBOsEfC3eXqflmBhGPiFAtUGgOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dV5i3UVK;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B5F606A322
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38B5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dV5i3UVK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362028; x=1827898028;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=XHfr7BMC0h4NFxnSRmrELml+EQXUJl/IKJWQ9ZMVJ8U=;
  b=dV5i3UVKDVYWpkJS0b9+q4ruN/bMPxjkQZ3W+DsWTgQVXgapUE8Y1/0X
   134jXRxuRV8QJIRU4Td1TEBuUBSEAgVIoXUR9v71/rV7BPcqn505muN0v
   UtuBJ5olgR24B/0Xv38QxSa3ApbC1v3bLh1p2dvPQ3HKRfVPG+8i1zmT3
   Nsy4D0Ms7Zy19qcXaEsrWV6OYt0Z2uaVmeojfbc/vwSHbS7jmsYtSchCu
   WzCJcqoJJhMiXrO48VP7kV5sGNJhOjREDJ1ggWv+gCotTPplZ2tbAarmh
   8QUl/zPGiA9ekhqivvJiMdqFIi4tTM6DfW8sxCjpUFIo6Aa5qaHVm4Fhh
   Q==;
X-CSE-ConnectionGUID: iQE4b23dS86SGsqSVFG1UA==
X-CSE-MsgGUID: HDin/V+STL22Zthm0DFoRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5347626"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5347626"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:25:26 -0800
X-CSE-ConnectionGUID: qMAx8qnNQQmP5Cm7YJTRSQ==
X-CSE-MsgGUID: 49NZnEFQTWGSbtHLnKbmWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14278786"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 21:25:25 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 0/2] media: i2c: maxim-serdes: fix format and status handling
Date: Fri,  4 Dec 2026 11:30:48 +0800
Message-ID: <20261204033050.1188750-1-vunny.sodhi@intel.com>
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

Resending with Cosmin Tanislav and Dumitru Ceclan in Cc. No changes.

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

