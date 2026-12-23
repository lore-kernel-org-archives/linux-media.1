Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031187;
	b=wISg5YzXCSsr6cixJ6VL6nxSoHEnVoRHY9/FmOSxJ5vxSweD3T9nCmu0its2Npl2vn5S
	 mZrbEI6JRLso6OA3h6twATI+CTvVVH5gB0SCzALoZO/YPM6PlQDlvfbcj7XCA+KjjQQsy
	 WFT7pr41YCQ0K+gJYtA+Ki7dX/huXQtPh/bWOxlOp8dr/FbK+aSkcy0BgLe98JH6Yo+F+
	 RolNHfRMxCwyOp5Wkr6pn8o5IA5CzPovIptIxd2o5UV2Cy9CoA/Mhv2Ur9YgSIEvWYobX
	 ewmccLS44rScaeqWOm+gyjDsi4RyRfQsN4FaSB/I+ASsT8JOGRZO2o1gl7OSc8iIP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031187;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=CDUsM5C3+uuGhmRihutWqGjusz2QTKi40onMSz1xFNI=;
	b=a3piSaoMVpVqcSaYf4Jx/aoeZEP1feht2G+pgyHKsKvJ9Lsvx1PVaEbqPBJiZXm2qQZ5
	 GX2E5TrImSt2ueXW5cVdZzZb9oVv6tY6M5J5MlaVcER5Ba2pu0TcVhKi6X9uFS+1G/Jgn
	 bMh83gG38kuZr5/5K9T5TaG6Ig1Pj5qO3iYWxVsGCk+M7UrVGqQq3dptHAf1Y9m7FvQf/
	 0mkrG8Nd/vrgJqzFg6HTdDBB65gxvW0HPFU5mbuPT742kqb/nqfnsxVMmDS9VObE9gtKP
	 QpsNjNOhD0sdvXPFiVEog4vYuJs9pTWo8pNug8OSUQesfbZRoS50lTopq0WH+fplOpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hUEt+fys;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11824606A689;
	Wed, 23 Dec 2026 13:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11824606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=hUEt+fys
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031188; x=1829567188;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rSTD5gSAxcRKGV0g49ge1ayAm6N9rrQFTVhHK7ugTDc=;
  b=hUEt+fysd4l5PU3JUbFODTHvJ0Tq7/YBSz7gYn/V9tZtMRxdEXSJ1ZK1
   TmrxgWaVMxduvG4JdGH+rQKimAsae5RsuJXIrO33fc+ReclXLCGIu2Qlo
   XEcqujS/W63V9qK37AGbUURe6Lykxb4BVTYjO5HnfvOxKa3cxiQ29TNPj
   4cxWonXNd/z3nsT2TETwbpTXwNvKBu+1RR+6LNrMMYojXFb6jQY/YnL3J
   vtcWiDNBfi2GTx1AzVvSVQmk+ADYX9ssrBYU1IN80DoakpgYB3Im1LNft
   R63FUg2W4UN2R06aj1xSmuN5P0nMLpvoe0hdQssSNl9XHfxoUEtC65ho0
   A==;
X-CSE-ConnectionGUID: 33Wp7pTYQ2qWZ3lX9Ifl5Q==
X-CSE-MsgGUID: DRDnvJMnTQm03dUtWKD41Q==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="68296156"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:27 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:25 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:22 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 10/14] media: microchip-isc: do the AWB gain product in 64 bits
Date: Wed, 23 Dec 2026 18:35:51 +0530
Message-ID: <20261223130555.697160-9-balakrishnan.s@microchip.com>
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

s_gain and gw_gain are Q9, so their product is Q18 and wraps a u32 when
both gains are large enough that it exceeds 32 bits. Multiply in u64 and
clamp the Q9 result to GENMASK(12, 0), the gain field width.

Fixes: 73c1a577b839 ("media: atmel: atmel-isc: reworked white balance featu=
re")
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-base.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 7f4e763e6aea..5109fafa05f9 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1430,11 +1430,9 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 			"isc wb: component %d, s_gain %u, gw_gain %u\n",
 			c, s_gain[c], gw_gain[c]);
 		/* multiply both gains and adjust for decimals */
-		ctrls->gain[c] =3D s_gain[c] * gw_gain[c];
-		ctrls->gain[c] >>=3D 9;
-
-		/* make sure we are not out of range */
-		ctrls->gain[c] =3D clamp_val(ctrls->gain[c], 0, GENMASK(12, 0));
+		/* the product of two Q9 gains can exceed 32 bits */
+		ctrls->gain[c] =3D min_t(u64, ((u64)s_gain[c] * gw_gain[c]) >> 9,
+				       GENMASK(12, 0));
=20
 		dev_dbg(isc->dev, "isc wb: component %d, final gain %u\n",
 			c, ctrls->gain[c]);
--=20
2.34.1

