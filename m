Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211396;
	b=yZm11FSvwMIVvfRz0gQMeLFwvqWq2YrI0MbxIagsKU6XtBrUpEuKDxbYzRa1xMWduKaH
	 bDE0aa/3OeHocGlmjtZeIWabDMT0oBuVHBXex9OQC6DZrcAuDFLB2yzGeKALQQLg6EJP6
	 yjBEosJL6IcaSkw42XmtBPnb4JHtWoptyutWmzdmmJOWryMeR70wfVZ42f+DfN5GuB90Y
	 RtlgTBla9luwPnkkKO2eWEeY623+Y0yWcnEXoIVmVcHRtEdr4UECqUHxoNOShDiZGgVF6
	 NJr/kL4c/BI6qonVp4xnbdcsTHNKJk1e0URnYLN8Dew5lVeHJj3XLCDlUdY7w/Z6Blw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211396;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
	b=za0R+QDe+W93lw46ZguFo7GpCeNzrErOb7YhGKMLiZN/skTLu2mEnRM+SjRRuNjudTzH
	 xC3MmSY+hrEKAV1iRLpmzqGhSfp645KJVNOSakITxTcnV2v7XBbGJCXQT6B3GdkXd/Eiq
	 8/mXowwdcFMojA+977RfqdNW7isJcvg7U68+AwXwHfLw8hXzKGSvuNc6BFzp3zv2H/6op
	 r3Lj3ExUEjjd9ZVf/o8iuyfUUiEY902S8qV+EOgJWRKB3nTeXYpEEHFXCIqUf8I0bf6o9
	 j2vTh5RJPcawWRLz9hIjPC0SJ6Fn/3flLxuGagfFVSgyedUIkH20jI9rv6Io9trlQow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mANPVy4s;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEE7606A686;
	Wed,  2 Dec 2026 11:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECEE7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mANPVy4s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796211396; x=1827747396;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
  b=mANPVy4s9Xq1xxJ0C57AYStcN1KqWFXxM/0126WhrexN6EYaRAyE96Mu
   yzSX3fi1VkrWzKzXA7SkClriP0LwjelJoBxGJOj/H+x2c2CY5B4/MkvR6
   MDN+8RqLs9pMWDQA7iA5JJS1LBwWlocPa0BGZY+pfxUQ401m7mboE4Hbk
   JDL+298lY3K+pOwHOhgTUqViybgYIbpG65QB0nugJzwD705nvml/qq3+C
   bZFYgNVfZ6egEY35Y++lxq3/F6HodZztoOqNo9Gn503PY+5Ue2FjkDx++
   qji4tf28mAAHIwZyzcgD4Qa0a5aQSk7yKswlIa9oksEFy85dV+B8OeyFn
   A==;
X-CSE-ConnectionGUID: a9eOVb9ORD6MTQrfjYgiiA==
X-CSE-MsgGUID: SKgBnkQvSYaRw6KdP0/RFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5171582"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5171582"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:36:35 -0800
X-CSE-ConnectionGUID: j08yrszOQ2u65rWjS+cN3Q==
X-CSE-MsgGUID: KwWtD/HxSoKjxFexBH+w/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13868260"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by orviesa009.jf.intel.com with ESMTP; 02 Dec 2026 03:36:34 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cosmin Tanislav <cosmin.tanislav@analog.com>,
	sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [RESEND PATCH 2/2] media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt
Date: Wed,  2 Dec 2026 17:41:57 +0800
Message-ID: <20261202094157.3843305-3-vunny.sodhi@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202094157.3843305-1-vunny.sodhi@intel.com>
References: <20261202094157.3843305-1-vunny.sodhi@intel.com>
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

