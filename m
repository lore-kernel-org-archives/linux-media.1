Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647604;
	b=YgGbl6Ua0gmzyY/vNH8DtwlR93eA22CKPa6Cs1sqILYKLO4chT0/RxtjUbIVXcnOHEKH
	 rAefWIYSluhQZGwQQBhwOYb0EPUFMsGbfWkul9luzE69Ea9lIKhgGmuCYgCokGTWtPO8k
	 RshdHytsXAUVtEzq7iGWTd2UUFSRc77e5JYd9An+8KYi0t7cMe/vFuVu32KCIu7QzfaWU
	 ZQ9UeqfOFmioDfoeEqa6zJVFwuNP6PE592JOc6c/RfVPt8CmmB2UbdoV6m8/C/+VCPxsB
	 bLIeH5jTMGS3lXHKtAu3m4NtJyHSdjuEelCvkZNPm/XXii1J3qC7Y1rnt7YULCC/K3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/EOyJgUOrGhCKybUyb9D4lbm/V3Mo+Q229Mc7H8ed4A=;
	b=CHlEtEw1ifuQ2uSO5/NpopYhxIfGR3zAvTqYuaBdX/ajnM0kIohwFTFpyLNmo0t3ZBc0
	 7xEjYWbKyM3J8Due17gZ062ODaIKlRjWvR+7A4/gn/tH+cpSsmCjuYLhXuCUpSb55AJqm
	 g6uuOyo7ZWx3L+3Zg1HAVvN2+MaCQ2ok/TBBl471QR2ujcztRtINrI79u2/33yZVxBcnZ
	 WLucE8Zggvpo2q/UYWbeK0HGZyx+hPdE78MFemFzPW6IsyHQi3jG7FRaka90F4om7YgHZ
	 1paAwXnyPVWBWNkMY6Pw+eXE/ehDzzzBWXoiL+SaBMlK31/u+SkhnWROks/4iVBr+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FH4kB6+n;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4748260A380D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4748260A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FH4kB6+n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647604; x=1828183604;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/EOyJgUOrGhCKybUyb9D4lbm/V3Mo+Q229Mc7H8ed4A=;
  b=FH4kB6+ntKVrcEKjPpqQ70LDz4FxOlpEQxYxapSpQAwdMlTYfUsLL/i3
   v3+3ST0macKzQsLOBLvF4jVSAVhEnz7FvFkdafwDlKI5ditU6NUtC5Lle
   zx5p6VflTiAjc93uenuXNMXO5wrOtHXBtdfPh3dtJC+Nwmb30zs4dYIZ0
   TGzyF70rEZ0u/IXKiPkDgyONxwPjNe5yS79zae4opEi6IL5hwuJuQO3bN
   NyeNzmPvcPdCs3n7PRsoOrsthfwbVQ4X5JvOBfUQoA2jzGbBGaPk3hiG3
   ZrBycGw4zQZfX35Pk9evO1SSNCVFX6u8ETNVOpdQ4IdTp8VWCAIz1r37N
   w==;
X-CSE-ConnectionGUID: XwjcXmYtSvCwdOH4di1RMg==
X-CSE-MsgGUID: QL0UMxJzQ9Gp+/80ISoYKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659213"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659213"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:43 -0800
X-CSE-ConnectionGUID: 6SDwYvzKTue8Z5zU51AN1A==
X-CSE-MsgGUID: IXJrsQF+QxStTBr7Pe6uvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495494"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:36 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 12353122F72;
	Mon, 07 Dec 2026 14:46:18 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HG9-2RFN;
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
Subject: [PATCH v14 20/67] Revert "media: mc: Keep INTERNAL pad flags just for the kernel, for now"
Date: Mon,  7 Dec 2026 14:45:19 +0200
Message-ID: <20261207124606.304453-21-sakari.ailus@linux.intel.com>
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

This reverts commit 77a10651b2f23b6a56d27570fa9a870f8e977125.

The INTERNAL pads are now documented in media UAPI documentation  so
revert the patch that made them kernel-only.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 include/uapi/linux/media.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/uapi/linux/media.h b/include/uapi/linux/media.h
index 2da6ae4da003..80cfd12a43fc 100644
--- a/include/uapi/linux/media.h
+++ b/include/uapi/linux/media.h
@@ -208,13 +208,7 @@ struct media_entity_desc {
 #define MEDIA_PAD_FL_SINK			(1U << 0)
 #define MEDIA_PAD_FL_SOURCE			(1U << 1)
 #define MEDIA_PAD_FL_MUST_CONNECT		(1U << 2)
-#if defined(__KERNEL__)
-/*
- * Forgo INTERNAL pads until proper documentation and v4l2-compliance testing
- * are merged.
- */
 #define MEDIA_PAD_FL_INTERNAL			(1U << 3)
-#endif /* __KERNEL__ */
 
 struct media_pad_desc {
 	__u32 entity;		/* entity ID */
-- 
2.47.3

