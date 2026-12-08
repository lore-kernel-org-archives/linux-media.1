Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752691;
	b=URulHMyrGH005gG/Iw1XfgdtjrdC1aRg6b9OZvzgHCyimVnc/AndFPCPk1KjxEYIEFET
	 R5K1OeotKYUHexvSRk53hqnWf/1yDC1k9u+jafAj81WUkIasW6T4XbXkYqNYWLqfIxtkG
	 69QnBne2cnq2fPfZE6iZoYMoveiuR57p+EvywdWHcZwZFmvUA6jKmhOq8bDYYxSTZ/CRA
	 E6rrA9Me0Z1xdnnZfU5bC1RA0Tm5bJvsfLTrW9v5Zg1gADL6D7EOY4zr0fX5rLoa18FeQ
	 6Z/rOSV+fOw7cx7HnVlEA0BiKE5yuhOwkgpahWyexl+ectjOfRvFSKqNVtR+wYQLKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752691;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FbNtF5FHv0WDrkyvzCRlU8lR54qdI/EjpcFZPVsY40I=;
	b=qsyx4X2w6WW9E0Ojs5+FB+kny4mT3IWqWk2cO8J6j1bkWUwrXDNBZ/3rcgsx2T0gZvtT
	 EKKYlvPKXCPPUrOnvo4RUwjosQ6wtFBX/pqYfan/h3dOYjcs87LeLZYHIlU0viiSdGJ+J
	 iec9vtE7UP2jT/qltu1sawAZGL35vp4d0bAf6pVvlCP+56LLH5ioazdSJUYQmkyE+c7ZF
	 vvAL7uA3bR087SIoJKJfGW09tU9uqxXDijdyUtGEytiAVJldmoS/cfCvMIlKksbsP1SUY
	 2wouE6Opoxm45eOnizB1kc7UpyBO5yjePRkhFOjUXc37KWFNYTLlloaQO3W06ygDzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NKs9raZi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0417F606A33C;
	Tue,  8 Dec 2026 17:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0417F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NKs9raZi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B47841477;
	Tue,  8 Dec 2026 09:58:07 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id BDA6E3F86F;
	Tue,  8 Dec 2026 09:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752690; bh=YMlizsyPF1bk+1wbvFmQX9WCN/mxHD2ZAOrHcc8o77A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NKs9raZiGUm+61okGvzBoj6eb4ehqmskxS6tAjHJ6uN2PkWJRB8oWef3i2rpMvjCJ
	 PVSg+QIF3BOOgEdDV5i/eHKausZVMMqhpZTJuJ9xqitx/SdLMww9M8c2uApYvyyx5u
	 Yo00JA0M6TWtOL77Bo69xbOYAgjPdPHF9Ym0ce7o=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 01/27] dt-bindings: media: add Arm Mali-V76 VPU
Date: Tue,  8 Dec 2026 17:57:14 +0000
Message-ID: <20261208175752.2626037-2-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208175752.2626037-1-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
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

Add devicetree binding for the Arm Mali-V76 video processing unit,
a hardware accelerator for video encoding and decoding.

Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
---
 .../bindings/media/arm,mali-v76.yaml          | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/arm,mali-v76.yaml

diff --git a/Documentation/devicetree/bindings/media/arm,mali-v76.yaml b/Documentation/devicetree/bindings/media/arm,mali-v76.yaml
new file mode 100644
index 0000000000000..2ac4934ddaf4d
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/arm,mali-v76.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/arm,mali-v76.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ARM Mali-V76 Video Processing Unit
+
+maintainers:
+  - Charvi Mehta <charvi.mehta@arm.com>
+
+description:
+  The ARM Mali-V76 VPU is a hardware accelerator for video encoding and
+  decoding present on ARM platforms.
+
+properties:
+  compatible:
+    const: arm,mali-v76
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: VPU core clock
+
+  clock-names:
+    items:
+      - const: core
+
+  resets:
+    description:
+      Optional VPU warm reset control. Platforms without this control must
+      ensure that the VPU is released from external reset before the driver
+      accesses it. The driver performs initialization and recovery resets
+      through the VPU's software reset register.
+    items:
+      - description: VPU warm reset
+
+  reset-names:
+    items:
+      - const: warm
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+dependencies:
+  resets: [ reset-names ]
+  reset-names: [ resets ]
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mali_v76: video-codec@6f030000 {
+        compatible = "arm,mali-v76";
+        reg = <0x6f030000 0x300>;
+        interrupts = <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clock 0>;
+        clock-names = "core";
+    };
-- 
2.43.0

