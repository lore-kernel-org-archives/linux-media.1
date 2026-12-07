Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647595;
	b=TNo7tXN24UDj5xXJhTgei1qdnk5v0dZYa48HK44OVJeVKMFDrlv3jfBSnRywa/YApwIn
	 9YURKIDSvV4n1xKEqeY1ePWdzBVaKX4LOTHdMXu8l+PKK2kmG6gOfQ6wR5lvoB/iyUI91
	 RTSn8S0DRXYtX3o1iAjor/vu3NgG/8mYTFNp87yuanad331GEBMCFemqqfYZ1bLvI4yVR
	 oKDyq9kTLcJasYe+0FYhoTgtru+gfoQdix+T4zfVxshKDVMkfH5MU4H3Cdud4z4E2FYKh
	 7GRHqMoAT0Q+zXnjsI56LiCZvg4eXU+Un9NmdJKgGJfTyo3e5vqfCuTkpY59UaKxMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=a76NOd/xQzhYRAJInUAyJFu3L3y6b7flZ4CI6/CnqGk=;
	b=w+K+zCmRq2em6Ymznr7dBDpozzo00bQppOpXEWE7Y2hITUYbwERR03ch1+Cmij0t2p+8
	 fTYudbb+JUnWCfB5lnuI9LIVxej/BlktX7QTea4WMkurFb5CRTtju7B4/l9WJSLat1E7K
	 /2Bnk2VOfXvbm/XXqHgyOgHRU7mtLF0VusnDO6eYvije3P4HCVB5dV1fYA6KZrGfUvV3O
	 09dV7CCyBG/i6nth9iqRFiXQLdSJs8QioKoNH/tY8ST1qSsQ3GWpPw4Xd/DlIQuyrGYA0
	 ZTcJ+TdYSQMNumbDtP30bZpSQm0wmOkHIBtkC37RjmcMb4ugg+XfSB4xU6e+QiVChng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDWrvvRF;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8335B606A32D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8335B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hDWrvvRF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647595; x=1828183595;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a76NOd/xQzhYRAJInUAyJFu3L3y6b7flZ4CI6/CnqGk=;
  b=hDWrvvRFHCd7B2up9N+zdrArD+uvbJqKMrZg2qnxgyegk/JYgBDvbAUu
   JJY9wqJwQD+dd0VuBXksPNejcy0OairFAbwbARs33nzpy17FJ2le01O9L
   str1LnNqTAvukWyhgAre6iDz/lN9RaQLjeLQQjp/fgPkg8zA4qd5dE4dE
   qMMxpgyY6kelW4FjwpbC3afdhSadL58YNevdgHKhsQGeUCKz01Q0zVbDD
   17YUL5BBZG2iwTahDBfTAvESIqGc5bC9baqXkNMuZ2Wo7o6bHr8T9LUey
   1hJEjI/KP4p0If4KdrqYglqMU5EQShxJtABCu97LyW71Ibiy7LC7LcCf9
   g==;
X-CSE-ConnectionGUID: 9x6z29qfRWWc03LDFMFo9Q==
X-CSE-MsgGUID: FFdp9Y/XSpWKZfOOikS1YQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5658960"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5658960"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:33 -0800
X-CSE-ConnectionGUID: dfNFIT3mRXO1LmTrQ6XnSA==
X-CSE-MsgGUID: M1xnTKhOQBOKGbpW4C/pWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495378"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id C847912285A;
	Mon, 07 Dec 2026 14:46:07 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Z-00000001HJQ-1WCs;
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
Subject: [PATCH v14 67/67] media: ipu6: Add support for generic unpacked pixel and metadata formats
Date: Mon,  7 Dec 2026 14:46:06 +0200
Message-ID: <20261207124606.304453-68-sakari.ailus@linux.intel.com>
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

Add support for unpacked V4L2_PIX_FMT_RAW_10 and V4L2_PIX_FMT_RAW_12
pixelformats.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys-video.c b/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
index bfbed61f50e9..a1c95c54d772 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
@@ -106,6 +106,10 @@ const struct ipu6_isys_pixelformat ipu6_isys_pfmts[] = {
 	  IPU6_FW_ISYS_FRAME_FORMAT_RAW10 },
 	{ V4L2_PIX_FMT_RAW_CSI2_12, 12, 12, MEDIA_BUS_FMT_RAW_12,
 	  IPU6_FW_ISYS_FRAME_FORMAT_RAW12 },
+	{ V4L2_PIX_FMT_RAW_10, 16, 10, MEDIA_BUS_FMT_RAW_10,
+	  IPU6_FW_ISYS_FRAME_FORMAT_RAW16 },
+	{ V4L2_PIX_FMT_RAW_12, 16, 12, MEDIA_BUS_FMT_RAW_12,
+	  IPU6_FW_ISYS_FRAME_FORMAT_RAW16 },
 
 	{ V4L2_META_FMT_GENERIC_8, 8, 8, MEDIA_BUS_FMT_META_8,
 	  IPU6_FW_ISYS_FRAME_FORMAT_RAW8, true },
-- 
2.47.3

