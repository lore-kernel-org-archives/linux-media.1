Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031177;
	b=cjEXmYiStcwQEtW7goMP0bfTgFrOVNHVGD5Z2WxT9DhvMqDUytDv4IQshkT6FN61x2MP
	 aPDEH8TR7y+rQN6EfOsYIM+o30qv9i6YZ3oYnuuzlNuyHNkWL2IIcaipt1IBy5w7AQ6Z6
	 PUVcthQUMKTvlakDn+i+8MXMWw4+R5z5yerRVT1VeQ4uUG8KKZqVzKQ7vqeCXbCevR9Yv
	 yZ9OInG4XxymNdHR9Fes6/7rjTaeypRjvfizr8TxrbA6nWbuaVbK5o49X2rdEorYnGFri
	 3+g5elnFaVpOGkMgE26NLAU9Q4fYtFevmoZr28gT5Omo+czZLItSccExw1E5vJPxd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031177;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=0v3J8ooXiSZl6LEH7+OVobVDj7DvkYmqj7YgQSvGetA=;
	b=nrOu6LaFLTl5X6wLHMxjvSdpeHw7MjWOvuep3s2par74CHTVVvxnsE4YeRyXTVRsjG9i
	 EVpF1Zy1zOjpfEkBGvYtV5Wpb02hQQ6cmeKi3x36NXUlPwV2BiniJkB8fwU/UCZzKye1h
	 ahab4LFII62FItUtPpLq2iyuljiBaTkpJJPl9bVXzCCiGkcKP6TpChfonmjmUnuVV1O2X
	 VclVhY4traZz1b8C5175Zh+CQWbtk9VZBSKxT5mSQzFCc/beC3J3qCJZ6h5U3Lwcljf1s
	 L8YbHTpNPt3PJpyfTEg3WfETmuQJAZeDpeABxLgmZPgvgNh84GEjFaukU/BPMDlJUgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=L5zTvrCw;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A46606A33A;
	Wed, 23 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15A46606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=L5zTvrCw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031177; x=1829567177;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pmUoz0HddsXR6LbLgZbfrm5LmSuBdSVfbhcby+2K8Ms=;
  b=L5zTvrCw1byXY0evOO+cUha8TIjZpAecTdtNB2FxfFeXsxhX260/1kQ6
   NvwBd9cjw+iDcoKMTF0bXangxSf3WJuQxSM2hRBh314iZWV3rhsOOH29s
   tLXJReIguStef2vDAADdIqWES+MPl0f9qwT9cy1ghhK2c2JL3dksYaZch
   m7TC/++5L1IQu5yNcXsd9EeKCSGfrf/aBZah2j2vbLRs8Nn/++YlUG2OE
   aILK5bDzQc0MDcpg7VCbLzCvUKXAfcaVugjPDgzrF+lo/y5oRoQkvkrRi
   yGNXibUpYFgcLssMABKI+a6EkeWtcIy7yHndxaECiCfOtP1BqR0YFlRaY
   A==;
X-CSE-ConnectionGUID: /skohK07TkigtP6YMtTF1g==
X-CSE-MsgGUID: l7k0vqt6RmaEU9CJRKNz5A==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="299708299"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:17 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:15 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:13 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 07/14] media: microchip-isc: fix histogram bin index for AWB
Date: Wed, 23 Dec 2026 18:35:48 +0530
Message-ID: <20261223130555.697160-6-balakrishnan.s@microchip.com>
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

isc_hist_count() advances hist_entry after each use, so bin i - 1 is
weighted as i. Sum, min and max are all one bin high.

Index hist_entry[i] directly. min is now the raw bin, so isc_wb_update()
drops the old minus one.

Fixes: 93d4a26c3dab ("[media] atmel-isc: add the isc pipeline function")
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../platform/microchip/microchip-isc-base.c   | 21 +++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 168ec390ba5e..2e937f1431a9 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1279,6 +1279,7 @@ static void isc_hist_count(struct isc_device *isc, u3=
2 *min, u32 *max)
 	struct isc_ctrls *ctrls =3D &isc->ctrls;
 	u32 *hist_count =3D &ctrls->hist_count[ctrls->hist_id];
 	u32 *hist_entry =3D &ctrls->hist_entry[0];
+	bool seen =3D false;
 	u32 i;
=20
 	*min =3D 0;
@@ -1292,17 +1293,17 @@ static void isc_hist_count(struct isc_device *isc, =
u32 *min, u32 *max)
 	 * we deliberately ignore the end of the histogram,
 	 * the most white pixels
 	 */
-	for (i =3D 1; i < HIST_ENTRIES; i++) {
-		if (*hist_entry && !*min)
+	for (i =3D 0; i < HIST_ENTRIES - 1; i++) {
+		if (!hist_entry[i])
+			continue;
+		if (!seen) {
 			*min =3D i;
-		if (*hist_entry)
-			*max =3D i;
-		*hist_count +=3D i * (*hist_entry++);
+			seen =3D true;
+		}
+		*max =3D i;
+		*hist_count +=3D i * hist_entry[i];
 	}
=20
-	if (!*min)
-		*min =3D 1;
-
 	dev_dbg(isc->dev, "isc wb: hist_id %u, hist_count %u",
 		ctrls->hist_id, *hist_count);
 }
@@ -1340,15 +1341,13 @@ static void isc_wb_update(struct isc_ctrls *ctrls)
 		 */
 		offset[c] =3D ctrls->hist_minmax[c][HIST_MIN_INDEX];
 		/*
-		 * The offset is always at least 1. If the offset is 1, we do
-		 * not need to adjust it, so our result must be zero.
 		 * the offset is computed in a histogram on 9 bits (0..512)
 		 * but the offset in register is based on
 		 * 12 bits pipeline (0..4096).
 		 * we need to shift with the 3 bits that the histogram is
 		 * ignoring
 		 */
-		ctrls->offset[c] =3D (offset[c] - 1) << 3;
+		ctrls->offset[c] =3D offset[c] << 3;
=20
 		/*
 		 * the offset is then taken and converted to 2's complements,
--=20
2.34.1

