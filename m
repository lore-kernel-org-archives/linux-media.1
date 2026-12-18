Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589282;
	b=eZzh1cicQbovxC361MhaqBsI0mjRJLNCwC9coSw2bF9sg+n2iwd/TAjg8Su9bkV9vJEr
	 J32hHf4Wdax6F8gBUhtoIywujlAdGpg35HJC66A0783O4QtodIn3H+rwwwWLsigVhHJsV
	 JIy+OjanUv+wJwEuOO6UcYfGXYhZGC4emQNx2dMgy4ZYwyjnsuQNriRtYJVH1lf9PBLQo
	 ajONXItIQPonx9govAZXjcfAT8O15GnldgcxsjLnoqvjLUgfoYTk+CFJiZ1eVdE+UYaUu
	 AzITGLpf0Qsjd76+of8yPg4djgtvLsFKzEBCGy7V/Cd/9L5jCwkzaDciFYnm9+vIORw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589282;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=85P3u6cuoZa10AxGgtl690iB8ymahqKpy1GbjTJwwNk=;
	b=sCajQI3fkyTs8ebYcXP8glCAHYf5heDnRJMUnpfFFvH+DNGhwJARtNso/TNh231fZ9E7
	 RWGlSEWONRqsuutLEhGCbApWm/9QIgTRLynJzMC9XYv6LcwFVc/vX++F/iA0u489gtZME
	 OxF2utVSCPUvTQq32ehO4gN84i1nzTaFEVXxQOssJnXL2n7CoKJtS+XBnJzyoz/Bh8FQt
	 BSdabV680Yu/8mfG3OiUtn9oG8LdfGuzfsD70HcfOEJkKHu7kgB+qquGpJUE/dLLBDDaf
	 7zGntIZ8EZBS2df3AN6cIXwFNdcArNNXeNu6xBALThZVxtHa35jEkk5gSRLVCBxxYwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPJt2w3T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB0F606A695;
	Fri, 18 Dec 2026 10:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPJt2w3T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797589282;
	b=N+ZCsJA4S8xzYgxJVokA/YqNv+Risnooc1gEZSFTdwH6aZjkzgde67846aiOJEZdPSiw
	 3jXBMdh93AczWhaqpgEc6qqhEVdcIb4KCbOgbXASUxCbkQNj0qjwcfWFFSiJObS2Pcgdy
	 QataVUoMDnb6aG0RaMHZun3MOy4PKG0ceNi6r0ubN9GC1KlVzLH0FgMF9x0AVNMTmkUcb
	 cdoe0sTxAqpEozUCQy2SWgS2uRxbO+hQgYvLx9Afi4XQQ/o3/OMzv9U2tmjKef+ImBs8+
	 Xq0H97CcuUbt/9K2YparFGd+UA2z5zDNmEG7DReK+F5hBncB6DlzRni8g4b+H3ANPRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797589282;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=85P3u6cuoZa10AxGgtl690iB8ymahqKpy1GbjTJwwNk=;
	b=bZtXjg2AesWSh24vBJoTKQo7z7wuPDM8HWRxoImR3CxrVngGUj4UD+ro0aA+SeFqelFV
	 0SUxmqtdTj2pDeu6WnWoutQCmUG32HE9CQv/0SfMVCuj4pVVusG0cEa1mSwIZ/VOBZeRn
	 Rxd8DRS83X/ukoFz7dG6/7w8tI0reF1iK76PuqZ4qAk3md9ro7nnvNCX0ARGvWGh6NJtW
	 /tfaGjSGkVU03bc62FiaSTSsVx30x5E2vfjgRwqBr/oX7ULMJDSJUxNAjXo2b5gRvpn9u
	 SIIKZDgIqHy8915qW/mTACagLOiFrgt/xilXUrxqvOO+9JehXceQ9niICh/kpcBrBKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F8D11F000DA;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797589282;
	bh=85P3u6cuoZa10AxGgtl690iB8ymahqKpy1GbjTJwwNk=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=cPJt2w3TsXIbZS60AG3recNByINvMduQ2PQ5vGFVhXPk7tLcOF4tD5S4H0llHnX2G
	 MCJUVjo+Q7PE8bqTOn72ILZOxCLjklFnmHAzcQOgw7f+NPF09N9wuiAIabiMUSiFcY
	 VdyG7yEHA2JTg1alXhebyNyS+JoSvJRGdehwzvyMfZC4u2mdb8liReEnqSrLKVgsD2
	 HBUHDE8C7GuV8HgKqoZY42P/PWEhHDnoXZy177R+jBmEMRTxUj87b+/lzPxhs/ImR/
	 cp9xK1tSlVbIFrwHIgQSxte8MB6bNrA75lHqP12ArPBflHXgl6emZAgcnJ9ujScy3V
	 Y3yWyj8Oi+FVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 303075521F;
	Fri, 18 Dec 2026 10:21:21 +0000 (UTC)
From: Jialin Yang via B4 Relay <devnull+zeshimengxin71453.gmail.com@kernel.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Jialin Yang <zeshimengxin71453@gmail.com>
Subject: [PATCH v2 0/2] media: i2c: ov13b10/ov8856: implement get_selection
 pad op
Date: Fri, 18 Dec 2026 18:21:20 +0800
Message-Id: <20261218-ov13b10-ov8856-get-selection-v2-0-c137ffb247a5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797589280; l=2235;
 i=zeshimengxin71453@gmail.com; s=20261218; h=from:subject:message-id;
 bh=sbzqRnTIYJ7kUjbehMCoYZ5rWx0+08Jlc4mE5VnXCKY=;
 b=o71VtT3VXdwAQ5EQUrDNwx5mPXHwvFu1ZCxnDd0nosaHHNyvLvqt32+vemnNrqeIvY/+eWgYz
 4RWnRm9wVJnDQGCaBfTPdYN7iNrzWTnj1LlLULnX7DOCrWdR0uuCIXV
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
<fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa> (they also apply to
torvalds/linux master at <93204efc930bd7e1d6c4ac323e77b7d1bd856023>).

The corresponding downstream implementation was tested on Xiaomi Mi Pad
5 Pro (xiaomi-elish, SM8250, CSOT panel):
- libcamera 0.7.2 no longer logs "Unable to get rectangle 2/1/0 ...
  Inappropriate ioctl for device" for either sensor and no longer falls
  back to uncalibrated.yaml.
- cam -c1 -p reports OV13B10 PixelArrayActiveAreas=(16,16)/4208x3120;
  cam -c2 -p reports OV8856 active area (8,8)/3280x2464.
- Camera enumeration and PipeWire video capture paths were exercised on
  the device.

Changes in v2:
- Rebased onto media-committers.git next at
  <fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa>, as requested by the media
  CI robot.
- Resent as clean plain-text patches without mail-client line wrapping;
  no functional changes from v1.
- v1:
  https://lore.kernel.org/r/CAJ5MVFJB=-uNBm2gErKXbzoZgoEpFV14bJtzFVdc+F=o8RUSAA@mail.gmail.com/

Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>

Jialin Yang (2):
  media: i2c: ov13b10: implement get_selection pad op
  media: i2c: ov8856: implement get_selection pad op

 drivers/media/i2c/ov13b10.c | 91 ++++++++++++++++++++++++++++++++++++-
 drivers/media/i2c/ov8856.c  | 88 ++++++++++++++++++++++++++++++++++-
 2 files changed, 177 insertions(+), 2 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1



