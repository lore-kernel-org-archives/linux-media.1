Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798568992;
	b=rMchvmmsW4+VMlQceAwbiwskuJIQ648NlffQeesSzRHlAPU9sywt4MGvQ8qGbnM24THR
	 jOAKgIwudtWCFmCo0PXcNJ8UAzyKbECOy8f5blANxNZHlqxYa+k51lZaH5Fix0QspuYl4
	 aisZIu9lOPbP3wF//u58ElW8smn+mg1qICI7eq5lZL7WCjjtAOT22nW6vMd4IyDf1e/ef
	 YPyBlxeXj52vkVAwBkvNUsZBen+0t7gbI0CqOZ83rWEh8jco9dR1VdBTzALjU0U8RDvXd
	 BCDCCXNbYJD2I7e+q7PDMz/PKoBgdoShAD+JVmyKNttuo0P8ms2sKXIZ27K96JZItvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568992;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dbjBoMBZ+RpXzoAlT4H7ifJRY2Afp4E14HIGZeZS+OA=;
	b=Htz3KtnLQ4C6cmuutgPV8AtJFt8t/S4cjyl6VGBPbagu3yvkh7B2FBawz4WHQy09csvh
	 5+TFbybKY7PRiGSP8IVZgglwyzhW1qAqpoaPCHD3O75GehpZmagiz3bBqpXo/AzTJjQxD
	 HG/0Ux4NjA43Zi/ynA/cAVNdl/9p/9AAlDCrcl1uJW63XsElQIztLZm4xKG50ZDOzH3aj
	 6LwTpcq6qYbXqHpTOfet302ZieLsoKaDdKQZ3jl3AqQmJKwFvEI6dycIMGvjwTu0NS1QM
	 fL4rTShf+EN5Qw9TtHGnHmK+ooQ3CbG25b2B2axx2V6zUUL5yG6zObPoBeXtFGtcbbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AN5PUj/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DA1606A6AC;
	Tue, 29 Dec 2026 18:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AN5PUj/Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798568991;
	b=x1Qv6oMfFF9FngVbtzOXwr5WCl5F6aG4g/UaJ0r8fROGYLRL4Emw5j5erIxGJ/xXGmMG
	 I0QR9nSt9wAQWSqMOlZzFhZugveSxkooq/bKXOsGgKfiCgVfaLmhB1ZGq5HaQnAP2dX5i
	 7synQK/hXJDY/hLBrheqiRPN6dRpS3/zwsqWwOQZVdU8o0OXbSVXZeF3IrxI+YbJ8aXCv
	 NhcTtiZ5lWjjvUOS9E07d+KygNsawdncZiFJ/t5Q1j7186ouhAxuJi5/Rg9BbEIk5S3Ke
	 d0jwvK/PxyV7gjBjZWJwIo+vV5aC0L18RyRjYOtVde3SdzSTi8VG1/djhUgFKioYT3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568991;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dbjBoMBZ+RpXzoAlT4H7ifJRY2Afp4E14HIGZeZS+OA=;
	b=kuIBpy17p76dd1/BzIG5xh/Wn9wr1ubGQjmbtxhamsP3RFjN5VKlA/526bRmxlOzLJvL
	 Aix2/VAlhmi4sN0g0jZ7zHfJZg3c9G2t3GsHsfsMV4LCCdRCCZ5t5jjlPdovDGqilZ9zi
	 p9jrCBZyw0jh8gV/lJ5FioSfsmAlliE8HEWE77luKJdkj2mHbynmqt3Vlyf5nm4Ihs5dA
	 ft9DqqyDE1o6KUfdpjucb3yuDYLyyksbjJw8cEfoAvaR/yHPW29n8KeMjcSuvImjOfn/M
	 YZ5aqGwxwx7ZDUSDiQ4CHcIpdNwE8kdJ4MtyqyyUQFA32NFgw4qRV/OuYLQ9Sn42rWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A57601F008B0;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798568991;
	bh=dbjBoMBZ+RpXzoAlT4H7ifJRY2Afp4E14HIGZeZS+OA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AN5PUj/ZNhu3kj4xz99vXn0BhfCxRW+K5f1qCvVBaCVMvCrBoe8QYAeH2T+uI7v+m
	 w1KvO2iY4IZz6heLi5qWmh5L1pJ1TQQ3Er92leuG33k0OS/qhQG1r8ItleE3e0MX+E
	 xzJdPycxmt3ljc2NP76MuzJEsq+b2TJioGAkEew3ya7j+eAeWbkBlZR5OfwBuY+MtN
	 6KSjlVRWeUe3M8nUCzCvEarpNwUskG45d0AEruGdFvzekYiY/ZDHORW3gPjcnRr8AN
	 Qt/ogD807qSFnmcRadhUps+6LYKjM3//9HyPYEWJ1YkCn51nNGQqHeB2CAm5Xn3Yo2
	 yllFj2xjQgo7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FEA95885B;
	Tue, 29 Dec 2026 18:29:50 +0000 (UTC)
From: dingdang66686 via B4 Relay <devnull+dingdang66686.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 02:29:32 +0800
Subject: [PATCH RFC 3/3] media: ipu-bridge: Add the OVTI5678 sensor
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
Message-Id: <20261230-ov5678-v1-3-91feaab34ca3@gmail.com>
References: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
In-Reply-To: <20261230-ov5678-v1-0-91feaab34ca3@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org, Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Quentin Schulz <quentin.schulz@theobroma-systems.com>, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798568987; l=970;
 i=dingdang66686@gmail.com; s=ov5678; h=from:subject:message-id;
 bh=c7P4lC7Y9mYh2vyoMM0ce0TFwdOKo5xZyALTeyiTkHI=;
 b=qXmJL3hKPDauTSlCERY7Cgoywoq2z9A9yRGTXACK9TszIwO/oRK8FG+SmW2o4oJr1RFqEQlN1
 j75wJTid4r4ABLfP1KM5sFXZ5xjTGrqaZaH4pshDCjX29RSAVn7WQuO
X-Developer-Key: i=dingdang66686@gmail.com; a=ed25519;
 pk=EQpZiCg1Nea/9BNwQR6rqssB9v/HaQ7bP4C+vk4NhBQ=
X-Endpoint-Received: by B4 Relay for dingdang66686@gmail.com/ov5678 with
 auth_id=2041
X-Original-From: dingdang66686 <dingdang66686@gmail.com>
Reply-To: dingdang66686@gmail.com
Content-Transfer-Encoding: 7bit

From: dingdang66686 <dingdang66686@gmail.com>

The front camera on the Lenovo Yoga Duet 7 (82MA) is enumerated
as OVTI5678. Supply its 450 MHz link frequency so the bridge can
create the CSI-2 endpoint for the ov5675 driver.

Signed-off-by: dingdang66686 <dingdang66686@gmail.com>
---
 drivers/media/pci/intel/ipu-bridge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 2a38c4b..459e4f5 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -117,6 +117,8 @@ static const struct ipu_sensor_config ipu_supported_sensors[] = {
 	IPU_SENSOR_CONFIG("OVTI2680", 1, 331200000),
 	/* Omnivision OV5675 */
 	IPU_SENSOR_CONFIG("OVTI5675", 1, 450000000),
+	/* Omnivision OV5678 */
+	IPU_SENSOR_CONFIG("OVTI5678", 1, 450000000),
 	/* Omnivision OV5693 */
 	IPU_SENSOR_CONFIG_MATCH_FL("OVTI5693", ipu6_ov5693_ncont_clk,
 				   IPU_BR_FL_CSI2_CLK_NONCONTINUOUS,

-- 
2.98.0


