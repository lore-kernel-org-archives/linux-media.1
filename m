Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839330;
	b=lUFtJnFGpv8ZvOxZr4NJ5OBZYYXp0fz4i+d5wKdFJc3ViE+jmhKHKv03n6RlZEwzjUNY
	 S1kq+kdCJ+rxbQhAJsYQkX52JoxpYFTPI7akgvX6pMFOxJ5E72ivEF28Z3AGJzlfWMcLK
	 hBaW7ttqBnoez7HpeBNzyQqthCvtbBfXa8L0+ooZDHCJKh21PeGr5WuddxiBoQlfKaCeZ
	 2P/LmIOsTh4b6LXWu52iJVsFxwyXDibH792jBgBqxY/hh2iS1KZe1epsGoBJwygaEXXqx
	 EpfMkp0VPYSSCevgAB/KKFJChku4n7ev2cWDTDv9ObD2GWEAlwJoCKz2jytQYRT6lrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839330;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NKQNCrT9nbJKrDEWVnqlv0UGy54DXSpTaDGosvFyR2w=;
	b=hjDNlXtIIhf1oo37UlgXqRSRUemka2UUzUIo9sV5wC9gwpUZaeaglKZWPxpopveAGMqs
	 F/cGvvKi+HY2CPrEo5PDw/A5YZqxEofxf2Djc7ryalpMXBukTHyxT2o+/YmO6r+pMPegc
	 rZNRlrxYI+YaIVwdaVJwbxbfY6KyRYnomGlPlKt6alvv/Ky61ls3RG4GDqqA+ov1qT20A
	 itcJHYr7oha3iWIlzVSo0d9ZZce5drS1B9uPkUcWh0tpVgKdC8axXoZ8czxwvVEvK07Lk
	 sp6mMfjlPFhib6RRXL5XJ4bPzARouOkISmIZ3g9Q5EMj06FhHsqI8CTRCSmiodN+1Ng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRGCMmy5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18793606A69F;
	Mon, 21 Dec 2026 07:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRGCMmy5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839329;
	b=iF+3g3pNBqF+twgJKf35nMqjMY/vwB4YGtx6T7jWili56ZxR53SXpI+r/t7Xt3e6gebU
	 H1Xo+n9/AyhqR2/6zXaMfM6zJkC1E8dbdG+ANf8jV/BdrH1CMWay/M5hdptLxylNBbP22
	 tC/DhHCJKhyrS8TIbz0d5amHr9PMLCb2J4ZBopDgCAyV0f/uGhBGlCD6kfSHybuyXDE8R
	 IODVkJMc4bnC1kz+rGJjhCn6ODy7l3oI91w8C6H8xy/hKHvRS21WmJhqsWhRvfvCREDCH
	 e/fA1B1ftWiMuIjEXZeaVulBLZQzX0gypVA8tfFcqRoMA99Nk1PIXnV92mV67iKs5pQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839329;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NKQNCrT9nbJKrDEWVnqlv0UGy54DXSpTaDGosvFyR2w=;
	b=mifQKUZ7H0ccH6zWUqk9X9TlTT6NYVGnUpC2z/HP7bQ7djLtAI6vQYs7295c+OCxXfbd
	 1fH82n8Tp1DbCNvGQOuz+lGw0ADIBqX3kiF1b7zHH4ZUxWQ1FqbjiqQCbiArmZZn9Jiwj
	 Vj/FNO/rRJbEsCs02BPsm4KBRLnurUd537+thBJ03D7mfDjPYFmf0okO7gEfWi84ple2r
	 rZTCS30WAc/e9ifrsflvsugWO5w7BargdWfKuhwu3cppa5iTvKH32nBYOEUTzvpF4ZY/2
	 pUIAbGrJBweCwOjUPgZIEhIEXP1XzyIHH3FtCTjndWSIpz3ROoenavwXl9t2UxYh19A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66C161F000D9;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839329;
	bh=NKQNCrT9nbJKrDEWVnqlv0UGy54DXSpTaDGosvFyR2w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WRGCMmy5IRNqq93hNTRoDDltU0WL5PXWj+PXpHT2pUiRYLivzjwPUoXN4OOrzuv//
	 5Grqd14x21t4xFbnV+PPONeCps5QTkmmhUZh+s8V1A0OLK2ssYxLinhZ6CbKcCGV8l
	 /IlesBfSTXdK9dCG+9hUKH9A2L30RHin5v2wDzLvHgXhwMbbW4q0fNLilcuTDYMg8z
	 hnXy6C245RC9dgaqc7LavXuV3SxWYdCnSDxXk7zAqHUly/kAF/dY8HlIYCqVowg6Io
	 fLWakDnmvHrkWn9HuG1Lj3khso12wA7+lMg5Ba3cRK1ShWXMQ1X/f1rnRobu0stDUC
	 wo9zwgdWOoGkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F13D65604C;
	Mon, 21 Dec 2026 07:48:48 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:45 +0000
Subject: [PATCH 1/3] media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808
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
Message-Id: <20261221-b4-dw9808-v1-1-515c0f1545ce@enser.io>
References: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
In-Reply-To: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839327; l=2323;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=Q+1E9CUh70dKVdGOfp4aQBTRljnWR41Iy6IBbukSW40=;
 b=EGxqz0OrNjhuSj+naZ5ZDNuGKm1fY+BbqodVqH2tyP62FscKoiilw0iEugYeh0npPUfdDkcji
 fBaZvycCnqIDph+9Q5QL9fH6vvk14y0eBheL/e8OcgBVFynfXCtAmgU
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The DW9808 is a lens driver with the DW9807 register interface plus a
ring (SAC) drive mode. The driver has to know which part it is talking
to, so give it its own compatible rather than a fallback.

Also document the optional core and I/O supplies. On the Samsung Galaxy
Tab S6 they are switched, and they are off whenever the camera sensor
they are shared with is powered down.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
index aae246ca3fcf..44665a70fa81 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9807-vcm.yaml
@@ -5,22 +5,31 @@
 $id: http://devicetree.org/schemas/media/i2c/dongwoon,dw9807-vcm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Dongwoon Anatech DW9807 voice coil lens driver
+title: Dongwoon Anatech DW9807 and DW9808 voice coil lens drivers
 
 maintainers:
   - Sakari Ailus <sakari.ailus@linux.intel.com>
 
 description: |
   DW9807 is a 10-bit DAC with current sink capability. It is intended for
-  controlling voice coil lenses.
+  controlling voice coil lenses. DW9808 has the same register interface and
+  adds a ring (SAC) drive mode.
 
 properties:
   compatible:
-    const: dongwoon,dw9807-vcm
+    enum:
+      - dongwoon,dw9807-vcm
+      - dongwoon,dw9808
 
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
@@ -37,5 +46,12 @@ examples:
             compatible = "dongwoon,dw9807-vcm";
             reg = <0x0e>;
         };
+
+        lens@c {
+            compatible = "dongwoon,dw9808";
+            reg = <0x0c>;
+            vdd-supply = <&vreg_cam_vana>;
+            vio-supply = <&vreg_cam_vio>;
+        };
     };
 ...

-- 
2.56.1


