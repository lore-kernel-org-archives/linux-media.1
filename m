Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795987880;
	b=YF3tt23YrzxDZDana1eV4Z3jBBlLOSumwQMkRB2eRMtT2Sq5/r+FJN8y11O0Hy/rL7RI
	 DrDFWUAja8Rp/p09VshNpji/xrBJJLZftm8PgTuuprMNS6+mQOPVaNlurAH7Ci+5r03At
	 CFttwCgc9TjkGKkbm0HIUYcB3rb6hRX18ytHZmrLT1dAYMaA3FgVsP/9EuRrkUTjyJcU2
	 XQhl+hFntHYND8GkqvxjP8arsgvbdLXUAbfLoSLdZoG25I6wsn48SxP09ybF9/mGugysf
	 dp6DfBnisjLBG/OCqVJyQmOwNq5pMNNXCTXy0Eg08TfNBiWkzsHVMWo6lwTnZcoNmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=x4XCqPDwBVFora+EJcl7C8og1riBUd5ClxlatWScQi8=;
	b=JgOQXr8yxKg7eHiR4HW7YVFJDdpAxZpGlvt6zAKCw30wkIAFsjVtz1Cis9soMVFB2zC6
	 GW33PO6U06EHAMO8rFLRGPWOlUAWksMULd2tRgzVwFY/ekC3rj5ZxuELIIGlZwmP9fU3e
	 KTKj26wxTWTdewu6s0c7i/wnWTPmTB5km51ub0y+Xq7MNjkMZiN04u/KtjNETt2ezkxRG
	 +OsLw2LV/64Mzmvx/oipCA5Bf51kchiDEZrbfj5YAJTIh4KGtz0BY0DYHFiVKs91GSccg
	 5GroiP2P/3AiLIJkZSTF5dH3xxexegVpAKerqsLCGWWKGao2ziuzT45Uj0sMl6NmmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hlavki.eu;
	spf=pass smtp.mailfrom=hlavki.eu;
	dkim=pass header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=lXCUQGeT;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A36E606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 21:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A36E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hlavki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=lXCUQGeT
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso51484765e9.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hlavki.eu; s=google; t=1795987878; x=1796592678; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x4XCqPDwBVFora+EJcl7C8og1riBUd5ClxlatWScQi8=;
        b=lXCUQGeTRcO4mk/67tFtoOqlAe9TgyF/ZJG3lQHGazEHlyiWpq6pyDVkBZ+vy5wQmY
         L8YQ1RqCJco4E3tnoNSUjcY1TLop8S+Qw9eSxTd4xiiPnE47yrENkJJVgV7f5aleoV7E
         LqhsX6oXPE+o8NsaF7DzKd/s4FPGeDeHib8VnuMzPqKXZ5WXqB/9lEsPRxiXW/C/1abr
         ZLG5OfSs69I7jTo4ul2zlOc45hNEOIjxbm9zDY6X1o1egKKiv+dosaLqdsCJaWPWOY7h
         d6SB1ThOhi60STaAyVI3DeoPfvkclb7i5ik3hB3VwhliuHwlOzx23Xih4dLzslaQPS2y
         sTBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987878; x=1796592678;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x4XCqPDwBVFora+EJcl7C8og1riBUd5ClxlatWScQi8=;
        b=hRDYjxBLEVAr0r05yqyKoWXeeR7GYiakTthPqsm7YXD136Chm9veHS6ihnCm4Xl2hz
         VuepCIBpnvp37ByB9oh7I2lwQBA/dDVlfxtScn0TQACCQauGHQHeb26Jld6Gk6WP9vj0
         CfTqHoHcv0GOxTnvAhlIYXncwH/YMKYi4BXdPeq/b9WTgT6bvgA7EDnFkUSbYtr8jh+c
         oe3bY8uHVpTNsnFX8d5aUoMzAEVWQQD4M1M41O0f29C6T4ZZmn8UnrymqkHMOAm7t6mR
         /FbX/0LdRwTDdboydpyZCegO0qyAOMjX1KEI84ul5qYRJOAi2Z4N8gDf1jyCg5C6bxtD
         93Sw==
X-Gm-Message-State: APuU4Z/wzkE2wp8+yNtVwFuBpoylqrNa0M2QLwGWS5tprmdMaRKdLDTm
	THsjHQ/Nb4jxsFX+nVNALfZCnGrxi6EfnuQfAgVoY49tAOK5c+t62V5AhNnGM6hxNBk=
X-Gm-Gg: AZFdTZfRvB6inCzXq9UDKyJfFElbTTIwvtP/2Csa+DPnonvROLsbCXEBI35wjbtF9a0
	DzY5ndAQTHF0tYZUA6qP17ZpEep8vgteB/O8RoeOmoNBUROyyUPCNwnGsGsxjFFdWbRuTxuUPDG
	dhOzhoQrI3Ix7QwWqci3YZdE5u1fVKTE7aZ9Mp6yYIU2LROLxa3NLvh+LfNTni4K/t4gsiwdgol
	AXlE/HNHXMqfoh0BdV6Npuo+h5mix9KSKQ2RpC8fzHFFlmXzx9ONcfoArlD8Dfww36K2fu1MRNk
	sYkl5v/cg8L6jzxG47h5DWsDAlMvohL8ndapC/plwUrhTqXIIqwChCXvmvDZS/b4DRLgtrsAy/6
	OZu2DtaGWb0A/Fgyk2lY5Dn0HxfSwkUyQ4LZMT/VxKyH/MbqoRSFQ1ZliPdMvul0m/ijYysoRUV
	5T/VvhaFXPCI6XIskKLd3FWRMfXtcf2IqkLt3Vxx/RPoARpVzJMMgBQClZsxIocVRnZGbfn+W3P
	AXbqu6A17aheYILFBaxreDBLPbD/khFS8XCF/gYWhSy3pqtVVjEiZoV8I/h2+WZMjLdqH/LHnuW
	khO+3NPuiY70hJ5LlIIsban5nvH6SaAb27ebjf1dmBbhnm4TW0IjcoE9r/pumBB9iPByMOwyz5+
	hnj//UTW9U/5LLNrGE42Xc8g7eNSpfP1u2RaTUG3qS3nrmCB9Fd2NmI4+
X-Received: by 2002:a05:600c:4584:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bb88819bcdmr636088055e9.31.1795987878511;
        Sun, 29 Nov 2026 13:31:18 -0800 (PST)
Received: from [192.168.10.243] (dynamic-2a00-1028-c000-1a9b-42ca-d261-317f-1545.ipv6.o2.cz. [2a00:1028:c000:1a9b:42ca:d261:317f:1545])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm495746855e9.1.2026.11.29.13.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 13:31:18 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
Subject: [PATCH 0/2] media: ipu-bridge: Upside-down sensor quirks for the
 Dell XPS 14 DA14260
Date: Sun, 29 Nov 2026 21:28:38 +0000
Message-Id: <20261129-xps14-da14260-upside-down-v1-0-6082ac74b033@hlavki.eu>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAaZDGsC/yXMMQ6DMAyF4asgz7WErQRBr1J1AOIWM4QoLi0S4
 u6krfSWb3j/DiZZxeBa7ZDlraZLLKBLBePUx6eghmLgmhsi7nBLRg5DT46bGtdkGgTD8onopPW
 +zDtiKP+U5aHbr327/23rMMv4+gbhOE4+9V9VfQAAAA==
X-Change-ID: 20261129-xps14-da14260-upside-down-4e8558555412
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Michal Hlavac <miso@hlavki.eu>
X-Mailer: b4 0.16.0

Both camera sensors of the Dell XPS 14 DA14260 (Panther Lake, IPU7) are
mounted upside down, while the SSDB and _PLD report no rotation.

Patch 1 adds the OVTI08F4 RGB sensor, like the recent entry for the
XPS 16 DA16260. Patch 2 adds the Himax HM1092 IR sensor (HIMX1092),
which ipu-bridge has listed since v7.3. There is no in-tree driver for
it yet; the out-of-tree one (https://github.com/meros/hm1092-linux)
reports the rotation that the bridge provides.

Tested on a Dell XPS 14 DA14260 with v7.3.5, using ipu-bridge rebuilt
out of tree with these entries:

- Patch 1: the same entry has been in that rebuilt ipu-bridge since
  October 2026. With it the ov08x40 reports camera_sensor_rotation
  180 (checked on 2026-11-29).
- Patch 2: with the entry the hm1092 reports camera_sensor_rotation
  180, and a frame rotated accordingly is upright. Without it the
  control reads 0 and the frame is upside down (both checked on
  2026-11-29).

These patches were prepared with the help of an AI coding assistant
(Claude Code with Anthropic's Claude Opus 5.5). It wrote the entries
and the changelogs from my description and ran checkpatch on them. I
reviewed them and did the hardware testing described above.

The series is based on linux-next next-20261127.

---
Michal Hlavac (2):
      media: ipu-bridge: Add upside-down sensor quirk for Dell XPS 14 DA14260
      media: ipu-bridge: Mark the Dell XPS 14 DA14260 IR sensor as upside down

 drivers/media/pci/intel/ipu-bridge.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20261129-xps14-da14260-upside-down-4e8558555412

Best regards,
--  
Michal Hlavac <miso@hlavki.eu>

