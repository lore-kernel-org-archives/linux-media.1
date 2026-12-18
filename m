Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568259;
	b=XSWre37CiPH/68PMY5N2gOJFbpV+a0fmrTppcOxAU2lNaXwTSivnIG56eMeSP/Uj20db
	 IVIEdcd1NCyhvEkRP38df3m0OJJl3glsNf4KPgk8Y483IpoD/OGr86OYwqHj0FOE2fP02
	 cSuBDWGAuLh37xLrmgzVWqF9KKTMSB1KMfuo8e7igfMODe64nwhYKZ5kkNPdtldvyYtJa
	 xDkZXWBVOnwi5qw2Fr4K6f1Dz6g0jbn3Hu0A+6HH+3UFiFgYjYoajD0/mv4lskn1vD2gK
	 mGkjJTukN4QvKgJjfyp0zmH14xblBenqXDrh6g777wijtDXWJ52k8h2cd5Oz0vZLf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wn2Jgx+isgbwLpfHj0t0oliY1tlGC0r62PMVHyEuH9c=;
	b=iUqOhUDzxVmH3mBb8ieppdAPs9z3W3ZUUzisNkQLZd2V5eO1SFLnlqZHlLXB6em1xED6
	 i+IhAjGMpPW8sLFvKoXDfihO19TtNxJc+UFWZ3Ilnoiekh8+8XYacQlGTrXOhfI/BMKoz
	 5GKB6zBc8pszn7vfirGqnoTwNjgqUreba8CSWSLUlhPRqWIvTsWeCVtAXCarSyaXKaPaG
	 XmYi9UFRSq5UxmjMDChBBCo7iRNtBsBpuCOLukViIT8kqkS73gikaHlQTZBsytm97knhm
	 F2W695Yuq/WrG4+YretZWMZ+9RJf23NVFrY2S7s1V1doGiGKHWWT2XjaWf6mGvQ7LIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaaD2lyo;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9398606A32C
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9398606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XaaD2lyo
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c96db5e9aso151631485a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 20:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568258; x=1798173058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wn2Jgx+isgbwLpfHj0t0oliY1tlGC0r62PMVHyEuH9c=;
        b=XaaD2lyorN6Ho/pnx0hZVzA6VeQVGdcEjg3zrSGfXz1qFz8EFuwaxmWmm5RksVXTKc
         qQ5pCugtz9mSEhIyLgDoHH7GPo8tOFg0D3XOKyyySfvUCo+LMBQs0gE7MaY3weyrVMcf
         Zt7RwMboA9cSvv27XvziVPHbo1D69HGhd9lvFlvt1AQEif35XXpEF3PbAQUgtJkntTY/
         jYh3NNx5OhwwJtfQ6qcjHoCpZhvoWmbgk6FcZSn8LXbMkVyjeE0v53Q2rHY7zNdExo53
         fFbcsVqSBfYKdiwP5+Qka4OrlFFHnJd5FJhedePLmsAP1xWH8uIryeILDOcU3MbPd/VK
         bh6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568258; x=1798173058;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wn2Jgx+isgbwLpfHj0t0oliY1tlGC0r62PMVHyEuH9c=;
        b=xlTcgPZ2bvYcAM2V1izXDRdxGdJMbh9VYQJa+DRdJxgEzQtTKUjWYIiFoldMKsPGl+
         7clcKlh/9sUYEBBKn/mHW9EBokwugb/HYbxtdzC38U7ol136trjD+MPZZGQBCwZ51vM5
         kv96c/9TQU/ve2jisP2KVLKohdASKGgYwrajvek52fTXaUZf4jOIy5HZQVMasRWmVQg2
         WWtoClTQ5AiH5v9fI+eI+cN8MOAmgeNSsKQOSu5qJUG2uyqo/TxmmHh55PtjSp2Lu+PQ
         xo09Pm9sTCFGkefx/mVwWiQSr0fwQOGEAxT33xFk8VRXTdtCUUtS8ojSvgWCBNqb3SHt
         q1gg==
X-Gm-Message-State: AB4q+uGhmonrlMhhSoyYIPUv6ex7p2alR8Ewt8ECXNkI688XT09va5oQ
	YPtbjnuI4TrDwDvYPb6cTJK5IR411t1JC4qPgrbDlfrfVrzaz9PQI8HPvPxwpszRcAk=
X-Gm-Gg: AZFdTZdmS1p2B8tIQl+FZSXRaALIPmP1SZUr3LDIl5wUepwOAX7iNYULRVpa5LgsUUd
	GSbpzh6cSViwTtkL+dHIXI5F2PWW4a8KBl8a+ryQy3WDMJ3k0GyvK5L9QozJLjFAq9CyLpjPlpi
	fheY7B0YZfYhtEMyseCv4cYlLKx6AOxcVAPaTngVyAL4UX5nA8Y2jyp8udxcZb6Ng+Wyb9UIssQ
	hIl2V+m16m1a9eCPCvvS7AAUPpxpvFxfWwoXx6k8sxBev7VIxhBJnQ7j+TI5TyLylw5ZFpfvwMx
	4IXVdG+kvyKUR/wbsFsyUzRc8trTsqLbcn+wbqELhs4UQ3Zpg1e6vpY0JFfRHnBloncE/KXNAGA
	R2GWZ1an9JPLy0jtlVV4uiyeT3MTkkOYyl5PP/d/vlW9xO0xuaSBDX8S3CyDk5L9w6aB0NF5Ggt
	kuwNVzOtCYp9KKApAbWTky1gAMLVHYjntxb2MBXtWYiIz3KElr9fU3W4XkIV4cc2Bhqju060Vwd
	MQotNC1/8GxZ3SKHpwuUsBzDqaJitJy1s6CfCgcc7YC6TEKUoG1MLr3iQSY7Z6l52zfH2MbZB6b
	SpHEm5zJfqkW5qf+R1WQaYUWTWomjk7+mTdqYIEArkFV+/BuM45/hHU0j3CznhI6iHAPKHHlSDl
	FenkSRmI=
X-Received: by 2002:a05:620a:4508:b0:93f:3120:6c82 with SMTP id af79cd13be357-9504f13ba19mr211908885a.78.1797568257643;
        Thu, 17 Dec 2026 20:30:57 -0800 (PST)
Received: from localhost.localdomain ([2604:7a40:c201:1a30:2c45:de75:c245:6151])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm60603146d6.35.2026.12.17.20.30.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 20:30:57 -0800 (PST)
From: Hermes Silva <mxqu0987@gmail.com>
To: linux-media@vger.kernel.org
Cc: Hermes Silva <mxqu0987@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: [PATCH] media:i2c:ov8865: Transition from Low Power to High Speed
Date: Thu, 17 Dec 2026 23:30:21 -0500
Message-ID: <20261218043022.46526-1-mxqu0987@gmail.com>
X-Mailer: git-send-email 2.56.1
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

-  Added clock gate bit to wake up camera and transition from
low power to high speed

Signed-off-by: Hermes Silva <mxqu0987@gmail.com>
---
 drivers/media/i2c/ov8865.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8865.c b/drivers/media/i2c/ov8865.c
index a4d492c8cca4..9112f58d9903 100644
--- a/drivers/media/i2c/ov8865.c
+++ b/drivers/media/i2c/ov8865.c
@@ -338,6 +338,7 @@
 /* MIPI */
 
 #define OV8865_MIPI_CTRL0_REG			0x4800
+#define OV8865_MIPI_CTRL0_CLK_LANE_GATE	BIT(5)
 #define OV8865_MIPI_CTRL1_REG			0x4801
 #define OV8865_MIPI_CTRL2_REG			0x4802
 #define OV8865_MIPI_CTRL3_REG			0x4803
@@ -1514,7 +1515,13 @@ static int ov8865_mipi_configure(struct ov8865_sensor *sensor)
 	 * but it's unclear how. This value seems to generally work
 	 * while the default value was found to cause transmission errors.
 	 */
-	return ov8865_write(sensor, OV8865_MIPI_PCLK_PERIOD_REG, 0x16);
+	ret = ov8865_write(sensor, OV8865_MIPI_PCLK_PERIOD_REG, 0x16);
+	if (ret)
+		return ret;
+
+	/* Non-continuous clock: CSIS never syncs with a free-running clock lane. */
+	ret = ov8865_write(sensor, OV8865_MIPI_CTRL0_REG, OV8865_MIPI_CTRL0_CLK_LANE_GATE);
+	return ret;
 }
 
 static int ov8865_black_level_configure(struct ov8865_sensor *sensor)
-- 
2.56.1

