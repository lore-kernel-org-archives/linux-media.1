Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362030;
	b=dMw0J4ClVoK7JAd6CGO+1rEw+BME8VZU+d9+6XhmKfKn9S5ngL/GMJf7VOeZ/l/G+t/O
	 65Alee2OxQU6gkUgsDxnEOrFf9aAOTfe4gPjfs8vvJOWSulB81xejZ0Fw1K9sg5pE8J/C
	 85Uo5TgqF6f/bJNcQ5Gky6HGMftf9RrDiADxxpf6zKFDOyapef6t9MVNHZvtCyzrOx6pd
	 Q97mypQQ2/Ba2xrmCszokTCsD8by22KScaYfOoGTz13hxaFO5J7kzC9m/o3q6MG4EDlm+
	 yoUCjO/+hlKJqEnAK80KO3W++qMaNQEFr2piZ/Ef3/Mykixx6+3NcFGkpJWIhZA5g/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362030;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
	b=gbu7ItIpixV/7S59EqlBqvBG3/9NBRfJ1UAPrA2VTlFTSr6yPeK/JlaRtxox2EERzmxR
	 LrMrbJNASK7vV+WD8hP1K2peZdQV7f2N17MAwosFf4zKtpeX1Fj/t4sCsAz2b9IddUw8v
	 uJlGd0kM6LuW0dRSVDoKIVhEVcOwkh9I+QvmO7FQNVMSnsieu/SfAihtJgvau0PVygkPC
	 zujWTL07c/yhO8I0c5/JLv1dg6O4VZG0077pURsjfcBdp35wgYUxiWXVqK5kLa4Q9nOSP
	 /CJFH1zPIp9uKH106CfKRLeFmDLKkRnnHoHfwGYhiifOnDm/7HWf/HE2Ve7HtIDxbXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kke0PWdr;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D809F606A32F
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 05:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D809F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kke0PWdr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796362030; x=1827898030;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
  b=kke0PWdr58ifYbEXBM6ATC/4HwWJ1uqSxj8GJE3ILODJBs/7lCFzOxCC
   7WTHiOdH5tFOeuoHwaQ8I69fxzfv2gy+Jmf0QcKMF+ruDT3ZvdqmEfm+Z
   8JKc7CynMI9ZdQVsIyVbUdyYKDDdgWqNTrQmxiqN4VS2k4iZB7lVdlnRA
   QijnEZKBIKS9ImCYTwdU2J/fOo103xMMl9eXdNqUNy6Se409O8HhqiQpC
   IiM0rl2d0dd/4OTvAitcyy93uWOflultj25KM061Qcn7quZ7RU30RN9Ol
   oPMMfIZ5/MidrOKjVYkWl9CfnMSWmsXNmmtPiS2jLcSwPlkO4v55ekznU
   g==;
X-CSE-ConnectionGUID: jcJ3KoUDTYymrjLIgBNLFQ==
X-CSE-MsgGUID: dO4RAYLvSHy9j0QIov1Yrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5347637"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5347637"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:25:30 -0800
X-CSE-ConnectionGUID: YfpqNtumS2CagKaSQY4MBw==
X-CSE-MsgGUID: USQBf+4eTyueD9sg3t22wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14278793"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa007.fm.intel.com with ESMTP; 03 Dec 2026 21:25:28 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 2/2] media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt
Date: Fri,  4 Dec 2026 11:30:50 +0800
Message-ID: <20261204033050.1188750-3-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204033050.1188750-1-vunny.sodhi@intel.com>
References: <20261204033050.1188750-1-vunny.sodhi@intel.com>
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

