Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979592;
	b=fYIiV6hDHJtF6jnN6WOcX2Z9iOuh3EElmhUl/iasmjrgUCfVD0rJueoE7/JUwvxpxznV
	 cT+zkTzLlTIZinx4GDhom5ZTC6L5qwb1ufZ8RFUZhx3mKU+A3AnUwgcMRVJBDecRbPePC
	 +w2JNrvGgtIGFpowAqVyUtLhU5FSzsaU/abqqgO+6EHepgG/f/nPRhsFWP4ZKIuepWDrg
	 sXmHEpVm1jJ5a/7FqE/BVQ0KhGcE6B+WcGsCZrADUITVeeVT5llKUyou8ifR9aF0rHiWt
	 VQpfaI3hod0ggZJxTIO1v22uHneIndhBOPp9oUkOYLr9OZ3ZnF/X18lWTYk/H50sJcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
	b=mc7qKQyfQUt85Q2FbS7D6KjCZDvwKQpNe5wAXUhccXW6dDMydtK1iEsFlFKSqVQ5oSqL
	 dc0jUW/DVu29R4Dj2GP3ZZ28V8Aj84kg56ywoG+lsSn4lJB8ib6TmLcJ43UI3mdc5e7n3
	 oz/0OXl9GH7Vnm31HSO1eP8e8697pc7lE+xrRnscpCppLCdywYHLjDHeiuasEMBdn3T0b
	 WO3a5Nk2smC0v3qkjWq53U+J030FK/p6xpI/WMP8DDWM9Yjt0DnWi6Qajr1UeYejD9oh6
	 wWkG8oArhN0NRQ2FDn/MBvO8xJNCz9jbs/dv4S9iaaZaaPCbw95QZyTMxoLxHkCWRqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kQR6/4iC";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C65606A681
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C65606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQR6/4iC
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1897021easo597855a12.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979589; x=1797584389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
        b=kQR6/4iCKysmP7cUq7hd3UUymwvlPDwLrtXXvAFnYkxyIdTgKLhGTLaTIx/5WTsEb4
         OysDUNmhpEEBRNAWASVMNnpsnpKbNXN6tisBlPPjrp290z8ncVYCCtCKxGDqlZK3Djg0
         QOOjPXHizYCBoJu0hKNVDzXgIckO1xYDArLwpX0guilCV5GZX5CTblfFwoDwS2CZB9VO
         o6q+D0IUSkXLBGycnmIKjozyN4EGMPW0D9Cy05ZwmEPDgHod/QAR25r7Q+ZpTwZiAngJ
         izWXnl6ojv5V0rZr8/KTFdrm85vT6L81xLWBYI5TDtUd09yuGTxpU3v69nUk2TURBWLF
         Y5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979589; x=1797584389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnAEeJYteM6QuK5TQPV8fUwfM/1LSulkiitSfEiefWU=;
        b=mCPZZPnKW+y43/wQqL6J2wLSYIW64ZNboU3nd4bBBHRMAAwRQ8xoT5mxYRJTnzggk8
         9pkTvma7Q3fbHv0dzMPKYD7G+RZ2REge10hCPggwrzzkYbrj5oFmOO17sStEZ71kulVL
         CpsaxpyvUMVIey2y56AcHsQHRykUTQcu6Mle+W2CyuKXIvci2RuAdXn3EK4I4Tdj1jvF
         +l6ilREWVabPZucrY970qhvvhjwd1IlP+F6aoWdfW1ef1NcTOXsWceJ4gZPxFqxktAvj
         vSoTgsdUcBoQLaFsbmpxX6fcOwGelcsniIN4hWNNcttTJEK13X5qzflIXk8qasSDyRpz
         cpCg==
X-Gm-Message-State: APuU4Z/elBGWBVxMlQXlwi0juUbcmW65ZjG2cgMlAuHUu9que3HY2tgs
	ERMdPNZkxWfM8lYiUC+39HAUl8gtPROsuG4okJPCp/qhHavgjKteFE8w
X-Gm-Gg: AZFdTZegueyR5ahCpZMEV+rFQWF6YCkWmOB9H/QcyuqQClwktthFOzZ9zjklH9eMME3
	34cm1xU5IMY0CLN6DFDtefN1py7yiPNh0Stc9CGlOrjUV2XGzyo5atAiM/67tk6AnUzmYv7Gjl8
	bSdGGX1w6WgmI3oaIXBgfIqw2nArJEiLPc5xM5T8raM7njsV21ye0PiB/MA88gy8LWPd0zLITGA
	CODVKrgOCuPxEtWkuxj5MUS6yET6ybcl9mQhdXJwl0ANOuawIjVateig2Hzvd9FmCkMKMPx2a2V
	dHex921HzirP3rYQtE70iALY664ZSB1vd2S1cXRo/8BuZFrguxzO9Go1PtqX7G35qsR+92i9zIb
	hcWEpKT+uocq+Usb7Sddgp1M0Jiy1hQkAa7mrXvc9CDUBx/yqetuqZWIAoMpgP3Sx1O6tH8Wrxl
	M3N4uGDEiWqhql0LLPU/XiBTBDRshy4Dzvm7XOf22i523/zhrVGnGX1C8fxAvUTazjjn1FO0u0C
	af4ScArZLqQUBNp6F7CNM1yteF/+8O0N1AVrEv0hQtFYu/v5G0QvDJv90MKlaW+woDXts60KqyJ
	8ylbziYE1n3qGawIIvpqOOo=
X-Received: by 2002:a05:6a21:e112:b0:3fb:2d3e:e60c with SMTP id adf61e73a8af0-41f334b7385mr2274388637.58.1796979589008;
        Fri, 11 Dec 2026 00:59:49 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c89801sm1080195a12.20.2026.12.11.00.59.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:59:48 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hansg@kernel.org
Subject: [PATCH] media: i2c: ov5693: Limit the analogue gain to 1x-62x
Date: Fri, 11 Dec 2026 17:59:39 +0900
Message-ID: <20261211085939.12161-1-26rote@gmail.com>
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

The analogue gain control covers the whole 11-bit register, 1 to 2047 in
sixteenths, but the sensor does not follow all of it. Going by the mean
of raw frames on a Surface Pro 9, the gain is roughly proportional to
the value from 16 (nominally 1x) to 992 (62x). From 993 to 1023 it drops
to what 512 (32x) gives, and 1024 to 2047 repeat lower gains. Values
below 16 give the same gain as 16.

An auto exposure loop that raises the gain past 62x in dim light gets a
darker image back and raises it further.

Limit the control to 16 to 992.

Fixes: 1b630dc0e6c6 ("media: i2c: Expand gain values for ov5693")
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Tested on a Surface Pro 9 with next-20261210: the control is limited to
16-992, and frames captured over that range still follow the gain.

The upper limit has been too high since the driver was added, when the
control went from 1x to 127x in steps of 1x. The Fixes: tag names the
commit that set the current range, as the patch only applies on top of
it.

Claude Code helped find the problem and write the patch
and the changelog.

 drivers/media/i2c/ov5693.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index ca352d70a..0c9006175 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -54,8 +54,9 @@
 /* Analogue Gain */
 #define OV5693_GAIN_CTRL_REG			CCI_REG16(0x350a)
 #define OV5693_GAIN_CTRL_MASK			GENMASK(10, 0)
-#define OV5693_GAIN_MIN				1
-#define OV5693_GAIN_MAX				2047
+/* In sixteenths. Above 62x the gain no longer follows the register. */
+#define OV5693_GAIN_MIN				16
+#define OV5693_GAIN_MAX				992
 #define OV5693_GAIN_DEF				16
 #define OV5693_GAIN_STEP			1
 

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.56.1

