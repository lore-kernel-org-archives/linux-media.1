Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137469;
	b=1Jbd+MMZBvg4qgxrAMaP9cXq9WIupADfheYFc7M5pp49P8q0C6s4Mba0wLfDFREbnrpk
	 XDCda5jRFe1lUDxsVTiPjxUQx2k1LVC0hfO/xtVtdkbbmMfeJ7365ySnCVtqlu0ITufZv
	 feBBH5WYXhGNfQUEJuw/DfVJ3eaJyDTY/rWz4aSWao0MFaoNBXjN1x3cvYTQd1Oxt22d5
	 FcffViQRw+vDBkfOHO3kOnBkTvGc5WTZQAryij1vjFCohCFwYul2FydG5UiAZsfcFHvn1
	 a6eO2fbe7a8J1e60+LfPh/BNJKyL5qBKeMuqHcUamCiUOArtvIa2FMhe7o1EvSrSOmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137469;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=a3CqGkvhrTzoknsvUlX+SjTfMEuvCzVdBQLv5zLKOuU=;
	b=oEx3VHU6Z3FaDCMTKmhlGsLcYEL6LjCpzsdnSGtcfsR0ZRRxfhbAlmRzmSomGm4rH2oT
	 92zBZ1GHLG/f6ivTkVv4aumTDiacBzWVGdEG2eU9IPO3DJqxvv5TbXLhEU9mtMPD0Jpe3
	 lQ/doq1EJKmklp9P0cvtb55l+fONdzZBy2E+BrowkEdgkiIpoGztoHFJY8EibstTag1QF
	 TPH3Ihw6dgmHzf4PtmxGDKhChPLEpEs08l5u72deVh+fl5DAdDyu0IM1i2NJPEmDu1keB
	 lLPgaSl0LmjvlKMIBJo6p72cXdkTMUXfYcRMKrZq/geupO9FUJWbCiGNjHFwyjR52UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=YQymqEAM;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E265606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 15:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E265606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=YQymqEAM
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id EC0151F8;
	Tue,  1 Dec 2026 16:01:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796137307;
	bh=wRzwFgbtWUC95PpzCtMsN9I8P0qiYxrQ39SIvLYtffc=;
	h=Date:From:To:Cc:Subject:From;
	b=YQymqEAMkMfCawqRAFK+/MnKFaVcaDljfvFIxCS9wn68r5xzwv8CeljFCMoLzKTKS
	 6YBxZN2wxW/mk1XJALbHEPXKHy+S9Z4zZPQry3ylZfNOPG7UxAC6Rr9lAgKYAX2OKP
	 KQUI/MqLW8vq1iQTq672ZmugbEQc2MPQjYN5CcB8=
Date: Wed, 2 Dec 2026 00:04:20 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Hans Verkuil <hans@jjverkuil.nl>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Alice Yuan <alice.yuan@nxp.com>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Guoniu Zhou <guoniu.zhou@oss.nxp.com>,
	Frank Li <Frank.li@oss.nxp.com>
Subject: [GIT PULL FOR v7.5] Changes to NXP camera drivers
Message-ID: <20261201150420.GA355730@killaraus.ideasonboard.com>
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

  https://gitlab.freedesktop.org/linux-media/users/pinchartl.git tags/next-media-nxp-20261201

for you to fetch changes up to 527c1572568b944f53defa0f59d9d8c64c9c6b18:

  media: imx8-isi: Reuse mxc_isi_format_enum() in capture format enumeration (2026-12-01 23:59:20 +0900)

----------------------------------------------------------------
Changes to NXP camera drivers

- imx-mipi-csis: Add support for non-standard YUYV format
- imx8-isi: Minor leak fix and misc refactoring
- rkisp1: Use modern PM macros

----------------------------------------------------------------
Alice Yuan (1):
      media: imx-mipi-csis: add support for MEDIA_BUS_FMT_YUYV8_1X16

Diederik de Haas (1):
      media: rkisp1: Switch to modern PM_OPS

Guoniu Zhou (4):
      media: imx8-isi: Reorder mxc_imx95_data to follow mxc_imx93_data
      media: imx8-isi: Extend output format mask to 7 bits
      media: imx8-isi: Support mbus_code filtering in format enumeration
      media: imx8-isi: Reuse mxc_isi_format_enum() in capture format enumeration

Laurent Pinchart (1):
      media: imx8-isi: Fix small memory leak at unbind time

 drivers/media/platform/nxp/imx-mipi-csis.c         |  5 +++
 .../media/platform/nxp/imx8-isi/imx8-isi-core.c    | 27 ++++++++--------
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |  2 +-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |  2 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    |  2 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 36 +++++-----------------
 .../media/platform/rockchip/rkisp1/rkisp1-dev.c    | 11 +++----
 7 files changed, 35 insertions(+), 50 deletions(-)

-- 
Regards,

Laurent Pinchart
