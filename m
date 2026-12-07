Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647599;
	b=19NhQppX9+M+T+sB/nZNDo8VxfejWY9oPXyev+7SVFZKiSkP/9+yeKy/eyG4qNcSOMB/
	 S6VIILcZ6AW7WgMEY2xfFjw8pCBEaggkVsDT/BEYc1pqDFT/OWTajN5ASoMe0VCvDH6Kz
	 blupwFze0lmbFdaG+o8bsgzlXksyI5QCVEeCxnGDYW1ZnvCJ+9qPTy3kYAf9XnA2pUmRS
	 0RttTvBVa0D9WqzXiGmZWJv1p+NcroXJhpthmL+rA663DJq03u8ffBCWSLjJph9d+ylXe
	 DfDe0TlfrOq2oNAEAsBfxs87rKwz3xMocEdxafq6zNGAZNSaNG4xxDDqZc9cRNbyXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kvVARfGn+LOdd0NX+KvHC0OI6hI8FIG8sojGIw0QJTw=;
	b=2eMt5sby3cR+Bagv1LY3Dh71MJm0UCAmnJBHQLuH1wTneAE1xeeR495j1P5nB096OpNc
	 jFQcsdJXUQDEpm6fbh7LP8MRXqGmMwmwQBLcUI6HLNFlYiBmwYnKG32kldO7f4Ib7Vf1N
	 XEgHxKyVvVQwdpvvKMMUtXXoJX75eCNstcpjmHqOYiaHLkd8kJcaU6SQKFSHkQoeFV+k3
	 WeXyschKRYgkkQwosllrAbGOsspeUjJuBGbxfYclwxwVTeIvRM6z8blfPVCyAv+2F1+Z4
	 RnVadflBVi9rumDvN4XEKtGKEgJ1++M3GzjLedwgXYpYzPYURmlvuLpVMVAyMt6BYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SV8GOCu1;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD9A606A6BB
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD9A606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SV8GOCu1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647599; x=1828183599;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=kvVARfGn+LOdd0NX+KvHC0OI6hI8FIG8sojGIw0QJTw=;
  b=SV8GOCu1v6VzMAiMBeon0JTFcgGl0VETmcMc1bL8pDl/FgGd7EEwHVXu
   7WbtOiThF/xbcPIl1xXNNyin4vwitZSpX+UGFL6ajSfEeOE/9urmgAsjS
   aku2oywahru8rOF2PxnqeW8PfaO0GxbTvEC9xopubNM+XVSAguauleZi5
   mXg3gHP9HzS7TFiMutU2m8PiXHCDprx2fkAr8xpSXYLiQEoXQ8fkbnO/g
   MgeG0/KMRh42Mm1kXAGOUuL+7ZwnUNH5Db+hqnz/LQkdxSgixHWhL4eLi
   KmxSRrWzB09COxu/HXr+GPVjUbEfarDuHM01iIe+sgX09IgLAcXDG9afT
   g==;
X-CSE-ConnectionGUID: KXqMO/BrR8GS9vKibu5brA==
X-CSE-MsgGUID: G32pjoovR6mCml0YV/i9Lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659118"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659118"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:35 -0800
X-CSE-ConnectionGUID: eq95UI6OTvuPtoTkn94dlw==
X-CSE-MsgGUID: 6iY4vwGCTLejxbcMNgV4RA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495409"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id DF34C122D30;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFZ-1nEl;
	Mon, 07 Dec 2026 14:46:06 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl,
	laurent.pinchart@ideasonboard.com,
	Prabhakar <prabhakar.csengg@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Tommaso Merciai <tomm.merciai@gmail.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Julien Massot <julien.massot@collabora.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	"Yan, Dongcheng" <dongcheng.yan@intel.com>,
	Stefan Klug <stefan.klug@ideasonboard.com>,
	Mirela Rabulea <mirela.rabulea@nxp.com>,
	=?UTF-8?q?Andr=C3=A9=20Apitzsch?= <git@apitzsch.eu>,
	Heimir Thor Sverrisson <heimir.sverrisson@gmail.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Ricardo Ribalda Delgado <ribalda@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	David Plowman <david.plowman@raspberrypi.com>,
	"Yu, Ong Hock" <ong.hock.yu@intel.com>,
	"Ng, Khai Wen" <khai.wen.ng@intel.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Rishikesh Donadkar <r-donadkar@ti.com>,
	Mattijs Korpershoek <mkorpershoek@kernel.org>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	"Bajpai, Manik" <manik.bajpai@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: [PATCH v14 11/67] media: uapi: Add monochromatic CFA pattern
Date: Mon,  7 Dec 2026 14:45:10 +0200
Message-ID: <20261207124606.304453-12-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
References: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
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

Add monochromatic CFA pattern to the V4L2_CID_CFA_PATTERN control.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 .../userspace-api/media/v4l/ext-ctrls-image-source.rst         | 3 +++
 include/uapi/linux/v4l2-controls.h                             | 1 +
 2 files changed, 4 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-image-source.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-image-source.rst
index d4ba8bd066f3..e1ca45a9b577 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-image-source.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-image-source.rst
@@ -136,3 +136,6 @@ Image Source Control IDs
         the top-left and bottom-right pixels, a blue filter in the top-right
         pixel, and a red filter in the bottom-left pixel.
       - 0x00000003
+    * - V4L2_CFA_PATTERN_MONO
+      - Monochromatic sensor, no CFA pattern.
+      - 0x00010000
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index 08299654e8bc..50e2b21cf493 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -1257,6 +1257,7 @@ enum v4l2_jpeg_chroma_subsampling {
 #define V4L2_CFA_PATTERN_RGGB			0x00000001
 #define V4L2_CFA_PATTERN_BGGR			0x00000002
 #define V4L2_CFA_PATTERN_GBRG			0x00000003
+#define V4L2_CFA_PATTERN_MONO			0x00010000
 
 
 /* Image processing controls */
-- 
2.47.3

