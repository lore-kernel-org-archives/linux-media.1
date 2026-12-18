Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600652;
	b=q8k8h8apH65e5UqJYTSgodtECrc/NwNcpgx0MX2CK1lHdBhScz1sbFfAuDi2FmRKHe+p
	 HzjEWwn1RpEGwv1UpWgSInLgF75qD0ESVnBUW2g8bm22REgLTzsdbPVyxD/x0hLQvehsJ
	 gdnPbknrxYlpbYC1xdX7XBhBNURfvUz8/W4rjx+mgcKYZXXWe/jcpXpgfvTI4ByJy4KoM
	 ZhTxcvcSOR8R9mZbxe3wjur1FOItMbSQsRFiL0QEp1IxzSpfGZuLIwD2DONingsB3yIJ9
	 FUiTewMd1Wd4VckxyNL1pe/yxvwbiDpaQC5oc3k8D47zEKiSkmFB7zeSPI/LM2Dhv0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
	b=WLtbQ8frIMUDOaiojPNwTaRTvStOLE54bnSBvEsT8ww8usRx1pA8Bjop6wLkjsLTFY01
	 +v0r9rBRm4lce+yaepInmAG/Pn72kiOjKFOmK5I5Ho02f3nmnqWQnogOvDHxgW9c6QCMA
	 hzO1V3aGCoAJqAUWAeZfOKhDp/JDUaI/lKtblJh1bzPruILPTC7WdvjXLiIW83O4JDx6l
	 7sK7e1LwFcBAEwleIUxj+SYVuBuW57VfkY0+e29+yK+YEIHLVBCOw/XUdWZzt0mkuYAs/
	 Z2T2YHIdIZJQLiRB1ceforeej4nEFpIDdDO8Y6bnAK0QLrjNCVh2Y9KkBLKkc3+ojTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaOVRc7X;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83CA606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 13:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SaOVRc7X
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so17501715e9.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 05:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600649; x=1798205449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
        b=SaOVRc7XDk7yzVIiwlljBdRa2XqynyQuqVdChwoziOZkmJcE8VmEDldMgViDRMkEpa
         S70SZl2Ksceiz9XyqxjMoHPQSObrU2SqMMWN4ab+szxkzvrBGqXVBu1Nxmz0LwjVZ9Yk
         oDv2jNoD0hSHDyCDlyyg8sRmL7N5kUQlWEMG0Rr6PoZXqFvErqPegf1r/obReohXWoB3
         4rp2PlqnyjxvlqSMo6tzyEw9CTLP++2AzUwxokPzT3TcvYBScEA25eNHAvqlaTqG2kRk
         BbZYmJJOVueqyfMO26+2548CtSCPVMTCrscWkYgvKtCyAI9qH9sgE1skZy3AFO8vXFbI
         ulag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600649; x=1798205449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ckz9OpSMbiijnpiDn5DJGXfPReOMJvS5o9+xjQnllSo=;
        b=vujJMXJtnNSbtr8rBSlojwutFibAx+Hz5/QekagHIjvOyhFILHcHD1hQLliNkusjwl
         W5SjYPyJl0rzcTwmhbxMqU8ApNA8WLHidH2SmoRloPMHQT6c4a9WQcqUYBpUJTPZQRgL
         KecxesY9lTkjXw2rBTVqYScQpnpGpYUNqxvukbZkg8TEuBjww86y4VmjbYEn0LqdgslF
         nuyrNe8A1wXf4ZddfHfh1SgCzIwtHaxMdGx0uLTetxbBr0zumZo+kK35/ex8ZcFayCiv
         hvTEDJ4yz+EBMzn8rWudeNwKjgCQfhes1cVf3DSTrx4yzMKEsvarpVwSTTKwnBf0aiKl
         IS6w==
X-Gm-Message-State: AB4q+uGZfLIoS35PnX8Ak7/RJTFnxLCBXXz556b7gsygWvgwfrE2XaY6
	w9hBcCN6thgn7DlXNHyGYfTalBa/8TZx9CxshU7KXznlWJdWT15jHxCV
X-Gm-Gg: AZFdTZddwZJqsD4IYhjD0KqHfFBQnyTQ1PHAUXb8sODCqvHomLoUU45iXy6LuL6r2yB
	I14B26YmzwQ0fsi3QvwFcQAiG9tSYnpIdCOh0nwuW2L5nt1wBhAvgdAzOEUqlndOg/5ylMEWk7x
	cE9IwSl3uZUe6BxZB18ZATTtoZ86Hd14O6y4Who39tgNFmpeI8NXY2qxKbbWEwwuxYqW3+ybYvR
	q5Euqcqs8wyn827RAXyNfUAejXlVH+Uh91hM+FdaeHtYtMf+QQI0q/g8oZY6wDNq98bbHnvtYQB
	rQ1EL14g58GXSr8y0psubuhHBex8m0ph5+pUcGFb9DH/aBNHpfdSvM/xX1GXn56iB6QFCMaeTIF
	rKH1H3XrPnGMlvb0t+BhzE0GYLYjptAq12VIzGz59R7GFa+DNI2N4YnvsVcGgVpra+tQtrOW4Is
	P0wpqL++g/STI+gSuVRZJdr2MX6Y1H2owAaFh4RTFXzR2AvKfMXK7xgKOpIYz1yHYdRZkapElej
	Sx/TpQZx6+Rw3USbWzUeamEsKzSlNY5MLgGl/giIpQww01BhBzUKApJtunspNEHuUcu6HosFntj
	QG2ZqfhXClhl338kVEikW0SuhgLg2cC/boMUJpsKnB54wA4=
X-Received: by 2002:a05:600c:a0b:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9df4bc16mr90982805e9.1.1797600648966;
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm321708455e9.8.2026.12.18.05.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:30:48 -0800 (PST)
From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: Abylay Ospan <aospan@amazon.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <andrey.misyrov@gmail.com>
Subject: [PATCH 0/2] media: netup_unidvb: fix timer UAF and stack frontend name on removal
Date: Fri, 18 Dec 2026 14:30:22 +0100
Message-ID: <20261218133024.1839475-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

Two fixes in netup_unidvb, both on the card-removal path.

Patch 1 is a use-after-free: netup_unidvb_finidev() deletes the DMA
timeout timer before it stops the vb2 streaming thread, so the thread can
re-arm the timer via netup_unidvb_buf_queue() after the sync delete; the
timer is then freed while still pending. Reordering the teardown fixes it.
Reproduced on a software model of the driver with DEBUG_OBJECTS_TIMERS
(ODEBUG splat with a kfree() backtrace).

Patch 2 is a smaller issue in the same area: dvb.name is pointed at a
function-local stack buffer that is read later as the vb2 kthread name.

Andrey Misiurov (2):
  media: netup_unidvb: stop the DVB feed before deleting the DMA timer
  media: netup_unidvb: don't point dvb.name at an out-of-scope stack
    buffer

 drivers/media/pci/netup_unidvb/netup_unidvb_core.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

-- 
2.43.7

