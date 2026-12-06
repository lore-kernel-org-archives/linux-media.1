Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585486;
	b=wxpTE4D2RrwDsc7G8aRa+e5g84jfpi+1OCkupps3l+BMubnZHObCiiZxkhZQvrVfbV7q
	 yKdwW9LhA8WpuHri1yjUFEzvwlJIl9QyABvXMUPQYk32dAVUkCXOuSg6dj9Pooe6NqOgX
	 E2wcaoCgFIMrCXQ2ReXvP481wco/vybmFn7wAiwwRCFslaTSNI5iTf+FjE7WrbMbfiW3g
	 Mec73EF87jGwRhxgvD9CYrXydWkYwa/xyI1W3bDxq5GS8d5oigxKT0j9Snpl9JAQSrCr8
	 vXhGlezuW1CbS2b1NhnCY4jtNVnJdlOZARzWozhWICj2yl9TlG9uoOw7bYvxIGsnsoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XKEFJI/HBG+4b2S3QV5jBUZ6lTC7uXM1VrxkEhvEd2M=;
	b=RnZZCuc0HBSG6q/6+hLwCw95RV3AEnJ0X0w1ZPPqhObfWTxEq4nf3kjjrmnVwaogzQjb
	 UsrCAo7LeqyN02at578391nA4YFHim6Z4n9nbVUiE6IC08jSC9AnnPQS8utpLSHhXbdUb
	 0KVRgka2C2EuTHzVcoMo1LVSqCRued+6bDOTP7b5o8qXOAQUZIkhWmveXP4ZuFqr4VZWU
	 ZKBxc6Y2juhNVRQb3BcRIntMIg+yQ56HvEruC3a9Fk4Lj8RacDg8hVOvBN39BYvIxzIzj
	 iU1ssaLSZHUoiO/cvzf2DqR0v5sME5B8ndz1FZvRepmFJsBbkqoTAwFGS74LL7CXbXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiK+uy9J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700BD606A33E;
	Sun,  6 Dec 2026 19:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiK+uy9J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585486;
	b=gbnj3gKc6ncNJP3baH+/mU7QQYTrLFRdSRox0+xYHedmT6agDC9rLV2uHWYMg7c+qv1m
	 i9B8iXeVGR8KMLM0C4cgYD1xwEhfL8pvOE18+JtADIjiEJ4g6w8i5lRukK82eQn0LUPR5
	 C/zcoYTk8hU8XY6rUcIdn5ZbxjmGDTKs7pIH7Xtiirp0HWcVHokZponlPiYwyIzhLCsFa
	 OBoZ2ZZGgM6iv1qYb+VerqCiUtc9rWtwdCfvNmQ3uSwuBwBaCwZc0lvysX4rWJOWEoxuT
	 h0PQ+eojBUZrZxPJ/moSsEjqCg/O+CS9uofxLYKt/1nQxWSRzqhBgBILg8BAq8gxLPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585486;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XKEFJI/HBG+4b2S3QV5jBUZ6lTC7uXM1VrxkEhvEd2M=;
	b=OVvxLlrDQUg7afwtydav2/cz23eRu9YM3YYZCna429wLxZYIInk2TWJW3FuUO10rAV9t
	 Rh8AsghDXozUzcSIb79AHCHYVbU3j9r1iNmn434RYEaLlZS1Xp2QaALkcw6dXbpKunk+8
	 Gfk+D9O0OX0/nppi0PM+adc1Ucl/4X8CTTPvVyXQUJBUwLeBcfj1ela1CSxnZJwblKdZj
	 wrMtiekulg2iu2+BvsSDrpmwL4DlECeYkSVK5VzCWqa8z1SGRCsyWp5fsSKr2SsNiPZ01
	 teyCKHY0rmQf9yhArT/7gkwniFLVoimK7pkdtSevBYKSOBiVLuJegOwL8aAH2VIXEkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2B141F00A13;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585486;
	bh=XKEFJI/HBG+4b2S3QV5jBUZ6lTC7uXM1VrxkEhvEd2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aiK+uy9J1OZ7DTuKEPbTY2UiLnNqsJ0M5OD3o95P0AcnlZM/LCmk5Mdwjp+tZ3lG/
	 v2xpEV/GIzq5NnW2bHKhuKxQNlh/R2Rt7kFHAjGel4C3lA/fieot6ccCmVf79QZZIO
	 N/rq1c2iV14oLSs3xcJLsumrtwEUOAvqho423vRH+qLohYtHUV0gMP5aX3axvrLrEZ
	 F0HszlzXSpa0ZZ+JwlozM6jgD49+o2GdyluznN3lmK6sl4HSuRkSLn9mQl1iWEqNAW
	 uDbB9welIkyeVvOb/MB3UziA8JfSr6aIaXIgqgp1mpqzyyd/i4gdQzMx2BKB37YpFz
	 o9SqasGj865VA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57E1F508CF;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:31:24 +0100
Subject: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow
 clock-noncontinuous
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
Message-Id: <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
In-Reply-To: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585483; l=924;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=Egbt+hkqU6EiRo8FrwE9qi1KZMLk/CvwYGi+6uiXT94=;
 b=d/kx4symAj5Oj7IG6FYzooSfTitQPyR5doIV+tIDk0+0L8w5cBZx5zI0zmaWxg+ngIziebspi
 x1CWFRtZytcBmCWa4qwrJOtcU1kW3z3SnUMfIAeb+I/gn0KXpOnxndQ
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

The OV7251 supports gating its MIPI CSI-2 clock lane in LP-11 during
blanking intervals, which is required by CSI-2 receivers such as
Qualcomm CAMSS on SC8180X.

Allow the standard clock-noncontinuous property on the sensor's CSI-2
endpoint.

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
 Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
index 922996da59b2..8aee4c9799ae 100644
--- a/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov7251.yaml
@@ -60,6 +60,8 @@ properties:
           clock-lanes:
             maximum: 1
 
+          clock-noncontinuous: true
+
           data-lanes:
             maxItems: 1
 

-- 
2.56.1


