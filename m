Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031194;
	b=E2W/dSbMbuUlAhHQU4gSH5lMIytk1AAIg3mJmIrSevUHEZ8MEHreBkthFK4R1tPW/j23
	 NF7LhXoBBDuCNnMmH47KWlrQ6aW/DCIlur0+yQSqD4uxMV/Luti0blxEgBg/QCg76/iSl
	 mnLHmi/2DWCS5PJIb3XTCp054ljFdfMD5K1B64/wMK/Q9LPRyzBjv8mpwWhAPdE+SqB6p
	 oerzt9Ipd701gdH0uG5XrhDQXvcKHaMnSpgpi1MSBaSmf4r29n4VB+rgQv+QsELIeKCqA
	 aCzRt/54RFT6LvrnBFMeMXV8SeV4y1T6PKBlJh2Y2iNKuqlYDN21Cy08MTi1GwQdySw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031194;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=61ErCKjWgpJutykWJTsyI1ZpsZHtZxU1zOmmW8TVrmE=;
	b=LyP+WuwPWPG1EFkcXOPynK/md4nHIvbTd3cDfQbH8dZKCQnCLQZSEtDbX80TjtR5ulWe
	 liw8itkY4HmQx8KGRm0npKkY/DrZopO5QQBIQVfOXYwI/eQ1QSLQPr0FSRsVJN1i8zgWg
	 bEmQgjJuuqidFxHc1e+VlA7gwnwaiKAoBsGKu+14zU7TB1acsbwRgBCWlkD4L9DTuHylf
	 SS0uVKgonrpoD+JzjZaR8bCNd4FwjzSK2mMRO2ATzamhVdOADONFjfY/dPuCuur2RYouZ
	 uR97AIZQAQhZXo2dJRfcGhaQLkM6Gey1NRGs2eY5YSnlahXdX0wLwFIzUQAN+LankFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pfaKL7jA;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACB0606A33A;
	Wed, 23 Dec 2026 13:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACB0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=pfaKL7jA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031193; x=1829567193;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=lgkQUXk89UuLpdrbNfx0nwI4zi+TpGdLc6T6cGkfVRs=;
  b=pfaKL7jAzzpI+52RjhdYL0QLMvAw7mcSN2r23ZOqf/HplNp16V52kZdF
   fQ+p80HxvSn1bM2C2zCJ/3sYQfsPAwsBd7T+JwDcqEDUzjYUvMV6lgcM6
   3NVoi15C0XkyHgv0AFmQFrkPDaTcU4uzPvvORgbia8LFYdwrdtJufamHq
   dJnuPNiN3sIA8O2lwSiKwewbsZ/I0DeUZ8191BCHcTOUdY+/taeX/iNlW
   +OXLRpuBPrZKPo+NmKn9MQRE5WndVI9sf0YmChxB7f/utovXkjJ7HVGfq
   vxDVUHJp3fwWTobYZYlRL+qcKwJYCrDUibrG8xyNvLJ7pjp9N6sPKam/R
   w==;
X-CSE-ConnectionGUID: hOTpGlvxSKe2Zr91codiLA==
X-CSE-MsgGUID: mVAlbcqQSmymPh+ZVmlX/Q==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="79391404"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:33 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:32 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:29 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 12/14] media: microchip-isc: cap AWB grey world gain at 4.0
Date: Wed, 23 Dec 2026 18:35:53 +0530
Message-ID: <20261223130555.697160-11-balakrishnan.s@microchip.com>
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

A dim channel can push the grey world gain above 4.0. Clamp it to 4.0
(4u << 9) before the stretch product.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-base.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 5109fafa05f9..a0a40c1bfffe 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -43,6 +43,9 @@
 /* Skip the darkest and brightest 2% of the histogram as outliers */
 #define ISC_AWB_OUTLIER_DIV	50
=20
+/* Cap grey-world gain at 4.0 (Q9) so a dim channel cannot run away */
+#define ISC_AWB_GW_GAIN_MAX	(4u << 9)
+
 static inline void isc_update_v4l2_ctrls(struct isc_device *isc)
 {
 	struct isc_ctrls *ctrls =3D &isc->ctrls;
@@ -1426,6 +1429,8 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 		else
 			gw_gain[c] =3D 1 << 9;
=20
+		gw_gain[c] =3D min_t(u32, gw_gain[c], ISC_AWB_GW_GAIN_MAX);
+
 		dev_dbg(isc->dev,
 			"isc wb: component %d, s_gain %u, gw_gain %u\n",
 			c, s_gain[c], gw_gain[c]);
--=20
2.34.1

