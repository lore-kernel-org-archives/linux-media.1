Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428873;
	b=LgGyenrpKazzsFWWdO+sbkNwdeoGr5tM4qeOu1V55NBvx/vqRM096QVB4mi0ZRs0axcT
	 ZPyE3EITS2erQr8xNqxi49cTmqSEYowJ9jye3kx4bKh10lm+wou4ZhaTvLlmQ0NF2D/7w
	 JVISkDuRppTvvvaR2sHrsKY9tjaoKEzKSX6id98rYxvDpQBQCQucKidMlkQcrblsU+KeN
	 BRBijliZzJWo/U5ZgfXRryXqEoFGTny/5Av0BgEeKTtCon9OBOOs1YERlycVNJj4Dmr4x
	 yH7CdazBubNAgOJ57OmN7cl2VnY0vA87/RqbRS9XgKLcAVx50kx7xJ8JvEUGdelsZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428873;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3XoYdviDWzWdpBmTvM/Zy779qljCZm1AGT9bHIKbLJ0=;
	b=PAjTXtyXjmtl9ggIVVrzi2G27fKuzWRrpIRP6aC3fVnj9fhpud9GqvZGgPTVTb1FiUC3
	 nS3uR6GrYMvzj+s02w/skL6z11XHHpjVymCTxmrT1CXwPsH8f/TUf5GYJbXZak5RXBmSH
	 rsGHyHZOVN3VntVDem+wX8PEQgj7BAIYuJC8BImIk8HtXUNkMur6nviF1E+OlPjte1Xp6
	 uOZyxBeCSS+Y91y79cWfT6EG8Du7jwunNgtaIlkFX7veevKT2n4lCATbEcf0EdduhCjom
	 E/MU5t+TWF9qVzBSzY/jhJkYFL1k/k8IIiqRS3Wy5iHrb39SE2I8u/e8hWcHI+U3dlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ueypjkjrjzavleogg6ajw4yaj4.protonmail2 header.b=I5EkZEav;
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CA0606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ueypjkjrjzavleogg6ajw4yaj4.protonmail2 header.b=I5EkZEav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ueypjkjrjzavleogg6ajw4yaj4.protonmail2; t=1797428869;
	x=1797688069; bh=3XoYdviDWzWdpBmTvM/Zy779qljCZm1AGT9bHIKbLJ0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=I5EkZEavgld152RwXS4XIR5KCVW4drszd5iBeauWA6jUOx3Td6bNz4N2WA5+skLP8
	 jt08RU1ZIoAknso1pkizUsYH4hqgXQHgw5hprHgZlpw8tJXGDVBe+KqIXnGlXYLxXW
	 Gyirsu3rQSp0W93NjtUglKsLq5jqgPq/bCu+PEZHSd39kC8EMkPL3l4JJUc+3s8hH3
	 UvlFgtg7QsB+hTrMPgCq2oI0odzSL9oZnZ/4IHZInpaMpSFrjD8kqJiBewXDgMBBKX
	 PyozmD/LN8N9zbX3dRh8HDLG3bWbKPQ+EoWyvUBHROPdB8WbLS4xNt1b/afL0Q8x4P
	 m8Jr+uwcD2ZTg==
Date: Wed, 16 Dec 2026 13:47:45 +0000
To: Mauro Carvalho Chehab <mchehab@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Hans Verkuil <hverkuil@kernel.org>, =?utf-8?Q?Richard_R=C3=B6jfors?= <richard.rojfors@pelagicore.com>
Subject: [PATCH] media: radio-timb: release I2C adapter after creating subdevices
Message-ID: <BEbavEeAZLbIWUOhWg-shwNEwQB413YmG0-wPtN8ZJcs85dQv265TxRCp0B0EZcOm5lVALqtiA_gx26CVwKIt3prFN35iyX0ASSvFm3kFhQ=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 54e3458a1463d330319ab42e02be5e9f4b70c940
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
Content-Transfer-Encoding: quoted-printable

Each i2c_get_adapter() call in timbradio_probe() takes a device and
module reference, but the driver never puts either of its two
references. They remain held on both successful registration and
probe failure.

Get the adapter once, use it for both subdevice requests, and release
it after those requests. Return an error if the adapter is absent
instead of passing NULL to the I2C client creation code. A KUnit
reproducer with an adapter and unbound tuner/DSP clients observes two
extra adapter references before this change and none afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: d44d1f3bfaef ("V4L/DVB: radio: Add radio-timb")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/media/radio/radio-timb.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/radio/radio-timb.c b/drivers/media/radio/radio-t=
imb.c
index 534bb40bbe41b538ba722239b4def100bf8c43f7..43d181ad41fcd6c4d1807d1343c=
87a3f6b36f406 100644
--- a/drivers/media/radio/radio-timb.c
+++ b/drivers/media/radio/radio-timb.c
@@ -87,6 +87,7 @@ static const struct v4l2_file_operations timbradio_fops =
=3D {
 static int timbradio_probe(struct platform_device *pdev)
 {
 =09struct timb_radio_platform_data *pdata =3D pdev->dev.platform_data;
+=09struct i2c_adapter *adapter;
 =09struct timbradio *tr;
 =09int err;
=20
@@ -121,10 +122,17 @@ static int timbradio_probe(struct platform_device *pd=
ev)
=20
 =09tr->video_dev.v4l2_dev =3D &tr->v4l2_dev;
=20
+=09adapter =3D i2c_get_adapter(pdata->i2c_adapter);
+=09if (!adapter) {
+=09=09err =3D -ENODEV;
+=09=09goto err_video_req;
+=09}
+
 =09tr->sd_tuner =3D v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-=09=09i2c_get_adapter(pdata->i2c_adapter), pdata->tuner, NULL);
+=09=09adapter, pdata->tuner, NULL);
 =09tr->sd_dsp =3D v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-=09=09i2c_get_adapter(pdata->i2c_adapter), pdata->dsp, NULL);
+=09=09adapter, pdata->dsp, NULL);
+=09i2c_put_adapter(adapter);
 =09if (tr->sd_tuner =3D=3D NULL || tr->sd_dsp =3D=3D NULL) {
 =09=09err =3D -ENODEV;
 =09=09goto err_video_req;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


