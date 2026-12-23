Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031184;
	b=FGi8qRNK5cDWf8QC9pcJjnIBMOkUnELSzG9+2wp3sRF+q4NjSM18Y2KtmpR2PCChSMop
	 FNqeD9VNe04s76OC7NHrb99BaFG2iIeQAeihGZA4KqUPnvZ9G3cVVTanWvgS9jMJCBRuV
	 OQVu8HDjD72jT0BrI3aYhoLz7bhV9OoNSBRK9MaOHBCmDFjDR/eRLy4LP9F3qMQyGB8q6
	 vNLtm/IVUNks3imj3YrpYTroU/XuOPCEcLmVw04f0POK0GYQ9xi3mowuIath6EH6KReFk
	 Gwzt4i2F73fP2DNX4YSQNVh7cT8eFXL9o7e5mKe7nV1PdudXVC+Ggw9uS/b/U8ku+YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=OKQRyaHr26FQyMibUpwC4pkUFF69H+e/7XHFGWbco/E=;
	b=ExBTJ/3TtI5wYmfZA5oDSY8upOEW3PENHng+QywKfZ+lskohisF87hWljqO8k8xsHdPv
	 OchZeEM+3VAbYYlMUxGHo++ltdt6TT2IqFyz/W5fG/+/vGUNii1nVxVsWtrWeOqdGIu7/
	 dIiRUr2dUMcyBxG0krgWdKQQ986qPKHtXoUVUXrFHk3+CVaeMiFedA0eVfXHW5vYVi7eF
	 so5PhduAqo9+1VA1/i4FdD1ndgmW+NAbvmU1VYsfnm55XeZmeN5HB/yjTW6MMjEhsy4ew
	 N98UAZaruZL7N58pLnFMiLCTG/Ybl7VGnRyJp5TxYCvBXy0IFrVZopuO1dGvxcOwMnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qreqYnkd;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9AC606A31F;
	Wed, 23 Dec 2026 13:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF9AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=qreqYnkd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031183; x=1829567183;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/gx5YuZjvOOEUTxSiBBrBofzwDD1+onADNJfadhizn8=;
  b=qreqYnkd0c6EppEgYEAVlBo3My82FGnoILbRuV0qEdT+NRM1FF+RtAx4
   X1JZi9b0LYbiHmuFuQtkT2jRh5yJfRcRUF6r0+HnBEfLJZJGFO57Ad0Ug
   bquuvYfYwtV9dz6z+TMhqOP5z6OGJumXAe9o5Z3i6jMponJ+aAF5/MaSg
   PWnPmQ4U30hwiDlmTrM8RwMD8i0ZBOjNgwRhdi+eQJgZakZzfvdmg/3sc
   ypL+Y54z3ffr5zkjHXUX99nHy1tTpRnFT/GrhOztxarl9hWPeL53Dbmcz
   dwwks8n5JeP1zd7+Q74VDuehjQVNppDVyM282woI9xP51EgU4Vvg6JSlR
   w==;
X-CSE-ConnectionGUID: rPwLDt7tSjqJKxtFbVan7A==
X-CSE-MsgGUID: VEfh0hgkS9KJzoVGPMhBIg==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="235289756"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:23 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:22 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:19 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 09/14] media: microchip-isc: skip AWB on near-empty channels
Date: Wed, 23 Dec 2026 18:35:50 +0530
Message-ID: <20261223130555.697160-8-balakrishnan.s@microchip.com>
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

A channel with fewer than width * height / 64 pixels left after the trim
gives a noisy min, max and mean, which swings the gains on dark or flat
frames.

Track the kept pixel count in ctrls->total_pixels[]. Leave a channel at
offset 0 and gain 1.0 (1 << 9) when it has under width * height / 64
pixels, with a minimum of 64. Leave all gains alone when either green
channel is under the limit, since green is the reference for R and B.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-isc-base.c   | 19 +++++++++++++++++++
 .../media/platform/microchip/microchip-isc.h  |  1 +
 2 files changed, 20 insertions(+)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 6ad2bcaadc97..7f4e763e6aea 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1297,6 +1297,7 @@ static void isc_hist_count(struct isc_device *isc, u3=
2 *min, u32 *max)
 	/* No pixels, a zero average leaves the gains alone */
 	if (!total_pixels) {
 		ctrls->channel_avg[ctrls->hist_id] =3D 0;
+		ctrls->total_pixels[ctrls->hist_id] =3D 0;
 		*min =3D 0;
 		*max =3D HIST_ENTRIES - 2;
 		return;
@@ -1328,6 +1329,7 @@ static void isc_hist_count(struct isc_device *isc, u3=
2 *min, u32 *max)
 	}
=20
 	/* The minimum bin is occupied, so pixels is never zero */
+	ctrls->total_pixels[ctrls->hist_id] =3D pixels;
 	ctrls->channel_avg[ctrls->hist_id] =3D div_u64(weighted_sum, pixels);
=20
 	dev_dbg(isc->dev,
@@ -1341,6 +1343,7 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 	struct isc_device *isc =3D container_of(ctrls, struct isc_device, ctrls);
 	u32 *channel_avg =3D &ctrls->channel_avg[0];
 	u32 c, offset[4];
+	u32 min_pixels;
 	u64 avg =3D 0;
 	/* We compute two gains, stretch gain and grey world gain */
 	u32 s_gain[4], gw_gain[4];
@@ -1361,7 +1364,23 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 	if (!avg)
 		return;
=20
+	/* A channel under 1/64 of the frame, 64 pixels at least, is noise */
+	min_pixels =3D max(isc->fmt.fmt.pix.width * isc->fmt.fmt.pix.height >> 6,
+			 64u);
+
+	/* A noisy green skews the average the other gains aim for */
+	if (ctrls->total_pixels[ISC_HIS_CFG_MODE_GR] < min_pixels ||
+	    ctrls->total_pixels[ISC_HIS_CFG_MODE_GB] < min_pixels)
+		return;
+
 	for (c =3D ISC_HIS_CFG_MODE_GR; c <=3D ISC_HIS_CFG_MODE_B; c++) {
+		/* Leave the channel neutral, no offset and a gain of 1.0 */
+		if (ctrls->total_pixels[c] < min_pixels) {
+			ctrls->offset[c] =3D 0;
+			ctrls->gain[c] =3D 1 << 9;
+			continue;
+		}
+
 		/*
 		 * the color offset is the minimum value of the histogram.
 		 * we stretch this color to the full range by substracting
diff --git a/drivers/media/platform/microchip/microchip-isc.h b/drivers/med=
ia/platform/microchip/microchip-isc.h
index 1784c0089296..2c3efd2fc56e 100644
--- a/drivers/media/platform/microchip/microchip-isc.h
+++ b/drivers/media/platform/microchip/microchip-isc.h
@@ -160,6 +160,7 @@ struct isc_ctrls {
 #define HIST_MAX_INDEX		1
 	u32 hist_minmax[HIST_BAYER][2];
 	u32 channel_avg[HIST_BAYER];
+	u32 total_pixels[HIST_BAYER];
 };
=20
 #define ISC_PIPE_LINE_NODE_NUM	15
--=20
2.34.1

