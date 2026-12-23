Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031161;
	b=LxthDzcjCm8vVmECrGvbZ2+QTbI8TtWNVFmXExfIV7UuYrfRPaTFH217xovO8U9q4SHL
	 9oFC+dwJxSGHzwzA2unwDpWxu/smj4AtR4KHt5mW7ngiJPnps4Iv6DJdjnwzEr9XIbU0l
	 J9bN04LqW10lxHj9qZMKRIjU1jevpScEhkLDDWZ4mNo8xGvGzE8tQxHB9sKyKD74Uf35g
	 3aPXnA4w4/KbtUL0gJSMjzhilOBaWF/qZsoleOcik3YwWxe7NwcTRdbFmSr8brEcz7Ncm
	 dl87TzFjsDfPN+T2VbmvpINWYjhaoxdoArKHmGFSo3Nbxt+rIeWgdHcc6L5qzRwrVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=y8U0cJBdrr13cHjFgJQric+fbLu6JwrQhvo4gLBKktw=;
	b=XeiBgm74Sg7oPiFstjMSX3DFU898qvvX1F6KlSD+M4HXGwS7N/brSDnDRDRa+vIE0LtV
	 abYmTSjrwasYE1Kxazd2wgJ3+PjuNIfQOITBurbFB0KxdWRh4ABJMr+57HJrjXiO56hu6
	 h7lMA7qJOYlz2kOIL0WyrwreZXDyv5B8+h2tg44LcVfEo4qHPEDnmJvb5aKIKbWWOvycZ
	 CNkqu1ltMQYI/c5tPv8OBE1Hg+npFXy8634veM1VQnHFeAHMzneqUdx43D+dC44GyqU4a
	 1sBskzPoHNy6rscwPt8TV5/kdM/vsjDNOhC0GvdeCagROcMdPuBEAgNmBIez3T7ps+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tKlNuv43;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1E7606A31F;
	Wed, 23 Dec 2026 13:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B1E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=tKlNuv43
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031161; x=1829567161;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TGR/63gSB/KPP1AHJR12VYfw6/34kdLCL3Bspj0/1Bg=;
  b=tKlNuv43XxUqdkDt/fRhuOcmhwU60uYW9tt1dAVOH3e/gXs4N9YnRddc
   0JzWkxhwsUipFomilMZWfpqQPWqRxBfia9axA56H65MTpXSm/IfBnXya3
   3iDIB1S6I2l+/l35qcWYZIYlZg1zf2Jv+wnTTPUAttvoVlSY/8XPu9Nie
   mQDS18WJNeb6Slm8/nICTAKL+zHVnQMbMSQ2rAKQsdzyzr//B/RUpbRoh
   rx18554DbcBCAzia8LDx1T8h0dLNGSIE9Udmx100HeuJZrKmq/vFClueh
   l8iqtFMrnvsR7pn5xGn+G8Xn9F6Eo2vjHEw8cBaFamnjXpKijcvxIU+94
   A==;
X-CSE-ConnectionGUID: a7avMS5wT8qdtRyzvjulbg==
X-CSE-MsgGUID: RXWeUEw0QnGElCrv1J2mYQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="67275647"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:00 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:05:59 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:05:56 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 02/14] media: microchip-isc: set SAM9X7 maximum resolution per SoC
Date: Wed, 23 Dec 2026 18:35:43 +0530
Message-ID: <20261223130555.697160-1-balakrishnan.s@microchip.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223130545.696994-1-balakrishnan.s@microchip.com>
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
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

SAM9X7 tops out at 2560x1920, SAMA7G5 at 3264x2464. Take the limits from
of_device_get_match_data(). of_machine_is_compatible() only checks the
root node.

Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@micro=
chip.com>
Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microch=
ip.com>
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../microchip/microchip-sama7g5-isc.c         | 29 +++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index 31a5681fadcf..2f4f69b78b5e 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -35,6 +35,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of.h>
+#include <linux/of_device.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -53,8 +54,20 @@
 #include "microchip-isc-regs.h"
 #include "microchip-isc.h"
=20
-#define ISC_SAMA7G5_MAX_SUPPORT_WIDTH   3264
-#define ISC_SAMA7G5_MAX_SUPPORT_HEIGHT  2464
+struct isc_xisc_data {
+	u32 max_width;
+	u32 max_height;
+};
+
+static const struct isc_xisc_data isc_sama7g5_data =3D {
+	.max_width =3D 3264,
+	.max_height =3D 2464,
+};
+
+static const struct isc_xisc_data isc_sam9x7_data =3D {
+	.max_width =3D 2560,
+	.max_height =3D 1920,
+};
=20
 #define ISC_SAMA7G5_PIPELINE \
 	(WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | CSC_ENABLE | \
@@ -402,6 +415,7 @@ static int microchip_xisc_probe(struct platform_device =
*pdev)
 	struct isc_device *isc;
 	void __iomem *io_base;
 	struct isc_subdev_entity *subdev_entity;
+	const struct isc_xisc_data *data;
 	int irq;
 	int ret;
 	u32 ver;
@@ -449,8 +463,12 @@ static int microchip_xisc_probe(struct platform_device=
 *pdev)
 	isc->gamma_table =3D isc_sama7g5_gamma_table;
 	isc->gamma_max =3D 0;
=20
-	isc->max_width =3D ISC_SAMA7G5_MAX_SUPPORT_WIDTH;
-	isc->max_height =3D ISC_SAMA7G5_MAX_SUPPORT_HEIGHT;
+	data =3D of_device_get_match_data(dev);
+	if (!data)
+		return dev_err_probe(dev, -ENODEV, "no match data\n");
+
+	isc->max_width =3D data->max_width;
+	isc->max_height =3D data->max_height;
=20
 	isc->config_dpc =3D isc_sama7g5_config_dpc;
 	isc->config_csc =3D isc_sama7g5_config_csc;
@@ -625,7 +643,8 @@ static const struct dev_pm_ops microchip_xisc_dev_pm_op=
s =3D {
=20
 #if IS_ENABLED(CONFIG_OF)
 static const struct of_device_id microchip_xisc_of_match[] =3D {
-	{ .compatible =3D "microchip,sama7g5-isc" },
+	{ .compatible =3D "microchip,sama7g5-isc", .data =3D &isc_sama7g5_data },
+	{ .compatible =3D "microchip,sam9x7-isc", .data =3D &isc_sam9x7_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, microchip_xisc_of_match);
--=20
2.34.1

