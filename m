Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919383;
	b=ivtZ7FATChjzFrE78UwwRlSCmBf7HIaKy4yM3B7rGPuV1oGBZmXFxHEE6RlrVHnUhTSl
	 g1BJVO+I6LczF2Q9j57ixRoaU34DgJNOpnUr47+K0mQggAKSWJEbLg6DmYjfXTeMhvB0T
	 nigmczyLSstl7hmpQXjQc1jM+DarTJ4oKylOXJoYWE4KO/+1dgmroCz7pQI6f1e1NehOt
	 viP38eca3yVsCtSj4whcZE4y7pMENz6nES36pxMRB1fKzyUeEmjveyac2fBQdCUDwtq8R
	 EX87MNnOOb4ScB4xq051uOxLZEKM1ygV55LAGVrMoCnAhSc4OyNnvvuoMhpG8vSfa2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919383;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=8m/CLKTnTGwodRFcaEV59MSjsbbwu8630515kSfuysQ=;
	b=iA59a0mQMFTrMGGO43/WgFK3ZpRtjKe/pJ1Rmeg2td5nqK2JEopvHouuh9Y2x4CTT0vV
	 RJAcEOvUujn/REe2kwoyZ77SawhI2mPgiBpE3bNs/MOMgOBQ+gYrdfi+MF9luddLVaqtj
	 aLVL4CKMIdxHcekwJ+rMW5dIVepWjkJf+DQKGg1M2a4NcDWFDvT8jVnvZu5QMtbfrCAsG
	 I6jlbb/XKyemNVU38aBOPOikz+l2EijeiTxo0i6yn3z2qMrLIzYwOpwsHcx9C/SOglqeW
	 76W765hbKnoJDquHoWTV0v+QsBBHlMeNGPmI8JeGTeeOq4Sd+c1dmRJ8/PdZoajRi3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=RxMO75CF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4948606A335;
	Thu, 10 Dec 2026 16:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=RxMO75CF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796919383;
	b=LvlwKqErsCEU1iKBwiFSZNwVUDelPtmFbaCpoD8PD/hVaXl9JfV8151C5/q30qsfSam+
	 LJwriTXLa5xRE/NyiPwc2WAhS0jj8Lm5ZPLEke1ufRGaDArpa2huJn6tQftCNCsG2YmwU
	 ulRrP8PPyFHk0HQXr6NC7VgbinUE+jHRpDdsoBqxFYDiVxgWt5iy9itLfXgVjc/atnM5/
	 zKkN23kCJ2GCY22T3VkvC3YDxeRvXJkocr/fl3MXclZgiD1a7cB0FGskaKCjQtjC+EtP1
	 aF9oIkPVh8rMIksgkZoEWB3ONXjFJQTZunbnvncC4ss5B4WMzsYATWjYUz25MC42o1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796919383;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=8m/CLKTnTGwodRFcaEV59MSjsbbwu8630515kSfuysQ=;
	b=qUvuXCUChluKjkAdQ7gl5ovvwJx4H3sDRT7E3wJkwX7H9bIOMJQjqB+AkcRQyRA+Jtdi
	 a7JbS8y/EY4zAkDSK6neVfHNOx0FHHWSl+0CMdvF+85ValXqZzkQULkAajAM9SgRBa2Vz
	 U7t4z1ksGsU7KRgu2zxNWmnu41pTC03HI2gcSFrijy9fcSPrh+8pSXiOMAXDPM9wfB27l
	 uHrf3BE8RdQ5mhfLv1FhI1RIZ7JTmwXT6M/MYfFH147zkQRuV0gVJyYJF3U0hwRd34Z0D
	 bd317CBDbfqIYE2dCJsMxnD1mQR5TAr2i+Deu1oY2CIJxexw6/4gXXpC/i3c/9o9quw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EE681F00936;
	Thu, 10 Dec 2026 16:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1796919383; bh=8m/CLKTnTGwodRFcaEV59MSjsbbwu8630515kSfuysQ=;
	h=From:Subject:Date:To:Cc;
	b=RxMO75CFpqfulycx5rlPXEV9YfI6ntUuv5LVGZ0s6o1PF4mso+IDketc7ZTMTMt8A
	 b02yTEVuO9MqnvbaFCDdUEPCauHsm85jMUpP9yqL4tNipK6qZRHJ+W4o2xO5NjSgHx
	 lz/1VJXm5R1nDsXPzULIt9fIA44s7KwFYZCWsjz0=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63E435218B;
	Thu, 10 Dec 2026 16:16:21 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Subject: [PATCH v2 0/3] Add Vision Components MIPI Camera Module support
Date: Thu, 10 Dec 2026 17:15:54 +0100
Message-Id: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6CMBBFr0Jm7ZhSKgFX3sOwgOkgYxBICw2Gc
 HcB3bh8yfvvL+DZCXu4Rgs4DuKl7zbQpwioKbsHo9iNQSudqlwlGAhfMgjS6FpMrTGauCYyCrb
 J4LiW+cjdiy/7qXoyjXtjNxrxY+/ex1+Id++Xji//6RCjwqw0ukrzxGZZfmulm+az5QDFuq4fq
 OwoN7oAAAA=
X-Change-ID: 20260903-vc-mipi-ctrl-6d442cefcc40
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796919380; l=3318;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=X7yGCSiiYgq6TaA0/GLmQnYODEdxm3UMMgPTg7ssA2Q=;
 b=ionmrOfAWGJumtWv/FG4N6umSDX2vHtia75Uz9jHzqxcxSGTe3FcapQnuQm0JCTSxnCTFR24Y
 AUCF8eSs84SCeCheNA3lu1LYOZUiXdzYVgiKEokMjY7oQd6ZtvG+lJh
X-Developer-Key: i=richard.leitner@linux.dev; a=ed25519;
 pk=8hZNyyyQFqZ5ruVJsSGBSPIrmJpfDm5HwHU4QVOP1Pk=
X-Endpoint-Received: by B4 Relay for richard.leitner@linux.dev/20250225
 with auth_id=350

This series adds support for Vision Components MIPI camera modules by
adding a device driver for the controller chip found on those modules.

The controller is an I2C-accessible FPGA that provides three main
functions for the attached image sensor:

 - power sequencing and control of the module supply
 - a fixed clock output used as the sensor input clock
 - routing of I2C traffic between the host and the sensor

The initial version of this driver was written by Laurent Pinchart and
is available at: gitlab.com/ideasonboard/nxp/linux.git in the
v7.0/sensors/vcmipi branch. Therefore I've added Laurent and me as a
maintainer for this driver and left Laurent as MODULE_AUTHOR. If that's
incorrect or not desired, please feel free to reach out! Thanks

This series was tested using ov9282 camera modules from Vision
Components. Those were flashed with different FPGA firmware versions and
connected to an i.MX8MP SoC.

Any feedback is warmly welcome.

Thanks!

Link: https://lore.kernel.org/all/20260728092856.GB1494774@killaraus.ideasonboard.com/
Link: https://gitlab.com/ideasonboard/nxp/linux/-/commits/v7.0/sensors/vcmipi
Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
---
Changes in v2:
- vendor-prefixes: Fix alphabetical order
- bindings: Rename downstream I2C node to i2c-tunnel and fix its bindings
- bindings: Improve the description
- vc-mipi.c: Simplify i2c-tunnel of child node parsing
- vc-mipi.c: Change clk setup to devm_ helpers
- vc-mipi.c: Let the regulator core switch vcc & get rid of runtime_pm
- vc-mipi.c: Remove unneeded external flash trigger disable in vc_mipi_regulator_disable
- vc-mipi.c: Fix device node handling of i2c-tunnel
- vc-mipi.c: Use devm_kasprintf() instead of fixed-len array for clk name
- Thanks to Krzysztof, Laurent and Gyula for their feedback.
- Link to v1: https://patch.msgid.link/20260915-vc-mipi-ctrl-v1-0-8a42b693d889@linux.dev

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Gyula Kelemen <gyula.kelemen@advasolutions.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org

---
Richard Leitner (3):
      dt-bindings: vendor-prefixes: add Vision Components GmbH
      dt-bindings: media: i2c: Add vision-components,mipi-module-controller
      media: i2c: vc-mipi: add Vision Components MIPI Module Controller

 .../vision-components,mipi-module-controller.yaml  | 101 +++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |   8 +
 drivers/media/i2c/Kconfig                          |  14 +
 drivers/media/i2c/Makefile                         |   1 +
 drivers/media/i2c/vc-mipi.c                        | 444 +++++++++++++++++++++
 6 files changed, 570 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20260903-vc-mipi-ctrl-6d442cefcc40

Best regards,
--  
Richard Leitner <richard.leitner@linux.dev>


