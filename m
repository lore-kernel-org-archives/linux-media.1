Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647607;
	b=JlLmz0An9rP6varsi8y1Cfg5VRJ4SGaqWXmAza8I4c7Bn4cXRD+w1tSZRqlMzGnxyD2t
	 Q+2tNb1+SD11ClGMsO3czD0byVD6FJ1Mva+cjd6dhjd+cv4aRqWKyo7Ob7D28WHzbIEnv
	 pIIFksMAo79SA8rZ8dUEKTqS6z63pGXAhfkQK2xMbcsjWBq1Pz7WM7N/XY3SRPGQ8qk6Y
	 RcVS1/iWdkycLSVUN/OnI8A2Rz3Im688MQ2sHtpmr9/0z3tL1PWPtAXMm66EnUmoa3pP3
	 FrOqDb/waGFL3kwKM1ZxnNxrNgjtFcQEFTreHJ908L1IU/m/ULO6lNIV3WA3pAzzGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=014mUqvhWZycsLPd1ev9aeve10tB0BpjmG/hFiLThTc=;
	b=ui3rTcwMtvg50QGjigDO/DxCbkGqKtig0xQO4FouuVzJYRCjRHqsG8x2wGD4RLAJCU5c
	 XW3J/XPI4V7IRFZc6LDDHEuhvGfXyBejuVooKSdqq/KGiFrQUxE+lGlazTUCO3W/K9uuJ
	 Nyx43TJDbXFR0AFkRISwQHbU63iFdmPGWZxcQ7MW2jlavqjw9fcTL1X6n8M37teR365el
	 aaQepMrejbBgwGwUJqe+Axpu55IFvsp3mM+uUBe3ez9jXdK8pn6xwG1dllouCqXdKQNTE
	 yOJiMGHZ7H7gO4Q0Lx9RWFHJSl2HQpiHMsIMIN2fWx7dL9R9KRdgbog4fYUZ/ajuxyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h2p1HwE8;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B086606A68E
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B086606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h2p1HwE8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647607; x=1828183607;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=014mUqvhWZycsLPd1ev9aeve10tB0BpjmG/hFiLThTc=;
  b=h2p1HwE8ipwcqUlpsvJ0dCZpsRg3awpD/ftQkd8/B+8YW9ndzuB0bGoP
   cdS3VdwjVEubEdI91RrwUe3usqPkRxOJN3QYY/UD7hsPoB1PPJvr0Zppg
   gOFwqEa0b/fViM5fGORZEATyyXZalq90pC7xmdftDX5RuXAeIcxpc2tWp
   ATZ4HiSNGeai4FWcwI2sNCymfdPsTfe9qQWbqAHycUEX6CgCyjrKa3juh
   9i8clgheDogTlVCH+p4vIwGxM19FcFesIPwL+RKljHjOWKefaOvAZz6PZ
   F21YooZ6emkpDL3+Z2N4AOGICPZWzBKbED0XKYRCWHqERWkHlNja68mWe
   w==;
X-CSE-ConnectionGUID: zoDMPY4PQo6qDWAlVMXlCw==
X-CSE-MsgGUID: foYaAaqFSiOp7rBfdAh+Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659271"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659271"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:44 -0800
X-CSE-ConnectionGUID: Ce7E0Lj9Rte94XBvTP8ymQ==
X-CSE-MsgGUID: E6i5kveqT2W0gUFNuSpmyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495499"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:36 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 276231230DE;
	Mon, 07 Dec 2026 14:46:18 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HGX-2pq7;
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
Subject: [PATCH v14 26/67] media: v4l2-subdev: Set STATIC route flag if IMMUTABLE route flag is set
Date: Mon,  7 Dec 2026 14:45:25 +0200
Message-ID: <20261207124606.304453-27-sakari.ailus@linux.intel.com>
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

As the IMMUTABLE sub-device route flag implies the STATIC flag, do set the
STATIC flag for all IMMUTABLE routes returned to the user space.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 9f8052e3a7da..9dfa4c27c357 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -725,7 +725,11 @@ static void v4l2_subdev_copy_routes(struct v4l2_subdev_routing *routing,
 		(struct v4l2_subdev_route *)(uintptr_t)routing->routes;
 	u32 copy_routes = min(routing->len_routes, state->routing.num_routes);
 
-	memcpy(routes, state->routing.routes, sizeof(*routes) * copy_routes);
+	for (u32 i = 0; i < copy_routes; i++) {
+		routes[i] = state->routing.routes[i];
+		if (routes[i].flags & V4L2_SUBDEV_ROUTE_FL_IMMUTABLE)
+			routes[i].flags |= V4L2_SUBDEV_ROUTE_FL_STATIC;
+	}
 
 	routing->num_routes = state->routing.num_routes;
 }
-- 
2.47.3

