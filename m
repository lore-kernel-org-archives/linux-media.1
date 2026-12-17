Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510069;
	b=bO8VlLyJ1TQTwK8UzEfYjaA+jpzesNIUpBLXlWcl+PuzBIJZKT9YwX9COwBvpYqoHbtW
	 JFOZSrsRCWkLpXr27ndtzkp0E+elLRr4DXWRT3LG0heWG0qwioHhb4ml4As/vonyKYs4h
	 Eh3/q/tHZYOB8SN/tmB5e9W9JKW/PMnUWz6h1lRtHHads1ALRgU8DtyEVn4O568Xu/+Cg
	 ZT8Zq93gz46+wX4SkXCntHzRqz/M3AEO9NdyD0QIFQzLSem+frRMPPq12M4KbvbM0TmzU
	 U/WBKZzllqPhy7PQ6br0c33nNjj4gfBoHC2t2WskPAL2XIc7rhDxYj+8tju7rYfoQ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510069;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=BZOBbt4MA4PyhQyzMPd7H6IqI/jD0+5on5uK62/B8v4=;
	b=cz8fZayQghxjXBaq9Jgtap8PgQZLGwe12uXic0D+aocXp9bh9nuMZkX40wl2tzLgwhKe
	 vZwRHR3qGbz0uhdVwfWAQkyMoJkOpgwTDJ1ZRACb0bZqTnBMAaEUan49hAXyU2lRo6qo7
	 xMvkhZSrstDmtfYOUVcU8THkeeZR0f6F3qyEYy/PxZ5b4oBJ1WEris6gLKi8Xlj1+LfR4
	 +E2RrbEi98Efz+xRgF569Y1TsWBmAwC98qKx5790EJ8WleNfunfmdUeugFbotnhLXvpMz
	 ALyga/91CAM/+j+lIM9VowH2f0Zqj9szN8zmqkj0OQA9VYfLR0M8VXNIjnNxYEXF2fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=PHC1Glkb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAE9606A323;
	Thu, 17 Dec 2026 12:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=korg header.b=PHC1Glkb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797510064;
	b=NVqH8JmjEWk/r3oSEdU3MgkZ6LNTT8b9dmGaWGYh/S1OBJHDX6BMcg3nHVyDkbKqWtz7
	 HxpIn/1LfeD5AdQDiGhuKXi7dB/jymsnpqN6GNEkP002Fy0Z5Z7hj3RV5aqP8rNAn7qzN
	 HUVZvS+pByy3WgAS5tyzrtGD7GaJjTg7loXc1EoanKt30G5pP8+HN7uIBEqmGBifVper/
	 FlVLwPI9DCB/BVYMUNWZfrYA0XxejC8dchzaUapgR/CR6RO8mQXge5Iq1KFF9LVDIMmNU
	 U73JA0toehGW6xlbbWqOLflViAGeAoqZIgpuf39ysplQHH80OgV8zmEutIrKuSk5+OA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510064;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received;
	bh=BZOBbt4MA4PyhQyzMPd7H6IqI/jD0+5on5uK62/B8v4=;
	b=srG0DIfwskUAUdmEpmFogoToHdiwb/CLCJGm1R53ACR6hQRvEEP75EL7T/x4+5cOXC0U
	 /pgQMI6ei2ubsWMSzj3EBaUD9LlNcdyP8wg2q/doblMsHpnN4bh6kktBlqtWN+RvXSz04
	 16JCwPHkOUJekwHeRGxM7oIErl66YV3BmtfiAAPbBwbrOT8pHMgpAgDycQDJyL1+s4nw4
	 Qt3UqY5NTwiujteMZSm3Ga+YByoVKRmuhRQ4DzFnl8bBiPYf8YzR03gZB0OJMg9zMZ5BP
	 mS5Dfe4YkxWopipYRBzkwRSSUgEguG4bjBAPqTEChgGnH/P2MxaFXBGQN0w0pW/gWLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 564CC1F00936;
	Thu, 17 Dec 2026 12:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.dev; s=korg;
	t=1797510064; bh=BZOBbt4MA4PyhQyzMPd7H6IqI/jD0+5on5uK62/B8v4=;
	h=From:Subject:Date:To:Cc;
	b=PHC1Glkbf8wmScDoQA+OvGcg7o028b2w2+bKZhw2lqn13c1LoHfxs8eQdAzkFemOq
	 W/zD1V02/Ra4nzBOELckcUbJiXGhBDZD5nbqvEWCSElPelziOfz9AMEhqH2bpeg1yo
	 ZJriGL2C/DmzhHZ5y/aO2jy896b9HlLZruFR5uxA=
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBC6054C30;
	Thu, 17 Dec 2026 12:21:02 +0000 (UTC)
From: Richard Leitner <richard.leitner@linux.dev>
Subject: [PATCH v3 0/3] Add Vision Components MIPI Camera Module support
Date: Thu, 17 Dec 2026 13:20:51 +0100
Message-Id: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NwQ6CMBAFf4X0bE1baqWe/A/jAZZF1iiQFhoM4
 d8taIx6nOTNvIl5dISeHZKJOQzkqW0ipJuEQZ03F+RURmZKKCOsSHkAfqeOOPTuxk2ptQKsALR
 gUekcVjSuudP5xX4orgj90lgWNfm+dY/1L8hl907L3W86SC54lmtVGJuWWWaPN2qGcVtiYEs6q
 I8slRR/sopyCrYwiAq03X/L8zw/AYIEQUD3AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797510062; l=3968;
 i=richard.leitner@linux.dev; s=20250225; h=from:subject:message-id;
 bh=mUXX960Pz2yaH61CioVz9H4aabPd1jV+Lon3zMn6pRc=;
 b=iDlX0PMPj1zpRWq13nMAs+RCoTQtwtybxm+TNL9hKgFvfuN+cLUL+MUvBXw/IP140lQQnP204
 83F1svWQkXWCrtTsvIlCFezFe0QzNokRo1J2LRvZTZRxZg/1I2nOwwh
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
Changes in v3:
- bindings: fix strict dt-check-style findings and example clock rate
- vc-mipi.c: fix missing rollback on vc_mipi_regulator_enable() errors
- vc-mipi.c: remove unneeded flash disable from vc_mipi_regulator_disable()
- vc-mipi.c: take i2c parent functionality into account for i2c tunnel
- vc-mipi.c: inherit the parents i2c quirks and apply max_read_len on top
- vc-mipi.c: verify dts and i2c xfer against sensor i2c address from the ROM
- vc-mipi.c: set vc-mipi-ctrl i2c parent to parent bus
- Thanks to Alexander for the feedback!
- Link to v2: https://patch.msgid.link/20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev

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

 .../vision-components,mipi-module-controller.yaml  | 100 +++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 MAINTAINERS                                        |   8 +
 drivers/media/i2c/Kconfig                          |  14 +
 drivers/media/i2c/Makefile                         |   1 +
 drivers/media/i2c/vc-mipi.c                        | 486 +++++++++++++++++++++
 6 files changed, 611 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20260903-vc-mipi-ctrl-6d442cefcc40

Best regards,
--  
Richard Leitner <richard.leitner@linux.dev>


