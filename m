Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641040;
	b=OGFCX2cfC5U31F0MemOf7RFXDdOxaBI6vDZIJosPMS+fjS0qG5OUDVLqYWMlzxfH+Dn5
	 hg0DaPMZmCh2fyWxNmntUbdDpxtbXP/wCndbiAD743ZklVyRyXpQIa0skWIufGbISc/MZ
	 SM4kzBiShcMN2ymdyDM6Epk4wL2AGsV0+oJi3flcDaz5RfxiVdvZiwWeuQ+sfxIvBLzQh
	 g0FQV9CuXjqLqL6tOwK99HGZiS7sybI+t4vkKHU5pAPhzKVlI26gIDEsuQCg9sJo+ggN+
	 yhuCSEqFFk8aTk9057X8SmMUv2RBd0zSnqiUJyyhKOxE8YI+WfjSUDbC39x+OI9WALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641040;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QQGV7IuQ/PTa2TqrXjxOMxxG8wWzusoz4CIGWW4CJCQ=;
	b=Dh0GQPBvGirwdIdntRxSe5dFyQDLS7q+qCXFH5mLSpak8eU/4+zbQN+qYCeua6oH+LHx
	 gUnBJG/NthzspNJhUy5CbIT4DmrUg1ROVxOFHW8vTXuNZOMI1V15876dDT8IVNePPrhq9
	 D10bE9EYxJ6jZ7pXL8LhyizrzgbLsdYvtHA7gpGMCMb9rfnFlvYjGp/2jdqM66bVdIUC1
	 jBaHv/CuBuD1Wl81wNUp/BE9wiPnsGJ2COFO4xK9YmJpLgaAENLj/VeDCY7e8pHwaiJRG
	 5eIR8WaPvFZEQRi9Zsb86b1WT8f4AEDF86JSpiWiTeuE0uv9cXJCVSsdygTtXnWEZDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dt95wG0+;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2294606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 10:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2294606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dt95wG0+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796641040; x=1828177040;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=QQGV7IuQ/PTa2TqrXjxOMxxG8wWzusoz4CIGWW4CJCQ=;
  b=dt95wG0+C5k2dvz6w26OCTjb8vHnY8svkGYoLmwSXyhZBpiiw725P4Ej
   5dm98obJ0piYOGMGfBtwf2U/LD6p8bBl8lFOg2uX8C/Zr6sqLrvdB528X
   pxALknbIggHg+B7UT1btxUeDWVwz1rz3qnARYgEAnTP7EJiTxLCeR4SZU
   sVB1rZW/ttP6HQXatcFs9O450nt883//bWeaKlDn2iG4lPhWWLJPB7sBa
   /gAM+fSAO1Emf2/Q6eSIK5cbjxttfWyzGf5PgyojctAWY0Fgp/6Vw01hm
   Vj3PnJu/zRIAQadfbDmP9rzPX0SRJotpPwcJGS9XNOblMN5oh1mOizEGD
   w==;
X-CSE-ConnectionGUID: R2+keJZwR+eAuoanrkaLnQ==
X-CSE-MsgGUID: W2cUYhjTRPyosd/PaASp8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5552698"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5552698"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:57:17 -0800
X-CSE-ConnectionGUID: gSMnZp3ZRk2XRyjqUz5MYg==
X-CSE-MsgGUID: hGgqnBedREeaK8aH6QA0zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14966229"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:57:16 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 54E6811F8C5;
	Mon, 07 Dec 2026 12:57:15 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaWPC-00000000KKa-3Yiv;
	Mon, 07 Dec 2026 12:57:14 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl,
	laurent.pinchart@ideasonboard.com
Subject: [PATCH 1/1] media: Documentation: Fix reference to pm_runtime_get_if_active()
Date: Mon,  7 Dec 2026 12:57:14 +0200
Message-ID: <20261207105714.78145-1-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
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

The intention in camera sensor documentation is to refer to
pm_runtime_get_if_active(), not document the function in media
documentation. Fix it.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 Documentation/driver-api/media/camera-sensor.rst | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/media/camera-sensor.rst b/Documentation/driver-api/media/camera-sensor.rst
index c8552f70f496..b35fa4f37350 100644
--- a/Documentation/driver-api/media/camera-sensor.rst
+++ b/Documentation/driver-api/media/camera-sensor.rst
@@ -111,10 +111,9 @@ Control framework
 ``v4l2_ctrl_handler_setup()`` function may not be used in the device's runtime
 PM ``runtime_resume`` callback, as it has no way to figure out the power state
 of the device. This is because the power state of the device is only changed
-after the power state transition has taken place. The ``s_ctrl`` callback can be
-used to obtain device's power state after the power state transition:
-
-.. c:function:: int pm_runtime_get_if_active(struct device *dev);
+after the power state transition has taken place. The ``s_ctrl`` callback can
+obtain device's power state after the power state transition using e.g.
+pm_runtime_get_if_active().
 
 The function returns a non-zero value if it succeeded getting the power count or
 runtime PM was disabled, in either of which cases the driver may proceed to
-- 
2.47.3

