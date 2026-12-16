Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417606;
	b=icR5rsMJeHp52h6p3C6OIyJ+Epo3GYGZY+GQ6TllwBcXg7+k7zWy+qxnvVoLzv0tt0dw
	 zN2ucYR79ukz3bLmXkJrIMlXJQkOJHuL/tlkFvBW/Su4bV0dx68F5nNWLaSKp3xHDjxhv
	 1fhfVmiioqVNIbfb5Zz58+KpvtoBDBNBaDD3aQxsvzhNlwZddjGmP8cuETBFJgRwhlw39
	 LgKb1VY9skiaMM8oiUASr2RVGGOMB57iwnkWq8JNN7eX6uZEsbyqtEbSxtutw1jcZF6IG
	 sH7yrkb9CZ6BkZ/upPGMuf4djYoaxQ85hKA+o2I/0gS7Nog9XfJjqC/LFGvwe9HvZNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417606;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=m306rtB8yxF2j6kG61wWyvnly+eRChUcW7kXYWWwBJk=;
	b=FT8n/AC/mDGVV6GuKPKA/DddYeS5zlywd/UYUh8gELadl8UfrG8BDDS6plUspawULgR4
	 rQpjhyl5BgrAwMX/aSba4pc3H1b/9rLLKYjHIM+/FKxI0XgdXhe4YXORkkQ0WVExhp/Ez
	 AoKHkVtAWKip3zj7rA2sY9HrqRotYZHUh4SFcv37uDrA2aXpLm/o/L5Y4ni2yi1Wa1cuI
	 o3BY4auqrLfwvcfcwy9lf/tlUkBkmah6W8caP+CartnVBWNFWCOeXT7OmRww2+BW4mcfJ
	 z8zG6AotkMRlQS8wB1J9Jrrrc5YqZdJ5v4k1a+ykqSCVAm5m/Nd17dj1L1lfccfUhhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gyOIKOo7;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5536A606A336;
	Wed, 16 Dec 2026 10:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5536A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gyOIKOo7
X-UUID: 092bb8caf93d11f1b9cf3d4034dccee2-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=m306rtB8yxF2j6kG61wWyvnly+eRChUcW7kXYWWwBJk=;
	b=gyOIKOo7y4SLdr5aWR0vpwLwGY/ZrJrYEOAfE+/Qu6wqql39uUXnkyoGv+y9lEQZjWghSLG2r7tVAaSxXsdrdmKtUTY5W+cQrAjkgmbq4ZlRcGBOlFnqdMgZpeC4YTmSOZzST9enU+KgZ0iDAzvfWYxMhgV5fVlyN90GdkgNpFE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e99add9e-4bd5-4695-bd6d-4d7c5658d552,IP:0,U
	RL:25,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:4fd7a34a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:11|97|99|83|106|1,File:130|132|133,RT:0,Bulk:ni
	l,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE
	:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 092bb8caf93d11f1b9cf3d4034dccee2-20261216
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <justin.yeh@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1999962301; Wed, 16 Dec 2026 18:39:56 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 18:39:52 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 18:39:51 +0800
From: Justin Yeh <justin.yeh@mediatek.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <Project_Global_Chrome_Upstream_Group@mediatek.com>,
	<linux-media@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Justin Yeh <justin.yeh@mediatek.com>
Subject: [PATCH v8 1/5] dt-bindings: media: mediatek: Add MT8188 AIE
Date: Wed, 16 Dec 2026 18:39:04 +0800
Message-ID: <20261216103924.1202381-2-justin.yeh@mediatek.com>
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

Add the device tree binding for the MediaTek AI Engine (AIE) found in the
MT8188 SoC. The AIE is a hardware accelerator for face detection, facial
landmark detection and face attribute analysis.

Signed-off-by: Justin Yeh <justin.yeh@mediatek.com>

---
 .../bindings/media/mediatek,mt8188-aie.yaml   | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
new file mode 100644
index 000000000000..5ed08077e194
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt8188-aie.yaml
@@ -0,0 +1,85 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt8188-aie.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek AI Engine (AIE) for Face Detection
+
+maintainers:
+  - Justin Yeh <justin.yeh@mediatek.com>
+
+description: |
+  The MediaTek AI Engine (AIE) provides hardware-accelerated face detection,
+  facial landmark detection, and face attribute analysis. It is found in the
+  IPE (Image Processing Engine) subsystem of MediaTek SoCs.
+
+properties:
+  compatible:
+    enum:
+      - mediatek,mt8188-aie
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: clock for imgsys main ipe
+      - description: clock for ipe fdvt
+      - description: clock for ipe smi larb12
+      - description: clock for ipe top
+
+  clock-names:
+    items:
+      - const: img-ipe
+      - const: ipe-fdvt
+      - const: ipe-smi-larb12
+      - const: ipe-top
+
+  interrupts:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    minItems: 1
+    maxItems: 8
+
+  mediatek,larb:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: phandle to the local arbiter (LARB) node
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/mediatek,mt8188-clk.h>
+    #include <dt-bindings/power/mediatek,mt8188-power.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        aie@15310000 {
+            compatible = "mediatek,mt8188-aie";
+            reg = <0 0x15310000 0 0x1000>;
+            clocks = <&imgsys CLK_IMGSYS_MAIN_IPE>,
+                     <&ipesys CLK_IPE_FDVT>,
+                     <&ipesys CLK_IPE_SMI_LARB12>,
+                     <&ipesys CLK_IPESYS_TOP>;
+            clock-names = "img-ipe", "ipe-fdvt",
+                          "ipe-smi-larb12", "ipe-top";
+            interrupts = <GIC_SPI 787 IRQ_TYPE_LEVEL_HIGH 0>;
+            power-domains = <&spm MT8188_POWER_DOMAIN_IPE>;
+        };
+    };
-- 
2.45.2

