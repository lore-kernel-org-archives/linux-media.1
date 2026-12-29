Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568991;
	b=1+3iId80znIT9mA6IU8sX+YRHl3aVqWjd+07KFgUsbcK2DWbj5zVC6eyrDlddT1GMQ/M
	 dbyAQAQAlbU0xoDEJ7ZDHyaPyghpRmJ5kmXzZA4RwIZ51NR8TjpanYUboJkh/nIUkb++P
	 +TzghGYmNTl3G1SDdH08cVgKAsksSutqd1TIKAbAu/plaIVlkzLCekAQHAkuLFNud8Pch
	 BfAjUqvJIYwydw46L1bmbL3YxogfxeiN5iWCwIw0BnnNt2U1ffA5IVKjKpQjO1ZuennM9
	 z6JCq/KlX3Ry3OOZ39m+XzE1gBB3TlJ5TPidXe30bTzoRL8VF71R89Hk5/4O8R/Q+hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568991;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lt4ZlMSvDxYpyMorFb0vYq/w0251/mjaaGH3QRLqc54=;
	b=ulQmmTXgCr6CFk/YPFWPCOWGW89z48ZxXn6Af0hvE1H4CAGP6BmF97X2hiK957J+PH+T
	 +FaqtsKPLoVOEP3NQJq5jGU6m5cnSdmifwzlSKfyXTrZx8IXJdnBy3ojGa3BUHDCybs6U
	 NjLBiGlblJLWD678Wuv09YZLaYQ6aCBjCNXoj+K9x1esJ9nlxyuRX0wLBKFh7uSVjh3Wr
	 H0ECbmRNqZqftW2CrQSm3yOmDhzNvuT3/iapwXRdyMWl607ZubbEt2AtIPL9WTF4uxGnt
	 L969o8fgWJ8CWz9kdM7knf1ACS6Jp7Zklias5xe8vSRQdayKd5msK5I688vQwQ3QpBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WABbWrVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13316606A693;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WABbWrVi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798568990;
	b=3TYRWaGPzgad4Xlp8zZ0/meCMzFF6F7eMzc5vRgEZQgU7L03cV4aFyl0CGAOWgyTQOJc
	 BB7QzvzwNpmba/vNSmsD04Yw23m9I1U8L13PqlDOYhHTTmUCR6jCGasHhvyKowWMGt/Tb
	 QXbajsS/VMVbfMU4NrYT97Qurvbm1zH7+NC8jGfxj/VjCX3F0o0CY4RuMAY5dYNAFn+0s
	 6Ok47oTI6ZIZTD2wNll23VVlM4paejfu0vP1Ofc+TSP/8B6KoLs4tDlJvj7gWCjTUFY4X
	 5a/ko4m889jNNT9Bf1vFO90sLnonWE2Qi0FGyfbzH+RcXgOaoiYlEvO8nkPtIDyagZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568990;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lt4ZlMSvDxYpyMorFb0vYq/w0251/mjaaGH3QRLqc54=;
	b=y/koFPge1dRMa32tIaS+ey/6a20RqRQajZZGxcsF5X/cflB5uFBlSXXS3/sWq3QHXfii
	 DYc1tv5oj7aL9WUP65bMk7dFnu0cO4PU6dQXJJxKsnq3B9Ut0dLzTJdOt8GkBzNXETonz
	 ZC+WmijRrzJ+zE1aYWCjf0o3zHdO+lYPJymYelQxDPqvjk/qjUv9dutYw49Eb6j3YdMsJ
	 DGln4lVGNjbxjDghM5RuWuuYo2C8oeCXpgsfWV5MW6bPshOlqwJeV6EYRfbEasQAj5KZK
	 FvXpQo9caSaQAInu+vNT5+W6Zd1F7JrXSygcJ7oJ1Y+LJSTIfBQkzKa2ozwdAXOxCOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 210E21F000DB;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568990;
	bh=lt4ZlMSvDxYpyMorFb0vYq/w0251/mjaaGH3QRLqc54=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WABbWrVi/W8z6DKNxoeN8CrXQSO4ETQJjXBq0UJUDsWWW0oyxOFftA6/p8OpisJJN
	 aGHkINlO+e5744BakFzacTsgZYLVpvl+07DIcDXWXfZuuiosintWzLNmSnap4eVvnz
	 fhFDPiMJ5AbfwQFb5BZZo87kLzVlh/guNujg+hu7oGLN4ooyKpyghwFzJfnDh2LrJh
	 AgfOYWXzhmjFpemgt7zhYu68mjx3k4PcD5BUMevpA5J3rH8NyiF4bmVuK7UY+FNhWx
	 4EGsyhq3u8pU8DeXRvhsq7oDICnn8+II6+dzqb4JaTGLflchBVs5SQ7/pjG02kW4LV
	 6pstdmcpeJiuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1B3958851;
	Tue, 29 Dec 2026 18:29:49 +0000 (UTC)
From: dingdang66686 via B4 Relay <devnull+dingdang66686.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 02:29:30 +0800
Subject: [PATCH RFC 1/3] media: dt-bindings: ovti,ov5675: Document OV5678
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
Message-Id: <20261230-ov5678-v1-1-91feaab34ca3@gmail.com>
References: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
In-Reply-To: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Quentin Schulz <quentin.schulz@theobroma-systems.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798568987; l=1457;
 i=dingdang66686@gmail.com; s=ov5678; h=from:subject:message-id;
 bh=P1jVxNeFDj5m9dJfsl8/O8wpWAr+cZJobWd4fAcWv/0=;
 b=DAr1kKbg4bVv/CIJxgjeAYn4peAXZpF+kTrL48pNnoEfyyjg/rIuCjaWLhF0P9ZsV1TtanBca
 Mq8nO0cf9g4BngYBpIxTAqtNQMFgg1rmFpb88fLjOTST81wNnErxwFS
X-Developer-Key: i=dingdang66686@gmail.com; a=ed25519;
 pk=EQpZiCg1Nea/9BNwQR6rqssB9v/HaQ7bP4C+vk4NhBQ=
X-Endpoint-Received: by B4 Relay for dingdang66686@gmail.com/ov5678 with
 auth_id=2041
X-Original-From: dingdang66686 <dingdang66686@gmail.com>
Reply-To: dingdang66686@gmail.com
Content-Transfer-Encoding: 7bit

From: dingdang66686 <dingdang66686@gmail.com>

The OV5678 shares the OV5675 chip ID and CSI-2 interface but uses
a different pixel mosaic, PLL setup and frame timing. Give it a
distinct compatible without an OV5675 fallback.

Signed-off-by: dingdang66686 <dingdang66686@gmail.com>
---
 Documentation/devicetree/bindings/media/i2c/ovti,ov5675.yaml | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov5675.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov5675.yaml
index 6df62fd..9dd0a57 100644
--- a/Documentation/devicetree/bindings/media/i2c/ovti,ov5675.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov5675.yaml
@@ -5,7 +5,7 @@
 $id: http://devicetree.org/schemas/media/i2c/ovti,ov5675.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Omnivision OV5675 CMOS Sensor
+title: Omnivision OV5675 and OV5678 CMOS Sensors
 
 maintainers:
   - Quentin Schulz <quentin.schulz@theobroma-systems.com>
@@ -22,9 +22,14 @@ description: |
   This chip is programmable through I2C and two-wire SCCB. The sensor output
   is available via CSI-2 serial data output (up to 2-lane).
 
+  The OV5678 is an RGB-IR variant with a different PLL configuration and
+  frame timing. Both sensors report the same chip ID.
+
 properties:
   compatible:
-    const: ovti,ov5675
+    enum:
+      - ovti,ov5675
+      - ovti,ov5678
 
   reg:
     maxItems: 1

-- 
2.98.0


