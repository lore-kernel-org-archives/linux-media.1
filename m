Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031171;
	b=U5FXrG4/+Qk+iEMWdTidugkyYn92yuJGYjNe+RLeTu7TCZYZIuRDSUAoKcJGvNZtj0Ra
	 Mt+vpFndoJome7QCMm9cDDlf+f2W6Y/3Kb4ab041eFPlvHbzM766E36haWZJWTcsRtmaw
	 3BgMhw3iYWzdNJ50QVjp/fDzQpC11L7oq8O0/H4U9FcWUXV8UrGe3x23G3U77lYCi1aL6
	 GLoRySnLrvSVC+FGyTw/52wPAjGCkR+wLwV62WoxkPI402BwR/alP+ZamaaSRgPQDkB6G
	 Df1I10zrzYAfz/2G9KAktOqmfatP7jKHXJe4XJJ/EoRjTK1AUsJW7fiubTrg6Nk0S4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031171;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=3vxbOSiE6o5laluxR/G4CbWwgIpEPCspaicbp/iRjvk=;
	b=JJilztDj0vJ7XrjVGon/v0ELDtcRoHoHKcakgbzJgMqDHa7RxOmGU3dOP42WZ4ghS/UP
	 d94Pfr9xknD5XT49IHleLQFC49gDX/EtsgEKDz5L4i2T9chuulkW096vzLlDtgfoJIfS3
	 3/6e6AkPtWliMRS+P5EiZcYMDGEbtx3s2M14qN/FdkYFHUkVHpa2MZ3v+XFPvT9+ioYF7
	 qjcVfgglTp8uU9oAYEIB2R8Qrd+hZqB+MCF6LUDyOEbIZws1UjwHgHnPsqxjcbCwwDW79
	 zshMxRb9UH/LymheL1CTPkZzqLkHlOBpxaj4pmghnB6J3HjcgZAKwfzkCNj6cY43zqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=cA3GV8Hp;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C099C606A33D;
	Wed, 23 Dec 2026 13:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C099C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=cA3GV8Hp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031170; x=1829567170;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ijtUQFS6+fSFqdu5U5ZFwqoLcsk3HUFWvKgB4m1AG1E=;
  b=cA3GV8HpwFLkFAd1EceBsT856T1V+OKUbPvQaunr0wlAIXhFm8o7H2js
   j4Jv0U28E6YU/eHpU+pOwi1dnemJFxwWwQV/HvelLxk9cMAnz2Sb4yabi
   r0F/rpG3nZsOSpXG8STMa9szDHDfdWk3YgWG+EgfE4pBad9yrQb4AmEr3
   EW73kTXE94F3KThPL2kAPQCkIhTsHPmTKGnLcx2zYPldLrrU4ScsqzHXe
   PA4cCr7MW6VcDHwCYFR/rYMz1yWuFT7SgnMuuyGSno9I9hLQfTnTVknh2
   nzOC52qOZgL79QmLl2f5nTg3ufU0/GUT6wd1Oct2e10/1u/XQ/kHaYQLD
   Q==;
X-CSE-ConnectionGUID: ekxuXt3DTteW1ntolJl/4w==
X-CSE-MsgGUID: UVNcv5r7RVy9aOVfuC8xLg==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="67275654"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:10 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:09 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:06 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 05/14] media: microchip-isc: add gamma 1.8 and 2.4 curves for SAMA7G5
Date: Wed, 23 Dec 2026 18:35:46 +0530
Message-ID: <20261223130555.697160-4-balakrishnan.s@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223130555.697160-1-balakrishnan.s@microchip.com>
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130555.697160-1-balakrishnan.s@microchip.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain

Add 1/2.4 and 1/1.8 tables after 1/2.2 in isc_sama7g5_gamma_table and set
gamma_max to 2. V4L2_CID_GAMMA selects 0 (1/2.2), 1 (1/2.4) or 2 (1/1.8).
1/2.2 stays at index 0, so an explicit gamma of 0 keeps its curve.

The control default was gamma_max, which would now pick 1/1.8. Add
gamma_def to struct isc_device, 0 on SAMA7G5 and 2 on SAMA5D2, so the
default stays 1/2.2.

Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@micro=
chip.com>
Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microch=
ip.com>
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-isc-base.c   |  2 +-
 .../media/platform/microchip/microchip-isc.h  |  2 ++
 .../microchip/microchip-sama5d2-isc.c         |  1 +
 .../microchip/microchip-sama7g5-isc.c         | 31 +++++++++++++++++--
 4 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 4cbdc43da715..86f0eb86b76d 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1656,7 +1656,7 @@ static int isc_ctrl_init(struct isc_device *isc)
=20
 	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_BRIGHTNESS, -1024, 1023, 1, 0);
 	v4l2_ctrl_new_std(hdl, ops, V4L2_CID_GAMMA, 0, isc->gamma_max, 1,
-			  isc->gamma_max);
+			  isc->gamma_def);
 	isc->awb_ctrl =3D v4l2_ctrl_new_std(hdl, &isc_awb_ops,
 					  V4L2_CID_AUTO_WHITE_BALANCE,
 					  0, 1, 1, 1);
diff --git a/drivers/media/platform/microchip/microchip-isc.h b/drivers/med=
ia/platform/microchip/microchip-isc.h
index d7bcd74efff9..31d9cf84b318 100644
--- a/drivers/media/platform/microchip/microchip-isc.h
+++ b/drivers/media/platform/microchip/microchip-isc.h
@@ -243,6 +243,7 @@ enum isc_scaler_pads {
  * @gamma_table:	pointer to the table with gamma values, has
  *			gamma_max sets of GAMMA_ENTRIES entries each
  * @gamma_max:		maximum number of sets of inside the gamma_table
+ * @gamma_def:		default set inside the gamma_table
  *
  * @max_width:		maximum frame width, dependent on the internal RAM
  * @max_height:		maximum frame height, dependent on the internal RAM
@@ -345,6 +346,7 @@ struct isc_device {
 	/* pointer to the defined gamma table */
 	const u32	(*gamma_table)[GAMMA_ENTRIES];
 	u32		gamma_max;
+	u32		gamma_def;
=20
 	u32		max_width;
 	u32		max_height;
diff --git a/drivers/media/platform/microchip/microchip-sama5d2-isc.c b/dri=
vers/media/platform/microchip/microchip-sama5d2-isc.c
index 1d029b2dbe06..b59d8f0f3961 100644
--- a/drivers/media/platform/microchip/microchip-sama5d2-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama5d2-isc.c
@@ -459,6 +459,7 @@ static int microchip_isc_probe(struct platform_device *=
pdev)
=20
 	isc->gamma_table =3D isc_sama5d2_gamma_table;
 	isc->gamma_max =3D 2;
+	isc->gamma_def =3D 2;
=20
 	isc->max_width =3D ISC_SAMA5D2_MAX_SUPPORT_WIDTH;
 	isc->max_height =3D ISC_SAMA5D2_MAX_SUPPORT_HEIGHT;
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index ade810377413..7d1919e82aab 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -349,7 +349,7 @@ static void isc_sama7g5_adapt_pipeline(struct isc_devic=
e *isc)
 	isc->try_config.bits_pipeline &=3D ISC_SAMA7G5_PIPELINE;
 }
=20
-/* Gamma table with gamma 1/2.2 */
+/* Gamma tables with gamma values 0.45(Default), 0.42, 0.56 */
 static const u32 isc_sama7g5_gamma_table[][GAMMA_ENTRIES] =3D {
 	/* index 0 --> gamma bipartite */
 	{
@@ -364,6 +364,32 @@ static const u32 isc_sama7g5_gamma_table[][GAMMA_ENTRI=
ES] =3D {
 	  0x3130028, 0x3270026, 0x33a0024, 0x34c0024, 0x35e0024, 0x3700022,
 	  0x3810022, 0x3920020, 0x3a20022, 0x3b3001e, 0x3c20020, 0x3d2001e,
 	  0x3e1001e, 0x3f0001e, 0x3ff001c, 0x40d001c },
+	/* index 1 --> gamma bipartite 1/2.4(=3D0.42) */
+	{
+	      0x980,  0x4c0320,  0x650260,  0x7801e0,  0x8701a0,  0x940180,
+	   0xa00160,  0xab0120,  0xb40120,  0xbd0120,  0xc60100,  0xce0100,
+	   0xd600e0,  0xdd00e0,  0xe400e0,  0xeb00c0,  0xf100c0,  0xf700c0,
+	   0xfd00c0, 0x10300a0, 0x10800c0, 0x10e00a0, 0x11300a0, 0x11800a0,
+	  0x11d00a0, 0x12200a0, 0x12700a0, 0x12c0080, 0x13000a0, 0x1350080,
+	  0x13900a0, 0x13e0080, 0x1420076, 0x17d0062, 0x1ae0054, 0x1d8004a,
+	  0x1fd0044, 0x21f003e, 0x23e003a, 0x25b0036, 0x2760032, 0x28f0030,
+	  0x2a7002e, 0x2be002c, 0x2d4002c, 0x2ea0028, 0x2fe0028, 0x3120026,
+	  0x3250024, 0x3370024, 0x3490022, 0x35a0022, 0x36b0020, 0x37b0020,
+	  0x38b0020, 0x39b001e, 0x3aa001e, 0x3b9001c, 0x3c7001c, 0x3d5001c,
+	  0x3e3001c, 0x3f1001c, 0x3ff001a, 0x40c001a },
+	/* index 2 --> gamma bipartite 1/1.8(=3D0.56) */
+	{
+	      0x400, 0x2001e0, 0x2f0180, 0x3b0140, 0x450120, 0x4e0120,
+	   0x5700e0, 0x5e0100, 0x6600c0, 0x6c00e0, 0x7300c0, 0x7900c0,
+	   0x7f00c0, 0x8500c0, 0x8b00a0, 0x9000a0, 0x9500a0, 0x9a00a0,
+	   0x9f00a0, 0xa400a0, 0xa900a0, 0xae0080, 0xb200a0, 0xb70080,
+	   0xbb0080, 0xbf0080, 0xc300a0, 0xc80080, 0xcc0080, 0xd00080,
+	   0xd40060, 0xd70080, 0xdb0070, 0x113005e, 0x1420056, 0x16d004e,
+	   0x1940048, 0x1b80044, 0x1da0040, 0x1fa003c, 0x218003a, 0x2350038,
+	   0x2510036, 0x26c0034, 0x2860034, 0x2a00030, 0x2b80030, 0x2d0002e,
+	   0x2e7002e, 0x2fe002c, 0x314002c, 0x32a002a, 0x33f002a, 0x3540028,
+	   0x3680028, 0x37c0028, 0x3900026, 0x3a30026, 0x3b60026, 0x3c90024,
+	   0x3db0024, 0x3ed0024, 0x3ff0024, 0x4110024 },
 };
=20
 static int xisc_parse_dt(struct device *dev, struct isc_device *isc)
@@ -480,7 +506,8 @@ static int microchip_xisc_probe(struct platform_device =
*pdev)
 	}
=20
 	isc->gamma_table =3D isc_sama7g5_gamma_table;
-	isc->gamma_max =3D 0;
+	isc->gamma_max =3D 2;
+	isc->gamma_def =3D 0;
=20
 	data =3D of_device_get_match_data(dev);
 	if (!data)
--=20
2.34.1

