Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647597;
	b=TaeWn6BzShGBhwQRmh4diim/lRgDRfT/oZ+eTM/CzYnRulyAOj+Mpq2dzp6aN2KKPgi5
	 qI9le6I257j6uYDfSuLQjMFnWIEMMw1xQdSEAg6BUQbxgn4K6q2X2ABD2sh04JIk0qPB4
	 nIDZmFLAOAnNJ/rGO2/H0XU0l7jxndOEHfX6hvRCUv7bp0H4KSywy3d8vLz+kDI/oq8lL
	 u+/BMOuXI9CxMcpyfZqmdG5s3cYq5NyiR4srwOVLgHeKUm3fzG5AgaFaAal73CmQRhqPB
	 fKVG2/PjbSosxBYx3cvhVDp7pch8wyZ76OZDq2dqI7PfXr25kYjpi5Yi8OjqghgiwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=+JS5NfiZzDD7y8/f6PFoZ7uT1cp0SObc0Ans0fYkiFg=;
	b=mkdLBIf2KGcHgCbtb9lZ+3pfnDCTG7SosepzrebPjKK+NZmqLJlrsiCnpFWaz6/j6jCr
	 12/0yJY9GJe4/EiNxuEfafg4LWVUrdbwWHXMsv7u2hGX3T8kLl9ZEbVsBKjKsEA8gaZe9
	 iJSVXDYXi3pPSzfRI8XFiEI0o5UGixMqozl5ywSEpibLgwv2MfR/QveajoicnqpBBMtRp
	 YIBgxBpfIE7mPE36w9VqVIcuNn2AW2JTiEPJTldo/YwtgiItJcscYOYQVuD8sKz9EE7sD
	 G3tZnhGJ8HhmTNReFK1g/28lIn6kIV7917CC5q1ofVYdQhWoZrqL14NhHYTn0rsYKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8GfwAjv;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F638606A68E
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F638606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e8GfwAjv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647597; x=1828183597;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+JS5NfiZzDD7y8/f6PFoZ7uT1cp0SObc0Ans0fYkiFg=;
  b=e8GfwAjvNrd2gMzMLHdp32Wn8IhyrhBKFrUbDFSSc+MiOuq4zc9yMqr4
   tbb9YyOARo3fakg4zQLLmk6GfBm8L9Lrou0cNfu7Ygc9JP/vBKpvozRSk
   JcXTB3pbE8/SsHGWs7P3GKAW41xPNxeSTY60KJoE3//mhlY4fP+V0nkEM
   HXaWd8RdvnfwGMBAkKtsB0FK9/Eg1DdZ50kaIRt+bLrkQMBpT+h+a3CqQ
   M+Vc4n6gZoyWiZrl679Yc7f72ZC6qFw/xm+UdD6IDaruBUSPJHwoNr5Yg
   4Bm+l3DFE/40K2PQhqERhKjHZJnzDQOOjcXd9fJM8Rdw9Zz/Wyylcp0R3
   g==;
X-CSE-ConnectionGUID: BNGvfKJ8SeK7Z6hxAZ6klQ==
X-CSE-MsgGUID: d0jQJrLISeeT94FSRgokUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659026"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659026"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:34 -0800
X-CSE-ConnectionGUID: gDKz5rZ6Ty28h0GDbIHSiQ==
X-CSE-MsgGUID: KOWrwjGrTAKvxktS3l1zXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495391"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id E7CE6122DA3;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFh-1wgV;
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
Subject: [PATCH v14 13/67] media: Documentation: Reference CFA_PATTERN control in raw mbus docs
Date: Mon,  7 Dec 2026 14:45:12 +0200
Message-ID: <20261207124606.304453-14-sakari.ailus@linux.intel.com>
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

Add a reference to the V4L2_CID_CFA_PATTERN control in the generic raw
media bus code documentation.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
---
 Documentation/userspace-api/media/v4l/subdev-formats.rst | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/subdev-formats.rst b/Documentation/userspace-api/media/v4l/subdev-formats.rst
index 7d34c2991f81..3aa5bfdd5175 100644
--- a/Documentation/userspace-api/media/v4l/subdev-formats.rst
+++ b/Documentation/userspace-api/media/v4l/subdev-formats.rst
@@ -3865,6 +3865,9 @@ Bayer and other Colour Filter Arrays (CFAs) on serial interfaces. The packing of
 the data on the bus is determined by the hardware, however the bit depth is
 still specific to the format.
 
+The native Colour Filter Array (CFA) pattern is determined by the
+:ref:`V4L2_CID_CFA_PATTERN <image-source-control-cfa-pattern>` control.
+
 .. tabularcolumns:: |p{2.0cm}|p{4.0cm}|p{11.3cm}|
 
 .. cssclass:: longtable
-- 
2.47.3

