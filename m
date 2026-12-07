Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612809;
	b=GkCrLjYqQOzUKppADLSh/abAgGhdfmfCFDvZtoSat9cfivu9+qKO6GeJOdjQTDU0aqZb
	 2sFAGcR2pXkv17K9lojGtio7VdP0zDYWgjRYn5fKo5bB1hYx93VWXf+0vTR1IqpPm2WpU
	 nOseSuWqW74TPVi9+VuFmx5Zt7Qb23H0UdZZal45i5wbDvm+eROHFsnjw7H5u8EAhZOKi
	 C6Ifjal99mX51utoe1Ix4Yh9O8sFauOzhLNWUYZ8ctPmCaElkHL7hspCLAKX6ZkwlwRoZ
	 KHlPhtvqy+/+IGjH8q4l5nZFZKVSeyOBjwlfjLuO5PS59TGEgYXcN/HMZspBwi/9EBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FhyYAF9kJk9+/3w8w2yGjsWEZnpKNH+od70kpJ7o9X4=;
	b=aEYQfygYVRpPfxmHrZGa2udAldpFTwiBaRYQKvPjHijcsdAHl7m0M5O8ulYSjJcjdB7A
	 Us6e/Gy/OVdRv5JIYpsiIZFKwIy4Do2/uov8OYfTa/vgZmyjlz5MiPUSywlV/B1j6WRT2
	 uMeXfR/1Ju7ac7GXIyfT/3AGQ7wIL62ehMzHj4+VDSNrzdWyUeBERbNMXqRy9JSTHC16N
	 YXxngk2Ux2vi/eB7LvsQrKZGtdIHM/QeEz2/SbjdcZU3J0EYfyOW4mH4FG1b1R6eD4Zjz
	 EssEP/u8Mf7+/yOzXVdrghEkradPcw4LwjYIqJKwheiww81ufqDvYJUdXJwIM5szZvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua7krPBy;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80680606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 03:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80680606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua7krPBy
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-3678f64d078so2303376eec.1
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 19:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612809; x=1797217609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FhyYAF9kJk9+/3w8w2yGjsWEZnpKNH+od70kpJ7o9X4=;
        b=Ua7krPByj67DBsZKrAxR5PJY/ef3GRE2q2pgPK5V5QQlawmL8sHv9mCG99c7bRyCi3
         2gY5P2eC8mJ04O5ObnJSf3yidYVZZoUUUE2NxwzLCW+CZ1GEXMqLqUWlXENC/JBikYei
         xdBfFqfDdb/MNX6drIhrZnJv5dlDCM3sokyper8560ChVCgN/P6FJiV3IBIzFDNiKY2m
         N8pDK7ySbaqbzmdJYc40OHdmuwQHCuWZt9AJ5dsCuSEm/YNOPKwuYEXhE/0dqJUoMbPu
         IW8czviQtzR3uMaswjF2JVCHuH4BRgUqZxcWmoLoRcHYg/rS4uuFUKq2000gNHQ2LmcY
         aNeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612809; x=1797217609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FhyYAF9kJk9+/3w8w2yGjsWEZnpKNH+od70kpJ7o9X4=;
        b=SPnuXGbroxxaC3Yniz+tCnEBjohvp9T7phfoz91cmOgmVOSzYgKUKvQXoVBj4cbcN8
         mRfIvEC9/GpDJqkwVlI9+0FBkk/K/ZMmnlpoUURR9mtQgDoZhs/cSiT2NAUNyLhrETds
         fwJwe/y6ej6OOxYwFJPRK/hTqMQIMm/3WrCiA7K9Yh//Z+0rro+Siqk2vVYD84qEIpjc
         Z1gO3Zc5WVWLhRL6n6hPPlWqCxFAoxkDHO+w6T3tsHDyOrh3pFvL1G+xr3g80HKJMwl1
         yySTcZAlZtfao8+f1fHMyGqiqbww1Y5EQI5NYt48HXfhoUYK0J8V1Wk1q08n2u4xrqTJ
         lWMw==
X-Gm-Message-State: AB4q+uG6gJP8FseRkA+Ga+5M3LHL5I+BuPIXLRZ9jnN5Z1fNkyTSPgW4
	quTMi3elTs7Y3uVPLrZ12imUhLLQZKTyf4AJ+4nGNCxmdF2ntNY54AlHNn1keCVk
X-Gm-Gg: AZFdTZflbbZ0Us9haXqqiKZR5RK/IJ1ZUPJnX6jwcw0tuf+DULDqOkTWp6F5Rggyk6m
	p/z/vbpeTxDI9F80EgwQxZARmn6we09gyJzxM5WyBfsGqrRZ0saEn4kIRUSEIrNezBnZrKMBKy+
	mSsNACfvXnuWXfZyIYlVpfnnBP2ZfrVw28YW1S9QXpInE+hMRZtwVc8OmYQB41BrzF9enRgigJT
	I4R0MMXIuHy4vQ7yxKJjAtC3gji7GX1mzHjUfeWsqUMRrv9QyW9JJL/a4RzWuuhRKULlfNeJdrd
	cXAIsNZMOVXFHJwMYI9+yiaEFi8kACRu5cWZHxAwoaBLWMFmw3kmbtz0HA49vRxZz2ccXDL/8E6
	Yv5dNi4cAUBkJ5R/oUggfKN5POoVZhWw4T1TpsQyycrDEcBREnLtujrD8oT48w1pow+DM9BDEh0
	ccaW1sF/3GGpi+X7rtfEhtqhPuHV8wpZZ64HN/3miBoIKMRq6bkV8Uwahk2/2txxMuhSvdZOcpx
	5cVOzyH0N3SuOMlU+o1xU8OP44CHeUsT6Zyb1SgqtJXqeWPhfzxPZ+0KINyzd6o3MVzx7hoQXws
	JFcsPTdvF7fQSiQEnEnqap6j9DjZwads80OyitsG2P+UDY3H3efK3UA00iltafR2uW8Xpx7yndH
	ia5wVx6f1D2BQkUnVvBB5bU4FF4zszb3rfDxwcVFoMWh2q8khrs6pFAmJd/n4Dc+CGzwm/VVMm/
	WO9hvYIpx2RddZNHL4AvyY
X-Received: by 2002:a05:7300:d704:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-38752105afbmr14798141eec.17.1796612808596;
        Sun, 06 Dec 2026 19:06:48 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm40365435eec.11.2026.12.06.19.06.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:06:48 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-media@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: [PATCH] media: si4713: replace GPLv2 license header with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:05:50 -0800
Message-ID: <20261207030554.8723-1-enelsonmoore@gmail.com>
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

drivers/media/radio/si4713/si4713.h contains GPLv2 boilerplate text in
its header comment. Replace this text with an SPDX-License-Identifier
comment. Also take the opportunity to remove the file path from the
header, which is bad form.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/media/radio/si4713/si4713.h | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/media/radio/si4713/si4713.h b/drivers/media/radio/si4713/si4713.h
index 29d0e1f104d2..e21de60e5afb 100644
--- a/drivers/media/radio/si4713/si4713.h
+++ b/drivers/media/radio/si4713/si4713.h
@@ -1,15 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * drivers/media/radio/si4713-i2c.h
- *
  * Property and commands definitions for Si4713 radio transmitter chip.
  *
  * Copyright (c) 2008 Instituto Nokia de Tecnologia - INdT
  * Contact: Eduardo Valentin <eduardo.valentin@nokia.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #ifndef SI4713_I2C_H
-- 
2.43.0

