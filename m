Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031164;
	b=2R+SVEGnE6xg84UGoPCaHeenBzFBPJ7byDnb8rHty4FVtv+JgX5AxhZ4od32dmsa1d56
	 naMpwH48dIY25c4QpzOGPtI7CctBR23yOlcr3JvsT4YIrVs7HgcNAJ8u+i1v5SvEHPhOU
	 gaL33ldW+sdmx/yGHwp9VMkYnThEnFTyP9IMPIapOx8M1I3JyYMlUiE1aWUoJqBGXKl8w
	 jidWKHVIVFyifIKJ7zqpmhKYMhfvvOtkURESYSf6l3vkCpdEVL5H6ANf8cEnXR5+2g5CX
	 2FbTLhU/mq2yzRvd9St/WpkyJ/8o6POv3aMyDe6klqpiJ2hX8MIRi0QX9wAznvv4E+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031164;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=1eRMg8daDLxFgD0IdKs3DpXVIeAnweGtpp2x9bM9J1o=;
	b=YtILgDfk9Mcy/iw+xmK96xp88eRvnIAIsmyjBU3Mi0enoFI0zfbF6FdDzG+VYNrQIoPY
	 BQb9oyKqum8Ai0CkCHr6vZGHXM9XSQiB24qh96VP1oxqaw56LuNzw6pmOfTn/Lz9e2Vly
	 ILPgWln6MQ6KQr88We/+LA7lDMMR885hclnm8gFQvgLSdw31YhgbcJmMblH51eeUHhjDk
	 /ZMv9S1vpx+yYPDT6Wh40SbbwMp0Yg+20La2wgwQWiL6dxt1kejFIhC6Pw5XH8yijeChF
	 LvKFo0WYnZcHdI6YS6ix7Mkkp6TioCGjMp89w3uQIjtZpZ7IHinDvNXR5NW8iY9GT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jZVk3hhF;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF0606A33B;
	Wed, 23 Dec 2026 13:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EF0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=jZVk3hhF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031163; x=1829567163;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=+rDxyRojSlYsSQAyQc1ASEskkOnBlmgOEWBLKBNJRVw=;
  b=jZVk3hhFnqNLsfsE18LhOobMaNh+GwS7bmK6hfmfgwtABpM3ZwGIHfXZ
   zRHfCB01JdxyESkV+dAhTRlwVAVXCDdfAhqSfkjNg0HYTzNMt801emDrv
   CRYhzoLfkkHRbWwGeCPbttJ1p3axuDcyopj8lpbARRRfsIInV2XJ1+vsv
   jv8/NMRbzK/A1FkSg+oBA65CS6/kQpoqOu460dY9kwWUPUf7VZYzN6lml
   mOBqMTVBC+zaqdDwcauwdB1QAFE89fH7FQThe9tavxwYOW9PgchoQWGS4
   OXPvCqETkuSObYeP2NIbDFaHQymoIFfHF2G3qgKo/nuvnMRVojY1a9qwp
   A==;
X-CSE-ConnectionGUID: DKc7wUQnTQOpPvdweQkqSA==
X-CSE-MsgGUID: GkLcWLkXTCysOhy7nGGDPA==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="67275649"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa4.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:03 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.85.151) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:02 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:00 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <ehristev@kernel.org>
CC: <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<mchehab@kernel.org>, <conor+dt@kernel.org>, <krzk+dt@kernel.org>,
	<robh@kernel.org>
Subject: [PATCH v2 03/14] media: microchip-isc: fix DPC black level scale
Date: Wed, 23 Dec 2026 18:35:44 +0530
Message-ID: <20261223130555.697160-2-balakrishnan.s@microchip.com>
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

isc_sama7g5_config_dpc() writes a fixed BLOFF of 64, the 10-bit black
level. Derive it from pfe_cfg0_bps: 16 at 8 bits, 64 at 10 bits, 256 at
12 bits.

ISC_DPC_CFG_BLOFF_MASK is GENMASK(31, 24), but BLOFST is 9 bits at bits
31 to 23. A 10-bit stream programmed 128 instead of 64.

Add DPC_BLCENABLE to ISC_SAMA7G5_PIPELINE. The mask dropped it, so Y10
never got black level correction.

Fixes: a911e9274434 ("media: atmel: atmel-isc: add register description for=
 additional modules")
Co-developed-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@micro=
chip.com>
Signed-off-by: Balamanikandan Gunasundar <balamanikandan.gunasundar@microch=
ip.com>
Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 .../media/platform/microchip/microchip-isc-regs.h  |  4 ++--
 .../platform/microchip/microchip-sama7g5-isc.c     | 14 +++++++++++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-regs.h b/driver=
s/media/platform/microchip/microchip-isc-regs.h
index fe145b142b82..91ad94dcc162 100644
--- a/drivers/media/platform/microchip/microchip-isc-regs.h
+++ b/drivers/media/platform/microchip/microchip-isc-regs.h
@@ -114,8 +114,8 @@
 #define ISC_DPC_CFG_GDCCLP_SHIFT	20
 #define ISC_DPC_CFG_GDCCLP_MASK		GENMASK(22, 20)
=20
-#define ISC_DPC_CFG_BLOFF_SHIFT		24
-#define ISC_DPC_CFG_BLOFF_MASK		GENMASK(31, 24)
+#define ISC_DPC_CFG_BLOFF_SHIFT		23
+#define ISC_DPC_CFG_BLOFF_MASK		GENMASK(31, 23)
=20
 #define ISC_DPC_CFG_BAYCFG_SHIFT	0
 #define ISC_DPC_CFG_BAYCFG_MASK		GENMASK(1, 0)
diff --git a/drivers/media/platform/microchip/microchip-sama7g5-isc.c b/dri=
vers/media/platform/microchip/microchip-sama7g5-isc.c
index 2f4f69b78b5e..57cc00c5593f 100644
--- a/drivers/media/platform/microchip/microchip-sama7g5-isc.c
+++ b/drivers/media/platform/microchip/microchip-sama7g5-isc.c
@@ -70,8 +70,8 @@ static const struct isc_xisc_data isc_sam9x7_data =3D {
 };
=20
 #define ISC_SAMA7G5_PIPELINE \
-	(WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | CSC_ENABLE | \
-	CBC_ENABLE | SUB422_ENABLE | SUB420_ENABLE)
+	(DPC_BLCENABLE | WB_ENABLE | CFA_ENABLE | CC_ENABLE | GAM_ENABLES | \
+	CSC_ENABLE | CBC_ENABLE | SUB422_ENABLE | SUB420_ENABLE)
=20
 /* This is a list of the formats that the ISC can *output* */
 static const struct isc_format sama7g5_controller_formats[] =3D {
@@ -300,9 +300,17 @@ static void isc_sama7g5_config_dpc(struct isc_device *=
isc)
 {
 	u32 bay_cfg =3D isc->config.sd_format->cfa_baycfg;
 	struct regmap *regmap =3D isc->regmap;
+	u32 bloff;
+
+	/*
+	 * The black level is 1/16 of full scale, 64 at 10 bits. The BPS
+	 * code counts down from 4 at 8 bits to 0 at 12 bits, so the level
+	 * is 256 >> code, 16 at 8 bits up to 256 at 12 bits.
+	 */
+	bloff =3D 256u >> isc->config.sd_format->pfe_cfg0_bps;
=20
 	regmap_update_bits(regmap, ISC_DPC_CFG, ISC_DPC_CFG_BLOFF_MASK,
-			   (64 << ISC_DPC_CFG_BLOFF_SHIFT));
+			   (bloff << ISC_DPC_CFG_BLOFF_SHIFT));
 	regmap_update_bits(regmap, ISC_DPC_CFG, ISC_DPC_CFG_BAYCFG_MASK,
 			   (bay_cfg << ISC_DPC_CFG_BAYCFG_SHIFT));
 }
--=20
2.34.1

