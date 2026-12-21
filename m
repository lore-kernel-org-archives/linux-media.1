Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839329;
	b=LSkvcWCmqVP4oWX1GUZ017ggP9/WM22Ob0COqMVw0+EeJnY9JF6eMCpZfcDpPPWr91pe
	 zJU8IXhxBlWBjAnn9QOEaFrnTyGdkSj6Pk9R04ItdnPD2UE/X4k8Gfb351ridqD6gxB5U
	 a8lrbCTyIRyM3ramsTV4QsK715CW76Webu0Fsz/mB5DAfnGhCd684SJ5xdFUhD5ieWH0x
	 kRMWzj2K0gCLxldrzSILeQAjgtubDbOgBqGafrjhU6UuWJkX8BCBoXtme7WG0K0LlXHt+
	 KdI0vZ4UuiZBA2MlfEQtx0qvmlGn8sUKLuvTBC0XiN2oonHZ+r6Y7p32LdcG7y42ebQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839329;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=weIjdgSBujzzLb/8h88q6ljx1Wa/kbl9w/Gxxv8OB+s=;
	b=B6lo1sCndw1+EYNV8XOVB7xBan4/VzmQFxUWDhNOJ6XwHy/BRl9wTgn4fxRn1JDZkwBN
	 Jz7dlZFXzu4rgCtrXywfIkboYttBCcdJfLABjUpO8b1ArtDbwysWN5qG1gxtrWu+7Tn55
	 5fnwISZ3e1vD8ze4FZ+l/Zz+rZvIstSa4BoYQ7m5Jd4pdvEpPJY+QjUFOabdpjWLOmynU
	 2GSiWFLesgPESVCyICXMcFf7CUM8s815bJhLAEJ/HaJN++PnpP/NM39teGVw2Ipy3N7Dn
	 0CfQD9CR/QvEubuJtsbFUzQJ5CSMfwisBZJFuXEL+ohrEKnhN3PFWfwAIbWZ1bhuaxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNJ6Dyh4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EBF606A698;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNJ6Dyh4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839329;
	b=odAySGigG569/TkICmNpek4MuUTnw3ESwJixLBYSkJuNOZeoxTND2NJAv2UMjENDqZpU
	 sK+c0sbsrCRR+6stc/2HWme6s6XYhkzBGEfiRMerbNLSK1SB5l9FVtosFSOmRV4lZKArO
	 4nOTFV1627Xbx/vASCVoR9hny4HFZ9qLu7hbyG0U0iRPCKoCPuUBuzlSbVn/9ReZ+bmhD
	 a93RVxZ9MsBsDB6kCnqIFTFCNqnS/KRiWc35fTLZehNXu8Jn+mgOxieK2A+IXoo3oI0Z5
	 u5YWwgPtdjmVLSSa8dh6cXAu96JSvMg8YtnYdBdNj53905yzdQFt5Awp5IBlIBa1jgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839329;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=weIjdgSBujzzLb/8h88q6ljx1Wa/kbl9w/Gxxv8OB+s=;
	b=xCEf/H4DCEKVkGYYq6UDBLcIp2G31nsX2IHkzTuqKW5dOpW22/NvZenujOT/BFmH05Ec
	 nhIcpmMrmMY5ylwRyl06jEMftO9E3KC5s9eMfvok/PiupbGJH9iIJGuq/DrdaEjYWLMUz
	 LasBLwRPFNXmhVsC6mqA4qtCWtUAXB7LGyv2SNEI3T2VMglWf1M003WDeLnhMuKcP3lCc
	 HQv/ISpwXjRmGtsMRfp3KP9gE3fpv/R1H54Qb60QF/by1gVuLGMJ4KGHH7c5k6YPexiPt
	 tkEIzzcNHWqn0psHxyeo6Y7qgtcenYQODD8PqabUqzYLGb62X1DiM78UOhpxpMt45jg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DF481F008B3;
	Mon, 21 Dec 2026 07:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839329;
	bh=weIjdgSBujzzLb/8h88q6ljx1Wa/kbl9w/Gxxv8OB+s=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MNJ6Dyh4FvnaucNlF3HwC+2kGsixiwp491Xo9ZohNDxhnNPn683ytXjeL3n2NBahr
	 0c7wl8mVTr9cTVkC3STcEgIVGtR0v5GgkklQLd5EflVMsthFtUFY146QOsy/lcFiQO
	 5Y0HvDk0Kga6GmUD7nE+xD1TBVCWLoTZDEe5SDOJE6gKyf8f0HaWBz5MgSzIYgYe24
	 ElyvEGA4sCrz+roQrTcspj7tzTL69RRYZeK3GfIj8pjuY2e+KZUIPczCqaMnomtlSx
	 YEzpN7tN7Zi0u+Yd/WK+L3tqd9sXRZnN7QqNMb/dn87Uwqjl1fRBMaD+VQzD7wWYpb
	 lKtKUZMNKn1tQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B72345603A;
	Mon, 21 Dec 2026 07:48:48 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH 0/3] media: i2c: dw9807-vcm: Add DW9808 support and
 optional supplies
Date: Mon, 21 Dec 2026 07:48:44 +0000
Message-Id: <20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOSw4CIRAFrzLptR0Hog54FeOCTyu4YAygjplwd
 2mNy3qpVN4KhXKkAsdhhUzPWOKcOojNAC6YdCWMvjPIUR6EFArtDv1Lq1GhVkJOk98LrSR0/57
 pEpdv63T+cXnYG7nKATasKYQ2m+QCT4zbREvFf52lEEud85sftdY+Mjeb86EAAAA=
X-Change-ID: 20261218-b4-dw9808-981277d51982
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839327; l=1680;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=jpktiUQcmRwZAYTtT6bLUViyGJ+ROcITi1z0zdKmYV0=;
 b=XU/TeUFJfU/eYMp0LQkgAvlZYV6NeeYwdQc2pumGM1akF7HcLrXD80JJptR1OibuAzZqLcszP
 WkXmuvklV7rCQyqiZNkmoXxrqh23T37IVJRmDW6+EmZvqTPYicjTumf
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

The Dongwoon DW9808 lens actuator in the rear cameras of the Samsung
Galaxy Tab S6 (SM8150) and Tab S7+ (SM8250) uses the DW9807 register
interface, plus a ring (SAC) drive mode that must be set up after every
power-up. On both tablets its supplies are switched and shared with the
camera sensor, and the driver never turns them on.

Patch 1 adds the compatible and the optional vdd and vio supplies to the
binding, patch 2 lets the driver manage those supplies through runtime
PM, and patch 3 adds the DW9808 ring-mode setup. Boards that describe
neither the supplies nor the new compatible see no change.

Tested on a Galaxy Tab S7+ with next-20261218 and this series: the lens
binds with the cameras on and stays runtime-suspended with no I2C
errors, focus_absolute values from 0 to 768 in steps of 128 read back,
and the part suspends again after close. Not run on next: moving the
lens against a target, system suspend, and a board without the
supplies. On a Galaxy Tab S6 with the same driver changes on a
downstream tree, a focus sweep moves the lens with a repeatable
contrast peak.

---
---
Erik Peterson (3):
      media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808 and supplies
      media: i2c: dw9807-vcm: Add optional power supplies
      media: i2c: dw9807-vcm: Add DW9808 support

 .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    |  22 ++-
 drivers/media/i2c/dw9807-vcm.c                     | 194 ++++++++++++++++++++-
 2 files changed, 210 insertions(+), 6 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-dw9808-981277d51982

Best regards,
--  
Erik Peterson <emcp@enser.io>


