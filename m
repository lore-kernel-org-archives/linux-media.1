Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413736;
	b=T5DdW6QdbsH86JD0F8WQywMuttls9s7x1z8jfNZpJfosnHFTzdqdqT00s3i5QjjpoHeQ
	 F5ys1yxMD+kB8BP/ziFWaMcO9QGlA31Gw0o6X3yTs/h6VPZM+EaaliMPsjRyFZErdBCnb
	 M0Rb4EU65wkL5GD9NWv8xHwBy0NoouCjdUPrBWCskyW09gyR3wqre8YsCk4bjBo7imfwx
	 Z9G+kyvl4D36WNNSP/bXuWrAr80KTVYQwCkHykEbtOO481X16bYs+9W6iVTtXP6goQE/o
	 TJTf5HET+7fGLgTojcN7VuffPH+E0RA1rshzD9kKHJcfdaBCOjf2jGeFotbstHZtDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BIuRe6u0Ij79iH6o1u8aaLwC44ElMZId1Ip7bH6z/LQ=;
	b=c6cf3a1wt5RL2LFA0dWT7+nV09ZrpnoWpHXdeM1WS/hHJcBupZAHeY+Y/JQOMznSuf0u
	 KHz8LYjL/59/c5L7BJXv0xSRqhOpL1AVp7SrjnOI5AS4TIug0PEf4VF2k1jzVxGH4EaWO
	 lRXJUjExfG78lgIyZyMlDVMHoLpmuy6VHw5tEgZHxRfLkAXdNV1wsLB7CQqYv/B0hYZKZ
	 mIgX2TpoolX/PR2otD3Rmdlr0rz7dnnP6NhzPN2t8Q3Pc+RlD4khJqb8e04lZGDq312TD
	 CvZHPlAQhimCVCd9mKPVPjivEvb8MFJqHMmSArrMmntNNYuFAOyMnrlNQRP8DiBJkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ent4yN2B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589C0606A329
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ent4yN2B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A6C1F01565;
	Wed, 16 Dec 2026 09:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413735;
	bh=BIuRe6u0Ij79iH6o1u8aaLwC44ElMZId1Ip7bH6z/LQ=;
	h=From:To:Cc:Subject:Date;
	b=Ent4yN2Bw/ZbPvzvDh/9f8cDT+WYRCX32qq19olWUwszTKm5eAjvZEq71q/99i9HU
	 vUpk0lDu/l0b8yyeYuJBGg0NzUB1nB/DUdRosws5jFQq6voR5rlYApupzVR24Tgirp
	 ENbUJqOt3uBPN13/t+Aw8EjmTJbSYrQuKAiQcgCVWc48ZMeN5pESQQQEz1Awf4p1H2
	 0985/LDVmySY1X0F5MyZLqDkYAl3LSbJ4RvaVuUljZqQtyWAWC1EsbGoC3pPoHCR/B
	 P+SO9F7iz8Ub78ZyhKAuplSbQB+NFyiQ+Wg3JSayoLneKbPNIp9YmXtKOY1RqyPRt2
	 eIonFArDDDLGw==
From: Geert Uytterhoeven <geert@kernel.org>
To: Cosmin Tanislav <demonsingur@gmail.com>,
	Dumitru Ceclan <dumitru.ceclan@analog.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>
Subject: [PATCH resend] media: i2c: Make VIDEO_MAXIM_SERDES invisible
Date: Wed, 16 Dec 2026 10:35:32 +0100
Message-ID: <1efb17019cd9929b4bd080004e5db248e0773dcb.1797413490.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geert Uytterhoeven <geert+renesas@glider.be>

The Maxim GMSL2/3 Serializer and Deserializer framework is used by
several Maxim GMSL2/3 serializers and deserializer drivers.  All users
already select VIDEO_MAXIM_SERDES, so there is no need to make
VIDEO_MAXIM_SERDES visible, unless for compile-testing.

Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
---
 drivers/media/i2c/maxim-serdes/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/maxim-serdes/Kconfig b/drivers/media/i2c/maxim-serdes/Kconfig
index d0c70d6786997200..24a9e1d0dd5f60e0 100644
--- a/drivers/media/i2c/maxim-serdes/Kconfig
+++ b/drivers/media/i2c/maxim-serdes/Kconfig
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 
 config VIDEO_MAXIM_SERDES
-	tristate "Maxim GMSL2/3 Serializer and Deserializer support"
+	tristate "Maxim GMSL2/3 Serializer and Deserializer support" if COMPILE_TEST
 	depends on VIDEO_DEV
 	depends on I2C
 	select I2C_ATR
-- 
2.43.0

