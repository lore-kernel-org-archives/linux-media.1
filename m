Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393864;
	b=h8jml5Cg41IpPwuQY2LkWY9aj7dgOTnLP8kjl+PMNakPne3rIRyYLg+/9qYhag/dFrN3
	 ji+Fmony6xlE9c4Cyy0NeWQyCiEKQ9Ud4Q8E3Lv9f+1PNcBlcdrmPvc6ZGHfK6Kr/s/D+
	 UPPDrk0FgBV/LZGgjDHcfTGa6AeDSNV6/mCKemyz957kvh0Wx48ZUxVa7grOxHvbkMbD2
	 dAKE4t4NbZMu/GRqpFBKLPLdOiodDi58iivBWy7tU1UZIBtlS00jt85SBB9feyXlXCiTi
	 uGBLFALGrAdmoIP5k7Iy9cPgKElR3d5VVxcZVAlM7VLTd/Ari3bwA3lRDqMfpl8bqyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393864;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AqSJAfuqeR3WQJVG6rOSMRXPyoWAEhbjqr6PO8Iero=;
	b=NXeme4cSeqsMsHJ7vDiFtsd98H7zCm1vfaInJF6RZW/7H0Sn9SBOn7ve+F0SoivXhEGp
	 Sfm6PPE7UNANlAwfAQ8uQdi4idRAoqzpqr5G3d2FgUKyVLEoIZqxEuzKyniJIZtltN/lh
	 HZTaiO66R+xiclN9DxCYpSDfC3AA39UY6R5FZrt43wa5WUtR0nt0afk1ZFthgHfkOsAii
	 Lal/ZneO7BZTdrExypprMKzMEi0a2JykiPGhusDomS0CALfzjw1UnLPsedDiGi18YuuZ5
	 MblEqGF7ZNr2zlFi2RmNDMADot/TnRo4I7u96FttaV2h9Wy9ViKgKuYjyuC9Q/0hTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPymD5Z4;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E716A606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 04:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E716A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XPymD5Z4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797393865; x=1828929865;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7AqSJAfuqeR3WQJVG6rOSMRXPyoWAEhbjqr6PO8Iero=;
  b=XPymD5Z45Gkd/+XgMcaQPwv87YlTdFMuu3Q1qrWD/NFjQh8gHnqgLsaf
   VxQ4qQNUgmwIKahH8Fi/Arck66jgHdrzhD0TLlm7GLcQh8REHuiwNZ62U
   U4hjQtkCtwy0AOHuxHxpTzF3jMaEHnuHuvjB4+uEYd1yLAhKbu17u+If7
   wkpnVDPuLMXLPjhkAfvqAC3Ud/jv0F+QEsdUOJukTAwupIDXusmOXSEG+
   207hUHbsXFbtLQhcTV9hsnY9sgvvseWYrKQYmNEkWBzMBv78OTam7kq5U
   BG8H+6pMzfowixY/Upg+hGSejwbu86ZMUvFjT86qlEJ87b026d0IJ0+q5
   w==;
X-CSE-ConnectionGUID: MD1bIYYDQJmXLieg2hry0g==
X-CSE-MsgGUID: IYbFo93PQVS0OXPGAoxMbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6394181"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6394181"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:04:24 -0800
X-CSE-ConnectionGUID: jVomx9LFTOKAfrQce7RmFQ==
X-CSE-MsgGUID: jGJa7NvpTJSC5fhlQtSn6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19214530"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 20:04:16 -0800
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
Subject: [PATCH v2 2/2] media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt
Date: Wed, 16 Dec 2026 10:09:34 +0800
Message-ID: <20261216020934.3000866-3-vunny.sodhi@intel.com>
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

From: "Sodhi, Vunny" <vunny.sodhi@intel.com>

V4L2_FIELD_ANY (0) is the value applications use to tell the driver that
any field order is acceptable, and it is also what a zero-initialized
struct v4l2_mbus_framefmt carries when userspace does not care about the
field. Per Documentation/userspace-api/media/v4l/field-order.rst, the
driver must then pick a field order supported by the hardware, and
"Drivers must never return V4L2_FIELD_ANY".

max_ser_set_fmt() and max_des_set_fmt() instead copy the requested format
into the pad state unchanged. V4L2_FIELD_ANY is thus stored as the active
format and returned to userspace, violating the API. It also breaks
pipeline validation, since the upstream sensor correctly reports a
concrete field (V4L2_FIELD_NONE):

  v4l2_subdev_link_validate_default: field does not match (source 1, sink 0)

and VIDIOC_STREAMON fails with -EPIPE.

Resolve V4L2_FIELD_ANY to V4L2_FIELD_NONE, matching the default format
the drivers already use. Other field values are left untouched.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Sodhi, Vunny <vunny.sodhi@intel.com>
---
 drivers/media/i2c/maxim-serdes/max_des.c | 3 +++
 drivers/media/i2c/maxim-serdes/max_ser.c | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/media/i2c/maxim-serdes/max_des.c b/drivers/media/i2c/maxim-serdes/max_des.c
index 37f438608616..8e9ebfae0956 100644
--- a/drivers/media/i2c/maxim-serdes/max_des.c
+++ b/drivers/media/i2c/maxim-serdes/max_des.c
@@ -1923,6 +1923,9 @@ static int max_des_set_fmt(struct v4l2_subdev *sd,
 	if (format->format.code == ~0U)
 		format->format.code = MEDIA_BUS_FMT_UYVY8_1X16;
 
+	if (format->format.field == V4L2_FIELD_ANY)
+		format->format.field = V4L2_FIELD_NONE;
+
 	fmt = v4l2_subdev_state_get_format(state, format->pad, format->stream);
 	if (!fmt)
 		return -EINVAL;
diff --git a/drivers/media/i2c/maxim-serdes/max_ser.c b/drivers/media/i2c/maxim-serdes/max_ser.c
index 1c4cec2efb95..b4c1afd6cad4 100644
--- a/drivers/media/i2c/maxim-serdes/max_ser.c
+++ b/drivers/media/i2c/maxim-serdes/max_ser.c
@@ -510,6 +510,9 @@ static int max_ser_set_fmt(struct v4l2_subdev *sd,
 	if (format->format.code == ~0U)
 		format->format.code = MEDIA_BUS_FMT_UYVY8_1X16;
 
+	if (format->format.field == V4L2_FIELD_ANY)
+		format->format.field = V4L2_FIELD_NONE;
+
 	fmt = v4l2_subdev_state_get_format(state, format->pad, format->stream);
 	if (!fmt)
 		return -EINVAL;
-- 
2.43.0

