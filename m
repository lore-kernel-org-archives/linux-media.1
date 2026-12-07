Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646700;
	b=FAtc1jiI10sBL/nKpHu5UB+XMPWZAXBzne5RZKBXre1Ru4LCd7i7Yc+0nCDzSmTJb0lA
	 i69ntyhWS9K7DyZBIRvWanw8xje/qdUhPkamAiooddJp4DmMlqR9NYA8HeQjZPgEfF9oU
	 MJeQ1e/mJ0TlqNbzL0Pelx/F5ZamBvCG6UmX9gBOKgtn48fQdCEpxunM7a7QbACx5iEwJ
	 ozAnrsodPZ37Cr2/uJIDUKz32E92aJwH2zzoeqeKXjkypkpjU1NipV50R/Hu1LGkDtIbS
	 G+GZ9jgApnj5DT4AFePqItDcBnHQkjovTpp/fd0q0Bp8GzxlJ0C95IJfpKQnVod4nSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646700;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A8HoyDUWhMqke1BQIKoqknLw+0HiZMjh3skzh9At+ig=;
	b=2eWKXAYEzSY2YCIGdrPr+AVwVqn2wr8F9KtyoqNyhu92mEC9QZZPS9wJYFbeFPuycPTj
	 Hy9xKMnuB+hKp0UmopFIIX7gVyy+OuaVQXVrLfhnalpB0N0DnFrZnzY5ZEG1tYtjkh+o8
	 YCya0H/oY6iRiybqCCkjIet2kOtuBVa4C715YTGI/zu2bAcLNm8rflYXSg++pjGvpZiac
	 rSX62ILQumIHyQBWLAF3PaAJFL+tde04xx+Xc/LCKbPz2qJuY7WdOTgryHCRG3TVo3Z0d
	 o1T+NyesMedWkU9axGc/TQxzKQ9M/fac3casar6TQhGjxe0jHcazDMUMHiNzla1OWUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZXRFnPV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7F0606A31D;
	Mon,  7 Dec 2026 12:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZXRFnPV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646700;
	b=JL4HMOBz4KsTd6BU2zAX8Qr+5mY1mIQ8t+WCl/61MB3F5qzD8lwVsOZFrzhPwEmgwrue
	 GaEVuuCiQg3x3nP89HpC8Uo+Jmi28R9k0VkcrjEC8ovoX8rSrF9FJmgQ7/BYO+SzodpvJ
	 Ddz3gFsp8HCcBCa6cJORrGiR0WN0M989Biz2fGfOY90iyDu8qp9yZXYSjhUKXNiPaDB78
	 mcOOFh9Sbi3M7f4U63FunqwIQ93O33H7T4x/VInpfE7QTQOd4cdLbQv5eazvq0iJ5otFO
	 Zp4PIxDmrVNXtMvF/xuQk8tm59ligfcOcYoV6lhoXN7NdxwKlwgeYikH0oTrmP1nkFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646700;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A8HoyDUWhMqke1BQIKoqknLw+0HiZMjh3skzh9At+ig=;
	b=shX1lUz10PMr6Pbh+N8/FRnar/y23EtGuxTBZ/ysY/Ooe4x6Jw2B9n7Z39JR5rumTd/U
	 A8994v+85p6dfPEJ9x0azejW6pAeTQbTCWrLzRYWaHFqXtPYnQqbUPeD001YyFxMtxI7v
	 hjhtpD0vAn86uGpICORMG1ekqKop5T7lFM1mJlexzjMdlPRwChjbFF4miQESLXnYYSaUe
	 I+WTb4y7HpwNTUw27ePAvEe5tVQ9D6Bi0PmNZVuKcDwJeKi8gsmsqnJyu0BP/hzE2QNVt
	 EA4qsMfgTUqBBQt7OmENn4eBRpZom1Pwmyp5wka8BUEkPEzW18Mvpco+WzLjo2nuHfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 168A91F0093B;
	Mon,  7 Dec 2026 12:31:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646700;
	bh=A8HoyDUWhMqke1BQIKoqknLw+0HiZMjh3skzh9At+ig=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZZXRFnPVeOJS9FnYD/HAxhjaVDKQZDfY5x3OJqATUOk0PWzx3xCth79oOZyvT3tpy
	 asRDyrPBxLNPRM3fkUEzIVuezUQObp7liAT6zE23fvtMUKwo/vmG7nX0msIIcLqUYQ
	 RKeBY21Mr9EQbcY7MX9v4jWcPeeISBoI4REk50hPDfPh0uM/GPR2I+m69d3u94/C3q
	 8W0gPmxE65br6pjl6weury7rPnKgsMKGE/EfnakHf2q0tyKbSgKo76ZT4amCMRFwSe
	 tHKiEScufupGwDEpsZwwDvi/ZsZjRyzntBadpDua8VAHf4OitqicTWzFK4TOIJ0O3d
	 8gsM7RiGisijw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BC5750BE4;
	Mon,  7 Dec 2026 12:31:39 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:31:38 +0100
Subject: [PATCH v2] media: i2c: ov13858: clamp minimum analogue and digital
 gain to 1x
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
Message-Id: <20261207-ov13858-min-gain-v2-1-ca4c3bf897f2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQrCMBCEX6Xs2Ug26U/05HtIDzFu2xXbSFKDU
 vrupnr3MvDBzDcLRApMEY7FAoESR/ZTBrUrwA126knwNTMoqWpUshE+oTaVESNPorc5yDit0Za
 lRAN59gjU8eurPLc/js/Ljdy8ebbGwHH24f39TLj1/ugTChQHRZWsddeYsj71o+X73vkR2nVdP
 7tXxuzCAAAA
X-Change-ID: 20261207-ov13858-min-gain-e8c331a44018
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Sergey Lebedev <lsa.uz@pm.me>, 
 George Neacsu <geocausa@gmail.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646698; l=2092;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=QwEa7MLt+cHAAOGRuwtsv4FTSqAeHbhF9+uclkUue20=;
 b=LZbGqDgOaQeWeQHzc6iIPTgunircSLOLbriIITUHUUl8jDUhVusOmHrnc5vpSD5rbRNN7JNwt
 52iuGDi1nZlASti22AKRtWAkKhJ1tJjzM+X6wNJcRhMmI05YvBGDazJ
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com
Content-Transfer-Encoding: 7bit

From: Robert Ijtsma <robertijtsma@gmail.com>

OV13858_ANA_GAIN_MIN and OV13858_DGTL_GAIN_MIN are both set to 0, even
though unity gain (1.0x) on the OV13858 is 0x80 (128, Q7 fixed-point in
register 0x3508) for analogue gain and 1024 (0x400, Q10 fixed-point in
MWB registers 0x5100/0x5102/0x5104) for digital gain.

When an auto-exposure / auto-gain loop such as libcamera's SoftISP AGC
queries V4L2_CID_ANALOGUE_GAIN or V4L2_CID_DIGITAL_GAIN minimum and
drives gain toward 0 in bright scenes, the sensor outputs black frames.

Clamp OV13858_ANA_GAIN_MIN to 0x80 and OV13858_DGTL_GAIN_MIN to 1024,
matching ov13b10 and ov08x40. Verified on a Microsoft Surface Pro X SQ2
(SC8180X).

Fixes: 5fcf092e0c9f ("[media] ov13858: add support for OV13858 sensor")
Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v2:
- Rebase onto media-committers/next (Sergey Lebedev).
- Link to v1: https://patch.msgid.link/20261207-ov13858-min-gain-v1-1-92e5063f7846@gmail.com
---
 drivers/media/i2c/ov13858.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov13858.c b/drivers/media/i2c/ov13858.c
index c084a95333d6..56a2331bfd29 100644
--- a/drivers/media/i2c/ov13858.c
+++ b/drivers/media/i2c/ov13858.c
@@ -65,7 +65,7 @@
 
 /* Analog gain control */
 #define OV13858_REG_ANALOG_GAIN		0x3508
-#define OV13858_ANA_GAIN_MIN		0
+#define OV13858_ANA_GAIN_MIN		0x80
 #define OV13858_ANA_GAIN_MAX		0x07c0
 #define OV13858_ANA_GAIN_STEP		1
 #define OV13858_ANA_GAIN_DEFAULT	0x80
@@ -74,7 +74,7 @@
 #define OV13858_REG_B_MWB_GAIN		0x5100
 #define OV13858_REG_G_MWB_GAIN		0x5102
 #define OV13858_REG_R_MWB_GAIN		0x5104
-#define OV13858_DGTL_GAIN_MIN		0
+#define OV13858_DGTL_GAIN_MIN		1024	/* Min = 1 X */
 #define OV13858_DGTL_GAIN_MAX		16384	/* Max = 16 X */
 #define OV13858_DGTL_GAIN_DEFAULT	1024	/* Default gain = 1 X */
 #define OV13858_DGTL_GAIN_STEP		1	/* Each step = 1/1024 */

---
base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
change-id: 20261207-ov13858-min-gain-e8c331a44018

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


