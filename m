Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031205;
	b=KUccJ/77GzG7JHyoua/rXT0FBI1xZX3NLFmZen8oOu4a3z5E9qiEheGWY6b+6ajcZNzf
	 DryLVglMZIkQbQK06JHa2JnaY7pudp7ofG0CxRqJl2JaQRx3EIk/7te1N5+3/UOZUUrSy
	 B8UJg38OlQGdlN69Mhhr6Qu+LMibUgIwX1NMACyfJp/OpkvAW4Ckq3rMOJDS282BDfISb
	 DZj6PaMkeNW3y7EzFXkhSzdqVtKYRAI3E7g6Qt7ntsPDB7bj3n14mmtqV/BJB6Z2WUJew
	 HCa7xfW10BfnGmHUFFAmgE4vj7G2ckfxRdftw+VvGkawPvaeGEHvMmeI8RpDFq1aWZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031205;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=+TyXWs1IDvQj7bwAzI4N0dVZ91bpaOdrAygcMJypvt8=;
	b=MqjOJgYFS5zE4qQr8pbyMs//c8IAc4NkF6VFOMOaVTYjB9ITFOnrn/OYdtig818hCIww
	 UsJkrahBcnXCbXDzjJDLwtEB9upmTMrdmAQThEN5/V5T1thhaGADKnBST4twiKJVHFzEk
	 4/oFPE7ExgD1KJ46LKW80Rp1HxqQiiQA3b6W05KO+g0n4ZCKfbcN15Y2QSL8t6I6VAbrG
	 VKvnFNYD00RcFJrWGM7aHMahnStAPGIwU1w9a23+ZmXChXZahB76hcfIOLdcmNXsbtRVd
	 tP5kzUJ1YCeukabNIGFY+ruo6IK2Xlyb8FUJZomPG82lRRdgdkjlrIBquYIUcrWQgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=bvT8xRb0;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D865606A339;
	Wed, 23 Dec 2026 13:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D865606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=bvT8xRb0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1798031204; x=1829567204;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/08db73e/zdv+EQrRwPD4jsENxIJYVy37CmDKo3beGU=;
  b=bvT8xRb004N+dfFRxyGhNbKo7/WGkejWgAZfHPiZkGgHUp4KjisUlPqI
   hrJPoXHQEdgu3xM0BXILf/v76l/CNw/aijgZf0LYiC5mF82XHusFcjTjG
   C0LmRedzp312IXPp+9kzzffZ/zwRpUgp9YSF2+3W37hdVvchQgIGYsdvz
   M8NjYId2+2MRohzvY68p6/kB3NXbIqRp8Z630XXeIQxnk5XsFBTbhZ88c
   nNFAx/8+oa+0eq2K25PsbcDhp4Xsf+P+aSe5nxnZ6fgIfJ3NGjg+eZW0l
   9Qs4hX9dcSopCd9X/CLijx3U5gOJtT6P7fGAsHefYHNQUvms+MYnNGcj1
   w==;
X-CSE-ConnectionGUID: Cl5Q+XspR22QgaBoQUi+ow==
X-CSE-MsgGUID: k9R344lbSJCvgtPecqkknw==
X-IronPort-AV: E=Sophos;i="6.29,122,1794898800"; 
   d="scan'208";a="235289780"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa6.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 23 Dec 2026 06:06:43 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Wed, 23 Dec 2026 06:06:43 -0700
Received: from che-ll-i71840.microchip.com (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Wed, 23 Dec 2026 06:06:40 -0700
From: Balakrishnan Sambath <balakrishnan.s@microchip.com>
To: <conor+dt@kernel.org>, <krzk+dt@kernel.org>, <robh@kernel.org>
CC: <ehristev@kernel.org>, <linux-media@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <mchehab@kernel.org>
Subject: [PATCH v2 01/14] dt-bindings: media: microchip,xisc: add SAM9X7 compatible
Date: Wed, 23 Dec 2026 18:36:39 +0530
Message-ID: <20261223130639.697250-1-balakrishnan.s@microchip.com>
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

Add the microchip,sam9x7-isc compatible, with microchip,sama7g5-isc as the
fallback. Existing SAMA7G5 device trees remain valid.

Signed-off-by: Balakrishnan Sambath <balakrishnan.s@microchip.com>
---
 Documentation/devicetree/bindings/media/microchip,xisc.yaml | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/media/microchip,xisc.yaml b/=
Documentation/devicetree/bindings/media/microchip,xisc.yaml
index 6a9e56c486c2..d68aaf121bf8 100644
--- a/Documentation/devicetree/bindings/media/microchip,xisc.yaml
+++ b/Documentation/devicetree/bindings/media/microchip,xisc.yaml
@@ -22,7 +22,11 @@ description: |
=20
 properties:
   compatible:
-    const: microchip,sama7g5-isc
+    oneOf:
+      - const: microchip,sama7g5-isc
+      - items:
+          - const: microchip,sam9x7-isc
+          - const: microchip,sama7g5-isc
=20
   reg:
     maxItems: 1
--=20
2.34.1

