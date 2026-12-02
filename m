Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177740;
	b=GAN2DkBOw8llTUWM/K7r3d5tG/5fd74mnoDHXCUf8lOm/chS7wJsS7BFEK3Y+tz05sKt
	 AmDTsYcSibUaGreTO7qFbNE9nZNfwaPbu3bTr0PZv99bWngretDqkEJMndkz7xjMSw7jN
	 3JgnOkzFeTd5sQ28UculCU+Kt4IX9Bhdv89Gp1PWfvjFpsF/3xOga0AP1zuxnCO1QIEmo
	 P2teNGPtk3N6yD8HCR7RUyAbFFb1SAA1ASiVF5AcjUfmma4aUaYfuCuMMPoCVq8hovjvo
	 J65MkmzI99X/RoFhMHIf4pUy/IR76clfgVlDjuzGBN/RfNvL+5AN9uKi8Sw0ol8joyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177740;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=aPl6weGDYCaBtJ6ekiA+pSmFmjP/lHaxvumHhj2/zls=;
	b=QQ9aG+Fz0Wa00+9URe7TqHJE17MXDTWDJ2z8C4Hiko8FCvyJohkSCGC5UlsHG9bxz6EU
	 WyJ2MX9XU6CNVjRAm1u8ve8VGRKx1VcWrb/y9NBxXJvPk0BZM17CguVBUV/0HHRpUrM4F
	 3G1J7f9CmrYlHEUUW6T8i6n4O8B1P4kYR3+TZi6ODUiQztNOIBNVpNIowbZePjfafRupB
	 OK/eh0o0CY5+0K9ouHj0pWt1TEP/j3xzYnrprvdF7eJ50joZY5Icz1QsKlSLAE1egkphX
	 iwSmrKD6Uy7M+swp/NvmaLyHa3J87qGBI0thifS+8acn8hSpQLB8prtvnSMHEbBSMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=q7ODIP8o;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92ACF606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 02:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92ACF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=q7ODIP8o
Received: from killaraus.ideasonboard.com (M106072015001.v4.enabler.ne.jp [106.72.15.1])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4960CC13;
	Wed,  2 Dec 2026 03:12:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796177579;
	bh=F1GIiTeL7+129UUMw6S3Aka02h2WOaH5QIusqNy/rpw=;
	h=Date:From:To:Cc:Subject:From;
	b=q7ODIP8oLyc+gpX5bnPSU4X6LJqbhmZEGQix+bEoUiv1MXWpDVwwl3I4FLetrBuFb
	 iOYRzQMma7nUhEqQSnI2jgB2jU5JOWRnC1iL6unyOHYTVuW6aElBPRfqY1fg8Z5bQ5
	 HijnjpJmo13q+qSwASnrrVkWfWGRv7+lz4Z0WiLU=
Date: Wed, 2 Dec 2026 11:15:33 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Paul Elder <paul.elder@ideasonboard.com>,
	Phong Hoang <phong.hoang.wz@renesas.com>
Subject: [GIT PULL FOR v7.5] Changes to Renesas media drivers
Message-ID: <20261202021533.GA414180@killaraus.ideasonboard.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline

Hi Hans, Mauro,

The following changes since commit 52fec895d81d2b587f1b2c43e661509c1276096d:

  media: tw68: guard empty active list and serialize stop_streaming (2026-12-01 14:28:16 +0100)

are available in the Git repository at:

  https://gitlab.freedesktop.org/linux-media/users/pinchartl.git tags/next-media-renesas-20261201

for you to fetch changes up to f75bcea38973859c4b4dc430e92e68792e522b96:

  media: vsp1: Complete buffers as queued in start_streaming error path (2026-12-02 10:28:22 +0900)

----------------------------------------------------------------
Changes to Renesas media drivers

- rcar-fcp: Add reset support
- vsp1: Support VSPB on R-Car Gen3 and VSPD on R-Car X5H
- vsp1: Miscellaneous fixes

----------------------------------------------------------------
Laurent Pinchart (1):
      media: vsp1: Support full VSPB on R-Car M3-W, M3-N and E3

Paul Elder (3):
      media: rcar-fcp: Handle resets
      media: vsp1: Add device info entries for VSPD on X5H
      media: vsp1: Complete buffers as queued in start_streaming error path

Phong Hoang (1):
      media: vsp1: Fix access to reserved registers

 drivers/media/platform/renesas/rcar-fcp.c        | 30 +++++++++-
 drivers/media/platform/renesas/vsp1/vsp1_drv.c   | 74 ++++++++++++++++++++----
 drivers/media/platform/renesas/vsp1/vsp1_regs.h  |  4 +-
 drivers/media/platform/renesas/vsp1/vsp1_video.c |  9 +--
 4 files changed, 99 insertions(+), 18 deletions(-)

-- 
Regards,

Laurent Pinchart
