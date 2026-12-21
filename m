Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816094;
	b=ssCrgqCRpcmcY1bksUVL17J/hJ4N6trsQ5bBzNmAS2jJDDTGxyzTWkzUhPqrUz5jAzos
	 24UFpcaDcBlee4H048ZeSK3Fhb8y1moNp4lN4GC930l3f0JDhpSZF3WUn/DPWs/zuaXp7
	 Y9cytYeU+wf+OQImFShUW0fKNO3XWmVndUkPSv1OEtyShoqADOO1pIDXPJkheVC/37204
	 BR7dXUkftac6qstSxJvSKcbJ9Ym1rb7eEj5zoBPp3uJvDRNShZBK3+BTWd6QpUBUrXBuc
	 WZF86QkkEnmV++IAAJeeIBQcDZWJtsbKKqNP6uVhS4CfMqe1a7RYWLm7Y2Q40kRv6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z9KXUq6D5tEyNXBLPOd+uN2gGVcyMSjR0y30mc4LUDc=;
	b=aMfnHMwLEvGZkhMSoIwX4mIxRyNvL1s7nqGZkgXiMePiRUfNpooezIxKGxaSgBLtezJq
	 Ny1Ngp9LNAl5z8oX9LnnoXZ7eEd33llH3TGWOpxTp9kskiJenGSH7ViAf+J7e8HhlCzNu
	 gYjVPlrL234cuyKH1+Ofa7nxnEsd85mj3d5M7WZ+hut0vajyAAHalbUnM8XV/Ba7+Ejcj
	 JQCHdrVdrkyxn9hK+33U7CM7dRQEmRj4uf4ZQ1aCeFrfU2fwigu67gqWA1Eml5FRxaCwK
	 nkFQnxYHhgiy8DB38qgIzhvZavSLETOO2nN9ueoBjXM2Xl0PUSuW/XHYkT6KH3G/YlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1ujR7zx;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46609606A338
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46609606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1ujR7zx
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9213922de73so55131856d6.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816093; x=1798420893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9KXUq6D5tEyNXBLPOd+uN2gGVcyMSjR0y30mc4LUDc=;
        b=Y1ujR7zx66wTOpZ9bmwGpyFnS9L5BeSQqRpcEi/eGzpjkwyLjKgokHWBP7it/EQGaH
         nCdjo9Ai613jUI3zeKbHvfpCehzt1ekJKuUimwxZsV6RuXbJLCJ3rD0vBzQ9yAzD4l+R
         F6gq9uFlSsV9FTApyaZbO+wtjdoF3hv5ZKNoE6Zt8H7MUluiAMbkn1vVhVJQmimqA2ou
         pEBoirvK9ju99wqj5H5KK2CP6cPcdmZEBliCMY9iMOD8sPTDiURfgpzfCy2Tlt7bVjoJ
         hRZjlMRW6/z13Lc52lm6QO3PcZsNxDmV9KucQIL9+el3LfhxUdhlUnA/RoYxKZOYj044
         LlsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816093; x=1798420893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9KXUq6D5tEyNXBLPOd+uN2gGVcyMSjR0y30mc4LUDc=;
        b=Uci6tYMQbRbAWPktgVq4LdpiYwqUVGK9dWvyUuSnzLGsaO4sInVyHAB372OjexCZYJ
         BwQzOUm2l2eeYYIirG5OwopvPfswIii57l8CTgyjrHkN4ugtvjU6fSWowEo5a936q5yu
         X9qScQFI19bZoHpQNHoICuljj5jZ2ovJIgzx9TxCuSMemf1GWsSdX8AyfzHE++elCum6
         bft/6uLUV1dsj2o3e4Ca8Iyywcv2zKIt4+9Cz3lSqGP1JFEwi5//68A/6fdm6IM1WzKw
         b74C0dsO+YYSQdtNESkOpy5nfsKvHBukeq3dLVStgi9MwiMG7KPsFaVMafe2PYnb/rRg
         DQew==
X-Gm-Message-State: AB4q+uFIV6/9EuL8umZqYFjADFPQh/VSJoL6aMw+9krMAA5bWq0sSIea
	ltHdEuoa1pmu/SM00rHp2iOFIebbnRn7XOYPSSMRRZl9HlUSZ0WcYPtk
X-Gm-Gg: AZFdTZdbyxTIwwOusedXo7ymgqNuuk3/3qj5is7W2F5Bwi9imkIRK9+8Kk6WWIs63Mo
	J2fgSzkOjNxq6hDntKSn9h5lTARzmoJXHzYNa9mo23yu8Occc5VZixNgKdFJR3Z6ScvNVJrAuPw
	wBOUlKtCaKm+SCiBpEiwqXFKRMvAN2qpmjYaZcoZmTYD8L6oQDc1zvmuj/8EH4uTsiWNpsX5ZIY
	AIlgLNDThGyMoUm1n7XrbFD8MTOZ+pviRGG4wLZHyaHDGNqUUW3OQRYmgLCbLrQeyiWXgPScyxN
	KDUbdboi6ao67wkVlU4B+zDeumj0UdcY4M9mMuOQX8WKEtm5C6+wjiGR89uBzW8jYO2c4ZMjquM
	t+88aIuVmuKcDqvMmBPcXWo6DuFGonb6Hcg3LnGvRPnqVIgrWwI2byt5devHBOCt67/4Adz31H3
	u+1Bcr4xisDNZnbHdueNkCBABMWuAoPNSjLIl2KjWP7XH4OQNDhtf8i9knoucRCghpQBD5FHDRR
	o03xz1Z7Z7quWAfin9CE69/AVsflD3gl6Nv6bQo3AZOIaaPVMkuhhA6Z3rRuZnA1LH5WK9X2cht
	mpqegDg2eKh383/ADRFjX/ZC4ZnQVh0acFWo6MpVscSY00s/A/9s8eJWncGoRvv/2qlWDo9kfsB
	va4ufneWAgPJ84lp1B7Zvjv25/9Jn4J7x6qzYzF8k+2hEnJoWWXY=
X-Received: by 2002:a05:6214:490:b0:924:54c7:9f7 with SMTP id 6a1803df08f44-92471bde8f8mr109508136d6.22.1797816093235;
        Sun, 20 Dec 2026 17:21:33 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92490207a86sm8898676d6.37.2026.12.20.17.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:21:33 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 2/2] media: microchip-isc: keep manual WB values after AWB is turned off
Date: Mon, 21 Dec 2026 01:21:21 +0000
Message-ID: <20261221012126.22010-3-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012126.22010-1-gyf161023@gmail.com>
References: <20261221012126.22010-1-gyf161023@gmail.com>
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

Turning AUTO_WHITE_BALANCE off does not cancel a histogram already in
flight. When the B channel histogram completes, isc_awb_work() still
calls isc_wb_update() and, with the mode now ISC_WB_NONE, writes the
computed gains and offsets to the hardware. The manual values the user
just set are overwritten, while the controls keep reporting them.

Call isc_wb_update() only while AWB is still active, under the control
handler lock.

Found by static analysis.

Fixes: 4e52889f48fe ("media: atmel: atmel-isc-base: expose white balance as v4l2 controls")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Depends on patch 1/2.
Compile-tested only.

 drivers/media/platform/microchip/microchip-isc-base.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-isc-base.c b/drivers/media/platform/microchip/microchip-isc-base.c
index 032b5ff61..09655e06a 100644
--- a/drivers/media/platform/microchip/microchip-isc-base.c
+++ b/drivers/media/platform/microchip/microchip-isc-base.c
@@ -1383,6 +1383,7 @@ static void isc_awb_work(struct work_struct *w)
 	u32 baysel;
 	unsigned long flags;
 	u32 min, max;
+	bool update_wb = false;
 	int ret;
 
 	if (ctrls->hist_stat != HIST_ENABLED)
@@ -1399,7 +1400,7 @@ static void isc_awb_work(struct work_struct *w)
 	if (hist_id != ISC_HIS_CFG_MODE_B) {
 		hist_id++;
 	} else {
-		isc_wb_update(ctrls);
+		update_wb = true;
 		hist_id = ISC_HIS_CFG_MODE_GR;
 	}
 
@@ -1418,6 +1419,13 @@ static void isc_awb_work(struct work_struct *w)
 	 */
 	v4l2_ctrl_lock(isc->awb_ctrl);
 
+	/*
+	 * AWB may have been turned off while this histogram was in flight.
+	 * Do not replace the manual gains and offsets with computed ones.
+	 */
+	if (update_wb && ctrls->awb != ISC_WB_NONE)
+		isc_wb_update(ctrls);
+
 	/*
 	 * only update if we have all the required histograms and controls
 	 * if awb has been disabled, we need to reset registers as well.
-- 
2.34.1

