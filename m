Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031168;
	b=NAg5NkJBxKlrWedEpPkr6JTf1/X0HJuRfl0lCATVNd9OD9WiyhFpB8VRXkwvziz2vgqo
	 HBeNxV8/1ao/aJGeznC1ukKkvthsq6rb7xu071HckYHgJ6F31ybSByhnTel9Tgfjo/x3t
	 1T6gSDQtlXNYyo+GALLviPJLoJnhmFapF+a4nD9aFau0WfgcKFoCoKR5K6pHStO/xoCm7
	 i6UkmvjotfcM582nDjfaB6vcv6dXska2qekRQN0kQ24S4ypFa9AWb4YUFFsGpPtcMR1Mt
	 Q9+ZLgUt3A3VaFRUT05+otx07+WnYw46zm+oMAApa4ruzoeVNAwn74Y3tcrpW2Z+zyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=VbFVRhGYoFSJMb55bYWBibQPwppm6Y2ESFbhXMuB0jg=;
	b=HHFFR4NvBydvITJ0wFkNg6gkNrOnL6MIhPDytvYTu5TmBeqsJilHrT8H3Et2de74dIWt
	 OWLy7m9x7WqO8NKuez9yMDJcZKGtuF2QAtBdl4ctTp3DoHbpWofDctufXLxUjg3XyOZly
	 vCNwKoldBswKpp/qt9o4UwSKqTIuIsJ6rqHKYTle0iPSY6W3zwSwXvRT2pLYvf9YrmL1x
	 bByzbtk/ascNdvha9z43VO3/uS7LkJijTa5KDa2cdxBeQQPxSEYwse8vAKltS57vDbeyz
	 1h1wm58vxXbPF8RGBYHte4W94g2GkdTgNmiXzTD9YfOqAdSo3uLuBxgxm9Yu9GS7UnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=WDSciMx5;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAF3606A689;
	Wed, 23 Dec 2026 13:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAF3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=WDSciMx5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031167; x=1829567167;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=4zL87R4katPqIRGSg3dvDWb4UHxDGD5lSyZDB1VzvYY=;
  b=WDSciMx5wSxcv7TdqyGhgzZgeQAhBcAdQLnB2wqlpKmRlK0WBwaJhcSp
   U7Pw9PYAPwRp+mMsJ6PkyG1+//JoX4IDY5zZgOjC5wCJNjcyGCR4thrje
   LvYdKbQyG+eaBQPeoVOSb0sJygO27zHaYd1DAc132Dxps94YGirFr/Gwk
   jOdAcQ0NowHvSCQ5ZvcRJ1GlWhuh4t7wy/7Imnwe0rilaVOXugCga0t69
   1gPeBltUIhw9VhuMhT2lG1cJTPRZhbrd6973B0uXwSNP8Q2MFLzUEKXcf
   1DlwYc0X79WI9Z+nB4U/I+FTWX73vLcumkO3SofGWESym7IT9ptUNvOJu
   Q==;
X-CSE-ConnectionGUID: tGh2dg99Q42Mp24aJHjgpg==
X-CSE-MsgGUID: qEe56tiOSZW8ozpJwKL+Og==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="79391375"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 06:06:06 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Wed, 23 Dec 2026 06:06:06 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:03 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 04/14] media: microchip-isc: keep WB on SAMA7G5 Bayer output
Date: Wed, 23 Dec 2026 18:35:45 +0530
Message-ID: <20261223130555.697160-3-balakrishnan.s@microchip.com>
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

Set bits_pipeline to WB_ENABLE only for raw formats in
isc_sama7g5_adapt_pipeline(). With DPC_BLCENABLE now in
ISC_SAMA7G5_PIPELINE, raw formats would otherwise get DPC black level
correction too. Y10 is not in the raw format list, so this path does not
change it.

Arm the histogram and activate do_wb_ctrl only when WB_ENABLE is set in
bits_pipeline, including the AWB auto restart path.

Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@micro=
chip.com>
Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microch=
ip.com>
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 drivers/media/platform/microchip/microchip-isc-base.c |  7 +++++--
 .../media/platform/microchip/microchip-sama7g5-isc.c  | 11 +++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/driver=
s/media/platform/microchip/microchip-isc-base.c
index 963d5fd53b58..4cbdc43da715 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -316,8 +316,9 @@ static int isc_configure(struct isc_device *isc)
 	/*
 	 * The current implemented histogram is available for RAW R, B, GB, GR
 	 * channels. We need to check if sensor is outputting RAW BAYER
+	 * and that the pipeline still has the WB stage.
 	 */
-	if (isc->ctrls.awb &&
+	if (isc->ctrls.awb && (pipeline & WB_ENABLE) &&
 	    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
 		isc_set_histogram(isc, true);
 	else
@@ -387,7 +388,8 @@ static int isc_start_streaming(struct vb2_queue *vq, un=
signed int count)
 	spin_unlock_irqrestore(&isc->dma_queue_lock, flags);
=20
 	/* if we streaming from RAW, we can do one-shot white balance adj */
-	if (ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
+	if (ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code) &&
+	    (isc->config.bits_pipeline & WB_ENABLE))
 		v4l2_ctrl_activate(isc->do_wb_ctrl, true);
=20
 	return 0;
@@ -1539,6 +1541,7 @@ static int isc_s_awb_ctrl(struct v4l2_ctrl *ctrl)
=20
 		/* if we have autowhitebalance on, start histogram procedure */
 		if (ctrls->awb =3D=3D ISC_WB_AUTO &&
+		    (isc->config.bits_pipeline & WB_ENABLE) &&
 		    vb2_is_streaming(&isc->vb2_vidq) &&
 		    ISC_IS_FORMAT_RAW(isc->config.sd_format->mbus_code))
 			isc_set_histogram(isc, true);
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index 57cc00c5593f..ade810377413 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -335,6 +335,17 @@ static void isc_sama7g5_config_rlp(struct isc_device *=
isc)
=20
 static void isc_sama7g5_adapt_pipeline(struct isc_device *isc)
 {
+	const struct isc_format *fmt;
+	u32 i;
+
+	for (i =3D 0; i < isc->controller_formats_size; i++) {
+		fmt =3D &isc->controller_formats[i];
+		if (fmt->fourcc =3D=3D isc->try_config.fourcc && fmt->raw) {
+			isc->try_config.bits_pipeline =3D WB_ENABLE;
+			return;
+		}
+	}
+
 	isc->try_config.bits_pipeline &=3D ISC_SAMA7G5_PIPELINE;
 }
=20
--=20
2.34.1

