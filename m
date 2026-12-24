Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798082949;
	b=qgdNr2XoEmbuMakT6AD1ye8E05hQmEs+rTTUOu2F704JfptQvg5nzVd4eOmQjG/NTKer
	 0Yu6FjWI1yPVzjr7tWZXWmAjdSxmRWOkgRX0yMO718dELdNQZOQf0cvmp2utJ6nzRNjrg
	 CWyMjY6vXTChZXcdjzNKMhMOz48VE6JxE4JST2dmFBIZ8psQuVd/3pPfaBEQdMbWpdZTd
	 sfRRgWasPzkP0LGzcm4dBCesXMzWhPE9COe4xCyuarv1pprIjo2/cJQYTmJn6VYh0XDwI
	 PKxsFzbLR5KdsyOGBqemBPPiOjlF1FGEVRddJHntG/8qi6/OTiZYfAA4d2/YI+asZTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082949;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IieiUp8k3WjG4gMDYUQxPJYF4taJmKZt5utYP22jbAU=;
	b=MQy6YRFk59nRoD1qYzMGyVSsrm++qhJkSWkaib1KiwsdXjQlOTPdq0DAk6jBohdKqYSz
	 HEjO72MnyOI2hCUESSh7ROA0gsB2WbflO9XCEgTyqgdKqHz4JgZM18TwB6cmsSiDeTZd/
	 ogxJAtxb14I7Dw4Xfk+bvq9bizwkXcw9KFIjMZnlhSkcwSXmjooVNfP93ZENUl2Z6wHSj
	 ELrjylQB1hxVPsDr8j+5sEiTTgzXDVC74e4J860f5hE8sNbnYMefrTXvHX6j5E0VQa8Zr
	 OjGDthfm8L6JhQU9JrRLqn29icTvJJwC5YlW9BiPKNbsAaMpu1ZErIORbZ7inlpJ+nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WatyV33x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D750606A334;
	Thu, 24 Dec 2026 03:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WatyV33x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798082949;
	b=BNUMExj0bV/HkvpopbJcn64qdd+mTGmcpb80A7eP9wxObAJ0uXlih2FPuW555P5iaHDv
	 YgaQO0VJdzIefw2f8tkfAcJVvN+Oud5+OjpA0TEHB5vvjBBFQ8JVv0tbjpfJxhajWOaZD
	 K+jCTVI9EjYKDJRXfD7fPFbMiQHIhl6dT0DVEmrKS8NKghp/SWdREsl+hBN93VPBztZFh
	 TiqVcjlrwoOgvkHouxguYxLiZJLQdt0AuQZwN90Utx4Vh4t4pfwDdWFbFH8pRauedBsXU
	 XVoBwKqufpIUpxgmeH8J7tQRN20TlBjNWmS3+vStX6nkAU882KeE1CIHZKkUZb6UcMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798082949;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IieiUp8k3WjG4gMDYUQxPJYF4taJmKZt5utYP22jbAU=;
	b=Ak2oCboujL6VNBfm0WbJXe1hBfSf5SNFKqew44jHwaIGpvXJsuDEgK2KHkCQpFmtkiio
	 mpuzr+brM+dIDlSXySi9aQUXb1f2+h9EPgKphhS1qcHFFw/xlzSqlTXX7k+nfIhpO1e+V
	 fOCBg6+gKvX2rdFADCpSGyaWBd5YqS7CwmLhDC5Ikfo4xIWPjaHff9uEyJVYRuVljXfLK
	 XruVLP0NhL1iKSIb5SDEPZZVumi7xjMWwOeubl0396hWXkMnOqUc752o0TR70mug9E1wY
	 9CEnNCjsAAMH00/GRFz0ChHTckAukC/fC3GKTU8Qq97Icr6Ej2QtwnrGYxueZXFjaTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 647701F000DA;
	Thu, 24 Dec 2026 03:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082949;
	bh=IieiUp8k3WjG4gMDYUQxPJYF4taJmKZt5utYP22jbAU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=WatyV33xLVin5j+YeHVGMdr0RZVUzAWkT04jcsXoVGjlHy0uSccP1D1sCU0sBXGLO
	 P/ySqIhADdqNuNRqc+gN1+HTPcLUVKTK6r90b14uwa6hsgechZs49wxXOB5avuH8Nn
	 YOdCZoNoFGuia2jekHCIF5X7cSTPjSf5Zbq6PPaweSDSRd3bJi8AFNTxzQDBxdmulW
	 HWFRlBjARRlv7Cln5euBtjUwjZ8r0qs7eUZhwB4RaztW7OUIH/L3z+Su13Gq3M/1EO
	 tOp1NTLR8XESRyIDXhBMj5nn1MnkzdFeNMVDOBsljdmCC/jh5Ao/SnljmcqHiScoN5
	 vdpUu2gydzw+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9EB1572FC;
	Thu, 24 Dec 2026 03:29:07 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Subject: [PATCH v2 0/4] media: i2c: dw9807-vcm: Add DW9808 support and
 power supplies
Date: Thu, 24 Dec 2026 03:29:04 +0000
Message-Id: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02PwQ6CMAyGX4X0bJUuTIYn38NwYKPIPAyzIWII7
 +4GMfH4tX++9l8gsLcc4JIt4HmywQ4ugjhkYPrG3RltGxlELs4kSKEusH1XKldYKRJl2UqqlIC
 Yf3ru7Ly5bvXO4aUfbMYkSAndBEbtG2f6NEp4cjyPuNsFpVBvwzj4z/bRREkGv/Xf8YkwR0nS5
 B3JQhq+sotVjnaAel3XL0s4lf7YAAAA
X-Change-ID: 20261218-b4-dw9808-981277d51982
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, linux-media@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798082947; l=3361;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=WTfJh6sLVnvBIMAHz19NEwo9EtGkSrj9nIeP73tQ2vI=;
 b=kAzqjlWl248/m7S2oefAlrJx+xGMguw++e1WmW7PAplcYPOQ+diH4VZxPMj/YXyZHcYxKitUR
 vGM/Y3QCxlhC9jXgXP4CHghtGmfSFCXov/z4n4w9OJnKkkyF3dUjpuc
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io

The Dongwoon DW9808 lens actuator in the rear cameras of the Samsung
Galaxy Tab S6 (SM8150) and Tab S7+ (SM8250) uses the DW9807 register
interface. It also has a ring (SAC) drive mode, which the DW9807 register
map already describes (MODE 0x06, RESONANCE 0x07) but the driver never
set up. On both tablets the actuator's supplies are switched and shared
with the camera sensor, and the driver never turns them on.

Patch 1 adds the DW9808 compatible, with dongwoon,dw9807-vcm as its
fallback, and the vdd and vio supplies (required for the DW9808).
Patch 2 makes probe power the device up only when runtime PM will not
(an ACPI device in D0, or CONFIG_PM=n), as dw9768 does, and fixes remove
to match. Patch 3 lets the driver manage the supplies. Patch 4 adds the
DW9808 ring-mode setup.

Tested on a Galaxy Tab S7+ (next-20261218 kernel; this series' driver
loaded as a module):

 - The lens binds and stays runtime-suspended with both rails off; it
   powers up on open, focus_absolute 0 to 768 reads back, and it is
   suspended with the rails off again after close, 20 times in a row.
 - A focus sweep on the rear camera gives a single sharpness peak, 5.7
   times the minimum. Alternating between two focus positions gives the
   same 2.6x ratio four times in a row.
 - With the board's compatible reduced to the fallback alone, the driver
   uses the DW9807 sequence (no ring setup on the bus) and the lens still
   moves the same way: one peak, 5.5x.
 - s2idle with the lens suspended: no errors, the lens resumes suspended.

Not tested: a board without the supplies (the ACPI users of the
DW9807), and the DW9807 itself.

---
Changes in v2:
- Patch 1: dongwoon,dw9808 now falls back to dongwoon,dw9807-vcm. vdd
  and vio are required for the DW9808 and stay optional for the DW9807,
  whose users are ACPI. The ring-mode description is corrected. (Conor,
  Sashiko)
- Patch 2 is new: probe and remove follow the dw9768 pattern for
  CONFIG_PM=n and ACPI, remove unregisters the subdev before powering
  down, a focus write while suspended is only stored, and the PM ops use
  DEFINE_RUNTIME_DEV_PM_OPS() and pm_ptr(). (Sashiko)
- Patch 3: the supplies come from devm_regulator_get(), so there is no
  optional or vio-only corner, and a failed power-down write no longer
  fails runtime suspend. (Conor, Sashiko)
- Patch 4: DW9808 writes go through i2c_smbus_write_byte_data(), so a
  short write is an error. A failed ring setup powers the chip down
  before the supplies are cut. Probe runs the setup when it powers the
  device up. (Sashiko)
- Dropped the AI-assistance paragraph. (Conor)
- Link to v1: https://lore.kernel.org/r/20261221-b4-dw9808-v1-0-515c0f1545ce@enser.io

---
Erik Peterson (4):
      media: dt-bindings: dongwoon,dw9807-vcm: Add DW9808 and supplies
      media: i2c: dw9807-vcm: Power up in probe without runtime PM
      media: i2c: dw9807-vcm: Add power supplies
      media: i2c: dw9807-vcm: Add DW9808 support

 .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    |  35 ++-
 drivers/media/i2c/dw9807-vcm.c                     | 275 ++++++++++++++++-----
 2 files changed, 244 insertions(+), 66 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261218-b4-dw9808-981277d51982

Best regards,
--  
Erik Peterson <emcp@enser.io>


