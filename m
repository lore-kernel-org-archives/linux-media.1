Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647617;
	b=NG72u4LgHVPC7xqVI6j4NSpww00p/BOMwV8jGVPBHsibPUnZmEjjD0vGR/v/eQPXSdbU
	 M1G3ixt5Qde3y8nb2xU7aDCfJzWFr27E5bUCVAeLLaoeaeYLai+UN5+pF9LLsSZBTKs1R
	 ZOZ2g6Z/pUoFtOG6JaD1OLLVrdMhEHTG80Ng2Xm+Ojm61VnRwlNM8UtDSFd3FS+0xFMmq
	 pynKFy2R3QxaMM3xUL56WGieQqysoPFK8gGzNcr154b4raEi6czNS+EyNKa4QztMajn03
	 lEH+fgQ4MeIKM8PYG8A67BXM9K9eu29Lj1rVH0WF10TrAgdI2ZjWtqPC021NLgGdH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=UG+c71sUB3X8qrqgKtVoo9AYZdIWRxSPGy2MuyTSow0=;
	b=XYLxSyeWdg4xzLCSztiJb+E62txo0pPHqkmIsH/iWSW348TC+Ka80eSb5uc5E0aFaGxQ
	 rM2oZtR5CRTyUJ/8uGOmfIzmvzF5lXTm5rjNc4ulCgq5/2p/IDLiIXvxl+n5KW/Qk6rfr
	 OR5hhtMvrgFiWzTEMyzVhLEvcAaLJz0f7dKVE6NnRSHzgFe2dR8ApKXJCzCdwI/QXwLW9
	 +9a1VifczkS1ca2iase5+rtloDJZSFwaG7Ri2AdGL7EAdf0DHKfKiMnU4cAIbfTbrSgqY
	 E2Je/YRBXNyLFIXwJjr8Z0MuAMf/6ZA58c+a4havTxqXRPMpPcPOr6Vt/IpKyVdFZ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0o4z8YQ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A042A606CDDB
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A042A606CDDB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N0o4z8YQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647616; x=1828183616;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UG+c71sUB3X8qrqgKtVoo9AYZdIWRxSPGy2MuyTSow0=;
  b=N0o4z8YQJbLlrrC5d5Cf+/4RzZlUQcVeYJBkJ7ez9Zpw4lbSV9ROp2ry
   MFOw9xNnegHmV6vTmGpx+z1qCL+difgKrAWWM2KhjODWj3c75xZvZmGu9
   aB45bI1zNZ6XW1GfUvyXRwuOVIlKtqj9MerYfxRCnv/MR74Bjvzm5NBYY
   Hz0hZOUG9xRDwofOJ/Q2wrua15yO4FvziCLdMVOHQ6U1vLOdrI1XDrAQE
   DXgS/I0TazDD2/ZxYd6G/pdnpNtl7TqmY4lXFAK8+4syed7RMfMsDQni1
   8ZsKxj8d1GVpoV1o0ZyrcolCImMn1J9hzgH6SRC3buKDRNL4caCWy0RPJ
   w==;
X-CSE-ConnectionGUID: nDHxp175Rd6F2mTFiDE5Ig==
X-CSE-MsgGUID: OS+pAiPNQ1yuemnNXgq5RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659569"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659569"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:52 -0800
X-CSE-ConnectionGUID: 3hPeVJnKQYu8MOyNfzw3uw==
X-CSE-MsgGUID: v6V751+4TSyfz4XCvMbhyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495573"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:46 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 7ADD5123265;
	Mon, 07 Dec 2026 14:46:18 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Z-00000001HHt-06Js;
	Mon, 07 Dec 2026 14:46:07 +0200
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
Subject: [PATCH v14 47/67] media: Documentation: Add a note on Bayer raw mbus codes
Date: Mon,  7 Dec 2026 14:45:46 +0200
Message-ID: <20261207124606.304453-48-sakari.ailus@linux.intel.com>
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

Now that we do have CFA-independent raw mbus codes, document that using
them is required in sensor drivers and preferred in other drivers, too.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 Documentation/driver-api/media/camera-sensor.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/driver-api/media/camera-sensor.rst b/Documentation/driver-api/media/camera-sensor.rst
index c8552f70f496..27ea5055b3e8 100644
--- a/Documentation/driver-api/media/camera-sensor.rst
+++ b/Documentation/driver-api/media/camera-sensor.rst
@@ -127,6 +127,17 @@ Use ``v4l2_fwnode_device_parse()`` to obtain rotation and orientation
 information from system firmware and ``v4l2_ctrl_new_fwnode_properties()`` to
 register the appropriate controls.
 
+Media bus codes
+---------------
+
+Supporting the new :ref:`CFA-independent Media bus codes
+<v4l2-mbus-pixelcode-generic-raw>` is required in new drivers on serial
+interfaces and the old Bayer pattern specific Media bus codes are thus
+deprecated. If the rest of the pipeline does not support the new generic raw
+Media bus codes, the preference is to add support for the codes in the entire
+pipeline instead of supporting old Bayer pattern specific mbus codes in a sensor
+driver.
+
 .. _media-camera-sensor-examples:
 
 Example drivers
-- 
2.47.3

