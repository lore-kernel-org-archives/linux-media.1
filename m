Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120351;
	b=ShcnI/q5jjqCkw7f7B8ifD2L53YGk8gLVMugMBgJyMg3qklYjt9MXmdnMADyjRILBohU
	 dydV3M+o5+xzymbV0CrklvAsum0vGl0pM3uf7s+Utdhv8+JN1EjvKoX+2WEs7GdqcIhHx
	 yE1ksItiewhXlVPOKgUE0+CYLY23CtkZcae50hgOpvireBH64P4Z7YgFi19sbIv839QyJ
	 uWw6yDBOP8bOz+jNJlgXtBfKqprMjx298ERW4Ficjre6Fm/8hLRmpX33DWPCEhzsG+izD
	 HeYH3khqbkNj9blBNfoY/mhEvC5D4+RQKIMGmzwHnN8UhDVhf6XPU0e2tIsn+dk98Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120351;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=heTsC2YrOlnVYmdYe+zlwJedD/oqssdoEtaEFGUR5u0=;
	b=MKD4WcXjN5+CjbldK1FRlnY78JtdDmTQm0DuVcbbfPBOtD1oMiPDkgElzDPt9mIhuUT8
	 lhx1fNNNN/dUzPuOmVH4m3cvoVC9ec7dDst5lVQ/kiMe5+JXJUeQ5yRXtQSMLBtwfw1/D
	 WgLQ1xxRrah5orES0FilSS4XlmAKv6K8VMoGpAGXIIKG4R50B/hjieIxilsB6w3XxJBQ1
	 13n8BbUWJYK9HfscJlSVJ7kyPJpHiFYkmeCHoHfrQdCeCnRnX42jRAFID/PMeEsWP9QgK
	 y8pekuUwFArOqS4w+2ByMbFsFmWCTbYFRtR0vUBcsSe4DXEKwjnz15UQI4z5GxIazYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kQ0292LB;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5DA606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 10:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA5DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kQ0292LB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796120351; x=1827656351;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=heTsC2YrOlnVYmdYe+zlwJedD/oqssdoEtaEFGUR5u0=;
  b=kQ0292LBdfqoMWzb+/po8+cGPpywbSwqkpqb8iWOZ6VjdT7HKDbqy4ai
   x0fbN3IvEcLlGBHYbQwCRKXpQgvTeZzGhTyVU+/043OqboCI+NtOUlMFh
   A6niNk6+HeOdqINnle6cKD+Y38t7FnMKshYOPVdwXkjJ3lCpXG84FOKh5
   BrCzgny+qo4snCXgOb+QA37s08bdNJFtqRW3FFHyd0gGPdNopnNJ8d2dO
   BC8TXh3YwPafq7t5ejrDNDmq+/1FfPYUt18JhuS13gCyIFKRonuw3nTWM
   0oAmA/UwPL0mE/K+UcgzSoVHwH1hnEaON+ec246wGuj4fbHvbiEKBEYrm
   w==;
X-CSE-ConnectionGUID: PjCHJuBSRHymW4K2iIK8YA==
X-CSE-MsgGUID: vFlr9k/5QdWdUl2rtmOQmw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4989466"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4989466"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:19:11 -0800
X-CSE-ConnectionGUID: fiJyKjdNT96tEUvlItporA==
X-CSE-MsgGUID: PUq6P3FOSLuqCW6FbXCxXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13495277"
Received: from abityuts-desk1.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 02:19:09 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id D7CE3122A5D;
	Tue, 01 Dec 2026 12:19:06 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xYKx0-000000000qg-1R1H;
	Tue, 01 Dec 2026 12:19:06 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl
Subject: [PATCH 1/1] media: v4l2-ctrl: Improve v4l2_ctrl_g_ctrl{,int64} documentation
Date: Tue,  1 Dec 2026 12:19:06 +0200
Message-ID: <20261201101906.3255-1-sakari.ailus@linux.intel.com>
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

Improve documentation of v4l2_ctrl_g_ctrl() and v4l2_ctrl_g_ctrl_int64()
by documenting what the function returns on error (i.e. 0).

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 include/media/v4l2-ctrls.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
index cec9217d97ac..ac94bca52a3d 100644
--- a/include/media/v4l2-ctrls.h
+++ b/include/media/v4l2-ctrls.h
@@ -1111,6 +1111,8 @@ const s64 *v4l2_ctrl_get_int_menu(u32 id, u32 *len);
  * used from within the &v4l2_ctrl_ops functions.
  *
  * This function is for integer type controls only.
+ *
+ * Returns: the value of the control or 0 on error.
  */
 s32 v4l2_ctrl_g_ctrl(struct v4l2_ctrl *ctrl);
 
@@ -1162,6 +1164,8 @@ static inline int v4l2_ctrl_s_ctrl(struct v4l2_ctrl *ctrl, s32 val)
  * used from within the &v4l2_ctrl_ops functions.
  *
  * This function is for 64-bit integer type controls only.
+ *
+ * Returns: the value of the control or 0 on error.
  */
 s64 v4l2_ctrl_g_ctrl_int64(struct v4l2_ctrl *ctrl);
 
-- 
2.47.3

