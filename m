Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762574;
	b=friHWwUBgN8+vOgLZpAK4L0SNqVA4A5TeikzHumuDoB0TPJhweNriUDgDS/PybdPcIEU
	 7YYDvXMNtVDCJuvn8V706icAPV+vNu6FVcchv+aQEtXZ0TBr65gLROnVcKl9kEJKkPDLi
	 LONWN+qv9AWpWU6mHT4rFUDFfS0nltAN08eTX2rx5Xr0Q4q1cTLbQWNv32oQGb9EmvP9E
	 y6uRCqNWSxR/fW/OTS4NV5Fq6Jy3jetRUdYotdQMYvASQs6FCC1kvll32cS4tQR07Ko+p
	 zyHdG/TdN14xez49y5r3BWYaAAoM1XqRVY9VcDDBga+KegGbBffTM2izK+394+Mo1Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
	b=ktF1GeIikG8d5ZAUSKG1G3zuVcXqSnwB2ImW5o4VjKmC8ZfABDm1kl4ysm5dtNlr5Cq9
	 Jsr3cRbnJVIECgg6wCo/QbT35JtpiPSqpeM/OGA2Dx3cDjJ0Mz5bojk9e+u81RTYnGEQV
	 ZZW79NdnWAiHFI3OiDWTqnUgsDKnBODDaAwqhURHQy6akR/vQF+tMZUK/MKszjRXVye+f
	 44s/3yXKKoCdZnvIaoKld8LDCeQCbGqKxIJ9sJjWDTdZScw6DEt6O1GMT6Szfyo9Ncg7C
	 21Ze9HGn1/UeoWrudRTXn2/6ysiMhG6JB/Zqj8ZLtkJS+XNtFL8G+vGUAzE1/PVKnDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2471606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2471606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efce145bdbso5022427f8f.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762572; x=1799367372; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=PRHwQ78xH568BxgAsapc+bI2KSczjesT9o78M4ok2edEx7S6pueq3naCtcdNIwyJx+
         G/pX908Y/mM7HiWSjYMunU05iOseO8YmKkdDe2KNUc0r9d5pH0JI+e2BCUXbE4PEM1Tf
         8LpbKJ7FneG9dKlQecNLXr1UmRP6wIskoAscu676E2+dZfUp/2DF3wnIMCpQcSljhwqh
         oreGFb0KSx7YZWJ84LPPyCi2KBxZN89ROzpRpkO4nyDmp2wscQALEX/MKYBEoXgm/V7u
         MJClr4e7y5KVYgX54jIO4RzEkqJdRst1lCCVgVpFlwpGtU0EuzUP3R/dOiBXMKp/cBNk
         nSNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762572; x=1799367372;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=NBhSTlHjg3Rvi5uERY44RFAXFWgojVj50HvOpBnTOa2G3ZJL6wxZQQDcpRWkehLPT/
         0E9IqmujgIoIdyk5cYK1t7tVYKYEXDl8TqBq76oi97UNVmA8lABm3OGBLHLf4U/BoS1O
         ssGgliSpMhZ2FtwS3KYtGjkOytHBQ+hYs8PBu7rD4Py1SCDpTbbFW08t6+0ZFW0RniXe
         8Kdf3cxkcaORjMoSv/kQB/NzZSRSYyvlYDjwH7nynthGDH4nHRu1om5x0fr3gKWWgztB
         WvwcmfcToHnfxUUXririQNeSpVtElijNmU2GacS5eFNeRy/fo4pH23xbU0p4ju4Y1lKh
         PA5g==
X-Gm-Message-State: AB4q+uFJJxaVCm4SQZm0fQZpBt3PNyn1rWskhp9wEIoD9eahXM9flx2Q
	3DlQojeJdpFK71xMQBcv/Txffbbbtyj+15choYTAvh+HMPeeBEJx8Fno90pIweh1
X-Gm-Gg: AZFdTZewY0dCZ5kw8+Op6lng++umAWDK1I4hVWVDPz1XEPy2aO8ZspNFv0D799G+yCt
	qc6En5h8HFBRo/0sWnZrIF8bbsTQ6/7AsTikj5JJjpy4TYfipjTCLScjXexAL0G4JboRqKjD1FR
	onLfmgc4CLr31UHaEWgCYGfq7RtKnrP4sd4xs1MjS4d8DJ8TWveC5Igv0hj5sAEvpQAoiuD8VA8
	TgXNJA86xX38uQoRu8HCCrof9P+yoriRG0S6kzf2PQybN8/62CbwSS7T56MR8fWzyhEmrymaSwA
	O3uA44gAEek8+A7TtaG99qAmZW7HBqlq/0eTNwBaB7M8e98l9RdRjrFkF6EkFaF4zI2Wg+DTxDJ
	WBOY6GPRpDR/Psbz+JH0knM4rSZWhzKn7MfgcTea3jAnATdbypkTcF+C89n9aO5LcQlAioT8PuE
	4FPGHjqrUxQB63tqAmuudb3G9o42wK9H0zjovmnfMuhGhik2KEdAFpjufgSUDUnlgkLddktefTu
	133/TluhL1wnI6/kd0w4SvVqmYWFxDSrIyH5c7yMQ6NdyZGPa7lXYmvZTQHbpYduU7+Iw4j5jvA
	ph6bA8TrQQbr2kcR9b2yjMN2TL5XBz61I1zhxu0wewXQ3JYniaaPF+DSrg==
X-Received: by 2002:a5d:5d03:0:b0:4f1:5e4f:8af9 with SMTP id ffacd0b85a97d-4f15e4f8f5bmr29855934f8f.29.1798762572346;
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm50837063f8f.2.2026.12.31.16.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:05 +0300
Subject: [PATCH] media: em28xx: don't release a vb2 queue on the radio node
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-em28xx-radio-close-ml-v1-1-3e52388682d1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgEoilVyldxMmoU9SUjJaAe
 Pem7fIt/j9AOQsr3JoDMr9FJa0V5tIATWEdGSVWg22tN9a1yIu9loI5RElIc1LGZUZniFz07Kk
 LUNtX5kHK73t//K17/2TavjM4zw8Iwze6eQAAAA==
X-Change-ID: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762571; l=1766;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=3ffbxwvVQ7xhY2xaAMGvHW33JCKzCfBsBuhmbF02ScI=;
 b=P23XB1Y+yoc2d1MtZZOCQRrfYBbmf6SL4D+UO6erKT9PjVloHWHlc6px87iyZTKjJsm4ldEcB
 z0rVkeq6YgACPMADyohJQ62l1DV9iUPQB/yLE2/wDmmS2e12UQsCN9s
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

em28xx_v4l2_close() is also the release handler of the radio device,
which has no vb2 queue. It calls _vb2_fop_release() with
vdev->queue->lock, so closing /dev/radioN on a board with an em28xx
radio dereferences a NULL queue while holding dev->lock. Older versions
crashed in the same way inside vb2_fop_release().

Only release the vb2 queue when the node has one.

Fixes: d3829fadc461 ("[media] em28xx: convert to videobuf2")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Affects the two boards with an em28xx radio (Leadtek Winfast USB II
Deluxe, Kaiomy TVnPC U2). No reproducer was run and I have no such
hardware. Based on current mainline, since commit 4329ab4c2f30 changed
the surrounding lines. Build-tested with LLVM=1 W=1 and
VIDEO_EM28XX_V4L2=m.
---
 drivers/media/usb/em28xx/em28xx-video.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index 4537e42b30..6298cc210a 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -2515,7 +2515,11 @@ static int em28xx_v4l2_close(struct file *filp)
 
 	mutex_lock(&dev->lock);
 	last_user = v4l2_fh_is_singular_file(filp);
-	_vb2_fop_release(filp, vdev->queue->lock);
+	/* The radio node has no vb2 queue */
+	if (vdev->queue)
+		_vb2_fop_release(filp, vdev->queue->lock);
+	else
+		v4l2_fh_release(filp);
 
 	if (last_user) {
 		struct usb_device *udev;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

