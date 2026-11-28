Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898470;
	b=er7E0QZOdPXXKrsyEGxLLGRcoi5cVJZjRQVNxDc0aclost0XQd3SuCGXxEs7TD6InkHL
	 JGWvILxWgS6puCwg9NI7gchwl4Tya4jpVR4Abn5WieBzHYCkA+jIDA1lyMzx/JDwL2YQO
	 GpVSGyDS4QsGYzTPeHZH2oBcf4m183WWeWytW7j66fEgI3GcbrdxaHCZg0/EJ0uSg/H5B
	 2jaaNzdmp6BU3jDP/+raqUqYr82+WbuBqU9I3+uErayPXYdhecsNwZtq549xhiB10QC1j
	 lDUzt1L4I+FjWjU4Sow3JUi8Vzh9rzPEKpE9ldaB1MZ78FQTeUHtG++sVRgfaUk9VGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898470;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=C7JxeIWe+cRRROX8UVQUiY/9d+krDowjlV1b8xwGzJQ=;
	b=SFx/ZSaG0fFqvxHfA+dovRnSToqKbo2avOiatchjcEvnAewQDBI95h+bszV7WJoRlHbJ
	 kl2NW5CrOONg60hfpabJQ8WWTLmMbgdafiqu0hkUM51kELBV6a4mB2XoEJZjl2S3UMWUX
	 1aaA1OgmttjuwI4P666A9hw9NENKELgFrQ4ZQSFCnxE5mchCxC9cWR744oEL3OPTvMPjc
	 lU+05V9br1BLkGByhFuksBvHD6jArOGolE0451yO8hhGLcAM6Hl1PON3B2hFyeIcyWlXn
	 7ZltBJ8FHFWqbmPbH1CfW/W/QK4g6+Y7ELhuNc6chWTL3npr6emd1lAZM/VTwKKZykw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="btJXk/nI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C93606A321;
	Sat, 28 Nov 2026 20:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btJXk/nI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795898469;
	b=dDgbx3nN+7sOMnJHE5DkyTh4Mp/MINKoaxsVYlow9m7U4340H0aghSDSJPZdzmXq2Imu
	 wmRyim3i708krCXaO8tlNFwt0Fxj+LGh1UrBiubMO8DbYf2I+Zt/wZA7yJE5KY/WgjC2F
	 ChkEsmJ9TatUXmHdbOPB20nV05Rx+xEjY33hkiQbnjxe97iET1paR8xhsa0weWtIPUQJh
	 ew6TM9LloK3hRVxSvYLrJlqwP5IejpGpZUkQVjS19Neippddzw7K85sm0eCqAV2L9vcpB
	 iMv8chIsYjElkKEaTjqJqka+wVVC2K/HcUphzNxQUFZlaxVinQ5ZDulrjw+v050YRxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795898469;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C7JxeIWe+cRRROX8UVQUiY/9d+krDowjlV1b8xwGzJQ=;
	b=T246O723d7tUTlU0uO5EEuDmdRuse8q5aNJSwro42AjV4Mda+5Wv9LF19gby78kpNix0
	 eKIL8RFyJ1Ssk9CV6ku4g1pKFDb4lgx62txuMSbsCbLeP/Kw1cVpN3bxSDR2blfVf4SQa
	 7hQPjeeow0FKFhXL1ebULxuZDtVSMdTPFsbyJoCH6kcNToHWRIcUl8+V0RBWQe/2qS0e9
	 BO4XZcQQPSQVxq7t2nvS3s1KcCAjCBM2nLCjjgF7HV7C7G3KNiyFk0JwjLhZ83BRo+Njj
	 JDRYPXUgkUaS079KasrZuJ2erMNUR+LvBjlEIfLd3677pK4b+3FmBl/Ct1ltPTDwsYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55E151F000C1;
	Sat, 28 Nov 2026 20:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795898469;
	bh=C7JxeIWe+cRRROX8UVQUiY/9d+krDowjlV1b8xwGzJQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=btJXk/nIeAcMz0Eq6ZH3N0aY5uGCNCkwb24nAJKeOL8lxiF8tBc3W6ksYnrfS043P
	 /iNoZwj7jClm+DN9G3KGpSgNoTpfr5V54DmFdEMBvb0GatERXGB2gKkO9mueJS/ZIc
	 epfMTMCDRxnbiuzGnb2QF6RYPBnIwuvZZB7CFMRmlEcAFchIU0D8H42JmQXaVfDIwU
	 cFZujE+xWmk5zNwrjIGh7TICT73GE6TwIjAef9vO7RIUyyGUbauhTYNqc7rSmJPZN7
	 BRaa8qf7X8DWX2rySlsWW4+QDaeqs14kNvQvLOJqUzt+VR2XVlsJWEOp2nu+gCUB38
	 B+AyCW9xe5UyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE2944E222;
	Sat, 28 Nov 2026 20:41:08 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] media: i2c: ov7251: software reset settle,
 autosuspend, and non-continuous clock
Date: Sat, 28 Nov 2026 21:41:06 +0100
Message-Id: <20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2prOKI+48j8MCzoOUKOtaWujI
 fy7gHuXJzn33AmiBCsRTsUEQbKN1rsFaFcAj50bRNnrwkCaKkSqlc81lahiCt6IcuxdUtg0dER
 TlgcjsCyfQXr73qqX9sfxZW7CaU2txmhj8uGz3WZcvf8PGZVWLH3XcMWatDkPj87e9+wf0M7z/
 AWoQr4RyAAAAA==
X-Change-ID: 20261127-ov7251-strobe-ncont-188241b553be
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795898468; l=2407;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=hQCpCWRsC5+pSrupw0ovS5WQH47W/IeMlHibVM2ygHk=;
 b=HKOGqZr+KpXilRNRprxL1+dbLdN2psa4oqz3wwoW4Ybkp0p5bt5yST9rVIxGKvPnXUipjnGZh
 hhC7ih6+bHNAO4a9sj1Okpa3Ot+bp8UPGb8y144xSxZlW1cabKRkN1r
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

This series adds three small fixes and Qualcomm SC8180X enablement
changes for the OmniVision OV7251 sensor driver, rebased on top of
Antoine Pichot's v3 OV7251 series [1]:

1. Issue software reset (0x0103 = 0x01) explicitly in
   ov7251_set_power_on() and wait 5-10 ms before writing
   ov7251_global_init_setting[] so the sensor settles before the common
   register block is programmed.
2. Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
   ov7251_s_stream() so the 1000 ms autosuspend window configured in
   probe is actually honored across stream restarts (preserving the
   common register state introduced in [1]).
3. Support V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK by setting
   CLOCK_LANE_GATE (BIT(5)) in OV7251_MIPI_CTRL00 (0x4800) during
   power-on when requested by the CSI-2 endpoint.

Patch 4 from v1 (V4L2_CID_FLASH_STROBE_OE) is dropped in favor of patch
8/9 in Antoine Pichot's series [1].

[1] https://lore.kernel.org/linux-media/20261113024059.1087031-1-antoine.pichot@gmail.com/

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Based-on: 20261113024059.1087031-1-antoine.pichot@gmail.com

Changes in v2:
- Rebase onto Antoine Pichot's v3 OV7251 series and drop patch 4/4
  (V4L2_CID_FLASH_STROBE_OE) in favor of Antoine's strobe control patch
  (Antoine Pichot).
- Move the software reset (0x0103 = 0x01) out of
  ov7251_global_init_setting[] and wait 5-10 ms before writing the
  global init table rather than after it (Antoine Pichot).
- Drop redundant pm_runtime_mark_last_busy() calls before
  pm_runtime_put_autosuspend() and point Fixes tag at commit
  207f4162f1c9 (Antoine Pichot).
- Program OV7251_MIPI_CTRL00 non-continuous clock gating once per
  power-on alongside the global init registers.
- Link to v1: https://patch.msgid.link/20261127-ov7251-strobe-ncont-v1-0-cefa8c6c020b@gmail.com

---
Robert Ijtsma (3):
      media: i2c: ov7251: wait for software reset before global init
      media: i2c: ov7251: use pm_runtime_put_autosuspend()
      media: i2c: ov7251: support non-continuous MIPI clock mode

 drivers/media/i2c/ov7251.c | 45 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 8 deletions(-)
---
base-commit: 299860c8390892ac175e8d3e13aa5b086c735dd1
change-id: 20261127-ov7251-strobe-ncont-188241b553be

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


