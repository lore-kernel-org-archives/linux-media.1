Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031180;
	b=3V5zCOj6pYBF0sx6FC2ur8+Byo+L8wfOdb9NyIFCxY8bm49PWXcSSy9KfRnfEsY6I3Vx
	 SyPauZkl86kex0FP4zZ+CJ/dvOLWMlNMcdUTP729pGQCLCjYU6rNPkf6rJt8R7Gntta1V
	 bBKcTTPCx1P4dqau5/93TuKS2kBAuseDVoTDk5KtfaGpl07FII0uo0E+ow9SDZ9bMtYuA
	 8P/b/ke8Gk17S65ZoGqEUQlSNK8KDUuHOrAMpmWaElja9ML1gOmKio3TP67IArMsf932P
	 jjWUdUPXLuPQYrD07vpTveM4WabwMKWWibqlEeso9emSB3Il5I2UBHU1hyuLsp90djg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031180;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=B1zriTN3bo9VcSJDcOyrRwAxqbLZ7kPyYLjcGI4tq68=;
	b=Z8TDTclIzqScL6XrEmY7EYc4o15I/C9DLzSDS/fQhz04a66JLQfCFTKl+Qc1ydfIVg8Q
	 k+vDtkWrJ9EbaQM5J8Wdvg351j/V3ak2pSMWD2v2rdyZ/GO779jzJISkxcMFevI3AmEYQ
	 Y9+Kyo/C+HhO4x3u6KLRuKzf2rqmVViLvBmtKOVorsXPO3de3oNWWJdwWxdG9RO0DSWRa
	 Y0Cy92QcReokyIEwjhIXpmghm07Lj8YGwZTAe/eVE2dGhPSFSNH1G7yQjZjx2B6PO1AQi
	 AxPZXhgX0GeB5GAFCOcxNZx0srOk+e4OHfMeeNBL+U9FOsDnKav/C6Qq7qfLu+jxtPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=PV16f4xI;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A616606A33B;
	Wed, 23 Dec 2026 13:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A616606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=PV16f4xI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031180; x=1829567180;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=FEMN5w3LhcvPVxZ9622tf/c24Z/6a6+9d7skXmWsdpc=;
  b=PV16f4xIHBUPHQk4Uww1BM+477LpNOlIHgLPdG/hq/NL7hpDFJGZCMbu
   qohxEs19gX8cLMd4LVWSOvghZYznnBnoNHZ8LR0pVK53EIPe+D5dbkMZ8
   avgPx8w10Y2EesHqwMXf+PxirjyQ3bq2dwdKNcdub8KuBX2dLED84gfiy
   Nqx0R/2xedSCHFfrPO4uXOUEaBeTzF9zxsM495+Ui61Gg8uyqawKVYCU1
   UPIaP7vITQQaeMiySkPBy2Tm3YPK87VDdK1ZGEGvJoE83aj1mNXzStWMX
   q6YW0VmsoM4f9UIODcvrr+gKMSyzBNDyzVSfFuZF9M+IOjoWx/rZ4vRJw
   Q==;
X-CSE-ConnectionGUID: xtxLYdvcTgi+dMLiTt2s4A==
X-CSE-MsgGUID: DsycmFd1QLC5v8E2VYVnZA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299708303"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:20 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:18 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:16 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 08/14] media: microchip-isc: trim outliers in the AWB average
Date: Wed, 23 Dec 2026 18:35:49 +0530
Message-ID: <20261223130555.697160-7-balakrishnan.s@microchip.com>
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

Skip the darkest and brightest 2% of each channel histogram
(ISC_AWB_OUTLIER_DIV) when picking min and max, so isolated hot or dark
pixels do not set the stretch range.

Use the mean of the kept bins in ctrls->channel_avg[] instead of the raw
sum hist_count[]. The kept pixel count differs per channel, so raw sums do
not compare across channels. An empty histogram reports zero, so the green
check in isc_wb_update() still returns early.

The trim counts bins 0 to 510. The last bin stays out as before.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-isc-base.c   | 78 +++++++++++++------
 .../media/platform/microchip/microchip-isc.h  |  2 +-
 2 files changed, 54 insertions(+), 26 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 2e937f1431a9..6ad2bcaadc97 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -40,6 +40,9 @@
 	(((mbus_code) =3D=3D MEDIA_BUS_FMT_Y10_1X10) | \
 	(((mbus_code) =3D=3D MEDIA_BUS_FMT_Y8_1X8)))
=20
+/* Skip the darkest and brightest 2% of the histogram as outliers */
+#define ISC_AWB_OUTLIER_DIV	50
+
 static inline void isc_update_v4l2_ctrls(struct isc_device *isc)
 {
 	struct isc_ctrls *ctrls =3D &isc->ctrls;
@@ -1277,41 +1280,66 @@ static void isc_hist_count(struct isc_device *isc, =
u32 *min, u32 *max)
 {
 	struct regmap *regmap =3D isc->regmap;
 	struct isc_ctrls *ctrls =3D &isc->ctrls;
-	u32 *hist_count =3D &ctrls->hist_count[ctrls->hist_id];
 	u32 *hist_entry =3D &ctrls->hist_entry[0];
-	bool seen =3D false;
+	u32 cumulative, outlier;
+	u64 weighted_sum =3D 0;
+	u32 total_pixels =3D 0;
+	u32 pixels =3D 0;
 	u32 i;
=20
-	*min =3D 0;
-	*max =3D HIST_ENTRIES;
-
 	regmap_bulk_read(regmap, ISC_HIS_ENTRY + isc->offsets.his_entry,
 			 hist_entry, HIST_ENTRIES);
=20
-	*hist_count =3D 0;
-	/*
-	 * we deliberately ignore the end of the histogram,
-	 * the most white pixels
-	 */
+	/* The last bin, the most white pixels, is deliberately left out */
+	for (i =3D 0; i < HIST_ENTRIES - 1; i++)
+		total_pixels +=3D hist_entry[i];
+
+	/* No pixels, a zero average leaves the gains alone */
+	if (!total_pixels) {
+		ctrls->channel_avg[ctrls->hist_id] =3D 0;
+		*min =3D 0;
+		*max =3D HIST_ENTRIES - 2;
+		return;
+	}
+
+	outlier =3D total_pixels / ISC_AWB_OUTLIER_DIV;
+
+	/* The effective minimum skips the dark outliers */
+	cumulative =3D 0;
 	for (i =3D 0; i < HIST_ENTRIES - 1; i++) {
-		if (!hist_entry[i])
-			continue;
-		if (!seen) {
-			*min =3D i;
-			seen =3D true;
-		}
-		*max =3D i;
-		*hist_count +=3D i * hist_entry[i];
+		cumulative +=3D hist_entry[i];
+		if (cumulative > outlier)
+			break;
+	}
+	*min =3D i;
+
+	/* The maximum skips the bright ones and stops at the minimum */
+	cumulative =3D 0;
+	for (i =3D HIST_ENTRIES - 2; i > *min; i--) {
+		cumulative +=3D hist_entry[i];
+		if (cumulative > outlier)
+			break;
 	}
+	*max =3D i;
=20
-	dev_dbg(isc->dev, "isc wb: hist_id %u, hist_count %u",
-		ctrls->hist_id, *hist_count);
+	for (i =3D *min; i <=3D *max; i++) {
+		pixels +=3D hist_entry[i];
+		weighted_sum +=3D (u64)i * hist_entry[i];
+	}
+
+	/* The minimum bin is occupied, so pixels is never zero */
+	ctrls->channel_avg[ctrls->hist_id] =3D div_u64(weighted_sum, pixels);
+
+	dev_dbg(isc->dev,
+		"isc wb: hist_id %u, avg %u, range [%u,%u], total %u\n",
+		ctrls->hist_id, ctrls->channel_avg[ctrls->hist_id],
+		*min, *max, total_pixels);
 }
=20
 static void isc_wb_update(struct isc_ctrls *ctrls)
 {
 	struct isc_device *isc =3D container_of(ctrls, struct isc_device, ctrls);
-	u32 *hist_count =3D &ctrls->hist_count[0];
+	u32 *channel_avg =3D &ctrls->channel_avg[0];
 	u32 c, offset[4];
 	u64 avg =3D 0;
 	/* We compute two gains, stretch gain and grey world gain */
@@ -1323,8 +1351,8 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 	 * Thus we want to keep Green as fixed and adjust only Red/Blue
 	 * Compute the average of the both green channels first
 	 */
-	avg =3D (u64)hist_count[ISC_HIS_CFG_MODE_GR] +
-		(u64)hist_count[ISC_HIS_CFG_MODE_GB];
+	avg =3D (u64)channel_avg[ISC_HIS_CFG_MODE_GR] +
+		(u64)channel_avg[ISC_HIS_CFG_MODE_GB];
 	avg >>=3D 1;
=20
 	dev_dbg(isc->dev, "isc wb: green components average %llu\n", avg);
@@ -1374,8 +1402,8 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 		 * If it happens that the component is zero, use the
 		 * fixed point value : 1.0 gain.
 		 */
-		if (hist_count[c])
-			gw_gain[c] =3D div_u64(avg << 9, hist_count[c]);
+		if (channel_avg[c])
+			gw_gain[c] =3D div_u64(avg << 9, channel_avg[c]);
 		else
 			gw_gain[c] =3D 1 << 9;
=20
diff --git a/drivers/media/platform/microchip/microchip-isc.h b/drivers/med=
ia/platform/microchip/microchip-isc.h
index ccb566e5e627..1784c0089296 100644
--- a/drivers/media/platform/microchip/microchip-isc.h
+++ b/drivers/media/platform/microchip/microchip-isc.h
@@ -154,12 +154,12 @@ struct isc_ctrls {
 	s32 offset[HIST_BAYER];
=20
 	u32 hist_entry[HIST_ENTRIES];
-	u32 hist_count[HIST_BAYER];
 	u8 hist_id;
 	u8 hist_stat;
 #define HIST_MIN_INDEX		0
 #define HIST_MAX_INDEX		1
 	u32 hist_minmax[HIST_BAYER][2];
+	u32 channel_avg[HIST_BAYER];
 };
=20
 #define ISC_PIPE_LINE_NODE_NUM	15
--=20
2.34.1

