Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798392938;
	b=qTIjFqB2hD2tWXbh/Z/rNwOOFuDW+M8iVRhJIYT040sbAA1PXvsK4z+phD9Q82KnAM97
	 asYIj3328WJ0maeqmBwV4Ozb1UYBpkq63sZ3VxLWiGVO9uDuECefvUlMPtz1qHEhZwvI2
	 KtgXfs9NajEE15k+0UBkmKP1yvvnXyn8oHX+BcjBfPfvw/QEh1NsRg2lQxRC3UzezOmxi
	 MO1KWkWt355rrCqQKLKeF4LN9pkDgXmjia9enSr1q0/OvMKZlGY7g1FAv3W0H6Rlhvc29
	 zjAnI9lziTVeMygEIp6brHkjhD5z7b78b+BxD4hwvMg6OzOKG0M+QRfVUEskmPnhq+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798392938;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gLK3XrZvv8lxdppA2aBSr2erRgGRrkkpfais/+0jt8Q=;
	b=SPh7xMjyI5ikLsrnvS+ccJKSPKM4+6fxbKbnttw3bwiWjHYtuTikYCc6yn8rxrEoHbCY
	 BxDcUGwKjPs97pYIJJpjT3dxEsmFkhhGL8vcyVwKlwmY1mpwOU9FBIovNXhoFUGjKrLC5
	 x594hRwHKg4VlZ85V029i4yPK5v65x+lg23YOPSZDn8gZbdNf68SQKvwMWsHnOVmd/8q4
	 oJ4ejYe0/ZkMk/x+DP1lrFWJlI0nJGWC/nEHeMGj1tZjZdjHi0FyMWTNQp4xqcfjiw5BD
	 KcvNZFNiiuLKI+wjsGseud8F793DDkfcNQVuOD2GFHf9Ujml/dGsYbnXleII4VyD46g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kP5QExHI;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F54606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 17:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80F54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kP5QExHI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798392938; x=1829928938;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=gLK3XrZvv8lxdppA2aBSr2erRgGRrkkpfais/+0jt8Q=;
  b=kP5QExHI2SizOnzZJ9/osClpbLNnupp5EEX2SaZbm7nj30UNvThv+Iyb
   yOmoMqN3A1PoG4GvRiGYtwbyJ8rHqX6Ywzy2P89J+buztfWEU2d/So4tX
   ydjQifXlSy3PgFd/LFWWv/OdsEyXUr6hYq7eylwv1XtlB3nPqgi5JiOwr
   gkLmJWbNZYU25m+SFgMRf8bSquDKl+s6UEXeMsbMTA13CRElknTkmxvhI
   DQVM9OR8e6fDEMq5MPXYdG8CdIU2yxEiAnmJ6q2e0/piOQI8y+Eso6o/Y
   fUyx65xMozA+/rC3VPKRsezRN1Pe8pUGtBK1xeEeyCDyE1tbKUPOX0xG7
   Q==;
X-CSE-ConnectionGUID: P++qF8Z4QoyULcKT9BLB5g==
X-CSE-MsgGUID: hlpWSaNqRVqfZdvuUUZGYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7310348"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7310348"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 09:35:38 -0800
X-CSE-ConnectionGUID: FWllGwOySt6OvseN5YuRQQ==
X-CSE-MsgGUID: dUbE3m7sRBmbRdFfpYtHUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20223670"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.108])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 09:35:36 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id A5D0E121840;
	Sun, 27 Dec 2026 19:35:41 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xhs9k-00000001Y8n-3LyF;
	Sun, 27 Dec 2026 19:35:40 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: Jai Luthra <jai.luthra@ideasonboard.com>
Subject: [PATCH 1/1] media: ti: j721e-csi2rx: Correctly determine no stream was found
Date: Sun, 27 Dec 2026 19:35:40 +0200
Message-ID: <20261227173540.369558-1-sakari.ailus@linux.intel.com>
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

ti_csi2rx_get_vc_and_dt() loops over entries in a frame descriptor and
apparenly checks whether a stream is found. The loop runs up to
num_entries in the frame descriptor, but the loop exits before reaching
that value.

Move the check out of the loop.

Fixes: 3ed9c0a1fdba ("media: ti: j721e-csi2rx: add multistream support")
Cc: stable@vger.kernel.org
Suggested-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
index 998423fa2f33..0b09a0de6e73 100644
--- a/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
+++ b/drivers/media/platform/ti/j721e-csi2rx/j721e-csi2rx.c
@@ -971,11 +971,11 @@ static int ti_csi2rx_get_vc_and_dt(struct ti_csi2rx_ctx *ctx)
 				curr_ctx->dt = fd.entry[j].bus.csi2.dt;
 				break;
 			}
-
-			/* Return error if no matching stream found */
-			if (j == fd.num_entries)
-				return -EINVAL;
 		}
+
+		/* Return error if no matching stream found */
+		if (j == fd.num_entries)
+			return -EINVAL;
 	}
 
 	return 0;
-- 
2.47.3

