Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148104;
	b=agmupR0+klMrPOyek84nK1dUCM7bJ5Euvdq+6s9NPkA+1JQrVpHPeNthSLTECIWZJRBC
	 AEbV0/ufi1etf7Ts5/SvOBjROIZ7vj0ysnrqmsl8w5SJxDIKuzkKTHtvIXESO3xzSn60b
	 UqIImAvSx8Gjf0xISTSczP2FSQ9ocgF6ILvQf3QUezONbO9oSmpdwmq0duHZtj1v+Zn+h
	 MAHHwvsSUeDknP7EvQ9c9SwliONZGWrsfQB4v7dsFHE6x4JVrYMjLv4ZpiRB4z4Jaxb0P
	 Eyza0X7H2x1oCL6XyoFlVjMP8aQyJGlYUPJJjwBmXkMNG85qPBsLTdSCwScRn+9ANiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
	b=lnaiNK5R0fIi5m8IxEZO0Pk47GaddSDiYpGoQhjNc1J584PlU6w76tYDauHeIDFHzZHT
	 GQsl3FIW5ZjZJWIEc0Tu403n4WWaDkDDS3ZNlcdEX9TC1HHP6pUgqAwE+tdjyT/8xfyIL
	 kg3PECTh87qXhYPYhkpGDSDjzF2Wvj7xauMXVTSzqI+O5aSaiVxNqpbum4SLNQnbVPQ6J
	 qcwVPWlGcM6NNpdN+lgo6SIkZgjxG+CGQmDhAbBjOvhYfvlVJ9lkeQgPWi5kVzDTQ7RHN
	 Bq8J/PZ6Ks8KF7hsa4x1iDptT+nSGeZlHFaKfuSRQVwHYWytR2BzCGcC0Osy07ozXKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaV+riwj;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9821606A691
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 21:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9821606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaV+riwj
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c0260906so1852844e87.0
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 13:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148102; x=1798752902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
        b=gaV+riwj3oiAc7wMJUpcEvoeuEOtTYd8HOFo4KOTatF/ywoBFOAl8SIBYP0FV3KVUF
         6dk8y8nyD5bWSk1zISB0qzXrjMIQBmqUqQWSWOiVgCac1LwU7B8S+6cQbWHNnzBRZN/S
         /baTq27ctRHyJ6QvLmSflmelRtYKZgzvlXeDc7NIf3iuBj7J7YJJUqzshXLZbLBbZ8WD
         wu8aHXF899lYDuNL7C/Sl753AeQkJ9lPU3ofHUapcZ30E1weCEE3LbZDCyrFRGUiV0Uf
         ErF4JhW4uztr6rnVXOdOnGymYD06CjtkCBVrCAizBP7jykSvNEfkeDv0s9BjCbx77plL
         jaBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148102; x=1798752902;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a/nWwg2JqlgzduHygadi8mJYghyqCOdHMg5PExNKYoU=;
        b=1rVLwbA410XzYsZT7U9K+SCPB2XW1JvactHw/zyF6iOScIuDTghYHVntU68K6Oin/P
         MUIeGAsuDYqGsvscnsIN6drTPzog/Kk7JmEAcBHgNaRfq1kz6QKhqqwqoNIrymR5dTo0
         dQyCIgXyJj5SAHNnMFpIUvh19yNaPMFaJZpsrM4PeqAsronvtfMknbHrnC1CibaSR+qA
         j+pqQuQPhPJF02xsc4/2tVtvPjZ5GsMko5z1hYc0d8SnjYKt9Zrj6YSmWvei7YXGAZ8q
         4j5bFoYJk1OJfIgqgHDVRSkRDHFAI8JQ+K7FbRssyxfhy++w9VWZmegWazPdlICIu7Q4
         APpg==
X-Forwarded-Encrypted: i=1; AL+hErFFIB8cQewunTcK9xdvyY2Y9AiQMM1StgN2aphu/4BxvUiZ0Q27Zd6jOhKYd2fGhFlE4gKHRsI8MjnWvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEro0PzmQWdSLF9yZL7gwiQxGYJsTkjTI73p8QNWWZyFmv2AvBD
	qa/+5zNpW7KYRIKOd0MftKL5e02fspTuXi1eykRqFIOBps0IB1YMWnHUCcrl0e1g
X-Gm-Gg: AZFdTZcWpUi28SQfZQnObVafQGKCxFDqZyYRNAmaItAXWcuweslxNLwJxeI+ph3qKs+
	n6Hso5cbSJg8RgZROhXUjJbU4fWY15iK9Z99tuDZFciZevIXaaOtNJiqAu8BX1fs/Q93wEQTOT4
	GNtSf018FUikmZocmS2bH/CvbPlR/CGReLKHdIxQHwhGC1Xl5yLcBzvBuPZZ4SBdJaHcvGdE0Cg
	B5fBEQWpahFFSlXvKl8xJBMZ3q9aCDKi8Af5Kj0hncjU61o+ByI7Li18DIHJIsIMTZsnYAyZH/g
	j/3Rfa1XTN8+ApJ4xviWEXF7MVrSAH7iRF7u/FIwPhXLadKfjmEspCBWUCDcwHlGmZNFToIbeG+
	NcCLPgY0LETUxNoDCVGEaAQawlQwaN4jfgAGMCEwvD9vZC8rdk+jBjRONB05lXE5KLL1CTBnIq/
	bkEKKZ50rbKqh6wbPUAwxAbIqdxJ2K4zjhkt5IawmzgkY7eU5I4TN+dUDvjtMMwAOrQJCF4UE8l
	p+k5Ebo+pb1BHMch44w8oOW9n1AXSGJcsIjx8iUx01gXh4GEp1Y98paWXeubIB93TzpFrP8TT06
	qO/5nZmELsHY0KhW24tJvzWaDeGj6DTnUkym/Tuc9xjR3LvMHk2rx03ZIsru6U9pG+2DLgQ6EGY
	T9vyIM97QjHdJ
X-Received: by 2002:a05:6512:2510:b0:5c5:cc28:6d4e with SMTP id 2adb3069b0e04-5c5cc2877a2mr1110851e87.44.1798148101752;
        Thu, 24 Dec 2026 13:35:01 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b4asm3250974e87.22.2026.12.24.13.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:35:01 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: lvc-patches@linuxtesting.org,
	linux-media@vger.kernel.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.1] media: saa7134: Specify rc type at rc_allocate_type()
Date: Fri, 25 Dec 2026 00:34:57 +0300
Message-ID: <20261224213459.11960-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Sean Young <sean@mess.org>

[ Upstream commit 33154da9f78041edd93f0895a7d697c67994d75b ]

Changing the type of the rc device after allocation is ugly and this
will also break in a future commit. Ensure that the allocation happens
with the correct type in the first place.

Signed-off-by: Sean Young <sean@mess.org>
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
[Dmitry: replace kzalloc_obj() with kzalloc() as this function does not 
 exist in the 6.1 kernel release.]
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/media/pci/saa7134/saa7134-input.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-input.c b/drivers/media/pci/saa7134/saa7134-input.c
index 8610eb473b39..7316e8c2695a 100644
--- a/drivers/media/pci/saa7134/saa7134-input.c
+++ b/drivers/media/pci/saa7134/saa7134-input.c
@@ -769,7 +769,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	}
 
 	ir = kzalloc(sizeof(*ir), GFP_KERNEL);
-	rc = rc_allocate_device(RC_DRIVER_SCANCODE);
+	rc = rc_allocate_device(raw_decode ?
+				RC_DRIVER_IR_RAW : RC_DRIVER_SCANCODE);
 	if (!ir || !rc) {
 		err = -ENOMEM;
 		goto err_out_free;
@@ -792,10 +793,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	rc->priv = dev;
 	rc->open = saa7134_ir_open;
 	rc->close = saa7134_ir_close;
-	if (raw_decode) {
-		rc->driver_type = RC_DRIVER_IR_RAW;
+	if (raw_decode)
 		rc->allowed_protocols = RC_PROTO_BIT_ALL_IR_DECODER;
-	}
 
 	rc->device_name = saa7134_boards[dev->board].name;
 	rc->input_phys = ir->phys;
-- 
2.54.0

