Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925634;
	b=pBCQ6/+2eSEM4czgVE103dCGPloLVMOeFNWOKTOiLIU32l1My1jelAzTsC1VqrMt4OFW
	 0V8pvHVKlHxthLjbD5VX5o3uz12WkB88fxm3KBArWbcCj1eioZzlCrNtMa8JfiDsUGT7m
	 Jjo5FVrvXL2EOgLu7FsFi6T3VdTAwAWYGtnyJQSQ+iBp0xH/EytKCeJSGbzp6tIZnS7sO
	 bZOf87/X0BbEsWilQ5+p1ouQuyLeOrSnKf+6Ay+RF5KzpZqlgsBAZpcZJtx09dXcJFHPG
	 Ixq/XzUobFVwRdon56Gob6+/I26XZHnle7Pk9yh+WuZ1SA2ScSHhESmncBFRTBSV1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925634;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-MTK;
	bh=GtQoJdTvKxuaAydi+wlfgDEccOMsOq4euAawPdeiUOs=;
	b=nIQSD+/LCdoK16rAAeeC0OS+BkZCzaakGHg5VKqxoVTmXzb6kiefImhNuWHqhUvYZ3IE
	 ovTfmYwokREruxaKUZVVZbW7Hj9QoatyFiReYH1BBMONvDFaaDxAFj3M/14oIvQXESYx3
	 TEkYBcwY0RsU3H9M99gaQ7+g4xbPOTTMX4t7Y+yVzWqZjQAXmQq6FTSgL2Sbp+0YknER+
	 D34lppDjJyH8pQvtyqlMOLDqEjrhqEaNj5S86dZX4Q+00zde03CRdwwDF10cMDAP2GM1O
	 bjwIhWVPF7UXHnN7mGQTwSYSOjeWA4i64E1Q3xA11e4z1Ou2qPKm+xRvGqIW+eeO49A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ZNEY8iql;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD3A606A31A;
	Tue, 22 Dec 2026 07:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ZNEY8iql
X-UUID: e3552b6afddb11f1a7aecdb2598be72c-20261222
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=GtQoJdTvKxuaAydi+wlfgDEccOMsOq4euAawPdeiUOs=;
	b=ZNEY8iqlYaP4kgarfpruGCeseIYhoJn+iFI2+fnb7uBoRxt+k29L1aV2LOQpA8yt3mHFyqTZkde41uTWy0R4KfOIdmq0iBHc6hBEWVKYL3JihHcopdlCIyfWoROu0ehrU0uz9sAMrtQldWEoRPbxRBGjrWJAnlKC8sxtSRjfQak=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:772d1e8b-ce4d-46ae-894c-f263f4f75b2b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9b0e99ae-948d-4265-9e20-dd2e93f645b7,B
	ulkID:nil,BulkQuantity:0,SF:102|136|160|836|865|888|898,TC:-5,Content:0|15
	|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:
	nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e3552b6afddb11f1a7aecdb2598be72c-20261222
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1334295886; Tue, 22 Dec 2026 15:47:07 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 15:47:06 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 15:47:06 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Bin Liu <bin.liu@mediatek.com>,
	kyrie wu <kyrie.wu@mediatek.corp-partner.google.com>, Hans Verkuil
	<hverkuil@kernel.org>, irui wang <irui.wang@mediatek.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, <linux-media@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>
CC: Kyrie Wu <kyrie.wu@mediatek.com>
Subject: [PATCH v21 00/13] media: mediatek: jpeg: add MT8196 JPEG support
Date: Tue, 22 Dec 2026 15:46:50 +0800
Message-ID: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MTK: N

This series fixes multi-core JPEG buffer handling, streaming stop,
resolution changes and power management, and adds MT8196 JPEG encoder
and decoder support with SMMU stream-ID configuration.

Patch summary:
  01: Use the actual hardware core count and reject counts beyond capacity.
  02: Limit buffer payload sizes to the allocated plane lengths.
  03: Correct the source-buffer structure size and layout.
  04: Return queued buffers and wait for in-flight buffers at STREAMOFF.
  05: Move multi-core clock/PM handling to components and reject busy suspend.
  06: Publish completion metadata before starting hardware; complete frames
      in order.
  07: Handle source changes in the worker and update queue formats at
      CAPTURE STREAMOFF.
  08: Unlink prepared buffers before arming the timeout or starting hardware.
  09: Add the shared MT8196 JPEG SMMU syscon compatible.
  10: Add decoder compatibles and the required SMMU configuration phandle.
  11: Add encoder compatibles, the required SMMU phandle and stream-ID
      descriptions.
  12: Add MT8196 driver variants and enable SMMUv3-only configurations.
  13: Add SMMU stream-ID programming and initialize its syscon before
      publishing hardware components.

Changes in v21 (relative to v20):
  - Rebase onto a newer mainline kernel; the base is recorded below.
  - Combine v20 patches 10+11 and 12+13 into complete decoder and encoder
    bindings. Keep syscon separate; the series now contains 13 patches.
  - Allow ARM_SMMU_V3 configurations without MTK_SMI, preserve existing SMI
    module constraints, and select MFD_SYSCON for SMMU configuration.

Changes in v20 (relative to v19):
--Rebased on mainline 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc.
--Bound the dynamic core count in the existing multi-core branch before
  assigning max_hw_count, preserving the existing probe structure.
--Correct patch 5's dispatch-versus-hardware-completion description;
  add AngeloGioacchino Del Regno's public Reviewed-by. No PM code change.
--Correct patch 6's description: restart the done-queue scan after each
  expected frame and release consecutive completed frames in order.
--Use the common syscon binding for the MT8196 JPEG SMMU compatible,
  remove the standalone schema and its MAINTAINERS file entry, and keep
  the existing JPEG media-binding coverage.
--Split the decoder and encoder binding changes into the reviewed
  compatible-only scopes and independent SMMU property patches.
  Keep Reviewed-by tags on the compatible-only patches. The series
  has 15 patches.

Changes in v19 (relative to v18; patch numbers below refer to v19):
--Rebased on mainline 23c62304dde29abe92013d85910d03a77dada35d.
--Initialize hw_rdy before populating children to preserve probe counts.
--Drain ready queues before waiting for in-flight buffers at STREAMOFF.
--Reject component suspend with -EBUSY while hardware is active; restore
  M2M scheduling on failure and use pm_ptr() for component PM operations.
--Publish decoder completion metadata before arming the timeout.
--Keep queue-format updates under CAPTURE STREAMOFF locking and check
  SOURCE_CHANGE state before comparing resolutions.
--Unlink prepared buffers before arming timeout or starting hardware.
--Introduce the shared SMMU schema before complete MT8196 decoder and
  encoder bindings, including their required smmu-config phandles.
--Clarify MT8196 SMMU stream IDs in encoder iommus descriptions and use
  the soc binding prefix for the shared SMMU schema patch.
--Complete SMMU initialization before allocating a child index and
  publishing child pointers, preserving parent state on probe failure.
--Update descriptions. v19 removed Reviewed-by tags from the changed
  code patches 7, 8 and 13 and from the combined binding patches 10 and
  11. The handling of the binding scope and tags is corrected in v20.

Changes in v18 (relative to v17):
--Keep suspend/resume callbacks and clock ownership on multi-hw component
  devices. Leave single-hw callbacks on the master, and wait for the active
  job before disabling component clocks.
--Add a standalone DT binding patch for mediatek,smmu-config and the
  dedicated MT8196 JPEG SMMU configuration syscon at 0x38d0000.

Changes in v17 (relative to v16):
--Rebased on top of the latest media tree

Changes in v16 (relative to v15):
--Set max_hw_count from the DT child count and update hw_rdy from child hardware probes in patch 1.
--Fix patch 2 commit message wording per review.
--Rework patch 6 commit message per review.
--Remove redundant devm_clk_bulk_get() calls in patch 5 per review comments.
--Use %pe to print smmu_regmap error pointer in patch 12 to fix media-ci/static warnings.

Changes in v15 (relative to v14):
--Rebased on top of the latest media tree

Changes in v14 (relative to v13):
--Rebased on top of the latest media tree

Changes in v13 (relative to v12):
--Rebased on top of the latest media tree
--fix kernel rebot build warnings in patch 5

Changes in v12 (relative to v11):
--Rebased on top of the latest media tree
--Some modifications for patch v11's review comments.
--add reviewer to commit messages

Changes in v11 (relative to v10):
--Rebased on top of the latest media tree
--add reviewer to commit messages

Changes in v10 (relative to v9):
--Rebased on top of the latest media tree

Changes in v9 (relative to v8):
--Rebased on top of the latest media tree

Changes in v8 (relative to v7):
--Rebased on top of the latest media tree

Changes in v7 (relative to v6):
--Rebased on top of the latest media tree

Changes in v6 (relative to v5):
--reorder the patches set.
--fix commit message of patch 1-8.

Changes in v5 (relative to v4):
--fix kernel robot build errors for patch 4.
--add reviewer for patch 1 and patch 2.

Changes in v4 (relative to v3):
--change patch subject of jpeg encoder and decoder compatible.

Changes in v3 (relative to v2):
--refactor smmu sid setting function interface
--Some modifications for patch v2's review comments.

Changes in v2 (relative to v1):
--refine jpeg dt-bindings for MT8196
--optimize software code to manage jpeg HW count
--refactor smmu sid setting function interface
--Some modifications for patch v1's review comments.

---
 .../media/mediatek,mt8195-jpegdec.yaml        |  24 ++-
 .../media/mediatek,mt8195-jpegenc.yaml        |  39 +++-
 .../devicetree/bindings/mfd/syscon.yaml       |   1 +
 MAINTAINERS                                   |   1 +
 drivers/media/platform/mediatek/jpeg/Kconfig  |   5 +-
 .../platform/mediatek/jpeg/mtk_jpeg_core.c    | 169 +++++++++++++-----
 .../platform/mediatek/jpeg/mtk_jpeg_core.h    |  19 +-
 .../platform/mediatek/jpeg/mtk_jpeg_dec_hw.c  |  96 +++++++++-
 .../platform/mediatek/jpeg/mtk_jpeg_enc_hw.c  |  94 +++++++++-
 9 files changed, 380 insertions(+), 68 deletions(-)


base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41
