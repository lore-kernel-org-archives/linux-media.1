Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183566;
	b=jLCnjUfXFmlTffuFRhxpUPvCcawmrMQAD26QpEfoD66Jms7N/I4TssvHCBr1lheFpPG4
	 tdKIlm0aObrvC1uISFOfI87OMlYEP3CdIqMfzFqsc27tfOe5xZYQqRU3Y5ApwZRDwPyix
	 AASzsPyeNgy4D2FAn108yS6sRSLMXRr0sN/OXT/2pcxH+xFseVqUOvI1ogks/sMVypHfn
	 N90eFhdoprCDUSluTd8kvjFbj3e1Mn4kPCTvlnKAA56rNfhrWrIhxxz92zFRXMJqncSMH
	 lWMpxejCXfP07s/P+w9O0P49O7HjOVoVRm6zgDOPfUmPCmPqQOJibKwcTuBKSUtA8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183566;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
	b=f6JgC+ECmGaOKDWo9ik8+By1o+jCL+JufYgjYYhYj0qv1e/ouFU4RaZMF8VP/53FK1Hy
	 FK5nopvX5zdPTMRZL3Bzaq0f+wyTDa/GOOcvTyUhZjSEQeujy+/d+Gc9PogMEOTJRFFYD
	 rmHRjIRv5T7X4qNNGnKrehGppamZu9+jtY/dLMHEPQ4w9r6gxRVR8Z8jXUmaZ6bjHooCs
	 Ap46zmTqPRZpcZpY7AbZSstnI76iUxEcddEkT3ORskGPI8rQqFprCj4r9xXdjUGpAow+M
	 kjKqOwUzjCeSvrOdD0aTTGZeaoM+GUw4NfbSX1vydpH7FIcnHdoaXqIOvdvgf0Vh9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=de4Xkf8k;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD96606A329
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 03:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD96606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=de4Xkf8k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183566; x=1827719566;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3KCwUg1WqdmF00t3Yn9ixBomr5x7FdJbT7jIEEZwbyQ=;
  b=de4Xkf8kaCDu6eLtqxnEF1dX1cGPWild+EpLSCE9jH8Yih6hUo9PphQX
   vLkECa70W82JbbQzrVUzBujxKQeJnYSrBevpKGCn4cTiaRTfWNmE+A5fj
   2ue1BnbBr6uttfqSaixDziom1kcpt/7J2T04scKVzbPWDEj598rpEl2+q
   pNw2vBcItkO3TpgLYv6KB5Wo61tAdiNpYT/LpTGlcZpvlU1vKCz9lXOa2
   0GY76WRBAi0lI2fSUcjTkBWX772FTWbjq7bTU80TNZ+rki3pRpqRH5lDF
   Sd2Ikuwbvu/HwMJrquaEWmMAWNOxaXujrJGhXVIV0YMAbUKkt7SVSY5JH
   w==;
X-CSE-ConnectionGUID: Et/wT4/XQ7+9R3bGkjToUw==
X-CSE-MsgGUID: 56N+fDfSSGOHG9Xp9nj8EQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974372"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4974372"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:52:44 -0800
X-CSE-ConnectionGUID: n9FsjXAYSKyHJ1n3rpfFMA==
X-CSE-MsgGUID: 26wo/UytSGKv46FjqRCs7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13910291"
Received: from pg12hl01tchew6.png.intel.com ([10.107.246.123])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 19:52:43 -0800
From: vunny.sodhi@intel.com
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com,
	chang.ching.yew@intel.com,
	kris.pan@intel.com,
	vunny.sodhi@intel.com
Subject: [PATCH 2/2] media: i2c: maxim-serdes: resolve V4L2_FIELD_ANY in set_fmt
Date: Wed,  2 Dec 2026 09:58:05 +0800
Message-ID: <20261202015806.3283319-3-vunny.sodhi@intel.com>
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

