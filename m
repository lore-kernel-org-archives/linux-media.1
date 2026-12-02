Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211728;
	b=BZkeHc3Y1AQBJaEUSRJHIoPRr3dUV0encUidnUsgE59YCVqycqWaurReKJEsQyrRrDk7
	 ODCuRqsODtuLbeznLB0srMJ6aXPHbVdm8Yoi1FBDkRQSH+ss3QyMX7dbd9n0WZcElvoKs
	 rKxcsgCL5iL938dEps/KstXlOiIZiBBvkNtIM84jXCf1/MbVsRCIZ5SjEBaFk8S7vCBko
	 sE38KOb8F8q66xevjClkQwePwZCpX+VAH5Q1NOkp8uePWWUT12YsZKiNLbYwsZoVUUZec
	 YEjoh4k4BiCBmLBS7WgGssKYWbLpoY2S4cvXmezivYfKvUXBnp7JWIlITtWFrCPaFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211728;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
	b=oInTeGPdaQ1I/BGQ9S3Mm6MKPVeyyO5sJn8tbQ8bOnnQYJD9omYCSXuxsACDxEAlvlP4
	 t+O3K/TEwrgBqH/rAs+wuFzGQZu5SS1LCjSR0GezG/KyI9vZ50wzIEJzk654ynO20Y+j8
	 eCywy5L9MzsVAKTmWqNPT2wzf+SDI2OLYyXzXSHQjHixgCpz+GNgOBVUU6/zDK7lqeH7x
	 seLUHyVKfahfqsA4cfGpQ2Pq2LH4NNVx4tZ9UvYIDQB552rriQWbhglD3mONN3z/2EZpF
	 5MoqfWm6gengTobYVeGmuoJyFD5mf/LOViZCaOcGzn5I/u9NAbgSr4bwcGGjSSRovAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYOhONUH;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C235D606A327
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C235D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YYOhONUH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211728; x=1827747728;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
  b=YYOhONUHsQ6lx8VGZjrA9BHJS4QxakhrZkkflClfiLR9gx8BeF31MvAw
   nmjvOBwXdmOZR+bBUKyFpzDLTDHmUnV21B3hekXxezWR/gkeJgELTnLZ2
   3z6fqEPO4julMdAiUSjOYp9Dcs0auez3RaiIXHlhoj6ViNs42jMQQfiMD
   GpUKsq3pLpnDEfm7stEbZbY8NsZKGOWg0bYMAn251UgFPUjNpHJ7RzcAh
   8+03TlCq8OPUsrpunRUJcw5mUoyU7jMci2nLgCRIc6Fi8H6wjYJTqUckC
   whg9u4XKBFgUNoatwbzFaaWairFgIUDupwDYs56nEf1FmvhD1RzmTaREr
   w==;
X-CSE-ConnectionGUID: J3HTnVapRnyGpA0JHg2kqg==
X-CSE-MsgGUID: Ax6s/PKZQJ+X4YaCbCW2lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5095521"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5095521"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:42:08 -0800
X-CSE-ConnectionGUID: qdOV2+sqTN62JkYUNhOSWw==
X-CSE-MsgGUID: FUcrCdG/SQO+IlwdOz9orA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13605347"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 03:42:06 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 2/2] media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt
Date: Wed,  2 Dec 2026 17:47:29 +0800
Message-ID: <20261202094729.3847088-3-vunny.sodhi@intel.com>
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

