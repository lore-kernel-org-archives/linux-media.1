Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082949;
	b=zFpFYmeZgRQMtGlyvoMfZ+B8ylUz9NbCoviv0YOrzXgpXFnTX7wLmRt9HWWzucqMINAn
	 qwMnJQm1iGwxHGdYjSNN+iirOGimnDUbON+NdqHWHSrNiRE3wo39atSzi2udG0RDR/ZGw
	 kSgKsjc2rTT/oEySfG6PBDYsI1qlkYbqtOWXFt3nZWmNUv6O7ovwU+dr+k8zvTnh5sGSH
	 tajSAZxXR9/lr2YEukrCI5y3V8RI3xBbF1d0IWkPOsS+TjqZfPiqvvCz5RY1yAcwFdzYe
	 02rWKH85VUssAqZVyP897GNxDq3HyAazNTcTDiSTr3vVPJ4uzYiuSsXUpvOAm4/cXHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082949;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4MmxjjW7xQYCxA/atV4llw2Gjgmz6K2XBXhMOpzdAdI=;
	b=gZAlRj3Y/C55GBGLXJtF83EqHQujU/5u9YwIpJrzmh4uZIan/xsh5g+GB0zC5nGcz8Up
	 CwHQpFFwmVt8gz7qVXoktWrO9xoPs/tXWS4qWqjU9pKoOn/5i1Z1pFo0LlMybWs9Y2DUc
	 h75psrcNT78/kCnqyktKCFxmkb0cypx5DU/Sv2rk01TYcB2MW9s6jJIMPQPJ57hlqk4+f
	 F4RHVasZAr3EiYOmBmNjf0Ld9Y7tfcWnEkQo2L+S6zmJf9vZIpTEpk1yLuqrQzsvs1Tcx
	 gwZ67QLyyQQ49R37oSRjfLMSn2aUpzUGfEBt6b9C11GenVqsul3glHXn/eQiY2VXloA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZgOpe3R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6019606A31A;
	Thu, 24 Dec 2026 03:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZgOpe3R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082949;
	b=swSRkacmEF1gADqjJ6oHgquERRWQrcq57cYfgO2bKom8H1szxOHKfQFkpimbQ7M+ZpBc
	 EZmyy4hyZrc0hpBnIKDxbsNbR7XR23eq1fYkybHlyfUs7G4lMYsInmpCwndzxAHe2/5mI
	 FSTKVhhAvVxGqM5KkG7Rreo2C+Z8ANpex+BoLYOwsBNgDZrvG+swquyMRKaUlHKjrUGAk
	 z8yd2/FPS97KIvnAo9EM4WvwLmHiqG5LVLn9IIYxpoEEafbRw71WTcJWm9MIfTxvkgbZB
	 u/4HFuzS3+aaAj/2qpvgJsJdQk1Bf+NFZ13G0cRWE9BToxbGpgpqnP4ROZ4Iv+BYI9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082949;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4MmxjjW7xQYCxA/atV4llw2Gjgmz6K2XBXhMOpzdAdI=;
	b=IeVgxtR/BNmCELfGUvauJppu211vY7j3jLLsanFgqSDAKJLQaOA1CPe1z4mDuGQ6Rw1m
	 LXXdpcnKd6IijxQ+CgG5ML7qH/0o7mjaGpnTUuBNohrFI2BHUt+YHdUopjpXP5RDhyLd1
	 eZD3UN+4oHGRyl7IMwqe/g4iQ32kjjV4MIkwt8oD7agjXXLW+PnQYpQADWJfVTdGPrYc8
	 ThNX0ISKIz6M5JRnTLJg0jbpNSjKR2/ioSWh81EOaudH1S2Mdo63UxeO+lyluTc/p2eUW
	 iTnxe4RL597S6q2hAnm1gn4yvBMx0K7XyhBBsWUp/IOWdotNJmh/kyhHQSJdwU2337A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8B5D1F000D9;
	Thu, 24 Dec 2026 03:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082949;
	bh=4MmxjjW7xQYCxA/atV4llw2Gjgmz6K2XBXhMOpzdAdI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DZgOpe3RvNmxZ0aJ782kKW8qMPgpXxBGXtdWm9LUn6LkVsXU9WGi7csGTHgomN8s/
	 hskG9BWdRiFYIp41R0Vd1WAawvjySkYKeV4vfkB7nGpM8pfvYbRCp5tNfSt3OMDtFL
	 mI9omzMe1DEqVfCYDR3dDTluXTGW+WU2a+HNiD3p7RYx6Oby39o3yuqY+flwp3UmNE
	 jv9O1pb7H9RO7Lq89H23bq7hY56ZaXIO2hx6x1Y/rMQu3yJvrj6d9X8tciSjXbgG+t
	 Pt0EKSo1VbDiCRVQ7xBBo+mFkBjB31k/rMbbcBTkj2a8lwIWUqVuceX89IHJigFoyj
	 KQdDZ1p/n/AxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3ADAB57313;
	Thu, 24 Dec 2026 03:29:08 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Thu, 24 Dec 2026 03:29:05 +0000
Subject: [PATCH v2 1/4] media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808
 and supplies
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-b4-dw9808-v2-1-bd526d8a1176@enser.io>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
In-Reply-To: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082947; l=2792;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=HPXjnXaKoarSb/yQI1vrN4rDVZVWS2m/eRev+bPm/UU=;
 b=BLAOnt73cmDSv5u23wTbhZklIbnRilHQtxAj4OqO7vW+hT0/wwkVDDp5IvAzu9Lp0NdWAMhdg
 CjAhMBt2Kp/Ah9W78PEuNAnPBPVuKSpHj5UdwEJoMmcKtIRnIULS1uf
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The DW9808 is a voice coil lens driver programmed through the DW9807
registers: CTL, the 10-bit DAC in MSB/LSB and STATUS at the same
addresses. Add it with "dongwoon,dw9807-vcm" as the fallback, so that
a driver that knows only the DW9807 still binds and drives the lens.

Also document the core and I/O supplies. The part does not work without
them. They are required for the DW9808. For "dongwoon,dw9807-vcm" alone
they stay optional, because its users so far are ACPI systems that
describe no supplies in DT.

On the Samsung Galaxy Tab S6 and Tab S7+ the two rails are switched and
shared with the rear camera sensor, and they are off whenever the sensor
is powered down.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    | 35 ++++++++++++++++++++--
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
index aae246ca3fcf..e2483daac536 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
@@ -5,26 +5,48 @@
 $id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9807-vcm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Dongwoon Anatech DW9807 voice coil lens driver
+title: Dongwoon Anatech DW9807 and DW9808 voice coil lens drivers
 
 maintainers:
   - Sakari Ailus <sakari.ailus@linux.intel.com>
 
 description: |
   DW9807 is a 10-bit DAC with current sink capability. It is intended for
-  controlling voice coil lenses.
+  controlling voice coil lenses. DW9808 is programmed through the same
+  registers.
 
 properties:
   compatible:
-    const: dongwoon,dw9807-vcm
+    oneOf:
+      - const: dongwoon,dw9807-vcm
+      - items:
+          - const: dongwoon,dw9808
+          - const: dongwoon,dw9807-vcm
 
   reg:
     maxItems: 1
 
+  vdd-supply:
+    description: Core supply.
+
+  vio-supply:
+    description: I2C I/O supply.
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: dongwoon,dw9808
+    then:
+      required:
+        - vdd-supply
+        - vio-supply
+
 additionalProperties: false
 
 examples:
@@ -37,5 +59,12 @@ examples:
             compatible = "dongwoon,dw9807-vcm";
             reg = <0x0e>;
         };
+
+        lens@c {
+            compatible = "dongwoon,dw9808", "dongwoon,dw9807-vcm";
+            reg = <0x0c>;
+            vdd-supply = <&vreg_cam_vaf>;
+            vio-supply = <&vreg_cam_vio>;
+        };
     };
 ...

-- 
2.56.1


