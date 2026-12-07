Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655670;
	b=u9BnlTBQDplbVBjKHyWUaAHU7B3s+YdegWoeggmQFIMjRaROKCrfvYwkckuiPxlHlETA
	 Vx0b3HFXgUKZjWipC7TdJ+YIEL6HhDvPuvGj9ks5T9cA0YqvsJFxXNzbW4Uf8p6irg3S8
	 e5GnmaGJReR+XdcLsnSQesz2DsZbtZ09XyaaRqYcUhO4ORmT9+MdEYXoLO6CpCCyY9gFM
	 9t9lTr/0Rbmgt41HjkBxW8IO8icHCV6/Z+aQJoBZB9fAzlHz6rW4QeSjDL0pgProZ1TPH
	 iTVh0NZ7mWwI9Xpte40lovUXdNYesZSeZNeFX/igB9Bzt2/0w86cNz7puRoRoZKwAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
	b=je/Wc6UUK/uVnjpLpxXTyx+PlA4zS+Q8NKQUVdiiZ++lJ68oge/W5RqFrLzSx9AiCv6o
	 KdN1ymHHzQ9qRW7SSjPXwl2oFSlZKmLiUXmgHUPRzUZET7gr2NGj6DLVsXpbo+LohFl+U
	 GJFydYhIMXoKCOacZbfz4h0WG7fHJIQDdxAGVuNDnqK5HEKikMFGmGQqp19aEuQE4Z9IW
	 nRWwCyJ7SPMHT6edb+4ddL6r6arOtd2urMpZFoRUq+DRiPyiEYu/vuKqP4JZulPFAW2zw
	 AADaI1EcqlEF4P1r+uhl3G0yClr/rBavtEqiMA0e4A9QTzLtv5k6B37gM87PmYyXd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YjhQ/iak";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2092B606A69A
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 15:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2092B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YjhQ/iak
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03eeda984so19612475ad.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 07:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655668; x=1797260468; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
        b=YjhQ/iakXpbbKr0UE7okuO876FeWFWf8aCCXPi/C+1b/Nxp8INzu/8yWbE1lVD/eBL
         sk+W+tCjlHcoU93YvQgKVRACQGIyVBeLCHAznmulACoZ7XD62mtCE33MD3ZayQaNBveM
         45M5qN4PgUSj6ybkx7Y0XQV7stjAmEsWhp/tzCZvzUDeDLZBs2YfFK9XXHQh/fiIiDZa
         AJytNUQdz2mbjwdtWtgXy+Kq7Ewj0VvLBquIOo4qq/SI013vj3wkgXyOPJWKGB+eWFis
         wU3PbCciUtRq175AvWxatfJSJ4YEkENTshLRj0rrcqZCJqBnkB1Be6/MqcIRCwFsCqFD
         qiJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655668; x=1797260468;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wVmQJz2WJnFgWgt+hYz09QdLUUoYsqpB8i/bhqH4Qo=;
        b=xuhcP3Rbaw6KK+QXYTOOumVETU/kccJqAHLD9mSP5GCencA69aTq9RjwIJrelRTzxM
         irZqrQp2CIjNYDRVdYFgrCuA4qPfKJ346jpfHjSEd9XeNo5XTC2SIheWnNdOBnRYAfTk
         V3QzVYaxAZ/hMg1mvNraB+JZHmBPMIxrtFi5n7lVQpin+73Yp8pdUdATTgXcejuvGtMs
         JS2RoIqN5C9fQqBk5mP8/Bin6Unr2EXw8zG+Q5BGmbZjKOPN6VIGhePVZphVfhc3RvXB
         EloGNGOwNYZnwy3b3oPmE4+L7fGkBQO7/gM8w1c54/osmqvi1BlJZNnorazylDfgw6M7
         7pjw==
X-Forwarded-Encrypted: i=1; AL+hErFeD0wgRXfShpSNnkKvVheMazweF9ipkdJzbXgqPZx9AUmXmozJH+DcY/dNXQ31eVO1xvmO/TcP8aLl+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFjPxV6TpqKH0Q1hWZyTjq44eOPRlb0zokWsfkwaVHEa072cUhM
	Pq0VsCRskbyim+MVsbwuX3mH2m3b2/9n/J2/V0QSNpEtCMkK4jepNXz7
X-Gm-Gg: AZFdTZfxANySJMEYoShXzUARI4phB0mkSVQc7KOYuZUu7U/aZzImjEhiRKbVQivNwtm
	d4y2gQ6/3vue9fci0dg2mkAtt9UFAgmjMv53L5aIrj0GRk4PdIhgxIV/BoXKRr/LF/flc7WD7Xo
	NwLZoM9YNTt9Vrz+/7Dsy95WGTlynbxkKpbphvMkKocG2EgjQ02x7qePuqyKZkDte66uj08pW3x
	UcAWN4aKREmQG641tf90MINVTSuwIvwo1KDLxXvnds31AbMw0/Xw5/x+EdPecOiow2UHXQA9/Xv
	PJdwuTJxJ9g06odv0lcUfj0tM6WrORtBEORGckvdP98drtugXvMrh52417wHC5dtd+mjJWi8myK
	HPjg0W/asBgPw4IJcW2GXnDRsxsQY1vkkISRlvHIn4o8VaiHrgPDYDlkYvl19fiBx+bMeVl8EtD
	XOYv7upVXWWKXgoYvcWIbSn4txk4l7XSyX0Ii/LYF1smHmzyAXPyqxdm3nvKYSSxMoJmU9ptS9C
	xmaAhW7e2m0Dt5FnonAp2hr1qUUz02KIS15ZYEjxCIrRc++hpdcdH2jSdhHefzXy0JDiVeAmKci
	gBzSHZOxvu1cb4GrsEadU0oN0yBMGYRchDVSyAnPI+sdXy49t79YsSJmgoNDXMqCipbFXrZI+4j
	3P1VjZsA3rl5QDU66f07XHZkaezed+8Bv2HpOUGM=
X-Received: by 2002:a17:902:da90:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f1ba17776bmr102290175ad.28.1796655667837;
        Mon, 07 Dec 2026 07:01:07 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm51591895ad.64.2026.12.07.07.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:01:07 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: [PATCH v2] media: ov2740: release OTP buffer after NVMEM removal
Date: Mon, 07 Dec 2026 15:01:05 +0000
Message-ID: <179665566584.123156.10892102589945106137@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: yusuhao <2025461029@korea.edu>

The OTP buffer is allocated with kzalloc() the first time the OTP data
is loaded, either from an NVMEM read or when streaming starts, and is
then kept as a cache.  The containing nvm_data structure is managed by
devres, but nothing frees the buffer, so it leaks when the sensor is
removed.

Register a devres action before registering the NVMEM device.  Devres
releases actions in reverse order, so the NVMEM device is unregistered
before the cached buffer is freed.

An AI assistant found this leak and drafted the fix.  I reviewed the
change before sending it.  It is compile-tested only (W=1,
checkpatch --strict); it has not been tested on hardware.

Fixes: 798f1a6b0efc ("media: ov2740: only do OTP data read on demand from user")
Cc: stable@vger.kernel.org
Signed-off-by: yusuhao <2025461029@korea.edu>
---
v2:
- Correct the changelog: the OTP data is also loaded when streaming
  starts, not only on the first NVMEM read.
- State that the patch was reviewed and is compile-tested only.

v1: https://lore.kernel.org/all/179646974929.118577.2587417512317364517@gmail.com/

 drivers/media/i2c/ov2740.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 31513d1524a3..f0e984cfd68a 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -936,6 +936,13 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	return ret;
 }
 
+static void ov2740_free_otp_buffer(void *data)
+{
+	struct nvm_data *nvm = data;
+
+	kfree(nvm->nvm_buffer);
+}
+
 static int ov2740_start_streaming(struct ov2740 *ov2740)
 {
 	const struct ov2740_reg_list *reg_list;
@@ -1254,6 +1261,7 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	struct nvm_data *nvm;
 	struct regmap *regmap;
 	struct device *dev = ov2740->dev;
+	int ret;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
 		.dev = dev,
@@ -1279,6 +1287,10 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	nvm->regmap = regmap;
 	nvmem_config.priv = nvm;
 
+	ret = devm_add_action_or_reset(dev, ov2740_free_otp_buffer, nvm);
+	if (ret)
+		return ret;
+
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
 	if (IS_ERR(nvm->nvmem))
 		return PTR_ERR(nvm->nvmem);
