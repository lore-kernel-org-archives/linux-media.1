Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281131;
	b=kqMbvxZ7Ucph7BcS2wJcxeqxum7rcJdc4N/wKgYmH11dFOcG4IF/dExhYATceHF+tSiQ
	 uYdxNuGnQeZI+k0Dmg73nAtkjG8THMTvdfe5bOIQUSDjuOltNHecShU1j5dYfLy9PSj9c
	 DxrHnGIO+jfZX9KTYOSVqBcIeYN+DSdF6Hl8LdQwVymHW3ySaw4vK42YOytNKMj20i8m5
	 uBSUl/8tii1IHVE2cVOQss8D59/CNqDiPZrz4p81An+yBGNDeUkc0v4hPjIVfs7AxwfBt
	 HyGCFLPI02+Rz+sVB2HBxVcMB8IwGDvQS94CmkH7s5toPHt027SgKFSolifPsq3dO0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
	b=K6PaP299mH4qqZ+tFDpHYxyLbeQ/IGHYYxXw7zxCQdtUVsEAkls1S5mlVn+WHZ9Y1cCt
	 n1i/RR9PmGzXZFes2m6LrSRVxtKg87GpiHIDpBOA9F9o6+babLheaBar6kVVMzVS/oN68
	 aET/cAcKmYExlFyxYo2YhtL91LwayBeHqzjzxjYeS7xJ+FuAOUK2CZdhe2WPO3LNpW0Zc
	 ZHEVek9TPtEQKEYQOy0zUB9pFj1Z696VHryo9sdPyeT7/6xZ7v7a2AimENLhlD93eoUv6
	 kwp4Oa/pNYhRAp12vvhLWIXqq2MqdAMUpYgNCQOzkIU/52/RZaL3W1HUaLH+XwJ+NsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RBEEi/OJ";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5D1606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 06:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBEEi/OJ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so110662935e9.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 22:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796281129; x=1796885929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=RBEEi/OJCnXfHdJDNMU67e7uIyurmOzzOx2X8UOevsxnlYaIlKso7t0QgLIHLawvKP
         nGe9UvzV5ATLS2UFiqoG+mc1cz8jxxhU8+5eqJOkwZDC4BYki5KaMlGwwh2tWvEFswzE
         DfPj8j9eWF8boFcMzZT6Xv9AJ3lLTVh4HLCswXa75Sa7dFuWsU0ilR9nhtHC/4WizGvl
         2BZSu1X1lcoKHt2nhz2Vr0f+gcwc1N8xLThoB5BMsR1ITpjm+MvqLolcRP12AcPpfc4l
         T/0l/s0NSaX3jmUJpwCxqhzigB574IBGD6KX1naXNnt0X4sNWbSjmiv0dV1q9NHaV5JQ
         VsFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281129; x=1796885929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MbHDe5ffU4wtTml33zfmJgMwEMDv8sCghOnrKlgm9pk=;
        b=NDyuEvchNfecopYjG2Ho+iVul14k9/e/rLepZoPQGyzyDW+6WChFIzdcPyzkxrI2Ew
         WqYvcs60/Z28jHNZSt3fjdJUZQa3RfHiBjau7dH1MfiHWZx2K0lFGHpfV/VB0JbTwham
         68xXWiy8T0dYeyu8Yf7XpDgn5CIJ5Ol0SA1ENwgU4FqtfyPErVVyeZi8HmY/jbn6zn9V
         T6UIx/nx/5CdpMk0k7sGpzEmQF1grga84Jm4Yt9hg22EoT22AsTlSq89/rwPZDoJFcxB
         RRTK5aGl+QOlb/pLMXZysiSqR5tFWzw+TFibkbNp4t5owdtlLoPWfFFdQ+59ABLWNUXH
         5H4g==
X-Forwarded-Encrypted: i=1; AL+hErHBxZ6tItH2L7VzzEALrMOKxER1o3ajWi4TvjOcDb8NF6NBhFnju7+1xt0zmf+hGTZDIfT75zfyC42L7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z//m6yv6tp+zulKsKYdDnrL7GmrCx0K/kmp1lMbFBa0jhyddRt/
	iFzvtt78NUr/dopsl6HDy1ZVGpiqdJ5IeDPSfSPaKDvZBcvgBhmXOJR8
X-Gm-Gg: AZFdTZfSsoXbkXK+N6VgWzXWpZh5qwhSbH/2N8Q49zutRBCxFKkV4KkIwhoUcaxrGAN
	1zBdbOXfNXlHZpVdGIiBsB3NBHW81Q+9CML10y5YhHM7Y1atiozQrSyJI7B/AwhYTPqdGhY7MLU
	He3xoi83XKaxmSTKSUDs61CSjRw6A1Tk+Nb+3mzZUjlpHy9cWsL3SmkFr0OePKFPilxDofuUJbu
	2GQ5cc4fqDkCmobSe6Vj1zWHZd2QsWwZMI9AFeEZft5Ny5+dvsQqv9nkbqZOoQU/ixwSwAm+OqE
	x3cW3GhgeKrLNx6q7F3TXPZWep/AmnHxfcSbK9IkyLTIvUNNiFdA4O2pP4xW3H2jIZqYPJxsKyf
	hl05VzuG+xZQj3LbFSJKUCogHriN/+fM6SFw1nZY+CcMTp7KJ80xqFzMlj/AudKA+pc1ODWW7tx
	s2SVo7xfFzxXX9c1YxrKe8LMs/g+kJgVrkiwQzyNxOX+1AgHnD7zDUPkP1ZUUsxV6AosSmKr+AJ
	t7wtPrzZCh6nBqDZ+0VSa6VlZrcZwMlQ62FhicmpcC3vqsbLr/ml3Z9dy+bLiQOQqLMbaHDL1Cx
	S4dxV0VngTLZn40Pk1DkiFcAc7S1RdCVhuCieg7DkACKOqGEU7orasp0xuTmi8GQ9WY=
X-Received: by 2002:a05:600c:1389:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bb88924f66mr837662355e9.35.1796281129322;
        Wed, 02 Dec 2026 22:58:49 -0800 (PST)
Received: from archlinux (46-133-72-180.mobile.vf-ua.net. [46.133.72.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm805868585e9.0.2026.12.02.22.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:58:48 -0800 (PST)
From: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
To: gregkh@linuxfoundation.org,
	mchehab@kernel.org
Cc: linux-staging@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrii Hatsuk <andrii2014hatsuk@gmail.com>
Subject: [PATCH] staging: media: av7110: replace msleep(10) with usleep_range()
Date: Thu,  3 Dec 2026 08:58:24 +0200
Message-ID: <20261203065824.10020-1-andrii2014hatsuk@gmail.com>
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

msleep() for values under 20ms can sleep for up to 20ms.
Replace msleep(10) with usleep_range(10000, 11000) in the PLL lock
polling loop to ensure a more accurate delay, as suggested by
checkpatch.pl.

Signed-off-by: Andrii Hatsuk <andrii2014hatsuk@gmail.com>
---
 drivers/staging/media/av7110/av7110.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/media/av7110/av7110.c b/drivers/staging/media/av7110/av7110.c
index 432404ece..8679d5cd7 100644
--- a/drivers/staging/media/av7110/av7110.c
+++ b/drivers/staging/media/av7110/av7110.c
@@ -1818,7 +1818,7 @@ static int nexusca_stv0297_tuner_set_params(struct dvb_frontend *fe)
 		if (i2c_transfer(&av7110->i2c_adap, &readmsg, 1) == 1)
 			if (data[0] & 0x40)
 				break;
-		msleep(10);
+		usleep_range(10000, 11000);
 	}
 
 	return 0;
-- 
2.56.1

