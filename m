Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373802;
	b=yOg2w9VlNdDSdOUpiwiv72FV+LdIk57UdYcRsrv9hzEnzqYiAK/cnyygVklTDzvMqmgM
	 iHotqYyPagE9Wihu1YnMeIunObw4CMk6UIkwm2N/PZC++DF3ZHWvtwbaJRpPt+QwOaGsj
	 2AMNpyxuimYNNQQveZHew5Z+lpCT1PHhcHvDOcf9eTRrYhOkjcV/qbNSs9fb9n2nawunb
	 ktM0vloQbkJPPvDwLALzXq2n7A1OzY1vbOp0M1LY7bYFaWx6mIMSQCuLvsJQ+qmBvheaU
	 HBynMi6vQH7Zyq1ST5IsKEGnJ9+OYI7Xs/NJ7S3t9xtjSYi34K4/Wxez5F0B20Rl0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ib9bx/xWw9ErBthc7LTbb1PJnoey+HfonKn72zGZo4w=;
	b=PozyrQQ5C/ilqjOf92jA9I0DHIK7jO5SnMifov75vgm+aERudp9QEwme9v1cdJeNsGz/
	 iR1idhKGYgAdsWdOG+Q7ZDZaa716bmF2Up9KTb3OQEpnhmGFFRBn3KRTYdJiUR7eAdsfX
	 bmuLaEOxxxW+VVAIIH3yBwd0dvNEtcXcOC2XPZa5p0iFXUpKHuBMEDWVolA/YLvLpLjl7
	 +kSs8dRFGaHnxvsag96t1cLT7qir2QDwwm2wn29T035YU13OGRJeHtJ7oClTwyNZm0W3F
	 UFqrkvZefct9ql6JHe7xiN87FLYoTB7jdUpV8pi+xDp5YS4b8oLAY7L3aMIQVd7NMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoBJH+Fl;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3BE606A680
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE3BE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoBJH+Fl
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f11330e550so4564685ad.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373801; x=1796978601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib9bx/xWw9ErBthc7LTbb1PJnoey+HfonKn72zGZo4w=;
        b=RoBJH+FlOSavG6ZuBIc13g0/xKBNoRvrIHkKbUJ7VOfX62G6PRhGZhlQr7uwEjQJe+
         WfAo4Ph2SnRqnFZWVoSF6ek7y0i4Efxewh6gUt7NMZjFj6eLwNWNcwmRNfVupyqOMVcm
         2uicVUwQVq6ddUW5xigL3lmJY+FJYg691woxGFbVT6D2X52ieVQpy9rY1wyeeVzTKZdr
         mINX/6YbgpwLo0MsZiaZ+Wmih1w+NbBh0l8Gu4ibfZCagdwix1W68tAEfvW2VeybPVWc
         v0ByKR+E+ImKwmY6ZS+KL2N+iVWsKig5tc+n4FBP6TjL3Bobn2n0Gk4opwkixsBMCHIA
         3uqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373801; x=1796978601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib9bx/xWw9ErBthc7LTbb1PJnoey+HfonKn72zGZo4w=;
        b=VBqKV9BQ3rfTUoJyEtJOYaMMd/RowGoiHzvVJ9YD3I5xitJsS7v3lvuao4sx24jZXO
         mNsHDyIUXUSGkk/ymIiBuo6LNQx4nKs7LSvZXKmO5tIQkwLyftiqIBfJ8bjBiF2PErZI
         bmNaNWFJv3+ePSr7G2CZI3K7rHBZ+//N/cVv4J9WeDEk16tUYOMCmtJIHZeTLI2V/WzS
         eU1fMQhf8zgMOiecqQauLEGvAwpUtR+NG+ljSFw+OMbONCKHJinnjmInO0iBwbpuwpeF
         0FZO7wUonIFJ8gzpnRy3Sk8kG+S/B2ibnCjE2F0cudzqftC6djydFBeybWnqY+dOB3+T
         A97w==
X-Forwarded-Encrypted: i=1; AL+hErGAQLZXHWgwS2GaVSGUu/dv7PrP8WH9J79U9FRztqBJZwRSt/ItA2H+El8Hi6GW3E91ceHv+4RLIJDp/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GGeLLt/J83rVrIX3P7kTtiLCrntOmcEV7cCeVPoz+5f+mkIKk
	qRpoFw6u9Y1fezMk3xxDAodg0Yml4Fa5m5SmObH/tbCw7Xmtjh5xGMHG
X-Gm-Gg: AZFdTZcrRm3ZhN7LLoZT01VDC/9lR/yJnNa/7eS72DD+SfnVWZ2NJYBxyWpBqlPD4un
	ZhDySoZo06l9DCpZjiCIwU9h0hhoSAA+fg4NO3Cg0/O2FRmymGgjLuJHUd4l7kae8e8UgofP+Gp
	/Ukk7UXlgDkpinJuo9y2yI22Nydgtwqp2FCg0JaUXVHXjDo34zLmrQ9IEb7vKUVItalA/Iudada
	jTzs5LK478KUgfEHLxdJtBsKOkbqG/X+IejLWbv5gi7kdJ3wqJVT3dxewNxlnAp3NtY3Zn/rKCQ
	TQPgLHQK+cHs6Bbv5Xcy89BVznBX+a1uVuSNIwet5dGsYL7aSeu6fTQMMqP27UkGpjwC0l4+0Fm
	ROf7qX+g1JgQRZQKutXrnOlskxI6ZM5SwZ80w+u7Cno7+jdQP2s9r7b+54g1Y2V5vfUa5FyZJM3
	yxs+JC2e4t7AKinEONbQwn8sfryw/L/azyJVSBNxB5MX4CBTdY/fS8U18uLhJahc/bKYOjq9FFD
	fPa8OV/ly++O6EVXU18t50I4oRZdnAaN6elWpJCADb37oWiK+n+hJyCGm94oasBBw0joxGkJsr/
	er1ez/qyBa/oUJHCh5X2JG5mjIZG6QdYIpnvarQiM8S0WKyv2C4mEQ==
X-Received: by 2002:a17:903:2f8f:b0:2df:35f1:8771 with SMTP id d9443c01a7336-2f1ba224d17mr12992675ad.54.1796373800999;
        Fri, 04 Dec 2026 00:43:20 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c19sm7834905ad.69.2026.12.04.00.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:20 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 2/3] media: saa7164: check the register access length from the firmware
Date: Fri,  4 Dec 2026 16:43:11 +0800
Message-Id: <20261204084312.3053621-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
References: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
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

saa7164_api_i2c_read(), saa7164_api_i2c_write() and
saa7164_api_set_dif() ask the firmware for the length of a register
access with GET_LEN. They then send and receive that many bytes in the
256-byte stack buffer buf. A length above 256 makes saa7164_cmd_set()
read past buf, and a reply of that length is written past it.

Return -EIO when the length does not fit in buf.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 443c1228d505 ("V4L/DVB (12923): SAA7164: Add support for the NXP SAA7164 silicon")
Fixes: 7615e434aefd ("[media] saa7164: add various encoder message functions")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/pci/saa7164/saa7164-api.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/pci/saa7164/saa7164-api.c b/drivers/media/pci/saa7164/saa7164-api.c
index 965d285a9240..6eef1e98b4e6 100644
--- a/drivers/media/pci/saa7164/saa7164-api.c
+++ b/drivers/media/pci/saa7164/saa7164-api.c
@@ -650,6 +650,8 @@ static int saa7164_api_set_dif(struct saa7164_port *port, u8 reg, u8 val)
 		printk(KERN_ERR "%s() error, ret(1) = 0x%x\n", __func__, ret);
 		return -EIO;
 	}
+	if (len > sizeof(buf))
+		return -EIO;
 
 	ret = saa7164_cmd_send(dev, port->ifunit.unitid, SET_CUR,
 		EXU_REGISTER_ACCESS_CONTROL, len, &buf);
@@ -1387,6 +1389,8 @@ int saa7164_api_i2c_read(struct saa7164_i2c *bus, u8 addr, u32 reglen, u8 *reg,
 		printk(KERN_ERR "%s() error, ret(1) = 0x%x\n", __func__, ret);
 		return -EIO;
 	}
+	if (len > sizeof(buf))
+		return -EIO;
 
 	dprintk(DBGLVL_API, "%s() len = %d bytes\n", __func__, len);
 
@@ -1449,6 +1453,8 @@ int saa7164_api_i2c_write(struct saa7164_i2c *bus, u8 addr, u32 datalen,
 		printk(KERN_ERR "%s() error, ret(1) = 0x%x\n", __func__, ret);
 		return -EIO;
 	}
+	if (len > sizeof(buf))
+		return -EIO;
 
 	dprintk(DBGLVL_API, "%s() len = %d bytes unitid=0x%x\n", __func__,
 		len, unitid);
-- 
2.34.1

