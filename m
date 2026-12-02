Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194970;
	b=q5VEfa+pf7LvsGr7A9Qj+atwX7cebzS833ijuKpwQMDrooe0XSW47MwCOHOWFiO1SkjI
	 2/rCvtG0+d8lD/PiFd3Pbkddb8W9waGgLg1lnaLCqD2kyFph/gTeVRoE0YCUluT00kj8l
	 K4oU38ptrpeqVVBHLP36Q6GAgvZGCx2dhf5tD8qKDtyjIHxsXo3r8AZaS9iYdJaoS2JoA
	 cKDxGWl+zN2aKCYHk4Ow7dI9FvHB4/k3FUZFoRivfmioQPa1qunOpMkRs8CbECnaP03Gx
	 baW0fJo45G7B/oNuBUA5L4GpFFfVPSpX3EoLCOnxn1DrV+k5hzn/3djT9+AlZFOPcug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194970;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=awTUjtru4WVNoihDE5Rg7iT0Pp1LcORRHZfydcjuIvg=;
	b=K0H8m+ul1J+VKQq18UTWMkUvc943q/+GFAt16YHMY/5axmLdxr9tU5yfZ6KRP8mlMcII
	 9ydR/zffAFGTi/xLTF9YGLVxN83E8ETrsstM+fX/XvQaRQsxgi+lb1x0awgZis6VD02D/
	 6rs73zURR29le+v6g01f56XDbyIU6V7xY2M6C4ijHwB/9jfNk67PB+o6QIh58+q4lEf80
	 Sb1Ek7j2yec6CdObqP0Gi7fXnavNojsUaP1tJ8J5pwXtQ9okzJOMOkBDukhGW46XpRg/2
	 WH/2PEUO19vo4K2Mbt/JvzZSaPY8QhN9kxPPjEPqTOI4Hmim49igGC5tuui61qkqVpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Q3hBP8Up;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8169F606A31A;
	Wed,  2 Dec 2026 07:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8169F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=Q3hBP8Up
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796194969; x=1827730969;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=HGVhmIqen598t5p5TPxujmyzCawpATeJF0MlB+33Ph0=;
  b=Q3hBP8Up9S43bpm6nAbck2VZ/MoIrFohuGlJso5q1eIYGy9u8omZufah
   XWwn9JbwwwgDfaJ5y0g+cZHKBinhG1eATNkeuHFs+lkEfv4JU5lnvr1jE
   iGGKb0w42Wa2DDFF5BcB3L6ETjm3xtGRSoOsWPhtV0PLRDuEAavSxukM6
   kTrp2KxFChBWE59QBrT6s/EpJpZj9g2f+5aGErb9YjSk9XS93enPwG0tF
   XcZyKwASXWKNVWDca0fH3CddHe0NJKaUcBG64FbtDBcrHs8W0MJZEAK85
   Oi1rsMjBef2fvuIH2ATXc05wqBwzMTHmClkMAg402E6XROmZ+4AGjte4Q
   Q==;
X-CSE-ConnectionGUID: vv7FfcQBRZyxENOG/tFTCg==
X-CSE-MsgGUID: L9ZiHVXeQhGPl4+m71Juig==
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="67550223"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 00:02:48 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 2 Dec 2026 00:02:48 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Wed, 2 Dec 2026 00:02:45 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Date: Wed, 2 Dec 2026 12:32:45 +0530
Subject: [PATCH] media: microchip-isc: fix default gamma row for SAMA7G5
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261202-isc-gamma-fix-v1-v1-1-3862e1f60842@microchip.com>
X-B4-Tracking: v=1; b=H4sIAJTCD2sC/x2MQQqAMAwEvyI5GzCKpfgV8VBrWnOwSgsiFP9u8
 DIwDLsVCmfhAlNTIfMtRc6kQm0DfncpMsqmDn3XG1KgFI/RHYfDIA/ehMNK1lg2NAYLOrsya/k
 v5+V9P+NJTRJiAAAA
X-Change-ID: 20261202-isc-gamma-fix-v1-3b1868e615f8
To: Eugen Hristev <ehristev@kernel.org>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	Balakrishnan Sambath <balakrishnan.s@microchip.com>
X-Mailer: b4 0.14.3

The default row of isc_sama7g5_gamma_table is labelled 1/2.2 but its
64 words encode the 1/2.4 curve. The output is brighter than the label
says. Regenerate the row for 1/2.2 with the same bipartite encoding,
so the default matches its label.

Fixes: 91b4e487b0c6 ("media: microchip: add ISC driver as Microchip ISC")
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-sama7g5-isc.c     | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
index 9e78ea07b013..f5968e3b388d 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -321,17 +321,17 @@ static void isc_sama7g5_adapt_pipeline(struct isc_device *isc)
 static const u32 isc_sama7g5_gamma_table[][GAMMA_ENTRIES] = {
 	/* index 0 --> gamma bipartite */
 	{
-	      0x980,  0x4c0320,  0x650260,  0x7801e0,  0x8701a0,  0x940180,
-	   0xa00160,  0xab0120,  0xb40120,  0xbd0120,  0xc60100,  0xce0100,
-	   0xd600e0,  0xdd00e0,  0xe400e0,  0xeb00c0,  0xf100c0,  0xf700c0,
-	   0xfd00c0, 0x10300a0, 0x10800c0, 0x10e00a0, 0x11300a0, 0x11800a0,
-	  0x11d00a0, 0x12200a0, 0x12700a0, 0x12c0080, 0x13000a0, 0x1350080,
-	  0x13900a0, 0x13e0080, 0x1420076, 0x17d0062, 0x1ae0054, 0x1d8004a,
-	  0x1fd0044, 0x21f003e, 0x23e003a, 0x25b0036, 0x2760032, 0x28f0030,
-	  0x2a7002e, 0x2be002c, 0x2d4002c, 0x2ea0028, 0x2fe0028, 0x3120026,
-	  0x3250024, 0x3370024, 0x3490022, 0x35a0022, 0x36b0020, 0x37b0020,
-	  0x38b0020, 0x39b001e, 0x3aa001e, 0x3b9001c, 0x3c7001c, 0x3d5001c,
-	  0x3e3001c, 0x3f1001c, 0x3ff001a, 0x40c001a },
+	      0x780,  0x3c02c0,  0x520200,  0x6201c0,  0x700180,  0x7c0160,
+	   0x870140,  0x910120,  0x9a0100,  0xa20100,  0xaa0100,  0xb200e0,
+	   0xb900e0,  0xc000e0,  0xc700c0,  0xcd00c0,  0xd300c0,  0xd900c0,
+	   0xdf00a0,  0xe400c0,  0xea00a0,  0xef00a0,  0xf400a0,  0xf900a0,
+	   0xfe00a0, 0x10300a0, 0x1080080, 0x10c00a0, 0x1110080, 0x1150080,
+	  0x1190080, 0x11d00a0, 0x1220074, 0x15c0062, 0x18d0056, 0x1b8004c,
+	  0x1de0044, 0x2000040, 0x220003c, 0x23e0038, 0x25a0036, 0x2750034,
+	  0x28f0030, 0x2a7002e, 0x2be002e, 0x2d5002a, 0x2ea002a, 0x2ff0028,
+	  0x3130028, 0x3270026, 0x33a0024, 0x34c0024, 0x35e0024, 0x3700022,
+	  0x3810022, 0x3920020, 0x3a20022, 0x3b3001e, 0x3c20020, 0x3d2001e,
+	  0x3e1001e, 0x3f0001e, 0x3ff001c, 0x40d001c },
 };
 
 static int xisc_parse_dt(struct device *dev, struct isc_device *isc)

---
base-commit: 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b
change-id: 20261202-isc-gamma-fix-v1-3b1868e615f8

Best regards,
-- 
Balakrishnan Sambath <balakrishnan.s@microchip.com>

