Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417604;
	b=Ud50I9MyJxciFD2drdBMe9UEU6P7PRscVDiN7djjrBy/+p8Ul0yYM7PMa/7siJfgQHtl
	 gfHXClqrac4vCcIt5IRjq7fsnBgXicxaNv6fCVz6g4miQBgXhHcd7C35h2tPOBSUTQr6T
	 jaF2rTT3NVAgdEaOogkGvLsMklzaIzLcFSoQXE9d33yxntUGjy4g7287oqhytBAWGXFVo
	 FPng4+3e2/9TI0o2F0gZAOtCtzvwuwbUM/FNbj9ow1AY03rtkT4p25KHBco+1Y+Ma+C9V
	 jNOY/KoxuRAPKNtTQe3QJfI35qHkJIeYstLZHZZcnl0GdpOnbCuAF2u5KFI33IZ8sTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417604;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=Qte6EvfFH73J2oNNSTyoDRfHnWPjKoFW46wguhui5WA=;
	b=U7zeLlfE15jgHjmTDw+Hyyg9gkO77NsrY/EAxD4s8F98YkA/hHkklJnMg7+CFXLavspJ
	 owVfkjX5QWn77AMcG+6b2uyc+BJ5u8FQg5h8iF9BuVhyTjxJ4M9+08vyFwBqurqnQ4/P3
	 jCz0O1SspwgM76yHZPKS7BPHbmJMwwQ5YlVASgV5B3QSFI4vLxfqwaFpdA/WQSyfwH1Cq
	 mksUpBgNNDA+24+W5kMbTbIMhZh4RF72ZfnRJWUf21jqZWhSO5AiR44NpPKjcwJHA1lS1
	 +VRxi3NZBRNKbZoH48z4HpdYad1N4rAhkJeE0t1rG6L/glBuK70jnosljLwfdBGREJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=pMupwsOI;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CE8606A33F;
	Wed, 16 Dec 2026 10:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CE8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=pMupwsOI
X-UUID: 077a73f4f93d11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=Qte6EvfFH73J2oNNSTyoDRfHnWPjKoFW46wguhui5WA=;
	b=pMupwsOIcjBg+ON+5CIcAeogPUBa/NcYF0lqtzy2J7KTDpcFMmf4NmFTLCgoC33yPH+5EBfKldcM7y+58n1v6GrDN9a7cMg1U/xOXwZ8wmVjcmdOJ/tZCAELT8C4b+heiMyXHlhv/6R3hSUO3XthfR3cPVpJxAfcTZ4Nf3umR1I=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:6defd330-2a0b-4b81-a3af-09d9c01ae5ee,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:3cd7a34a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 077a73f4f93d11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1929157325; Wed, 16 Dec 2026 18:39:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:52 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 4/5] media: platform: mediatek: Add MT8188 AIE facial landmark support
Date: Wed, 16 Dec 2026 18:39:07 +0800
Message-ID: <20261216103924.1202381-5-justin.yeh@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261216103924.1202381-1-justin.yeh@mediatek.com>
References: <20261216103924.1202381-1-justin.yeh@mediatek.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N

Add the facial landmark detection (FLD) mode to the MT8188 AIE driver.

This mode takes the face boxes found by a previous face detection run and
locates eleven landmarks per face, plus a blink score and a confidence
value. It is a separate hardware path: the driver loads a different set
of firmware blobs, programs a different register window and uses its own
step and output DMA buffers, so the mode is only enabled for variants
that advertise it.

The step buffers are allocated one by one rather than as a single block,
because together they are larger than the maximum contiguous allocation
the page allocator serves. Several of them are unused and have a size of
zero; those are skipped.

The landmark blobs are optional: when they are not present on the device
only this mode is turned off, face detection and the attribute engine
keep working.

Up to V4L2_MTK_AIE_FLD_MAX_FACES faces are processed per frame.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 drivers/media/platform/mediatek/aie/mtk_aie.h | 375 ++++++++++
 .../media/platform/mediatek/aie/mtk_aie_drv.c | 655 +++++++++++++++++-
 .../platform/mediatek/aie/mtk_aie_v4l2.c      |  75 +-
 3 files changed, 1039 insertions(+), 66 deletions(-)

diff --git a/drivers/media/platform/mediatek/aie/mtk_aie.h b/drivers/media/platform/mediatek/aie/mtk_aie.h
index 8e495f0e71ae..cc5f8e76e293 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie.h
+++ b/drivers/media/platform/mediatek/aie/mtk_aie.h
@@ -185,6 +185,330 @@
 #define AIE_RS_CON_BASE_ADR_MSB 0x150
 #define AIE_FD_CON_BASE_ADR_MSB 0x154
 
+/* AIE 3.0 FLD register offset */
+#define FLD_EN 0x400
+#define FLD_BASE_ADDR_FACE_0 0x404
+#define FLD_BASE_ADDR_FACE_1 0x408
+#define FLD_BASE_ADDR_FACE_2 0x40C
+#define FLD_BASE_ADDR_FACE_3 0x410
+#define FLD_BASE_ADDR_FACE_4 0x414
+#define FLD_BASE_ADDR_FACE_5 0x418
+#define FLD_BASE_ADDR_FACE_6 0x41C
+#define FLD_BASE_ADDR_FACE_7 0x420
+#define FLD_BASE_ADDR_FACE_8 0x424
+#define FLD_BASE_ADDR_FACE_9 0x428
+#define FLD_BASE_ADDR_FACE_10 0x42C
+#define FLD_BASE_ADDR_FACE_11 0x430
+#define FLD_BASE_ADDR_FACE_12 0x434
+#define FLD_BASE_ADDR_FACE_13 0x438
+#define FLD_BASE_ADDR_FACE_14 0x43C
+
+#define FLD_INFO_0_FACE_0 0x440
+#define FLD_INFO_1_FACE_0 0x444
+#define FLD_INFO_2_FACE_0 0x448
+#define FLD_INFO_0_FACE_1 0x44C
+#define FLD_INFO_1_FACE_1 0x450
+#define FLD_INFO_2_FACE_1 0x454
+#define FLD_INFO_0_FACE_2 0x458
+#define FLD_INFO_1_FACE_2 0x45C
+#define FLD_INFO_2_FACE_2 0x460
+#define FLD_INFO_0_FACE_3 0x464
+#define FLD_INFO_1_FACE_3 0x468
+#define FLD_INFO_2_FACE_3 0x46C
+#define FLD_INFO_0_FACE_4 0x470
+#define FLD_INFO_1_FACE_4 0x474
+#define FLD_INFO_2_FACE_4 0x478
+#define FLD_INFO_0_FACE_5 0x47C
+#define FLD_INFO_1_FACE_5 0x480
+#define FLD_INFO_2_FACE_5 0x484
+#define FLD_INFO_0_FACE_6 0x488
+#define FLD_INFO_1_FACE_6 0x48C
+#define FLD_INFO_2_FACE_6 0x490
+#define FLD_INFO_0_FACE_7 0x494
+#define FLD_INFO_1_FACE_7 0x498
+
+#define FLD_INFO_2_FACE_7 0x4A0
+#define FLD_INFO_0_FACE_8 0x4A4
+#define FLD_INFO_1_FACE_8 0x4A8
+#define FLD_INFO_2_FACE_8 0x4AC
+#define FLD_INFO_0_FACE_9 0x4B0
+#define FLD_INFO_1_FACE_9 0x4B4
+#define FLD_INFO_2_FACE_9 0x4B8
+#define FLD_INFO_0_FACE_10 0x4BC
+#define FLD_INFO_1_FACE_10 0x4C0
+#define FLD_INFO_2_FACE_10 0x4C4
+#define FLD_INFO_0_FACE_11 0x4C8
+#define FLD_INFO_1_FACE_11 0x4CC
+#define FLD_INFO_2_FACE_11 0x4D0
+#define FLD_INFO_0_FACE_12 0x4D4
+#define FLD_INFO_1_FACE_12 0x4D8
+#define FLD_INFO_2_FACE_12 0x4DC
+#define FLD_INFO_0_FACE_13 0x4E0
+#define FLD_INFO_1_FACE_13 0x4E4
+#define FLD_INFO_2_FACE_13 0x4E8
+#define FLD_INFO_0_FACE_14 0x4EC
+#define FLD_INFO_1_FACE_14 0x4F0
+#define FLD_INFO_2_FACE_14 0x4F4
+
+#define FLD_MODEL_PARA0 0x4F8
+#define FLD_MODEL_PARA1 0x4FC
+#define FLD_MODEL_PARA2 0x500
+#define FLD_MODEL_PARA3 0x504
+#define FLD_MODEL_PARA4 0x508
+#define FLD_MODEL_PARA5 0x50C
+#define FLD_MODEL_PARA6 0x510
+#define FLD_MODEL_PARA7 0x514
+#define FLD_MODEL_PARA8 0x518
+#define FLD_MODEL_PARA9 0x51C
+#define FLD_MODEL_PARA10 0x520
+#define FLD_MODEL_PARA11 0x524
+#define FLD_MODEL_PARA12 0x528
+#define FLD_MODEL_PARA13 0x52C
+#define FLD_MODEL_PARA14 0x530
+#define FLD_MODEL_PARA15 0x534
+#define FLD_MODEL_PARA16 0x538
+#define FLD_DEBUG_INFO0 0x53C
+#define FLD_DEBUG_INFO1 0x540
+
+#define FLD_BUSY 0x544
+#define FLD_DONE 0x548
+#define FLD_SRC_WD_HT 0x54C
+
+#define FLD_PL_IN_BASE_ADDR_0_0 0x550
+#define FLD_PL_IN_BASE_ADDR_0_1 0x554
+#define FLD_PL_IN_BASE_ADDR_0_2 0x558
+#define FLD_PL_IN_BASE_ADDR_0_3 0x55C
+#define FLD_PL_IN_BASE_ADDR_0_4 0x560
+#define FLD_PL_IN_BASE_ADDR_0_5 0x564
+#define FLD_PL_IN_BASE_ADDR_0_6 0x568
+#define FLD_PL_IN_BASE_ADDR_0_7 0x56C
+#define FLD_PL_IN_BASE_ADDR_0_8 0x570
+#define FLD_PL_IN_BASE_ADDR_0_9 0x574
+#define FLD_PL_IN_BASE_ADDR_0_10 0x578
+#define FLD_PL_IN_BASE_ADDR_0_11 0x57C
+#define FLD_PL_IN_BASE_ADDR_0_12 0x580
+#define FLD_PL_IN_BASE_ADDR_0_13 0x584
+#define FLD_PL_IN_BASE_ADDR_0_14 0x588
+#define FLD_PL_IN_BASE_ADDR_0_15 0x58C
+#define FLD_PL_IN_BASE_ADDR_0_16 0x590
+#define FLD_PL_IN_BASE_ADDR_0_17 0x594
+#define FLD_PL_IN_BASE_ADDR_0_18 0x598
+#define FLD_PL_IN_BASE_ADDR_0_19 0x59C
+#define FLD_PL_IN_BASE_ADDR_0_20 0x5A0
+#define FLD_PL_IN_BASE_ADDR_0_21 0x5A4
+#define FLD_PL_IN_BASE_ADDR_0_22 0x5A8
+#define FLD_PL_IN_BASE_ADDR_0_23 0x5AC
+#define FLD_PL_IN_BASE_ADDR_0_24 0x5B0
+#define FLD_PL_IN_BASE_ADDR_0_25 0x5B4
+#define FLD_PL_IN_BASE_ADDR_0_26 0x5B8
+#define FLD_PL_IN_BASE_ADDR_0_27 0x5BC
+#define FLD_PL_IN_BASE_ADDR_0_28 0x5C0
+#define FLD_PL_IN_BASE_ADDR_0_29 0x5C4
+
+#define FLD_PL_IN_BASE_ADDR_1_0 0x5C8
+#define FLD_PL_IN_BASE_ADDR_1_1 0x5CC
+#define FLD_PL_IN_BASE_ADDR_1_2 0x5D0
+#define FLD_PL_IN_BASE_ADDR_1_3 0x5D4
+#define FLD_PL_IN_BASE_ADDR_1_4 0x5D8
+#define FLD_PL_IN_BASE_ADDR_1_5 0x5DC
+#define FLD_PL_IN_BASE_ADDR_1_6 0x5E0
+#define FLD_PL_IN_BASE_ADDR_1_7 0x5E4
+#define FLD_PL_IN_BASE_ADDR_1_8 0x5E8
+#define FLD_PL_IN_BASE_ADDR_1_9 0x5EC
+#define FLD_PL_IN_BASE_ADDR_1_10 0x5F0
+#define FLD_PL_IN_BASE_ADDR_1_11 0x5F4
+#define FLD_PL_IN_BASE_ADDR_1_12 0x5F8
+#define FLD_PL_IN_BASE_ADDR_1_13 0x5FC
+#define FLD_PL_IN_BASE_ADDR_1_14 0x600
+#define FLD_PL_IN_BASE_ADDR_1_15 0x604
+#define FLD_PL_IN_BASE_ADDR_1_16 0x608
+#define FLD_PL_IN_BASE_ADDR_1_17 0x60C
+#define FLD_PL_IN_BASE_ADDR_1_18 0x610
+#define FLD_PL_IN_BASE_ADDR_1_19 0x614
+#define FLD_PL_IN_BASE_ADDR_1_20 0x618
+#define FLD_PL_IN_BASE_ADDR_1_21 0x61C
+#define FLD_PL_IN_BASE_ADDR_1_22 0x620
+#define FLD_PL_IN_BASE_ADDR_1_23 0x624
+#define FLD_PL_IN_BASE_ADDR_1_24 0x628
+#define FLD_PL_IN_BASE_ADDR_1_25 0x62C
+#define FLD_PL_IN_BASE_ADDR_1_26 0x630
+#define FLD_PL_IN_BASE_ADDR_1_27 0x634
+#define FLD_PL_IN_BASE_ADDR_1_28 0x638
+#define FLD_PL_IN_BASE_ADDR_1_29 0x63C
+
+#define FLD_PL_IN_BASE_ADDR_2_0 0x640
+#define FLD_PL_IN_BASE_ADDR_2_1 0x644
+#define FLD_PL_IN_BASE_ADDR_2_2 0x648
+#define FLD_PL_IN_BASE_ADDR_2_3 0x64C
+#define FLD_PL_IN_BASE_ADDR_2_4 0x650
+#define FLD_PL_IN_BASE_ADDR_2_5 0x654
+#define FLD_PL_IN_BASE_ADDR_2_6 0x658
+#define FLD_PL_IN_BASE_ADDR_2_7 0x65C
+#define FLD_PL_IN_BASE_ADDR_2_8 0x660
+#define FLD_PL_IN_BASE_ADDR_2_9 0x664
+#define FLD_PL_IN_BASE_ADDR_2_10 0x668
+#define FLD_PL_IN_BASE_ADDR_2_11 0x66C
+#define FLD_PL_IN_BASE_ADDR_2_12 0x670
+#define FLD_PL_IN_BASE_ADDR_2_13 0x674
+#define FLD_PL_IN_BASE_ADDR_2_14 0x678
+#define FLD_PL_IN_BASE_ADDR_2_15 0x67C
+#define FLD_PL_IN_BASE_ADDR_2_16 0x680
+#define FLD_PL_IN_BASE_ADDR_2_17 0x684
+#define FLD_PL_IN_BASE_ADDR_2_18 0x688
+#define FLD_PL_IN_BASE_ADDR_2_19 0x68C
+#define FLD_PL_IN_BASE_ADDR_2_20 0x690
+#define FLD_PL_IN_BASE_ADDR_2_21 0x694
+#define FLD_PL_IN_BASE_ADDR_2_22 0x698
+#define FLD_PL_IN_BASE_ADDR_2_23 0x69C
+#define FLD_PL_IN_BASE_ADDR_2_24 0x6A0
+#define FLD_PL_IN_BASE_ADDR_2_25 0x6A4
+#define FLD_PL_IN_BASE_ADDR_2_26 0x6A8
+#define FLD_PL_IN_BASE_ADDR_2_27 0x6AC
+#define FLD_PL_IN_BASE_ADDR_2_28 0x6B0
+#define FLD_PL_IN_BASE_ADDR_2_29 0x6B4
+
+#define FLD_PL_IN_BASE_ADDR_3_0 0x6B8
+#define FLD_PL_IN_BASE_ADDR_3_1 0x6BC
+#define FLD_PL_IN_BASE_ADDR_3_2 0x6C0
+#define FLD_PL_IN_BASE_ADDR_3_3 0x6C4
+#define FLD_PL_IN_BASE_ADDR_3_4 0x6C8
+#define FLD_PL_IN_BASE_ADDR_3_5 0x6CC
+#define FLD_PL_IN_BASE_ADDR_3_6 0x6D0
+#define FLD_PL_IN_BASE_ADDR_3_7 0x6D4
+#define FLD_PL_IN_BASE_ADDR_3_8 0x6D8
+#define FLD_PL_IN_BASE_ADDR_3_9 0x6DC
+#define FLD_PL_IN_BASE_ADDR_3_10 0x6E0
+#define FLD_PL_IN_BASE_ADDR_3_11 0x6E4
+#define FLD_PL_IN_BASE_ADDR_3_12 0x6E8
+#define FLD_PL_IN_BASE_ADDR_3_13 0x6EC
+#define FLD_PL_IN_BASE_ADDR_3_14 0x6F0
+#define FLD_PL_IN_BASE_ADDR_3_15 0x6F4
+#define FLD_PL_IN_BASE_ADDR_3_16 0x6F8
+#define FLD_PL_IN_BASE_ADDR_3_17 0x6FC
+#define FLD_PL_IN_BASE_ADDR_3_18 0x700
+#define FLD_PL_IN_BASE_ADDR_3_19 0x704
+#define FLD_PL_IN_BASE_ADDR_3_20 0x708
+#define FLD_PL_IN_BASE_ADDR_3_21 0x70C
+#define FLD_PL_IN_BASE_ADDR_3_22 0x710
+#define FLD_PL_IN_BASE_ADDR_3_23 0x714
+#define FLD_PL_IN_BASE_ADDR_3_24 0x718
+#define FLD_PL_IN_BASE_ADDR_3_25 0x71C
+#define FLD_PL_IN_BASE_ADDR_3_26 0x720
+#define FLD_PL_IN_BASE_ADDR_3_27 0x724
+#define FLD_PL_IN_BASE_ADDR_3_28 0x728
+#define FLD_PL_IN_BASE_ADDR_3_29 0x72C
+
+#define FLD_PL_IN_SIZE_0 0x730
+#define FLD_PL_IN_STRIDE_0 0x734
+#define FLD_PL_IN_SIZE_1 0x738
+#define FLD_PL_IN_STRIDE_1 0x73C
+#define FLD_PL_IN_SIZE_2_0 0x740
+#define FLD_PL_IN_STRIDE_2_0 0x744
+#define FLD_PL_IN_SIZE_2_1 0x748
+#define FLD_PL_IN_STRIDE_2_1 0x74C
+#define FLD_PL_IN_SIZE_2_2 0x750
+#define FLD_PL_IN_STRIDE_2_2 0x754
+#define FLD_PL_IN_SIZE_3 0x758
+#define FLD_PL_IN_STRIDE_3 0x75C
+
+#define FLD_SH_IN_BASE_ADDR_0 0x760
+#define FLD_SH_IN_BASE_ADDR_1 0x764
+#define FLD_SH_IN_BASE_ADDR_2 0x768
+#define FLD_SH_IN_BASE_ADDR_3 0x76C
+#define FLD_SH_IN_BASE_ADDR_4 0x770
+#define FLD_SH_IN_BASE_ADDR_5 0x774
+#define FLD_SH_IN_BASE_ADDR_6 0x778
+#define FLD_SH_IN_BASE_ADDR_7 0x77C
+#define FLD_SH_IN_BASE_ADDR_8 0x780
+#define FLD_SH_IN_BASE_ADDR_9 0x784
+#define FLD_SH_IN_BASE_ADDR_10 0x788
+#define FLD_SH_IN_BASE_ADDR_11 0x78C
+#define FLD_SH_IN_BASE_ADDR_12 0x790
+#define FLD_SH_IN_BASE_ADDR_13 0x794
+#define FLD_SH_IN_BASE_ADDR_14 0x798
+#define FLD_SH_IN_BASE_ADDR_15 0x79C
+#define FLD_SH_IN_BASE_ADDR_16 0x7A0
+#define FLD_SH_IN_BASE_ADDR_17 0x7A4
+#define FLD_SH_IN_BASE_ADDR_18 0x7A8
+#define FLD_SH_IN_BASE_ADDR_19 0x7AC
+#define FLD_SH_IN_BASE_ADDR_20 0x7B0
+#define FLD_SH_IN_BASE_ADDR_21 0x7B4
+#define FLD_SH_IN_BASE_ADDR_22 0x7B8
+#define FLD_SH_IN_BASE_ADDR_23 0x7BC
+#define FLD_SH_IN_BASE_ADDR_24 0x7C0
+#define FLD_SH_IN_BASE_ADDR_25 0x7C4
+#define FLD_SH_IN_BASE_ADDR_26 0x7C8
+#define FLD_SH_IN_BASE_ADDR_27 0x7CC
+#define FLD_SH_IN_BASE_ADDR_28 0x7D0
+#define FLD_SH_IN_BASE_ADDR_29 0x7D4
+
+#define FLD_SH_IN_SIZE_0 0x7D8
+#define FLD_SH_IN_STRIDE_0 0x7DC
+#define FLD_TR_OUT_BASE_ADDR_0 0x7E0
+#define FLD_TR_OUT_SIZE_0 0x7E4
+#define FLD_TR_OUT_STRIDE_0 0x7E8
+#define FLD_PP_OUT_BASE_ADDR_0 0x7EC
+#define FLD_PP_OUT_SIZE_0 0x7F0
+#define FLD_PP_OUT_STRIDE_0 0x7F4
+#define FLD_SPARE 0x7F8
+
+#define FLD_BASE_ADDR_FACE_0_7_MSB 0x7FC
+#define FLD_BASE_ADDR_FACE_8_14_MSB 0x800
+
+#define FLD_PL_IN_BASE_ADDR_0_0_7_MSB 0x804
+#define FLD_PL_IN_BASE_ADDR_0_8_15_MSB 0x808
+#define FLD_PL_IN_BASE_ADDR_0_16_23_MSB 0x80C
+#define FLD_PL_IN_BASE_ADDR_0_24_29_MSB 0x810
+
+#define FLD_PL_IN_BASE_ADDR_1_0_7_MSB 0x814
+#define FLD_PL_IN_BASE_ADDR_1_8_15_MSB 0x818
+#define FLD_PL_IN_BASE_ADDR_1_16_23_MSB 0x81C
+#define FLD_PL_IN_BASE_ADDR_1_24_29_MSB 0x820
+
+#define FLD_PL_IN_BASE_ADDR_2_0_7_MSB 0x824
+#define FLD_PL_IN_BASE_ADDR_2_8_15_MSB 0x828
+#define FLD_PL_IN_BASE_ADDR_2_16_23_MSB 0x82C
+#define FLD_PL_IN_BASE_ADDR_2_24_29_MSB 0x830
+
+#define FLD_PL_IN_BASE_ADDR_3_0_7_MSB 0x834
+#define FLD_PL_IN_BASE_ADDR_3_8_15_MSB 0x838
+#define FLD_PL_IN_BASE_ADDR_3_16_23_MSB 0x83C
+#define FLD_PL_IN_BASE_ADDR_3_24_29_MSB 0x840
+
+#define FLD_SH_IN_BASE_ADDR_0_7_MSB 0x844
+#define FLD_SH_IN_BASE_ADDR_8_15_MSB 0x848
+#define FLD_SH_IN_BASE_ADDR_16_23_MSB 0x84C
+#define FLD_SH_IN_BASE_ADDR_24_29_MSB 0x850
+
+#define FLD_BS_IN_BASE_ADDR_0_7_MSB 0x8d4
+#define FLD_BS_IN_BASE_ADDR_8_15_MSB 0x8d8
+
+#define FLD_TR_OUT_BASE_ADDR_0_MSB 0x854
+#define FLD_PP_OUT_BASE_ADDR_0_MSB 0x858
+
+#define FLD_BS_IN_BASE_ADDR_00 0x85C
+#define FLD_BS_IN_BASE_ADDR_01 0x860
+#define FLD_BS_IN_BASE_ADDR_02 0x864
+#define FLD_BS_IN_BASE_ADDR_03 0x868
+#define FLD_BS_IN_BASE_ADDR_04 0x86C
+#define FLD_BS_IN_BASE_ADDR_05 0x870
+#define FLD_BS_IN_BASE_ADDR_06 0x874
+#define FLD_BS_IN_BASE_ADDR_07 0x878
+#define FLD_BS_IN_BASE_ADDR_08 0x87C
+#define FLD_BS_IN_BASE_ADDR_09 0x880
+#define FLD_BS_IN_BASE_ADDR_10 0x884
+#define FLD_BS_IN_BASE_ADDR_11 0x888
+#define FLD_BS_IN_BASE_ADDR_12 0x88C
+#define FLD_BS_IN_BASE_ADDR_13 0x890
+#define FLD_BS_IN_BASE_ADDR_14 0x894
+#define FLD_BS_BIAS 0x8E4
+#define FLD_CV_FM_RANGE_0 0x8E8
+#define FLD_CV_FM_RANGE_1 0x8EC
+#define FLD_CV_PM_RANGE_0 0x8F0
+#define FLD_CV_PM_RANGE_1 0x8F4
+#define FLD_BS_RANGE_0 0x8F8
+#define FLD_BS_RANGE_1 0x8FC
+
 #define MTK_FD_OUTPUT_MIN_WIDTH 16U
 #define MTK_FD_OUTPUT_MIN_HEIGHT 16U
 /*
@@ -208,6 +532,30 @@
 #define MAGE_RST_NUM 2
 #define MINDIAN_RST_NUM 2
 
+/* AIE 3.X FLD configuration */
+#define FLD_FOREST 14
+#define FLD_POINT 500
+
+#define FLD_STEP_NUM 6
+#define FLD_MAX_FRAME 15
+
+#define FLD_STEP_BLINK 0
+#define FLD_STEP_CV 1
+#define FLD_STEP_FP 2
+#define FLD_STEP_LEAF 3
+#define FLD_STEP_KM02 4
+#define FLD_STEP_KM13 5
+
+#define FLD_BLINK_WEIGHT_FOREST14_SIZE 6416
+#define FLD_CV_SIZE 19392
+#define FLD_FP_SIZE 80160
+#define FLD_LEAFNODE_SIZE 4608000
+#define FLD_TREE_KM02_SIZE 120000
+#define FLD_TREE_KM13_SIZE 120000
+#define FLD_OUTPUT_SIZE 112
+
+#define FLD_CUR_LANDMARK 11
+
 #define RESULT_SIZE (RLT_NUM * MAX_FACE_NUM)
 
 #include <linux/mtk_aie_v4l2_controls.h>
@@ -234,6 +582,7 @@ enum aie_state { STATE_NA = 0x0, STATE_INIT = 0x1, STATE_OPEN = 0x2 };
 enum aie_mode {
 	FDMODE = V4L2_MTK_AIE_MODE_FD,
 	ATTRIBUTEMODE = V4L2_MTK_AIE_MODE_ATTR,
+	FLDMODE = V4L2_MTK_AIE_MODE_FLD,
 };
 
 enum aie_format {
@@ -266,6 +615,8 @@ struct aie_enq_info {
 	int en_padding;
 	struct v4l2_mtk_aie_padding src_padding;
 	u32 freq_level;
+	u32 fld_face_num;
+	struct v4l2_mtk_aie_fld_face fld_input[V4L2_MTK_AIE_FLD_MAX_FACES];
 	u32 src_img_addr;
 	u32 src_img_addr_uv;
 };
@@ -706,6 +1057,14 @@ struct aie_fd_dma_para {
 	dma_addr_t race_out_hw_pa[MAX_ENQUE_FRAME_NUM];
 };
 
+/* AIE 3.X FLD DMA buffer parameters */
+struct aie_fd_fld_para {
+	void *fld_step_va[FLD_STEP_NUM][FLD_MAX_FRAME];
+	void *fld_output_va;
+	dma_addr_t fld_step_pa[FLD_STEP_NUM][FLD_MAX_FRAME];
+	dma_addr_t fld_output_pa;
+};
+
 struct imem_buf_info {
 	void *va;
 	dma_addr_t pa;
@@ -739,6 +1098,8 @@ struct aie_trace_info {
 
 struct mtk_aie_variant {
 	unsigned int hw_version;
+	/* Cleared when the FLD firmware is missing, so FD/ATTR still work. */
+	unsigned int fld_enable;
 	unsigned int y2r_cfg_size;
 	unsigned int rs_cfg_size;
 	unsigned int fd_cfg_size;
@@ -752,12 +1113,17 @@ struct mtk_aie_dev {
 	struct aie_attr_para *attr_para;
 	struct aie_fd_dma_para *dma_para;
 
+	/* AIE 3.X FLD parameters */
+	struct aie_fd_fld_para *fld_para;
+
 	struct aie_enq_info cfg;
 	struct aie_enq_info *aie_cfg;
 	struct v4l2_mtk_aie_result *result;
 	struct workqueue_struct *frame_done_wq;
 	void __iomem *fd_base;
 	const struct mtk_aie_variant *variant;
+	/* Runtime FLD availability; cleared if the firmware is missing. */
+	bool fld_available;
 
 	/* Input Buffer Pointer */
 	struct imem_buf_info rs_cfg_data;
@@ -773,6 +1139,7 @@ struct mtk_aie_dev {
 
 	struct aie_reg_cfg reg_cfg;
 
+	/* AIE 3.X FLD firmware buffer */
 	struct media_device mdev;
 	struct video_device vfd;
 	struct aie_clocks aie_clk;
@@ -784,6 +1151,9 @@ struct mtk_aie_dev {
 	struct mutex dev_lock;
 	/* Protects the per-request configuration and the result buffers */
 	struct mutex fd_lock;
+	/* One allocation per step buffer: together they exceed MAX_PAGE_ORDER. */
+	struct imem_buf_info fd_fld_step_data[FLD_STEP_NUM][FLD_MAX_FRAME];
+	struct imem_buf_info fd_fld_out_hw;
 
 	int irq;
 	struct completion fd_job_finished;
@@ -804,6 +1174,9 @@ struct mtk_aie_dev {
 	unsigned int fd_attr_kernel_size;
 	unsigned int fd_attr_dma_max_size;
 	unsigned int fd_attr_dma_rst_max_size;
+	/* AIE 3.X FLD buffer sizes */
+	unsigned int fld_step_size;
+	unsigned int fld_out_size;
 
 	wait_queue_head_t flushing_waitq;
 	atomic_t num_composing;
@@ -840,4 +1213,6 @@ void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 		       struct v4l2_mtk_aie_result *res);
 void aie_get_attr_result(struct mtk_aie_dev *fd,
 			 struct v4l2_mtk_aie_result *res);
+void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
+			struct v4l2_mtk_aie_result *res);
 #endif /*__MTK_AIE_H__*/
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
index 4038fefa875a..817491971f30 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_drv.c
@@ -2,7 +2,6 @@
 /*
  * Copyright (c) 2020 MediaTek Inc.
  *
- * Author: Fish Wu <fish.wu@mediatek.com>
  *
  */
 
@@ -341,6 +340,44 @@ static const unsigned int attr_wdma_size[ATTR_LOOP_NUM][OUTPUT_WDMA_WRA_NUM] = {
 	{ 0, 0, 0, 0 }
 };
 
+static const unsigned int fld_step_align_size[FLD_STEP_NUM][FLD_MAX_FRAME] = {
+	{ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6528 },
+	{ 1536, 1280, 1280, 1280, 1280, 1280, 1280, 1280, 1280, 1280, 1280,
+	  1280, 1280, 1280, 1280 },
+	{ 5376, 5376, 5376, 5376, 5376, 5376, 5376, 5376, 5376, 5376, 5376,
+	  5376, 5376, 5376, 5376 },
+	{ 307200, 307200, 307200, 307200, 307200, 307200, 307200, 307200,
+	  307200, 307200, 307200, 307200, 307200, 307200, 307200 },
+	{ 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064,
+	  8064, 8064, 8064, 8064 },
+	{ 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064, 8064,
+	  8064, 8064, 8064, 8064 }
+};
+
+static const unsigned int fld_face_info_0[FLD_MAX_FRAME] = {
+	FLD_INFO_0_FACE_0,  FLD_INFO_0_FACE_1,	FLD_INFO_0_FACE_2,
+	FLD_INFO_0_FACE_3,  FLD_INFO_0_FACE_4,	FLD_INFO_0_FACE_5,
+	FLD_INFO_0_FACE_6,  FLD_INFO_0_FACE_7,	FLD_INFO_0_FACE_8,
+	FLD_INFO_0_FACE_9,  FLD_INFO_0_FACE_10, FLD_INFO_0_FACE_11,
+	FLD_INFO_0_FACE_12, FLD_INFO_0_FACE_13, FLD_INFO_0_FACE_14
+};
+
+static const unsigned int fld_face_info_1[FLD_MAX_FRAME] = {
+	FLD_INFO_1_FACE_0,  FLD_INFO_1_FACE_1,	FLD_INFO_1_FACE_2,
+	FLD_INFO_1_FACE_3,  FLD_INFO_1_FACE_4,	FLD_INFO_1_FACE_5,
+	FLD_INFO_1_FACE_6,  FLD_INFO_1_FACE_7,	FLD_INFO_1_FACE_8,
+	FLD_INFO_1_FACE_9,  FLD_INFO_1_FACE_10, FLD_INFO_1_FACE_11,
+	FLD_INFO_1_FACE_12, FLD_INFO_1_FACE_13, FLD_INFO_1_FACE_14
+};
+
+static const unsigned int fld_face_info_2[FLD_MAX_FRAME] = {
+	FLD_INFO_2_FACE_0,  FLD_INFO_2_FACE_1,	FLD_INFO_2_FACE_2,
+	FLD_INFO_2_FACE_3,  FLD_INFO_2_FACE_4,	FLD_INFO_2_FACE_5,
+	FLD_INFO_2_FACE_6,  FLD_INFO_2_FACE_7,	FLD_INFO_2_FACE_8,
+	FLD_INFO_2_FACE_9,  FLD_INFO_2_FACE_10, FLD_INFO_2_FACE_11,
+	FLD_INFO_2_FACE_12, FLD_INFO_2_FACE_13, FLD_INFO_2_FACE_14
+};
+
 static u32 aie_cmb_u16(u16 low, u16 high)
 {
 	return ((u32)high << 16) | low;
@@ -411,6 +448,10 @@ static void aie_imem_free(struct mtk_aie_dev *fd, struct imem_buf_info *bufinfo)
 				  bufinfo->va,
 				  bufinfo->pa
 		);
+
+	bufinfo->va = NULL;
+	bufinfo->pa = 0;
+	bufinfo->size = 0;
 }
 
 static void aie_init_table(struct mtk_aie_dev *fd, u16 pym_width,
@@ -714,6 +755,16 @@ static void aie_update_buf_params(struct mtk_aie_dev *fd, u16 max_img_width,
 
 	/* FD Pose secure result output buffer: result size * 3 loops */
 	fd->fd_dma_rst_max_size += RESULT_SIZE * 3;
+
+	if (fd->fld_available) {
+		/* fld size */
+		fd->fld_step_size = 0;
+		for (i = 0; i < FLD_STEP_NUM; i++)
+			for (j = 0; j < FLD_MAX_FRAME; j++)
+				fd->fld_step_size += fld_step_align_size[i][j];
+
+		fd->fld_out_size = FLD_OUTPUT_SIZE * FLD_MAX_FRAME;
+	}
 }
 
 static int aie_alloc_dram_buf(struct mtk_aie_dev *fd)
@@ -885,6 +936,40 @@ static int aie_alloc_fddma_buf(struct mtk_aie_dev *fd)
 	return ret;
 }
 
+static int aie_alloc_fld_buf(struct mtk_aie_dev *fd)
+{
+	int ret = -EINVAL;
+	u32 alloc_size = 0;
+	u8 i, j;
+
+	dev_dbg(fd->dev, "FLD STEP:");
+	for (i = 0; i < FLD_STEP_NUM; i++) {
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			/* Several steps are unused and have a size of 0. */
+			if (!fld_step_align_size[i][j])
+				continue;
+			ret = aie_imem_alloc(fd, fld_step_align_size[i][j],
+					     &fd->fd_fld_step_data[i][j]);
+			if (ret)
+				goto fld_step;
+		}
+	}
+
+	alloc_size = fd->fld_out_size;
+	dev_dbg(fd->dev, "FLD OUT:");
+	ret = aie_imem_alloc(fd, alloc_size, &fd->fd_fld_out_hw);
+	if (ret)
+		goto fld_step;
+
+	return 0;
+fld_step:
+	for (i = 0; i < FLD_STEP_NUM; i++)
+		for (j = 0; j < FLD_MAX_FRAME; j++)
+			aie_imem_free(fd, &fd->fd_fld_step_data[i][j]);
+
+	return ret;
+}
+
 static void aie_arrange_fddma_buf(struct mtk_aie_dev *fd)
 {
 	void *current_va = NULL;
@@ -1211,6 +1296,10 @@ static void aie_arrange_kernel_buf(struct mtk_aie_dev *fd)
 	);
 }
 
+/*
+ * Every slot of attr_wdma_en and attr_ker_rdma_size is populated for the
+ * attribute pipeline, so the arrays are fully used.
+ */
 static void aie_arrange_attrdma_buf(struct mtk_aie_dev *fd)
 {
 	void *current_va = NULL;
@@ -1327,6 +1416,25 @@ static void aie_arrange_result_dma_buf(struct mtk_aie_dev *fd)
 	);
 }
 
+static void aie_arrange_fld_buf(struct mtk_aie_dev *fd)
+{
+	u8 i = 0, j = 0;
+
+	for (i = 0; i < FLD_STEP_NUM; i++) {
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			if (!fld_step_align_size[i][j])
+				continue;
+			fd->fld_para->fld_step_va[i][j] =
+				fd->fd_fld_step_data[i][j].va;
+			fd->fld_para->fld_step_pa[i][j] =
+				fd->fd_fld_step_data[i][j].pa;
+		}
+	}
+
+	fd->fld_para->fld_output_va = fd->fd_fld_out_hw.va;
+	fd->fld_para->fld_output_pa = fd->fd_fld_out_hw.pa;
+}
+
 static void aie_update_fddma_buf(struct mtk_aie_dev *fd)
 {
 	struct aie_static_info_element *pstv = fd->st_info;
@@ -1591,6 +1699,17 @@ static void aie_free_fddma_buf(struct mtk_aie_dev *fd)
 	aie_imem_free(fd, &fd->fd_dma_result_hw);
 }
 
+static void aie_free_fld_buf(struct mtk_aie_dev *fd)
+{
+	u8 i, j;
+
+	for (i = 0; i < FLD_STEP_NUM; i++)
+		for (j = 0; j < FLD_MAX_FRAME; j++)
+			aie_imem_free(fd, &fd->fd_fld_step_data[i][j]);
+
+	aie_imem_free(fd, &fd->fd_fld_out_hw);
+}
+
 static int aie_copy_fw(struct mtk_aie_dev *fd, const char *name, void *buf,
 		       unsigned int size)
 {
@@ -1599,10 +1718,15 @@ static int aie_copy_fw(struct mtk_aie_dev *fd, const char *name, void *buf,
 
 	ret = request_firmware(&fw, name, fd->dev);
 	if (ret == 0) {
-		if (size >= fw->size)
+		if (size >= fw->size) {
 			memcpy(buf, fw->data, fw->size);
-		else
+		} else {
+			dev_dbg(fd->dev, "%s: buffer %u < fw %zu\n",
+				name, size, fw->size);
 			ret = -EINVAL;
+		}
+	} else {
+		dev_dbg(fd->dev, "%s: request_firmware %d\n", name, ret);
 	}
 
 	release_firmware(fw);
@@ -1738,6 +1862,108 @@ static int aie_load_fw(struct mtk_aie_dev *fd)
 		}
 	}
 
+	if (fd->variant->fld_enable) {
+		ret = sprintf(name, "%s/config/aie_fld_blink_weight_forest14.bin", sel_folder);
+		if (ret < 0)
+			return ret;
+
+		ret = aie_copy_fw(fd,
+				  name,
+				  fd->fld_para->fld_step_va[FLD_STEP_BLINK][14],
+				  fld_step_align_size[FLD_STEP_BLINK][14]
+			);
+		if (ret)
+			return ret;
+
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			ret = sprintf(name,
+				      "%s/config/aie_fld_cv_forest%02d_iom3.bin",
+				      sel_folder,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->fld_para->fld_step_va[FLD_STEP_CV][j],
+					  fld_step_align_size[FLD_STEP_CV][j]
+				);
+			if (ret)
+				return ret;
+		}
+
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			ret = sprintf(name,
+				      "%s/config/aie_fld_fp_forest%02d_om45.bin",
+				      sel_folder,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->fld_para->fld_step_va[FLD_STEP_FP][j],
+					  fld_step_align_size[FLD_STEP_FP][j]
+				);
+			if (ret)
+				return ret;
+		}
+
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			ret = sprintf(name,
+				      "%s/config/aie_fld_leafnode_forest%02d.bin",
+				      sel_folder,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->fld_para->fld_step_va[FLD_STEP_LEAF][j],
+					  fld_step_align_size[FLD_STEP_LEAF][j]
+				);
+			if (ret)
+				return ret;
+		}
+
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			ret = sprintf(name,
+				      "%s/config/aie_fld_tree_forest%02d_km02.bin",
+				      sel_folder,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->fld_para->fld_step_va[FLD_STEP_KM02][j],
+					  fld_step_align_size[FLD_STEP_KM02][j]
+				);
+			if (ret)
+				return ret;
+		}
+
+		for (j = 0; j < FLD_MAX_FRAME; j++) {
+			ret = sprintf(name,
+				      "%s/config/aie_fld_tree_forest%02d_km13.bin",
+				      sel_folder,
+				      j
+				);
+			if (ret < 0)
+				return ret;
+			ret = aie_copy_fw(fd,
+					  name,
+					  fd->fld_para->fld_step_va[FLD_STEP_KM13][j],
+					  fld_step_align_size[FLD_STEP_KM13][j]
+				);
+			if (ret)
+				return ret;
+		}
+	}
+
 	return ret;
 }
 
@@ -1764,6 +1990,10 @@ static void aie_reset_output_buf(struct mtk_aie_dev *fd,
 		       fd->rs_pym_out_size[0]);
 		memset(fd->base_para->rs_pym_rst_va[0][2], 0,
 		       fd->rs_pym_out_size[0]);
+	} else if (aie_cfg->sel_mode == FLDMODE) {
+		if (fd->fld_available)
+			memset(fd->fld_para->fld_output_va, 0,
+			       FLD_MAX_FRAME * FLD_OUTPUT_SIZE);
 	}
 }
 
@@ -2061,13 +2291,9 @@ static int aie_config_rs(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 	u16 sr_crp_h = 0;
 	int i = 0;
 
-	if (aie_cfg->sel_mode == FDMODE) {
-		sr_crp_w = fd->base_para->crop_width;
-		sr_crp_h = fd->base_para->crop_height;
-	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
-		sr_crp_w = fd->attr_para->crop_width;
-		sr_crp_h = fd->attr_para->crop_height;
-	}
+	/* Only face detection reaches this function. */
+	sr_crp_w = fd->base_para->crop_width;
+	sr_crp_h = fd->base_para->crop_height;
 
 	pym_out_w[0] = fd->base_para->pyramid_width;
 	pym_out_w[1] = pym_out_w[0] >> 1;
@@ -2117,6 +2343,16 @@ static int aie_config_rs(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 		rs_tbl[i]->fdrz_y_mag = ymag_0;
 
 		if (fd->variant->hw_version == 31) {
+			/*
+			 * The base address registers in this table only carry
+			 * the low 32 bits; the high bits of every address are
+			 * expected to be 2, which is where the IOMMU puts the
+			 * image buffers. Warn if a buffer lands elsewhere
+			 * instead of programming a wrong address.
+			 */
+			for (k = 0; k < 3; k++)
+				WARN_ON_ONCE(fd->base_para->rs_pym_rst_pa[i][k] >> 32
+					     != 2);
 			rs_tbl[i]->reserved[0] = 0x02020202;
 			rs_tbl[i]->reserved[1] = 0x02020202;
 		}
@@ -2151,13 +2387,9 @@ static int aie_config_network(struct mtk_aie_dev *fd,
 	u32 cal_x = 0;
 	u32 cal_y = 0;
 
-	if (aie_cfg->sel_mode == FDMODE) {
-		sr_crp_w = fd->base_para->crop_width;
-		sr_crp_h = fd->base_para->crop_height;
-	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
-		sr_crp_w = fd->attr_para->crop_width;
-		sr_crp_h = fd->attr_para->crop_height;
-	}
+	/* Only face detection reaches this function. */
+	sr_crp_w = fd->base_para->crop_width;
+	sr_crp_h = fd->base_para->crop_height;
 
 	pyramid0_out_w = fd->base_para->pyramid_width;
 	pyramid0_out_h = pyramid0_out_w * sr_crp_h / sr_crp_w;
@@ -2370,6 +2602,11 @@ static int aie_config_attr_network(struct mtk_aie_dev *fd,
 
 	fd_cfg = fd->base_para->attr_fd_cfg_va[0];
 
+	/*
+	 * The FD_* indices below address the same 32-bit words as struct
+	 * aie_fd_config; the tables are walked by word here because the
+	 * attribute loop uses its own layout.
+	 */
 	for (i = 0; i < ATTR_LOOP_NUM; i++) {
 		fd_cur_cfg = (u32 *)fd_cfg + fd->variant->fd_cfg_size * i;
 		fd_cur_cfg[FD_INPUT_ROTATE] =
@@ -2560,6 +2797,13 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 	if (!fd->dma_para)
 		goto kmalloc_fail;
 
+	fd->fld_available = fd->variant->fld_enable;
+	if (fd->fld_available) {
+		fd->fld_para = kmalloc_obj(*fd->fld_para);
+		if (!fd->fld_para)
+			goto kmalloc_fail;
+	}
+
 	fd->base_para->rpn_anchor_thrd =
 		(signed short)(user_init->feature_threshold & 0x0000FFFF);
 	fd->base_para->pyramid_width = user_init->pyramid_width;
@@ -2596,15 +2840,32 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 	if (ret)
 		goto free_all;
 
+	if (fd->fld_available) {
+		ret = aie_alloc_fld_buf(fd);
+		if (ret)
+			goto free_all;
+	}
+
 	aie_arrange_fddma_buf(fd);
 	aie_arrange_kernel_buf(fd);
 	aie_arrange_attrdma_buf(fd);
 	aie_arrange_result_dma_buf(fd);
 
+	if (fd->fld_available)
+		aie_arrange_fld_buf(fd);
+
 	ret = aie_load_fw(fd);
 	if (ret) {
-		dev_err(fd->dev, "Failed to load aie fw\n");
-		goto free_all;
+		dev_err(fd->dev, "aie_load_fw failed: %d\n", ret);
+		if (!fd->variant->fld_enable)
+			goto free_all;
+		/*
+		 * The FLD blobs are optional: without them only landmark
+		 * detection is unavailable, face detection and the attribute
+		 * engine still work.
+		 */
+		dev_warn(fd->dev, "FLD firmware missing, disabling landmark mode\n");
+		fd->fld_available = false;
 	}
 
 	fd->fd_state |= STATE_INIT;
@@ -2617,14 +2878,18 @@ int aie_init(struct mtk_aie_dev *fd, struct v4l2_mtk_aie_init *user_init)
 	aie_free_dram_buf(fd);
 	aie_free_output_buf(fd);
 	aie_free_fddma_buf(fd);
+	if (fd->fld_available)
+		aie_free_fld_buf(fd);
 
 kmalloc_fail:
 	kfree(fd->base_para);
 	kfree(fd->attr_para);
 	kfree(fd->dma_para);
+	kfree(fd->fld_para);
 	fd->base_para = NULL;
 	fd->attr_para = NULL;
 	fd->dma_para = NULL;
+	fd->fld_para = NULL;
 
 	dev_err(fd->dev, "Failed to init aie\n");
 
@@ -2639,12 +2904,17 @@ void aie_uninit(struct mtk_aie_dev *fd)
 	aie_free_output_buf(fd);
 	aie_free_fddma_buf(fd);
 
+	if (fd->fld_available)
+		aie_free_fld_buf(fd);
+
 	kfree(fd->base_para);
 	kfree(fd->attr_para);
 	kfree(fd->dma_para);
+	kfree(fd->fld_para);
 	fd->base_para = NULL;
 	fd->attr_para = NULL;
 	fd->dma_para = NULL;
+	fd->fld_para = NULL;
 }
 
 /* Validate everything user space controls before it is used as an index. */
@@ -2653,9 +2923,19 @@ static int aie_check_cfg(struct mtk_aie_dev *fd, const struct aie_enq_info *cfg)
 	const struct v4l2_mtk_aie_roi *roi = &cfg->src_roi;
 	u32 crop_w, crop_h, pym_w, pym_h;
 
-	if (cfg->sel_mode != FDMODE && cfg->sel_mode != ATTRIBUTEMODE)
+	if (cfg->sel_mode != FDMODE && cfg->sel_mode != ATTRIBUTEMODE &&
+	    cfg->sel_mode != FLDMODE)
 		return -EINVAL;
 
+	if (cfg->sel_mode == FLDMODE) {
+		if (!fd->fld_available)
+			return -EINVAL;
+		if (cfg->fld_face_num == 0 ||
+		    cfg->fld_face_num > FLD_MAX_FRAME)
+			return -EINVAL;
+		return 0;
+	}
+
 	if (cfg->rotate_degree > V4L2_MTK_AIE_ROT_180)
 		return -EINVAL;
 
@@ -2727,6 +3007,13 @@ int aie_prepare(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 		return ret;
 	}
 
+	if (fd->fld_available) {
+		if (aie_cfg->sel_mode == FLDMODE) { /* FLD don't need to prepare buf */
+			dev_dbg(fd->dev, "FLD, Mode: %d", aie_cfg->sel_mode);
+			return 0;
+		}
+	}
+
 	memset(&fd->reg_cfg, 0, sizeof(struct aie_reg_cfg));
 
 	/*
@@ -2852,12 +3139,13 @@ static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
 		writel(0x00001A00, fd->fd_base + AIE_LOOP_REG);
 	}
 	writel(0x1, fd->fd_base + AIE_INT_EN_REG);
-	writel((u32)fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
-	writel((u32)fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
-	writel((u32)fd->reg_cfg.yuv2rgb_adr,
+	writel(fd->reg_cfg.rs_adr, fd->fd_base + AIE_RS_CON_BASE_ADR_REG);
+	writel(fd->reg_cfg.fd_adr, fd->fd_base + AIE_FD_CON_BASE_ADR_REG);
+	writel(fd->reg_cfg.yuv2rgb_adr,
 	       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_REG);
 
 	if (fd->variant->hw_version == 31) {
+		/* The base address registers only hold the low 32 bits. */
 		writel((u32)(fd->reg_cfg.yuv2rgb_adr >> 32),
 		       fd->fd_base + AIE_YUV2RGB_CON_BASE_ADR_MSB);
 		writel((u32)(fd->reg_cfg.rs_adr >> 32),
@@ -2871,10 +3159,286 @@ static void aie_execute_face_attr(struct mtk_aie_dev *fd, u32 nr_pyramid)
 
 void aie_execute(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg)
 {
-	if (aie_cfg->sel_mode == FDMODE)
+	unsigned int i = 0;
+
+	if (aie_cfg->sel_mode == FDMODE) {
 		aie_execute_face_attr(fd, aie_cfg->number_of_pyramid);
-	else if (aie_cfg->sel_mode == ATTRIBUTEMODE)
+	} else if (aie_cfg->sel_mode == ATTRIBUTEMODE) {
 		aie_execute_face_attr(fd, 0);
+	} else if (aie_cfg->sel_mode == FLDMODE) {
+		if (fd->fld_available) {
+			writel(0x10, fd->fd_base + AIE_START_REG);
+			writel(0x00011111, fd->fd_base + AIE_DMA_CTL_REG);
+			writel(0x01111111, fd->fd_base + FLD_EN);
+			writel(0x1, fd->fd_base + AIE_INT_EN_REG);
+			for (i = 0; i < aie_cfg->fld_face_num; i++) {
+				writel(aie_cfg->src_img_addr,
+				       fd->fd_base + FLD_BASE_ADDR_FACE_0 +
+					       i * 0x4);
+				writel(aie_cfg->fld_input[i].crop_x1
+						       << 16 |
+					       aie_cfg->fld_input[i]
+						       .crop_y1,
+				       fd->fd_base + fld_face_info_0[i]);
+				writel(aie_cfg->fld_input[i].crop_x2
+						       << 16 |
+					       aie_cfg->fld_input[i]
+						       .crop_y2,
+				       fd->fd_base + fld_face_info_1[i]);
+				writel(aie_cfg->fld_input[i].rip << 4 |
+					       aie_cfg->fld_input[i].rop,
+				       fd->fd_base + fld_face_info_2[i]);
+			}
+
+			writel(aie_cfg->fld_face_num << 28 | FLD_FOREST << 16 |
+				       FLD_POINT,
+			       fd->fd_base + FLD_MODEL_PARA1);
+			writel(13 << 16 | 0xfe9,
+			       fd->fd_base + FLD_MODEL_PARA14);
+
+			writel(aie_cfg->src_img_width << 16 |
+				       aie_cfg->src_img_height,
+			       fd->fd_base + FLD_SRC_WD_HT);
+
+			/*input settings*/
+			writel(0x007c003f, fd->fd_base + FLD_PL_IN_SIZE_0);
+			writel(0x0040000f, fd->fd_base + FLD_PL_IN_STRIDE_0);
+			writel(0x007c003f, fd->fd_base + FLD_PL_IN_SIZE_1);
+			writel(0x0040000f, fd->fd_base + FLD_PL_IN_STRIDE_1);
+			writel(0x0016003f, fd->fd_base + FLD_PL_IN_SIZE_2_0);
+			writel(0x0040000f, fd->fd_base + FLD_PL_IN_STRIDE_2_0);
+			writel(0x0013003f, fd->fd_base + FLD_PL_IN_SIZE_2_1);
+			writel(0x0040000f, fd->fd_base + FLD_PL_IN_STRIDE_2_1);
+			writel(0x0013003f, fd->fd_base + FLD_PL_IN_SIZE_2_2);
+			writel(0x0040000f, fd->fd_base + FLD_PL_IN_STRIDE_2_2);
+			writel(0x00a6001f, fd->fd_base + FLD_PL_IN_SIZE_3);
+			writel(0x0020000f, fd->fd_base + FLD_PL_IN_STRIDE_3);
+
+			/*output setting*/
+			writel((2400 * aie_cfg->fld_face_num - 1) << 16 | 127,
+			       fd->fd_base + FLD_SH_IN_SIZE_0);
+			writel(0x0010000f, fd->fd_base + FLD_SH_IN_STRIDE_0);
+			writel(fd->fld_para->fld_output_pa,
+			       fd->fd_base + FLD_TR_OUT_BASE_ADDR_0);
+			writel((aie_cfg->fld_face_num - 1) << 16 | 0x6f,
+			       fd->fd_base + FLD_TR_OUT_SIZE_0);
+			writel(0x0070000f, fd->fd_base + FLD_TR_OUT_STRIDE_0);
+			writel(fd->fld_para->fld_output_pa,
+			       fd->fd_base + FLD_PP_OUT_BASE_ADDR_0);
+			writel((aie_cfg->fld_face_num - 1) << 16 | 0x6f,
+			       fd->fd_base + FLD_PP_OUT_SIZE_0);
+			writel(0x0070000f, fd->fd_base + FLD_PP_OUT_STRIDE_0);
+
+			/*cv score*/
+			writel(0x00000001, fd->fd_base + FLD_BS_BIAS);
+			writel(0x0000b835, fd->fd_base + FLD_CV_FM_RANGE_0);
+			writel(0xffff5cba, fd->fd_base + FLD_CV_FM_RANGE_1);
+			writel(0x00005ed5, fd->fd_base + FLD_CV_PM_RANGE_0);
+			writel(0xffff910d, fd->fd_base + FLD_CV_PM_RANGE_1);
+			writel(0x0000031e, fd->fd_base + FLD_BS_RANGE_0);
+			writel(0xfffffcae, fd->fd_base + FLD_BS_RANGE_1);
+
+			/* 6 steps */
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_BLINK][14],
+			       fd->fd_base + FLD_BS_IN_BASE_ADDR_14);
+
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][0],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_0);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][1],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_1);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][2],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_2);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][3],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_3);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][4],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_4);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][5],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_5);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][6],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_6);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][7],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_7);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][8],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_8);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][9],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_9);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][10],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_10);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][11],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_11);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][12],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_12);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][13],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_13);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_CV][14],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_14);
+
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][0],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_0);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][1],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_1);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][2],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_2);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][3],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_3);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][4],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_4);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][5],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_5);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][6],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_6);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][7],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_7);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][8],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_8);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][9],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_9);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][10],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_10);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][11],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_11);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][12],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_12);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][13],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_13);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_FP][14],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_14);
+
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][0],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_0);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][1],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_1);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][2],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_2);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][3],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_3);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][4],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_4);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][5],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_5);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][6],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_6);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][7],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_7);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][8],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_8);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][9],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_9);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][10],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_10);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][11],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_11);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][12],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_12);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][13],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_13);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_LEAF][14],
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_14);
+
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][0],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_0);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][1],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_1);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][2],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_2);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][3],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_3);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][4],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_4);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][5],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_5);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][6],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_6);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][7],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_7);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][8],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_8);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][9],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_9);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][10],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_10);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][11],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_11);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][12],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_12);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][13],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_13);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM02][14],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_14);
+
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][0],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_0);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][1],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_1);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][2],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_2);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][3],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_3);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][4],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_4);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][5],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_5);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][6],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_6);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][7],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_7);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][8],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_8);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][9],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_9);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][10],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_10);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][11],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_11);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][12],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_12);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][13],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_13);
+			writel(fd->fld_para->fld_step_pa[FLD_STEP_KM13][14],
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_14);
+
+			/* */
+			writel(0x22222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_0_8_15_MSB);
+
+			writel(0x22222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_1_8_15_MSB);
+
+			writel(0x22222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_2_8_15_MSB);
+
+			writel(0x22222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_PL_IN_BASE_ADDR_3_8_15_MSB);
+
+			writel(0x22222222,
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_SH_IN_BASE_ADDR_8_15_MSB);
+
+			writel(0x02000000,
+			       fd->fd_base + FLD_BS_IN_BASE_ADDR_8_15_MSB);
+
+			writel(0x22222222,
+			       fd->fd_base + FLD_BASE_ADDR_FACE_0_7_MSB);
+			writel(0x02222222,
+			       fd->fd_base + FLD_BASE_ADDR_FACE_8_14_MSB);
+			writel(0x00000002,
+			       fd->fd_base + FLD_TR_OUT_BASE_ADDR_0_MSB);
+			writel(0x00000002,
+			       fd->fd_base + FLD_PP_OUT_BASE_ADDR_0_MSB);
+
+			/*fld mode + trigger start*/
+			writel(0x11, fd->fd_base + AIE_START_REG);
+		}
+	}
 }
 
 void aie_irqhandle(struct mtk_aie_dev *fd)
@@ -3013,7 +3577,10 @@ void aie_get_fd_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
 	}
 	return;
 nothing_out:
-	/* Ensure that user mode does not receive a partial result */
+	/*
+	 * Ensure that user mode does not receive a partial result. The
+	 * structure covers the whole result union, hence the large size.
+	 */
 	memset(out, 0, sizeof(*out));
 }
 
@@ -3043,3 +3610,39 @@ void aie_get_attr_result(struct mtk_aie_dev *fd,
 	out->race[2] = aie_get_lo16(*(attr_race_result + 1));
 }
 
+void aie_get_fld_result(struct mtk_aie_dev *fd, struct aie_enq_info *aie_cfg,
+			struct v4l2_mtk_aie_result *res)
+{
+	const u8 *fld_rlt = fd->fld_para->fld_output_va;
+	int i = 0, j = 0;
+	u16 *out_parsing = NULL;
+
+	/*
+	 * Parse in place: copying the whole result block to the stack would
+	 * put 1680 bytes of frame on this path.
+	 */
+	for (j = 0; j < aie_cfg->fld_face_num; j++) {
+		out_parsing = (unsigned short *)&fld_rlt[j * FLD_OUTPUT_SIZE];
+		for (i = 0; i < FLD_CUR_LANDMARK; i++) {
+			res->fld[j].landmark[i].x = *out_parsing;
+			res->fld[j].landmark[i].y =
+				*(out_parsing + 1);
+
+			if (i % 2)
+				out_parsing = out_parsing + 6;
+			else
+				out_parsing = out_parsing + 2;
+		}
+		out_parsing = (unsigned short *)&fld_rlt[j * FLD_OUTPUT_SIZE];
+		if (FLD_CUR_LANDMARK % 2)
+			out_parsing =
+				out_parsing + ((FLD_CUR_LANDMARK + 1) / 2) * 8;
+		else
+			out_parsing = out_parsing + (FLD_CUR_LANDMARK / 2) * 8;
+
+		res->fld[j].rop = *out_parsing;
+		res->fld[j].rip = *(out_parsing + 1);
+		res->fld[j].confidence = *(out_parsing + 2);
+		res->fld[j].blink_score = *(out_parsing + 3);
+	}
+}
diff --git a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
index c7f8dbefd7e3..d52591faa336 100644
--- a/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
+++ b/drivers/media/platform/mediatek/aie/mtk_aie_v4l2.c
@@ -2,7 +2,6 @@
 /*
  * Copyright (c) 2020 MediaTek Inc.
  *
- * Author: Fish Wu <fish.wu@mediatek.com>
  *
  */
 
@@ -317,9 +316,27 @@ static int mtk_aie_vb2_queue_setup(struct vb2_queue *vq,
 		return 0;
 	}
 
+	/*
+	 * VIDIOC_CREATE_BUFS passes the plane count it intends to use, so the
+	 * sizes have to be checked against the negotiated format here too.
+	 */
+	if (vq->type == V4L2_BUF_TYPE_META_CAPTURE) {
+		if (*num_planes != 1 || sizes[0] < ctx->dst_fmt.buffersize)
+			return -EINVAL;
+		return 0;
+	}
+
+	if (*num_planes != ctx->src_fmt.num_planes)
+		return -EINVAL;
+	for (plane = 0; plane < *num_planes; plane++) {
+		if (sizes[plane] < ctx->src_fmt.plane_fmt[plane].sizeimage)
+			return -EINVAL;
+	}
+
 	return 0;
 }
 
+/* Return every buffer that was queued before streaming could be started. */
 static void mtk_aie_return_all_buffers(struct mtk_aie_ctx *ctx,
 				       enum vb2_buffer_state state)
 {
@@ -453,6 +470,8 @@ static void aie_dumpinfo(struct mtk_aie_dev *fd)
 
 	if (fd->tr_info.dstdata_size <= AIE_DEBUG_RAW_DATA_SIZE)
 		memcpy(dstrawdata, fd->tr_info.dstdata_buf, fd->tr_info.dstdata_size);
+
+	mutex_unlock(&fd->tr_info.lock);
 }
 #endif
 
@@ -515,7 +534,8 @@ static void mtk_aie_vb2_stop_streaming(struct vb2_queue *vq)
 	if (vq->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
 		fd->fd_stream_count--;
 		if (fd->fd_stream_count > 0)
-			dev_info(fd->dev, "stop: fd_stream_count = %d\n", fd->fd_stream_count);
+			dev_dbg(fd->dev, "stop: fd_stream_count = %d\n",
+				fd->fd_stream_count);
 		else
 			mtk_aie_hw_disconnect(fd);
 	}
@@ -905,18 +925,10 @@ static int mtk_vfd_release(struct file *filp)
 
 static __poll_t mtk_vfd_fop_poll(struct file *file, poll_table *wait)
 {
-	struct mtk_aie_ctx *ctx =
-		container_of(file->private_data, struct mtk_aie_ctx, fh);
-
-	struct mtk_aie_dev *fd = ctx->fd_dev;
-
-	if (fd->fd_state & STATE_INIT) {
-		if (!mtk_aie_job_wait_finish(ctx->fd_dev)) {
-			dev_info(ctx->dev, "wait job finish timeout from poll\n");
-			return EPOLLERR;
-		}
-	}
-
+	/*
+	 * poll() must not sleep; completion is reported through the queue's
+	 * own wait queue by v4l2_m2m_fop_poll().
+	 */
 	return v4l2_m2m_fop_poll(file, wait);
 }
 
@@ -1031,6 +1043,8 @@ static int mtk_aie_prepare_job(struct mtk_aie_ctx *ctx,
 	cfg->en_padding = param.en_padding;
 	cfg->src_padding = param.src_padding;
 	cfg->freq_level = param.freq_level;
+	cfg->fld_face_num = param.fld_face_num;
+	memcpy(cfg->fld_input, param.fld_input, sizeof(cfg->fld_input));
 
 	cfg->src_img_addr = vb2_dma_contig_plane_dma_addr(&src_buf->vb2_buf, 0);
 	if (sfmt->num_planes == 2)
@@ -1232,6 +1246,10 @@ static void mtk_aie_frame_done_worker(struct work_struct *work)
 	case ATTRIBUTEMODE:
 		aie_get_attr_result(fd, fd->result);
 		break;
+	case FLDMODE:
+		if (fd->fld_available)
+			aie_get_fld_result(fd, fd->aie_cfg, fd->result);
+		break;
 	default:
 		dev_dbg(fd->dev, "Wrong sel_mode\n");
 		break;
@@ -1290,12 +1308,6 @@ static const struct file_operations aie_debug_dump_fops = {
 	.read = aie_dbg_dump_read,
 };
 
-static int aie_dbg_trigger_open(struct inode *inode, struct file *file)
-{
-	file->private_data = inode->i_private;
-	return 0;
-}
-
 static ssize_t aie_dbg_trigger_write(struct file *file, const char __user *buf,
 				     size_t len, loff_t *ppos)
 {
@@ -1324,7 +1336,7 @@ static ssize_t aie_dbg_trigger_read(struct file *file, char __user *buf,
 
 static const struct file_operations aie_debug_trigger_fops = {
 	.owner = THIS_MODULE,
-	.open = aie_dbg_trigger_open,
+	.open = simple_open,
 	.write = aie_dbg_trigger_write,
 	.read = aie_dbg_trigger_read,
 };
@@ -1358,8 +1370,8 @@ static int mtk_aie_debugfs_init(struct mtk_aie_dev *fd)
 
 	debugfs_create_blob("dstdata.raw", 0444, aie_debugfs_root, &dstdata);
 
-	fd->tr_info.dump_size = AIE_DUMP_BUFFER_SIZE;
 	mutex_init(&fd->tr_info.lock);
+	fd->tr_info.dump_size = AIE_DUMP_BUFFER_SIZE;
 	fd->tr_info.dump_buffer = kvmalloc(fd->tr_info.dump_size, GFP_KERNEL);
 	if (!fd->tr_info.dump_buffer) {
 		debugfs_remove_recursive(aie_debugfs_root);
@@ -1482,23 +1494,6 @@ static int mtk_aie_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, fd);
 	fd->dev = dev;
 
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
-		return irq;
-
-	ret = devm_request_irq(dev,
-			       irq,
-			       mtk_aie_irq,
-			       IRQF_SHARED,
-			       dev_driver_string(dev),
-			       fd
-		);
-	if (ret) {
-		dev_err(dev, "Failed to request irq\n");
-		return ret;
-	}
-	fd->irq = irq;
-
 	fd->fd_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(fd->fd_base)) {
 		dev_err(dev, "Failed to get fd reg base\n");
@@ -1660,6 +1655,7 @@ static const struct dev_pm_ops mtk_aie_pm_ops = {
 
 static const struct mtk_aie_variant aie_31_drvdata = {
 	.hw_version = 31,
+	.fld_enable = 1,
 	.y2r_cfg_size = 34,
 	.rs_cfg_size = 30,
 	.fd_cfg_size = 56,
@@ -1696,6 +1692,5 @@ static struct platform_driver mtk_aie_driver = {
 };
 
 module_platform_driver(mtk_aie_driver);
-MODULE_AUTHOR("Fish Wu <fish.wu@mediatek.com>");
 MODULE_LICENSE("GPL");
 MODULE_DESCRIPTION("Mediatek AIE driver");
-- 
2.45.2

