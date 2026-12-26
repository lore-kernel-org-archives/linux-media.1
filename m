Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798281564;
	b=EHIpaDU3HHJfZUu96tJ9AICXN84YmZEM4PrWt6rRlbuTZsdkqHdyE94dyDD/xxbzAJ7N
	 YOCYsZc5EkRhrTG2M07EiFE008gXTbwADJYWlw6TS8aNizkoyjaO3O7BBMMXDz6Jk4FuO
	 8Z5PkZAk9ieHEI8nfF3ss+7LOSrAswE2CSDv5KHREIzTuDvvQh4t4IvCMwepC8W3+ThhL
	 yS1l01rBGmUBgKcu4WNPWkbFUpXwYpHfPhM1xBREG3ZEEoqfZeBzvIxvHnca8nXxkxJdi
	 z43nryyDhAK9yHG4YV0+yIAaOzdQdt6XJ6DxBrygnpBTlZNpXTS+/c0lG/fcxVFzKrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281564;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l9tDXVu27QpkqMfTUG0PMcv4ZRl1APSYq9b9hzuMFH4=;
	b=qgiu8X4lByPYc3ywSwR0lVrcxLyawn0bpasvMQc5b0X5SDS/7vd2+lnfkjcedmTcJqkz
	 bTYoW6R18TFvWQ7ujJMrR4EmzmhOzC4C8jyT4ucvzbE6tHcBQLVpWFUn2KVUF0jZaMFY1
	 Zhu92af7y7vpSiLxt8kSVqs/B/g4BwBb/YL7luCPEPpEyXaoCuNZC4JaUEeTBoGKxRzPq
	 3NbQMxDtp4i/eHvgwUdz0N5w/aRYNItCzKXxT8GB/s+MRn3bUqX2twfB4XvoVpbcm6Jxy
	 TWvGHBjt/iwiPXtcZWeXWTdHqsURXUtKbUrBC0RDqzSHVIp0kP3FyT8MaXFPTj2uayA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSTzHXpS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8188606A329;
	Sat, 26 Dec 2026 10:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSTzHXpS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798281564;
	b=l5tQ8ePNWmbx5u77U4BofFNj5mUe5+2tkyg24iR5cEjtTlfZBdvPSR1ZSgC2gpBRV0BA
	 nQca83M9GQfDy1SQbayJCu6axQb/+gkw1qDuztWCGxjrBlyqkAo3n4ycRHyv/wOVsMvfz
	 iO/tGQbwG383+9/7E8iZs8NBGdmr6zENz1khrCaKYnYa9/bEOFuJiOG9PrRNxVbZ/RzHR
	 EeYDtkqa7s2iyo4AjKK+y0+gXvVeq6MzTzfSaSZQpD4/cn88sjXzdgRt2MhWPBCJjK+0+
	 ZbAK93LYZS8FLgey/sRXnWVunmFxIbMTu/4hTQKYIBWfo7fV1BWM8qmY6aH9nhut5mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281564;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l9tDXVu27QpkqMfTUG0PMcv4ZRl1APSYq9b9hzuMFH4=;
	b=bdTO6suyRZ/DohMyYF8IOpKTOObO2C4OIEAG1EHXd/HyqDc5ntrNzGk8i8OAMvBTXEst
	 alP4rit6KuBZeq33+/Uon3Ve0dWvn2R0W3uGcMJxoVoDNkBhBzxtmdSU9vZjkt9HkMOZN
	 vkyh6s8wqQI5DFP3hA+pOH8jhFD/dhw2l5GVt5d1RzlYSyoaMPOril+1kYbkoIl9DJYif
	 /aQWUJ9bWy3ik9afHqA78MUQCsqGhDQwf2bXxb2d1W96K0/euIrwIZ88enyD+qpK/2zcP
	 Go2ySJMMtZnN3liW2CZP7IeBkXz8YHAeB+dwtAwdjmCYn0UJgeZFf1ZXINkGA3xoL3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E0241F000DA;
	Sat, 26 Dec 2026 10:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281564;
	bh=l9tDXVu27QpkqMfTUG0PMcv4ZRl1APSYq9b9hzuMFH4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SSTzHXpSrm6FBNhrdoCu5ZOcR7RtsqTdPofLur18Qam2PUuKiQLxiYmXyku0px+/R
	 pMwu7lLGGS0wqB4hiMIzXX4ASfqdPKXZOyfoYHctlVZn16sMhBliABH260WcMLXyT1
	 exnSONVnOGcsx1FCSgLrjLypO2JNDD3JkFobtVjPBAecdpPt8bpcgjOybe5Kotseg/
	 oH+H2+BwQceLrj/JTZ9E17fyCgS/9B64JncUCa30qBPVNTf8ComeAmYydUQ0GmwSA/
	 EiEjtxhBBngXBGxDRKjwgdYSHri8Wi4SrMlVdUqnIHXZKYfk0z3sth5Zyg4axJIVb2
	 v5VSGOkdahHhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C22F57BA7;
	Sat, 26 Dec 2026 10:39:23 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Date: Sat, 26 Dec 2026 11:39:20 +0100
Subject: [PATCH 1/2] dt-bindings: media: i2c: Add SK Hynix Hi-1337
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
Message-Id: <20261226-hi1337-v1-1-0304832682ab@dxdmail.cc>
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
In-Reply-To: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
To: Nizat Mikayilli <nacht@dxdmail.cc>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798281562; l=3666;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=4V/jukTGZkyG/brvTM8zFF5wb1bE7TK59BRIrI7jses=;
 b=RIXFw9TaFCOP17z5OFx+lamrFX8AcVn4apJbnMhQxHcu+ox59axKApTUxzAHt7hXVHfpBZ0PV
 oExHb+l6WROCuV19tbcRo1CjXTX7A8IyWzqIZkLfl5jE7xjCxIAo5ZK
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc
Content-Transfer-Encoding: 7bit

From: Nizat Mikayilli <nacht@dxdmail.cc>

Add the binding for the SK Hynix Hi-1337, a 13 MP image sensor with a
4-lane MIPI CSI-2 output.

It is not compatible with the Hi-846, the registers are different. The
Hi-846 also has a shutdown pin and a two-lane mode. Neither is known for
the Hi-1337, so it gets its own file.

The Hi-1336 has the same control registers, but another chip ID and other
register values, so it is not compatible either.

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
---
 .../bindings/media/i2c/hynix,hi1337.yaml           | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   5 ++
 2 files changed, 105 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/hynix,hi1337.yaml b/Documentation/devicetree/bindings/media/i2c/hynix,hi1337.yaml
new file mode 100644
index 000000000000..32597d06a7ed
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/hynix,hi1337.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/hynix,hi1337.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SK Hynix Hi-1337 Image Sensor
+
+maintainers:
+  - Nizat Mikayilli <nacht@dxdmail.cc>
+
+description:
+  SK Hynix Hi-1337 is a 13 MP RAW10 image sensor with a 4-lane MIPI CSI-2 D-PHY
+  output.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: hynix,hi1337
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  reset-gpios:
+    description: Active low reset.
+    maxItems: 1
+
+  vdda-supply:
+    description: Analogue supply.
+
+  vddd-supply:
+    description: Digital core supply.
+
+  vddio-supply:
+    description: Digital I/O supply.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    additionalProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+
+        required:
+          - link-frequencies
+
+    required:
+      - endpoint
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - vdda-supply
+  - vddd-supply
+  - vddio-supply
+  - port
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        camera@21 {
+            compatible = "hynix,hi1337";
+            reg = <0x21>;
+            clocks = <&camera_mclk 0>;
+            reset-gpios = <&gpio1 10 GPIO_ACTIVE_LOW>;
+            vdda-supply = <&vreg_cam_vdda>;
+            vddd-supply = <&vreg_1p1>;
+            vddio-supply = <&vreg_1p8>;
+
+            port {
+                endpoint {
+                    link-frequencies = /bits/ 64 <704000000>;
+                    remote-endpoint = <&mipi_csi2_ep>;
+                };
+            };
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ba4249428e52..906af05a3e9a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12441,6 +12441,11 @@ L:	linux-kernel@vger.kernel.org
 S:	Maintained
 F:	arch/x86/kernel/cpu/hygon.c
 
+HYNIX HI1337 SENSOR DRIVER
+M:	Nizat Mikayilli <nacht@dxdmail.cc>
+S:	Maintained
+F:	Documentation/devicetree/bindings/media/i2c/hynix,hi1337.yaml
+
 HYNIX HI556 SENSOR DRIVER
 M:	Sakari Ailus <sakari.ailus@linux.intel.com>
 L:	linux-media@vger.kernel.org

-- 
2.56.1


