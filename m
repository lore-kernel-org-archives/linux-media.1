Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925643;
	b=woaURBFTbY3XiSdarAJkuIX7kOgRuQCZZSaoRMIRIR2xR3fM7OHMT119IvJ7CHYvjMp9
	 i+w5SNfK/Fu0nwgWMnmvZWDfmx0vhElCEgSVwqQ7SxNemq0UK5q4/bYRh9YYXgk97R4w/
	 F+pHTXAyuj5s8eLQbMcttJSx74vqK4uDv6atdc2DCARe6XtgqmU/K83x3zSKOggK8Z58R
	 fVs6NpcaAtFU3jUqlWHv7p2RqfblU75krZ1jNlRmrkFRsSv7UzPhZorZpDS651+A02Wch
	 o2vWv4/OETXS8MUOCjHvCa8dWOhFUX4b2GnqP4WoTtu3dK/seZHCsObyCxDeumK5toQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925643;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=oRbmwdoxtTUlPl29YT+yFt/olvmmpc8/85nFDS1O3UE=;
	b=HI6YmM9HCVDkvSNQgzxqm9702QXJxWVpbYIUph0J5oN7hKOfeSn7s2GmU3zVklJCPEt7
	 7tFVnMQ8deojtcar30Dd1bYZxQVqt9IfrhTu+3YLTfv2QBz0xPzAvAds5BQdCedUU6g+b
	 /5G9Jqw5NxnToi2Tldo+cFeqhBo3SbVljgkth/p2iFPc1SwGFrb1m8nbXEZ0Ztw1jqvu5
	 5x6HlipUgFDbVJD4zFsilyZM1+G79GjBNJ98beRS1Qbd8sTZ9SjDpbhuUxxUe2Ts4KcZF
	 CrgvohvU689QRLP8O2DaffowGPjrZDarFJvaPOP9oANvQKJN9Hb/T4ZiBHWMt+W5ZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=fail reason="signature verification failed" header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=s38Pgs02;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46C460A3802;
	Tue, 22 Dec 2026 07:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C46C460A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=s38Pgs02
X-UUID: e88ae944fddb11f1a7aecdb2598be72c-20261222
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=yQ5sXN+j7bSAhoRUGJpUieJnfaYZKC6isHUXdWoB530=;
	b=s38Pgs02JkQY/3ofqU8mfWRRsGo5T0j09CtIjkBBXjyjix3FdGtFUgMpu0AxKYefAsWBK6hT1VBqxRbRJk/gVC7crm0ydK8VUEtWAI+KBz8WP/AsB2JQyRssdJKFrJeIPocGVWhasXw/S1cy1MnQEZLNQd4AlTYFDWPjURcYppg=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:0c78c225-8e72-43f3-8d01-0b0bbd2fbd71,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ea0e99ae-948d-4265-9e20-dd2e93f645b7,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e88ae944fddb11f1a7aecdb2598be72c-20261222
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 357553773; Tue, 22 Dec 2026 15:47:16 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 15:47:16 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 22 Dec 2026 15:47:15 +0800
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
Subject: [PATCH v21 09/13] dt-bindings: mfd: syscon: Add MT8196 JPEG SMMU compatible
Date: Tue, 22 Dec 2026 15:46:59 +0800
Message-ID: <20261222074704.2813744-10-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
References: <20261222074704.2813744-1-kyrie.wu@mediatek.com>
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

Add the MT8196 JPEG SMMU configuration compatible to the common syscon
binding. JPEG decoder and encoder cores use this shared register block
to configure their SMMU stream IDs through its GUSER_ID fields.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 MAINTAINERS                                       | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index 80ff0e1ca..cd22af4d4 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -91,6 +91,7 @@ properties:
               - mediatek,mt8135-pctl-a-syscfg
               - mediatek,mt8135-pctl-b-syscfg
               - mediatek,mt8173-pctl-a-syscfg
+              - mediatek,mt8196-jpeg-smmu
               - mediatek,mt8365-infracfg-nao
               - mediatek,mt8365-syscfg
               - microchip,lan966x-cpu-syscon
diff --git a/MAINTAINERS b/MAINTAINERS
index 108f16c46..a4760d57e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17099,6 +17099,7 @@ F:	include/dt-bindings/memory/mt*-port.h
 MEDIATEK JPEG DRIVER
 M:	Bin Liu <bin.liu@mediatek.com>
 S:	Supported
+F:	Documentation/devicetree/bindings/media/mediatek,mt8195-jpeg*.yaml
 F:	Documentation/devicetree/bindings/media/mediatek-jpeg-*.yaml
 F:	drivers/media/platform/mediatek/jpeg/
 
