Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798281564;
	b=WVHwaJMxFRTnhJ9X80tAm63QpHAcYkbdZwV3EwNM+prVioU7xa3QMdu7w25UbRdDXC5o
	 +zYa0X+GRRXzia/7RM+oqHZ/y5nHgHqjogNEM3ZaASk+yr03rR5iUcQStVjx1VaJQrTN7
	 7mEQQQc2cFjoRj2Uca0JNlCBIrkvdpM4IJqr8QDns1tsQE6V7FicPTyH+BZI6Wo76XCvD
	 qqpZW24VuyiUdHlTbX3NT7uWYXudcV904lvi5El0SMxbAS7GVNilMJ7gcdK93i8t4jdw1
	 2he4Q99fLWJK8yRGlK6dKCbcaZm6ILR1g8eAfVc9EO9R79XhMn8DXf8SmrxS7p59g8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798281564;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=F1I/D7+ouBZbYTSYkfzkVGUoRAU/KL1bT8urpbs4e0o=;
	b=IfaLnlg+++tBeGO3JlDW8G+z4EkQ60NOZJV6XQqSBP5zd1Kw4Qi7cLq5TpY4F+g2Wk+Z
	 hgdtFXz+JFjRdgzqp8XQQR8L0DdG4PccHgvnaXZagmNtS+PEiqA+SiR49XSUS+svoZV/g
	 WZmOIRd/5o0hsQ1gtT4t87IxaHGavxmaNTb0WJrQnU/Cyy1VtuOfg8Ivzm5DJdxlPnSQ8
	 06+k1IWD8RAtO2tDRbL5JcVmbIpOKQ2yhQ6nxG4H92EAOrNPcww6AXOGB8XfVttWzAtIF
	 k4th11e35BwSQGOO/wp4S+cXDKcHZwo4SibATi0Irs12A+eGy++yxK3aiHwjGfGlV/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOuGXF8+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E51606A31A;
	Sat, 26 Dec 2026 10:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOuGXF8+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798281564;
	b=Zz16rO6anaLxM1pM3O6wqeOqKey2YbZ02kJgoaSX2kOHhU5+QaoFbok5G6LBOAsx4es5
	 44sYYOmnE7hWfvAWy4YMpdO81/T1vc0PVxTeqb/hWfTDiAskeCR+RYLEJg9xBTeh3p5NU
	 Kms4lYqP2sykqplnsouIZEkosw3/njVI33xZiihTowM5Q03KTDeg818lfrHO/4KxZNrzi
	 zDt7agCvfAD+bW72k7UQnT+WR2KzvSxxP9q9Ei6k4Dewrv5tzC4y003P36rsIi4ZqxJeT
	 a6IeW/oWTixpsFxNGDG9nM7562PzjDrqhP+FQFx9uYA2L2XzlIKSBB6rrGcd7Qfrm0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798281564;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F1I/D7+ouBZbYTSYkfzkVGUoRAU/KL1bT8urpbs4e0o=;
	b=VbPlHHU8VQ4XE126sF5Ffc1zOQzivwEFMKaxXRxtiuD1Jjlam2J6DS+VEQ1lsGNBSQyf
	 nNFoF5PzPqc5YGs6qYk+tHX6OX5FS7+8ruKUO3UzpVm0VPobLMto+W3P/bvQFopvfaK4a
	 tUi5r3HKUNdsJ+GVcr/RpEoPLbk4COAlINh85JcD2XZff4U+xO30ZlLlshEoCJfjDzqsp
	 dRXtR9ANAgeDEPCiQ0H/tYtFnActp39ZBytVMFivZQxdyl69oVMgrNMZCEQltplG0kcMs
	 fyGyjT3CWkoy8b8OFonh6DmCAxL8gf5+cv+a2HjY1t5ppOukLGYdVYV4FLIdqpJBInQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65EDC1F000D9;
	Sat, 26 Dec 2026 10:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281563;
	bh=F1I/D7+ouBZbYTSYkfzkVGUoRAU/KL1bT8urpbs4e0o=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BOuGXF8+lSTNae2eMA1rXsoUtjDRlo+BXV6U893VWNqrNOzLmzksHO//Wnp833dVm
	 R3Iew7RGV0QupcX6wEIkcwU3p/6W7aDYfYOWJnyWL68lF+jsLxpxMlb3hMa5ZTh8Q3
	 6hGkRYFOH0TrHx/XBdhiJN7AVXnRXEDy0m4TNUKPyK1QCnE6oceoEzLdOiJ7+A6iLK
	 oy5Z6lwG9ggPprV98ip9K5N1Dq9nQ1rt1ld7PbKy+s256qo8HeRfnHblGZmF0LsJ0L
	 3BPdXCd+NsPf1oxfZooT/XUkJ/X6q6nf2fWFajB7nLAJVttF2ulkMYV4XKSjmGdzPl
	 ygHpeqITwXApw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BBB4257BD1;
	Sat, 26 Dec 2026 10:39:22 +0000 (UTC)
From: Nizat Mikayilli via B4 Relay <devnull+nacht.dxdmail.cc@kernel.org>
Subject: [PATCH 0/2] media: i2c: Add SK Hynix Hi-1337 image sensor driver
Date: Sat, 26 Dec 2026 11:39:19 +0100
Message-Id: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMz3YxMQ2Njc92URJMkc2MLgzQTy1QloOKCotS0zAqwQdGxtbUApFF
 h4VgAAAA=
X-Change-ID: 20261226-hi1337-da4b7380f49e
To: Nizat Mikayilli <nacht@dxdmail.cc>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798281562; l=2068;
 i=nacht@dxdmail.cc; s=20261004; h=from:subject:message-id;
 bh=lqa/ivYvcniP3a0ASPNLfFBD/0B62Z9IUOJ28465d5A=;
 b=e5mingvvAYyIeas2LwzY1soXkynq2lMnOP87U7HKQD0ZtLoEK0iyRzrQoQ4KH/5oLONToZgXx
 gV3gQy9Og4TBwLy7PejMC47fy66m7/lvxXuGAXOSnV7YRzR67HRFpgv
X-Developer-Key: i=nacht@dxdmail.cc; a=ed25519;
 pk=Kay3P3pOJq5klUD+0/I8QX8JGOh0CeQXEwRVv7CMm4k=
X-Endpoint-Received: by B4 Relay for nacht@dxdmail.cc/20261004 with
 auth_id=1111
X-Original-From: Nizat Mikayilli <nacht@dxdmail.cc>
Reply-To: nacht@dxdmail.cc

This adds a driver for the SK Hynix Hi-1337, a 13 MP image sensor. The
Samsung Galaxy Tab S9 (SM-X710) uses it for its front and rear cameras.
The driver has one mode, 4000x3000 RAW10 at 30 fps.

The control registers are the same as in hi847.c and in the Hi-1336 driver
posted on 13 December [1], but the code loaded into the sensor and many
register values are different. hi847.c also only supports ACPI and has no
supplies and no reset GPIO, so I wrote a new driver. If you prefer one
driver for the Hi-1336 and the Hi-1337, please tell me.

The register values are from Samsung's GPL kernel source. I have no
datasheet and don't know the size of the full pixel array, so NATIVE_SIZE
is not reported. PIXEL_RATE is calculated from the link frequency.

Tested with the rear camera on next-20261221 plus three camera fixes from
the list. Colours, frame rate, exposure and gain are right, and it works
with libcamera. The picture is not sharp, nothing controls the lens yet.
The sensor passes v4l2-compliance, with two warnings because the crop is
fixed.

Unbinding the driver gives a clock warning on SM8550, because the power
domain of the camera clock is already off then.

The device tree change for the tablet will be sent separately.

[1] https://lore.kernel.org/r/20261213-aries-camera-v1-4-88d84cb310dc@yahoo.com

Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>

---
Nizat Mikayilli (2):
      dt-bindings: media: i2c: Add SK Hynix Hi-1337
      media: i2c: Add SK Hynix Hi-1337 image sensor driver

 .../bindings/media/i2c/hynix,hi1337.yaml           | 100 +++
 MAINTAINERS                                        |   6 +
 drivers/media/i2c/Kconfig                          |  10 +
 drivers/media/i2c/Makefile                         |   1 +
 drivers/media/i2c/hi1337.c                         | 963 +++++++++++++++++++++
 5 files changed, 1080 insertions(+)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261226-hi1337-da4b7380f49e

Best regards,
-- 
Nizat Mikayilli <nacht@dxdmail.cc>


