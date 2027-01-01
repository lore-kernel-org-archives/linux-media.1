Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798831544;
	b=PxVcUBbcENrORLjzid314z8vr4lExpQxEG67xbZLbzFmUJaDQka6O31aIrkiAdk+4ipP
	 MVC7vmOPxd19he3LFDwrmdsOo6II12aPkYKhNCaRUiu5bUczBbQR+gcIE7WDsp0sbNCST
	 VVRC2Z0xZBgI77TOPC9quv9qMX6BZ0cPNopbwju3DZBSRwYO0R3bfQEAl3yPaQFKaXmIt
	 n4lDXVnpgf5Q3i9ycABbacm4dy6BDTENQuT9UKl4HpG9+mCz/v+0RKG+ktQosIg6PKViM
	 CyzEexhYSMpJgvqY+PvVgfjEqOko6lsoj2RvLejvhg8CLSwgxOyiSkpZM9cnQ/YbVOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798831544;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yWK20t0yrex0T2fOrE1EQySLVcqMeODW3FA//rIzNe0=;
	b=ckInqbYBIRCdq61Y/MNu8Wnq44My0rqPs8CKrqAIkSiOtiDqGkh7IPKAHWWq23KeF+jP
	 FITlVHrVI8Ts3kTPTDEvGf1YMN+WMoYCAh6b4/dGGFyWX9bYUWTPbNcA/p+HBYkQPuATV
	 Vyv/V5VvJTguwjD+fBz7S21xfzOVTCsNN9J5+uINKnFePORkzzesmd5qRj/l0talOEQnm
	 6ihCMV53rBAWmTwQi1A+MNBXt0pOnTJ+O93U5Tr1TyEIqsleIvMwSeyrKCUCpdPrmExR4
	 QOpZXf+JDz7ncIIcAyDpNSkDQmuKTo+y8MijcnRopdtuWDQUSdn3DIaR7iGFzfEgJZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBOhMLCE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D312E606A31F;
	Fri,  1 Jan 2027 19:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBOhMLCE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798831544;
	b=wyST5FPpjp87s8dNX7lOW/MAsgYgPS6Z/Mlwncw0iBjqwm2LquCuOg2XVMePSSxsdswp
	 8RqatYxWRdA856kSfSI8NBIChxqDCcXAfmEukqzZ4HyEXrh4WbTeExgrgSeaLa10DxryB
	 LfxxXjGsjeFtJhDDvuLXeJU8HvbgnQTC/X5iIUzHZPJLe6Q5y/SFIPMwrVrMOr4y5ZZ2+
	 sHLx7vxqP3zrLLxN+g19bCkw8NtgOUhgdLlMbL/qlitb1I5uJ/JHubNG8oOlxS54E071S
	 UqtHYsaC9WPTBbrKLFr38U8nYDl7+mzZ6vuPXrYeJaPOX8NRIB1njPd8YveA5frRTaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798831544;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yWK20t0yrex0T2fOrE1EQySLVcqMeODW3FA//rIzNe0=;
	b=3gSQujmvTrPmhWcvaUr/gshP8wKQCBwRUZJmwAoYjISeFUPzq15Rs0H2RzzwhWCKilX0
	 oIK1IIsuLAH98lJJ6KaOWTsEFYlntExJvQ1uVuuk5w6JFTJKzz/zyrt9xG6kOLud/DMOk
	 wGEvn2OY0ZlOE+nDEIhaIuzfxHbFDjq19TLSvHSTSsT3hKkeLD1VsEP+ZPuCSEfVftNAn
	 YP0GyJbKESFyN/3Ii9hBIOs7dZXg4Qj6xekGGwbOIMi5Aa5Vl+vTek+iBYnR8YgJLIdy6
	 g5kizhLIILRT02MiqZHzStgqMH9LD+jg2Twycd+eobzN1h7kSY2X2IPOVpOd570qJjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 072811F000CA;
	Fri,  1 Jan 2027 19:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798831544;
	bh=yWK20t0yrex0T2fOrE1EQySLVcqMeODW3FA//rIzNe0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NBOhMLCEYe7sQ4QwD9fuBqrPrXuCRbrUfJdSp3MOPhX2+SZcIXxZDuUaBLn5sPgHk
	 73/9FDICpCdNxRAaUptxE7kO19E4+0KmAATOiVxs2xLUNRRleEJc/GjYpmwTzDyuTz
	 D/4bQumy9Kpr8S/1soIPUcjQes6jLuwEOZGu7BqqBeawELgKiPGsXV17ged2u8PgSn
	 Z6EilGQfg22bERj42aB31Hsm0UqSqMtNgmK9OcqplbVQjnFQh5PVzwrI2LmAa5C4XD
	 eYuU8EP0ZDovYwaRHc52EQ4RDx35Sf45ztc/6LcTmM+buu2C8u+rqVi6TO+qkQ2hc1
	 PGzuLLK+1ZYYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8802655198;
	Fri,  1 Jan 2027 19:25:43 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 13:25:43 -0600
Subject: [PATCH 1/2] dt-bindings: media: i2c: asahi-kasei,ak7375: Add
 AK7371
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
Message-Id: <20270101-ak7371-vcm-v1-1-cbd2bfee7e70@gmail.com>
References: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
In-Reply-To: <20270101-ak7371-vcm-v1-0-cbd2bfee7e70@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Tianshu Qiu <tian.shu.qiu@intel.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798831542; l=803;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=LRUwBok9ALxA9hLkdNvFcfwgUtN6P8IlcoO2eH+2OxY=;
 b=K4BCzeQgkP0R7Ig1TsM06kQk7j6QWh68A5AgPFJxKkXB/rxc4mJyponlTbg9YmWJrGfT6Q6sI
 dlq1GIts4TXCDMlho4D1AooGqI2t06Yp3qioGn/Sy+a2KpdbpXaXlJE
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

Add the Asahi Kasei AK7371 10-bit voice coil motor (VCM) lens actuator
compatible string to the ak7375 binding.

Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
 Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml b/Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml
index fe312cc6a873..6ee00b93739f 100644
--- a/Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/asahi-kasei,ak7375.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - asahi-kasei,ak7345
+      - asahi-kasei,ak7371
       - asahi-kasei,ak7375
 
   reg:

-- 
2.53.0


