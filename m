Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091226;
	b=eW4LoP/EvSJyO92Lu9CjmQ7n5jx5MoDXHxa6DzjKZXSuQLlMv1yy1rnsXp68MvF+Ctr2
	 2d2zFFIMZ/mHAnNwmN5eqMQ1PBuEpYPoVzKHOMM0zEkTqtm/Vh9KH/0HMszC+McLVYDHs
	 z0AEcoar1DQLKMftvHeD7dmxC1MuSI47gHJ0mgU4AZIdMVo/s/6aIMvB0uJiqdI/yTLbH
	 qDFLwnVJOILNtaJ7sCsjNOG45+uR6bBW459Bh9gtrAG2iPXoTe1bdq8LHv6uuru4La1Y1
	 b2A6zQ5/jzDVc2PP/nONV9t0cHjw8y0V/zG/qFsLnbOjGrIPqlyqOTjtmd0UGFpEHKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091226;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=4oA6jJRFz9oTx5qIFpMysbWEsokpy6ILzqGNtmFxObU=;
	b=WszhkM/5m4SU5FKbkXEL90k/cyEjj6yyW8+jrJroxSjlKDfzCOG5mROKonrCTAW3d1yw
	 /dGs1ELLI7jVUJlfoF0wULp/6Sz11GWqdK1M/GRD4rNuDm477BNHVKYvWFyHItpVgHj4p
	 3y1+2hvxV8QEO9vx5IKBOqbHGLFKXVWcIarM7Bb5EEVUWeiH8h+F9R0Z2zkoECRtpAT0y
	 heMLXT2f7cfoxRwX6CPgvSMrZIgVZgBBbk/yA3jHpCiowaDkFNXa6zPS5z2zjXFA/v8ow
	 kBO5PkLXRZ1WnlVN6i4UO5d93MYF5u6QbsAsaFq3BNeSQIcAN7wk7z/v6lDfitieuOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B770606A31A;
	Sat, 12 Dec 2026 16:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B770606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xcNvE-000000005KZ-1OAy;
	Sat, 12 Dec 2026 16:00:16 +0000
Date: Sat, 12 Dec 2026 16:00:13 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Gerald Loacker <gerald.loacker@wolfvision.net>,
	linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Cc: "Alex A. Mihaylov" <minimumlaw@rambler.ru>
Subject: [PATCH v2 0/6] media: rockchip: rkcif: recover from a lost MIPI line
Message-ID: <cover.1797085955.git.daniel@makrotopia.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The VICAP MIPI DMA ends a frame after the configured number of lines
and the sensor frame start does not reset that count. A line dropped on
the CSI-2 link therefore leaves every later buffer composed of the tail
of one frame and the head of the next, with the Bayer phase flipped
when the offset is odd, until the capture is restarted. This was seen
on an RV1126 (same VICAP MIPI block as the RK3568) with an IMX415 after
a night of streaming, and it can be provoked at will by shortening the
D-PHY settle time for a second.

The series makes the capture notice the slip and recover, and makes
the two blocks involved report what they see:

- patch 1 makes a stream stop wait for the capture before it stops the
  source, and replaces the subdev state mutex taken on the stop path,
  which the interrupt handler calls, with a spinlock around the shared
  interrupt registers;
- patch 2 writes the interrupt enable register from the sources the
  streams use, as it comes out of reset with all 27 sources enabled;
- patch 3 enables and counts the VICAP error interrupts in debugfs;
- patch 4 reads the line counter at every frame start and restarts the
  stream through the existing stop and start paths once two frames in
  a row show an offset, as the runtime suspend in between is what
  resets the counter;
- patch 5 programs the DMA write priority the vendor driver uses;
- patch 6 lets the Synopsys CSI-2 receiver request its err1 and err2
  interrupts and count the error classes in debugfs.

Tested on an RV1126 board (vendor DT, rkcif and dw-mipi-csi2rx with
local RV1126 compatibles) with the fault injection described in patch
4; the RK3568 and RK3588 register layouts for the error bits and the
line counter come from the vendor kernel and are untested here, and the
RK3576 keeps its current behaviour for the new parts. Alex Mihaylov
reported that the v1 stop path fix resolves the stop deadlock he hit on
an RK3568 [1].

The patches were written with an LLM coding assistant (Claude Code)
working under my direction, from the prompts "find out why the picture
shifts after a night of streaming and fix it" and, for this version,
"address the review comments as the reviewers suggested". It traced the
faults on the board with a debug module and register dumps, wrote the
code and the commit messages and built and tested the changes; I
reviewed all of them.

Changes since v1:
- patch 1 (v1 2/6): moved to the front; the stream stop disables the
  source after the capture has stopped (Mehdi); scoped_guard() and the
  lock renamed to irq_reg_lock (Michael)
- patch 2 (v1 1/6): the enable register is written from the streams'
  mask at stream start and stop instead of being masked after reset and
  resume (Michael); rkcif_runtime_suspend() is no longer touched
- patches 3 to 6: rebased onto the RK3576 support, the GREY/Y10 formats
  and the D-PHY testclr fix; the RK3576 has no error table, no line
  counter and keeps its MIPI control value

v1: https://lore.kernel.org/linux-media/cover.1793702189.git.daniel@makrotopia.org/

[1] https://lore.kernel.org/linux-media/72ed4979-2f8a-41f6-846d-496a6f577ed2@rambler.ru/

Daniel Golle (6):
  media: rockchip: rkcif: fix the MIPI stop path
  media: rockchip: rkcif: write the MIPI interrupt enable mask
  media: rockchip: rkcif: count the MIPI capture errors
  media: rockchip: rkcif: restart the MIPI DMA when it slips
  media: rockchip: rkcif: raise the MIPI DMA write priority
  media: synopsys: csi2rx: handle the error interrupts

 .../rockchip/rkcif/rkcif-capture-mipi.c       | 217 +++++++++++++++---
 .../platform/rockchip/rkcif/rkcif-common.h    |  25 ++
 .../media/platform/rockchip/rkcif/rkcif-dev.c |   5 +
 .../platform/rockchip/rkcif/rkcif-regs.h      |   2 +
 .../platform/rockchip/rkcif/rkcif-stream.c    |  70 +++++-
 .../platform/rockchip/rkcif/rkcif-stream.h    |   2 +
 .../media/platform/synopsys/dw-mipi-csi2rx.c  | 122 +++++++++-
 7 files changed, 401 insertions(+), 42 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1
