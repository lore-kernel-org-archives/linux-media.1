Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919383;
	b=LlwUe6eZGwwovTnBhFQkHxZlPcC+jev/dqgrBgCkw5b6gdnV5D/uBXpuUt74cNZXqGO9
	 GZCl+YyhxUJW1x4NXQNyEHr8+p5q4ByzROG0G7htSE6FANSYAopTpW1izSph7QfTmZ4kO
	 DvApXw+F07oQXkRh1mMzYz7xApLrI+zmQrkY+RgKBe/MCrY+LFy0cxP3CVduRnaDDf+/Y
	 KT7eCNf84uBBshQoAFZ4TJB1nSQ2EkJMzr+5hkPtT9tmhLntqfKHSLKHxFdEO8yUQvtLM
	 6EQgprxvplterqzGBErO/MYruAYz2C2zMaejuujc3JSjM7hlpAqqwmFDgBbUyjIvDkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919383;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=GveP9MYtHCtFFaRssxdSSglVvUV1IkSoy0UjZxpQtwk=;
	b=3053V1iQkrcC9rPcq415H9mm6GO/HxKzG8QdSjmf+hOhzr2+Ia+eXVwv4YSutb3xwCcC
	 FT6/PlA8sNjSW71zOJXHYEIRL82bOR4vyg9R7cQRgfYNc3I2nCpGOfWcKvHkBfjO9eonT
	 6mrsrDqQYh1XS0sfKT1a6v56pMTGXLNFsiGvcU7mb6spXTMmEdovHQOTwD43CeevdM1+4
	 40ZSBrxVYLQ7vbHXJGWT6A4ugSlgFh4s+tYFstAnQqBlrRHeEhr6wa6enkw0eAzrL44uk
	 orAKAiVhtMzckMSNzUsuD80m4C9Xof7astcT/NTCSLbNH8GNhNz6lYkrNGgD1A5okbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Zs+U9ITW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AECF606A334;
	Thu, 10 Dec 2026 16:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=Zs+U9ITW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796919382;
	b=yWl8PMvdvEqUkmthp8YOLjVTrBilnfggd86OyPKqTnjfFUQgTTdz+yhCNw+32++I1NYo
	 J3l+mgB7nJh1gP+IvGqBuV7Pmvh62apUMY9LV/mpEEP9pPFxTeqVwE7WjybH0p5fkeaDx
	 dO7LzdiW9hmsBzXe4pHES++gop7LHmAb5cKg4Gcnreq1sP2KRAH+9WFHU81IgR+LK90d2
	 dF537uJqgjAifkjddz8xmhu+QN0k4hyz7lOP7B9R6Di77lDpzUNoMF8BvzrhbE+Fi5N/7
	 AaiDI5acjXNfD895ItjeR9zsRkdmBdL1KuFGvuaGhsJ4GrbHVAb7PpOULKneDLuwm+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919382;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=GveP9MYtHCtFFaRssxdSSglVvUV1IkSoy0UjZxpQtwk=;
	b=RrrfUB5N1QUOB7Hg3tgE4TOez8px76cKRxAOEQum6N3/q9x/18sN/67sxzHW3euc6LE7
	 XWGHnwBcwnZmpwT/PwtdnTPGzIPw09RP7kkqoWS90sLZxoqImbY5nFIsCFpApuS+hxklw
	 ecX+iVbW71LGwOYdC/uWBaBdEj/8QfYkNKiT/MkTem/XXF9sHeiF2Y6PYNwMK+mxZo9lD
	 34wncNQFnUqY8N9Re5j93M+iC3FMlK4rY1hRLr1bipm7KtWqtoAjEIpKgYNs+A0i+EaFi
	 syQWbIdAT3wqBwe7lFyS6HzciJkabJs7saKgwLxR14yl2XYgzyWOm51qI6bFsR6EZIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159421F00A04;
	Thu, 10 Dec 2026 16:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796919382; bh=GveP9MYtHCtFFaRssxdSSglVvUV1IkSoy0UjZxpQtwk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Zs+U9ITWgFy9+84LfjZgw2UOocz9F107rPidb9pJbHmh1raIGc0siKivt/DvmAj+P
	 yq4FYT8GpW9Xe7xJgCRp7Wg9ivX0k/3S9nTOT5d2XsMvorspW2i7x7nNzOIziQOr4u
	 9z1jSr7L7oNnvTlN8X6e0t38qQTEUtdzJSb+OjS0=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 959EA52188;
	Thu, 10 Dec 2026 16:16:21 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Date: Thu, 10 Dec 2026 17:15:55 +0100
Subject: [PATCH v2 1/3] dt-bindings: vendor-prefixes: add Vision Components
 GmbH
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-vc-mipi-ctrl-v2-1-3c9b6ee2c497@linux.dev>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
In-Reply-To: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Richard Leitner <richard.leitner@linux.dev>, 
 Alexander Stein <alexander.stein@ew.tq-group.com>, 
 Gyula Kelemen <gyula.kelemen@advasolutions.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796919380; l=992;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=oSFOXZiD5iqsPhWaDFpjTkm8r+9hf7lQSVCeiLyhSns=;
 b=mIfwr6lyIZhBDbQlRfhlgNSKbnwbScKZ7uj7+rM54vayLOKFz3gp9eXm3YGg1qyAbwJRMkhio
 gx6qgU+DyR0A0xK52WrJQxPpCkrqyZt5mmbjQGWY4KUQxCAGIZdAA0+
X-Developer-Key: i=richard.leitner@linux.dev; a=ed25519;
 pk=8hZNyyyQFqZ5ruVJsSGBSPIrmJpfDm5HwHU4QVOP1Pk=
X-Endpoint-Received: by B4 Relay for richard.leitner@linux.dev/20250225
 with auth_id=350

Add vendor prefix for Vision Components GmbH, a manufacturer of camera
modules. The prefix will be used in the Vision Components MIPI Camera
Controller driver.

Link: https://www.vision-components.com
Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f10..f666bf8d34885 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1865,6 +1865,8 @@ patternProperties:
     description: Used for virtual device without specific vendor.
   "^vishay,.*":
     description: Vishay Intertechnology, Inc
+  "^vision-components,.*":
+    description: Vision Components GmbH
   "^visionox,.*":
     description: Visionox
   "^vitesse,.*":

-- 
2.53.0


