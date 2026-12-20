Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797789302;
	b=Za4XVYWN0KaSdKeHkra81k0RXdr+SslqDLlXeNu7aDSwtyFNAG1va5C1CzSFaxrPRw+f
	 ZxuqCYpoQCewwWzZPzmuN4Xis7RzwTXaKnuWl5u/dWj/drRHCfd+r+PMWKOXuPoT1AN20
	 lxdK0eMFUmxhSQJhoEmqE4QZtlRs/Aox26ShDNDvvL3XQUWkfmSxWIrqa3msPI65Xad/c
	 17YhSMEKdJpQwMb3kDfrR7vVsnYQrY/2OL6q41/PgwqIPVj1iixshfrHZNSyS8u7jYZHM
	 R+7CbtB9Nvy7J+uLBA0xGERk0RlPjkNppG27qBPK1VqmR/27J4iPfX2njDcv+KzHmaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797789302;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tjfd6gMA6ZuQsUmrTo/K1FQrTMntYUV2E28c+HWKlNk=;
	b=EIbucv1npPV0Ha8XkTUDVcTk5VeyaAPq3rBgwm4xgkwRblo0cOK6hB80Cxhxejt/1E+p
	 5MZpszMXsoVWVDtte1oB7JbvieisB+zw9GDbvT5wE+XuDg3hVo/7wOOL2HeeIuQvl/Ocm
	 l6seGDCkbnjsxeBlgxGEoIxA3DTB3gIqzdC+tmq9WFW7zwaFDSr42w+D21p8N3zuLRQab
	 CuZau6TI+Z8Ro1AqejfUi3w8VVixmWZlslmr9xSGXEwI398JcBoB3Nw9IeWDq2MlHZ1IA
	 okO8yuuuehEbR/4zONTFp5sR8BY1AyAPneI3Q1P22tF/SlHWiSRKO/xwJfv3VledEZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G00oKNYr;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AED606A32F;
	Sun, 20 Dec 2026 17:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G00oKNYr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797789301;
	b=jy5SUSWlXexlurAL620nK9ntkegv356aDGL7Dlaeemd/3/hM5hC0XC2zNUqkIsuPToQk
	 x03kwe6OORvpjlA75t2MmuFrRx2ZmyAGpi54WpTkX5qZitfksx3oRw6nLiPlOkhQFnVUA
	 hVOZ9xQ4GdMPTE8vea6tIfExGEdJkmY6Jieiyr6jIvnrP5GMI77y0LqNaekTyHCUTi5Gv
	 cYc5rAOmGVgchzDbay1JBoccIPwT8mSAl8SgMlV5v9Csji6LpCKTmMKcxheHBKiBx4tnE
	 Vpf7v5xCLVPmgP2yalKJXpn9s2tr8mytHu3DCbHY/Twvf3xKuEEW6aYwCwvNUb3lhLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797789301;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tjfd6gMA6ZuQsUmrTo/K1FQrTMntYUV2E28c+HWKlNk=;
	b=PICKaz3ehp64QVUMwo+NDaeDhl6MELveyOjEn7qCVTeHoFIhbsMqAg4yJhCpBhyziIiY
	 C/ROpnEpR8UFnqVKqZpVJo6Mn7pGcr2nXRchyWToUMNMYnZd2fuHrvHnMLMhG2k+bUTND
	 7ASGebspk9jqPiwBQvpMZkNhD01ME5kArNJreGy8m2YLRStjFcIlMUalbSFEh2Cc7Y/91
	 nDhIe7XE+jkI3rOuP0dNDP12I8r0LxOW2yopAqETl2kC0BEQ4T/GxtM5NKkcu6gUFy/wn
	 Ywfg16K9ClbuuoYfJ97EY5yzP4i8UH1x/1JaoMNe84SbtIdqJKY1e6qiMvJ/y96sKmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 24A721F000D9;
	Sun, 20 Dec 2026 17:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797789301;
	bh=tjfd6gMA6ZuQsUmrTo/K1FQrTMntYUV2E28c+HWKlNk=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=G00oKNYrKMhG7Hl+oLd+vjsTlCe5Z31Ce6p5m2XGr1Bqy1H1QMp1KRNY471Wed7Kl
	 g+un3hJVD0z9NHv94VxCR/CdQgUjDMn/UQx86HmPh5/KiYwt9yY046GAf/PqAnfpZd
	 lo+S8xfdh/rjZ246prAawlfP/aBZndM5mt4FoZe5Nr5+PjHkut/NDG46UKbw2GlixP
	 3lN9iwlPRbqElmxrROO/BDqAT3XrPTvANMKBligko+uoacwvIpiFEFnlzmz4QgkyVE
	 HBGXBRTFuF9fQ4OESHeBMg2TgcqEThRMBMxrSIdMslCM/91cfyXdBEoHFYOXkwCLl2
	 FaqxQqSeYIEkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73F8255D7C;
	Sun, 20 Dec 2026 17:55:00 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v3 0/2] media: i2c: ov13b10/ov8856: implement get_selection
 pad op
Date: Mon, 21 Dec 2026 01:54:59 +0800
Message-Id: <20261220-ov13b10-ov8856-get-selection-v3-0-4ac935296ce1@gmail.com>
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789299; l=2592;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=5eTXCGtwl1XCu9FyNzrDjoBkw3KCqyqLcYouMRfJxYQ=;
 b=mBdMfC6dpOmwdXlzIQL1O7b10xlxhKzPaTzYX7yz6TEn5XKljpVlVxAd64uahVOmYDzs9bdp8
 1ouS4dsu8OiAnOUsBJok9Xf3In52kI1U4urUGyMx9pIViZeYs51Adp0
X-Developer-Key: i=zeshimengxin71453@gmail.com; a=ed25519;
 pk=xGA/zC6CKBm/ULj4hGbl9eLGeKlmdx5kfHaEtEOCjVI=
X-Endpoint-Received: by B4 Relay for zeshimengxin71453@gmail.com/20261218
 with auth_id=1923
X-Original-From: Jialin Yang <zeshimengxin71453@gmail.com>
Reply-To: zeshimengxin71453@gmail.com

Both the OV13B10 and OV8856 sensor drivers lack the V4L2 subdev
get_selection pad operation.  libcamera consequently logs ENOTTY for
targets CROP_BOUNDS (2), CROP_DEFAULT (1) and CROP (0) and falls back
to guessed pixel array dimensions.

Patch 1 implements ov13b10_get_selection() and per-mode crop data for
OV13B10.  Patch 2 does the same for OV8856.  Each driver reports
V4L2_SEL_TGT_NATIVE_SIZE, V4L2_SEL_TGT_CROP_BOUNDS,
V4L2_SEL_TGT_CROP_DEFAULT and per-mode V4L2_SEL_TGT_CROP for active and
try states.  Crop rectangles are derived from the sensor window
registers (0x3800..0x3814) in native array coordinates, and try crop is
initialized on open and updated on V4L2_SUBDEV_FORMAT_TRY.

The patches are based on the media-committers.git next branch at
<fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa> and compile-tested with W=1
(both clang and gcc) against its updated 4-argument get_selection
v4l2_subdev_pad_ops signature.

The corresponding downstream implementation was tested on Xiaomi Mi Pad
5 Pro (xiaomi-elish, SM8250, CSOT panel):
- libcamera 0.7.2 no longer logs "Unable to get rectangle 2/1/0 ...
  Inappropriate ioctl for device" for either sensor and no longer falls
  back to uncalibrated.yaml.
- cam -c1 -p reports OV13B10 PixelArrayActiveAreas=(16,16)/4208x3120;
  cam -c2 -p reports OV8856 active area (8,8)/3280x2464.
- Camera enumeration and PipeWire video capture paths were exercised on
  the device.

Changes in v3:
- Updated ov13b10_get_selection() and ov8856_get_selection() to accept
  the new const struct v4l2_subdev_client_info *ci parameter in
  media-committers.git next, fixing the build errors reported by kernel
  test robot on v2.
- v2:
  https://lore.kernel.org/r/20261218-ov13b10-ov8856-get-selection-v2-0-c137ffb247a5@gmail.com/

Changes in v2:
- Rebased onto media-committers.git next at
  <fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa>, as requested by the media
  CI robot.
- Resent without mail-client line wrapping; no functional changes from v1.
- v1:
  https://lore.kernel.org/r/CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com/

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  media: i2c: ov13b10: implement get_selection pad op
  media: i2c: ov8856: implement get_selection pad op

 drivers/media/i2c/ov13b10.c | 92 ++++++++++++++++++++++++++++++++++++-
 drivers/media/i2c/ov8856.c  | 89 ++++++++++++++++++++++++++++++++++-
 2 files changed, 179 insertions(+), 2 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1



