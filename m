Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034764;
	b=hEQHelqC4mmI5reRi3nlTruvQlMIrO9ixeaQn5oJ2yo17wAeM/YvCe/UZjer8zFv56I7
	 7LqPrymR0eVQ071OyHuPzCmE4eaFfoI0hzWLKBgAX7RPra0rGt20uFzKIqw/kwvjmaHcB
	 /8TG4q58ZzvfFF+xOyHlNM64yisk++5x50ZbjZkvk1YDfqq27uA9OF/8WrDdT6yGKhGIY
	 ZeMeTcSL6gU7Eh1sEN7OGChk770mQJao3E4FQuuRTvsOnVzGmpfbV+QXjRsAQn8uSqHEr
	 G73xC0hL/XosConqxP2oXWG0WqmgqaFB1UVy323cyaDexKhT6guqOPVinCkk4FEtO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034764;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=0UN2evz4oz3cDUnPVCvrAzrbmpTVNVnPW4beoEd/DU0=;
	b=mRY7UuNzIycHSBxOY/JPiyPENkMFowOzFmrp2pgdBpvxSgLgnfDEwz1TvLq+939HY0oZ
	 50DrZEHQHaniHb+tmLfpkmqLEYnIpgP1dYGGWO5uV/KZ/hHuL/3gMzVHLv8bcSzWbbZYP
	 0bGJha8wVg2g+bIHIpVRKwbsi5rjcZJGvViqlbBNuq7eXyIZIq7mYIbf4Or9qz0THrtny
	 7pEBCfJgH0UNyxKoPe5T18xpxpKvF/4QUtjEtz1sTweflBjmCNZfYIbQwdzYbMMtr0mSG
	 mO1znVYK2nKIAko8ZWEkI0JSi4g098nv/F2tqMYUM81Vg5UNanUEzYpP8E+E+3f35Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ryangregg.com;
	spf=pass smtp.mailfrom=ryangregg.com;
	dkim=pass header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=UhPpqcX5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ITkxz0SV;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B678606A334
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 00:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B678606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ryangregg.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ryangregg.com header.i=@ryangregg.com header.a=rsa-sha256 header.s=fm1 header.b=UhPpqcX5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ITkxz0SV
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9CD5E1400133
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 19:19:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 11 Dec 2026 19:19:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ryangregg.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797034762; x=
	1797121162; bh=0UN2evz4oz3cDUnPVCvrAzrbmpTVNVnPW4beoEd/DU0=; b=U
	hPpqcX5fT45H/4rC+LUoWatNkIERyAyvOZeFBM97vRalv0fktHlOaJTv/kcKcuIn
	NA++ZLewWKhjI2kvAsf55kEq0XqAnJtQbTOTJRqniRHHBX/hFNXXQomYLUqL/yXX
	PxeVwoaJHzwYzzFuGAp0k8/9v7fP0vo+/Goz9kAlW4sonR85y271WGMYBc6NbXrm
	/ZM7ZCZLzUfDC0x2t3KMo6RD/zrHEb2vJhwPXvpO0mVBVbF3hVfjLLB6coImnvTv
	nhllczRkWpNrLmRu8GVE5LXNNqmyK7UnPMc3R7SO6VXzEYb7MHVV7AMXSw4k+uRn
	Rn1WSGB7DlDlTvK+yIpFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797034762; x=1797121162; bh=0
	UN2evz4oz3cDUnPVCvrAzrbmpTVNVnPW4beoEd/DU0=; b=ITkxz0SVhCnD1nLUI
	kOm7mTIK1tR/bNy+pz4DBUAyt0Wvnc3VNUbFxKVOD/w7fMgWqUmM9+R8R67CjSOY
	dGC58X9i99nTVq/utvMz6zDnQBMTQqNQoDW6mmGBH6gdUG7RVrcp3CqfegY4cDC/
	yT7BzgNX+pl4FYj8OFzvVT9W+5oGNqtBV6JKEAU85BgZDOgHXMuTmxGQGM8zt6uh
	hkWy5xjNkAOnd0ddRQt2sh3pNtRiXjYAd4VGoapFwL3L+szoxMyaqE3Z2JXAzqWo
	IcDj7euExVJGmkY/wbBNyO0RxIZp06Q0G8lPJlg/K3wjrg1Bv9OPsofS9V1LMEzI
	dP3Hg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ryangregg.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797034762; d=ryangregg.com;
	mf=PGRldkByeWFuZ3JlZ2cuY29tPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:dvMwdYrxjN0bB4zVS1YO0EYPczIwA3LsmKehj89tHqEc9F3
	zOUxNl8zQl4/4KV4enicKyYcF0c9ryOGeu8uETMokiw8KdMYexigZarUFDSf4Rx2
	NW6+k3kjhbH59E4v960fxhlJxmkUOBNT8rdSeBmHaJk+XRxPCVgDUvL3nixGezZ+
	zsPCIDxBZnljH1kswx3v6rZqw3AL1G+HgV/nTo11MgFKmeaSVpIbPrIq/HWVmejI
	300e1nXg9aFmup+7gvpRH6in0FkkC/eax3q5DEsZoN4tKdJlcyDVddOwnKOondjp
	ixDEQnBj0Q4+4wDeA1RiOhhwYAvEci683Y0HAmA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nKuU0hgGlbao9r3//OHsWbiVuuRv7kb9JkA4CAvaAgU=:CmiJihoK3GaY2ld1pMHFPATiVFY7/xdTsSTr2QIuDQk=;
X-ME-Sender: <xms:CpMca9zjC-yumVDOHfzXo7L84vwJHrxwoH0o8rPWlQ3y0aiM6_XdMg>
    <xme:CpMca-Mq0EIAV4jG9hd7mKxDuTz5AkWJ-ju9P3uzJdhSVeVhELmhnV4Sk1_Dm5zHF
    x9ESNOJcWmJXR1p99nfzcMqGL90v-3e9FGspDMWIho1ta-Tk5KZO3U>
X-ME-Received: <xmr:CpMca3o6G7urSE7bL6IENz6WqwDnph75GVLDTVLkCJhZMOA0KfsndEg4U4Z-hmujOveOSoa2WfHhtzTPbgoLqUoEePkggWc>
X-ME-Proxy-Cause: dmFkZTEuT9hEZtV7h9V7hHzpA/G2jUO7avizGSoWvibQREkloyuAocyS6t1jXVC47mTtPm
    tZ/oWiesA//IN3zOi6PD3NTwy8PzXWd8ILO/XMtnDht453QHsyt8AlhWpy71L8/2kZI2Zv
    44omTWPh8NBRpFuDbEXl/sCtjj7Z8YNI92ZO6DmwWqQoD7jrNsmjOlUtIH3/0gk65jXuYt
    dj9jkCAArK5wL9EZKo27T8GJLZaI5v1wZjYmC/GFUfwl1nlVsaz0i2RK5HP/l+tw1qsinT
    9Q78KX5lS9ZAylqp1eamF1KVYJmkEOVQPAzTKT/wT2kFIO29ctSEDlDN5E1Ojji2CHZVri
    1EhGlvpCWHFD6NJTWfYefoxX5KDRVXddQZpdaLLm+0aZnKTv1Pu8wIscVjLlmQrboTxd/H
    R3DDS1KJgjhWrFOTjt4fL/JalIrEFjqnZxUCi9aYnYfOUJub1udRgDF5RUKF3+sEqVfijE
    S8SlsSrZtMX4n/i+4uICZiTuRgh40WsiWy/jUIzFNwJlCBH/Ta5CxScQxVmSjC4vtCiQ+L
    lZ7ooVFR55feff36unQZEWJQMqQwErvsykqVaJpuhyeTNfTz1iD2FAdc0W+Ec6B0NAISzh
    OVewb8WBAgN51p30CbsqSzZY/lkk/gQftTnAmp+LrZM+i7nSIh2/IFaPyRKQ
X-ME-Proxy: <xmx:CpMca99LG4NoXy8inil0-_5KsfDnJO8qXrIJyOAEq_9ac6Pfb0MU3Q>
    <xmx:CpMca11KU2ZzPTtJlqWGHkaGW3A-NythrEvF4BODwJo3BEKecG8NMg>
    <xmx:CpMca4D2RuN-i4SwtoYhaoejj3S207AgVorjhlBr6Kvf0-QuZkZmkw>
    <xmx:CpMca8CQj4f2OOlfTzVujgHIdu_pa6H4nJKH9TjwXP4DMBCn5ot5ag>
    <xmx:CpMca_HnJKuZ7u1KADRHEkFZvfi4ill8Q5bbut8zcQELpDpTSbXSA8nk>
Feedback-ID: ie67e4b3d:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 19:19:20 -0500 (EST)
From: Ryan Gregg <dev@ryangregg.com>
To: Ruslan Bay <ruslanbey@proton.me>
Cc: linux-media@vger.kernel.org,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Ricardo Ribalda <ribalda@chromium.org>,
	Andreas Helbech Kleist <andreaskleist@gmail.com>,
	ilpo.jarvinen@linux.intel.com,
	tfiga@chromium.org,
	senozhatsky@chromium.org,
	claus.stovgaard@gmail.com,
	andriy.shevchenko@linux.intel.com,
	tomi.valkeinen@ideasonboard.com,
	kieran.bingham@ideasonboard.com,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	johannes.goede@oss.qualcomm.com,
	Ryan Gregg <dev@ryangregg.com>
Subject: [PATCH 1/2] media: ipu6: Apply IPU4P front-camera CSI-2 timing on Surface Book 3
Date: Fri, 11 Dec 2026 16:19:15 -0800
Message-ID: <20261212001916.12054-2-dev@ryangregg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212001916.12054-1-dev@ryangregg.com>
References: <2MQDQgaaKZ4HAu3U6zhMj_Muf_H8tsVGLh_CSXM_kxcTL51pE14U9-brGqLYwPPJfDXHog_jWWWOTgToPYLMVZN-KW80t9sDIlEw1uwg-FA=@proton.me>
 <20261212001916.12054-1-dev@ryangregg.com>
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

The Surface Book 3 front camera is an OV5693 on IPU4P CSI-2 port 2
with 2 data lanes, like the Surface Pro 7. Without the shifted data
timing, streaming from it fails with DPHY non-recoverable
synchronization and frame sync errors.

The OV5693 driver uses a 419.2 MHz link frequency, so the formula
used for the Surface Pro 7 (data_ticks = 1360 - 32000 / F_MHz) gives
1284 ticks. Add a Surface Book 3 DMI entry with that value and include
the matched system and tick count in the debug message.

Assisted-by: Claude Opus 5.5
Signed-off-by: Ryan Gregg <dev@ryangregg.com>
---
 .../media/pci/intel/ipu6/ipu4p-isys-csi-phy.c | 23 +++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu4p-isys-csi-phy.c b/drivers/media/pci/intel/ipu6/ipu4p-isys-csi-phy.c
index 43cd11cac..739d8857d 100644
--- a/drivers/media/pci/intel/ipu6/ipu4p-isys-csi-phy.c
+++ b/drivers/media/pci/intel/ipu6/ipu4p-isys-csi-phy.c
@@ -44,6 +44,17 @@ static const struct ipu4p_csi2_timing_quirk ipu4p_surface_pro7_timing = {
 	.data_ticks = 1269,
 };
 
+/*
+ * The Surface Book 3 front camera is also an OV5693 on port 2 with 2 lanes,
+ * but its link frequency is 419.2 MHz, so the same formula gives
+ * 1360 - 32000 / 419 = 1284.
+ */
+static const struct ipu4p_csi2_timing_quirk ipu4p_surface_book3_timing = {
+	.port = 2,
+	.nlanes = 2,
+	.data_ticks = 1284,
+};
+
 static const struct dmi_system_id ipu4p_csi2_timing_quirks[] = {
 	{
 		.ident = "Microsoft Surface Pro 7",
@@ -53,6 +64,14 @@ static const struct dmi_system_id ipu4p_csi2_timing_quirks[] = {
 		},
 		.driver_data = (void *)&ipu4p_surface_pro7_timing,
 	},
+	{
+		.ident = "Microsoft Surface Book 3",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Surface Book 3"),
+		},
+		.driver_data = (void *)&ipu4p_surface_book3_timing,
+	},
 	{}
 };
 
@@ -192,8 +211,8 @@ int ipu4p_isys_phy_set_power(struct ipu6_isys *isys,
 			       IPU4P_CSI2_RX_DLY_CNT_SHIFTED_DATA_TICKS(lane));
 
 		dev_dbg(&isys->adev->auxdev.dev,
-			"using Surface Pro 7 shifted timing for CSI-2 port %u, %u lanes\n",
-			cfg->port, cfg->nlanes);
+			"using %s shifted timing (%u ticks) for CSI-2 port %u, %u lanes\n",
+			dmi_id->ident, quirk->data_ticks, cfg->port, cfg->nlanes);
 	} else {
 		writel(timing->ctermen,
 		       base + IPU4P_CSI2_RX_DLY_CNT_TERMEN_CLANE);
-- 
2.43.0

