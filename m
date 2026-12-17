Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510064;
	b=kHmtBnaxcxSm9ILyzRFfHRCd/g6HM91x/xwHYGE5eiulwxKJtYNHSkZ/Qy6AkLWOHXS9
	 FH2cslokZCelehpWcptv/21QC4F7Y8pmko8Kio05SX2qlkJNxeukD9zBeXap61x47uKSk
	 DubQ+tjBKCdMkU7tdTerUtoroiAobiwB2bHMpMqqjlZGyrxrNBSjM+zFEQTrcYeUF4hj6
	 BSItEJCLccIdNffsECUaELyqYorujz5qh0TFwlqul0+fAa+tUG3/B9u27FyzZuwCaQo0o
	 HfugI3Sb8yO8Dfl/wkuWn5pWGsrPiCrf9Ci3SdhRYNeQAyAokzf6NbIOCrOcbt/YOpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510064;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=ijD2MCDdt3Z9/K7J5xeNM9ujA7kgMfR4OdjvCYL1aj4=;
	b=UCSFzoQ55Fdnwp0r2KPzWHDKymWU2bZbAN/OpS9h8hVyHZ9Gyfc0bMDeUyYxQUl6pRIZ
	 8PPmLWgCSFnVufCehZ6gnSU1B1uGg2nQx2GHOQWj/RjT144kyTPirYaO4v/0zluqWY8R0
	 tE8jLk/TSogktSVvO+xBwHBoTcmrt//IZYnX7JGPiQcLIKxjoWx86X6k3THfJ5Bb7tuRG
	 ha44TiBrFmHoeEq7NZoIxSfLGms+lp8/4XIaKtUhKywHj8nwN6YphgxvNPPG+ElRCvqIq
	 +0lZc2k2AFJfOe1AvZFRR/a4nTOiM8C5cxqTGNDTFtHWoU8vdVnt4vr58Z0yE6mZOcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=0R+REfoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA2E606A31D;
	Thu, 17 Dec 2026 12:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=0R+REfoS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797510064;
	b=FyHaJnouEl5MlJbB8jBftEQHRwCgeNyGbhLFA1QdZuG3aFBpaN0OaOKrys1WUp5Wx04O
	 Igy+rN0o39oWAF6UZqLq3v5SM8ZMIqSeeYBF66Lq0d8H4EnBDMb/wATDCp2eExWenbJ6c
	 g4M7kf1q4hYE82HyftmqzzPI0s87b+acL/nyiVRa61ti+UBwp7fQ9afkK1A86wtLqgFrL
	 0ytXSgVR1KsKBV8P6ApQNb12EMzsR7ZTmNKApW3KpBIlDATWww0f/gCSVZeqbsnJV23th
	 vLqccpfc8jv2yuAGxmMsmVPMQ8xFgPAKhZPlrE2nxt2x5yB1c1a/TbDqZYIubzGhNSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received;
	bh=ijD2MCDdt3Z9/K7J5xeNM9ujA7kgMfR4OdjvCYL1aj4=;
	b=0cDA2jt4HwuhgG+LvAJ+xj7oALuwFBKmfCwA8kZo8TXGehqrpW9J3aWcSXokqafOxYwg
	 2BOcj3ZpCLkt80C0CaZOEhsLAg9ONfB4etdCh2WfefDKvFUuHBwIRqBEtQxFWmUU9kOvr
	 SiPoAfIFRQR5BBqsW+E+TNTzuzCfbDLA5FCccicRBB5OppdvQGl7tRUWyhgyf2z0eYCqO
	 WWmrp1T5T0Vd3CeoqiwO4gWzI6MkvibJcG3N9tMI1aHg9IN033H7iXAYYXweq0y6oEUU/
	 kR1G3og9md577P3ElBJ4LNskGwR6PVgG02F/ldoYArKd4l3piIr0H2vNGA/JlXHHDog==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 907651F01564;
	Thu, 17 Dec 2026 12:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797510064; bh=ijD2MCDdt3Z9/K7J5xeNM9ujA7kgMfR4OdjvCYL1aj4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=0R+REfoSMlKH+UMQH5nAryrr14MQjiJwWN2M880fDyQalGHJezi7B5PRjFtU3WPmn
	 cFzlP6wzqUkne3LXQVUDN6PZ8sJmvSt+Vje/vyrEtbSRuTJ+wWTbvQV/EEBo7A6622
	 GqTnRvs83W6xtxmclY+N+rwLwpbXKcp5sq8D4BOI=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2251E54C3E;
	Thu, 17 Dec 2026 12:21:03 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Date: Thu, 17 Dec 2026 13:20:52 +0100
Subject: [PATCH v3 1/3] dt-bindings: vendor-prefixes: add Vision Components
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
Message-Id: <20261217-vc-mipi-ctrl-v3-1-f3ae3b8cf5ff@linux.dev>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
In-Reply-To: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797510062; l=1053;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=kIyjk1VPxgVwiAAmNRC5TdhGp2L8q9aQNDdkU0Taho8=;
 b=NbHOo1y17hxponMUTPPAAiUp1TKxRXwYaGqKkHxrQINC/5HkbCWRc7v/7qHSqVieX8gbJU4XP
 Bx3Pr6RNSXGAcUUPP1IS+aZirbdTi4mBME4Xbbu0ta/GV5X5FQKrcqp
X-Developer-Key: i=richard.leitner@linux.dev; a=ed25519;
 pk=8hZNyyyQFqZ5ruVJsSGBSPIrmJpfDm5HwHU4QVOP1Pk=
X-Endpoint-Received: by B4 Relay for richard.leitner@linux.dev/20250225
 with auth_id=350

Add vendor prefix for Vision Components GmbH, a manufacturer of camera
modules. The prefix will be used in the Vision Components MIPI Camera
Controller driver.

Link: https://www.vision-components.com
Acked-by: Alexander Stein <alexander.stein@ew.tq-group.com>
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


