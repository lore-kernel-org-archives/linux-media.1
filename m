Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040764;
	b=ts5efmVwwWcqhequPk21FviQSJWJjKw/b7pZdQhqtJqlfUTjZZ9Svu2PQ1/Wu2A+6Sr+
	 m7VTVr46a3Ovu2sXIJm7uJbnmzcgL2s8WLpFSDHWvscGmOvdFiwcmGF+/5p3icP5idaD7
	 WmEBqnpcmdRa8xcoV6pF9gPSh4odGGRl1toikQO119v4vV2ZZXJRkx1W2GVuSUQI1pFnQ
	 y8XH8+MHTIOxlr+Pa9Md27nk1vGCqcx1woY9P2LvxbrqIUIVYfqoBtzg3Oou5bpV1QCRJ
	 fgF/eW93djGNmxGOwDwaDyrzZjGdG67PbE5GQw26DmTkagVZwXz0L8As4yZg1J99hAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1m+Tn1YtnLn7wL2Odk2cRwJfueTcmgOxUfRea2vNuTk=;
	b=lTLRJvXRk2V+jcieO4stgkoVCq5fdwInqUaeq58mHKX1YixNn2HjesjM/qh95CR4gIyt
	 Bs1OYV5gwafzDTQnQ4vk5zR/Ik7M/EuPfDfMqwhqXQfL+h38UUuV5dUsHWtZg/Ju/oY3p
	 pYA5aexsvuJvPnIhXG6YoZl7xJpGNBTG+fLaYPqJ6cIx0lCWql8eqtS1SCcNdYEN+iVC2
	 x3pf0QtRdPSM9y6RHJprouUUrFC2kknOpUAB8aio5CUbCL1SBdrnU9tRXBG2gxOYPXt3O
	 vjK0IAIoEHWe5eGjqr30VF0+kpUmTploswx5xXRUE2jvccy4z5a/NAq+rsBEYnr68/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcQPfx1J;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F062606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 12:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F062606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mcQPfx1J
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so2060523eec.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 04:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040763; x=1796645563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1m+Tn1YtnLn7wL2Odk2cRwJfueTcmgOxUfRea2vNuTk=;
        b=mcQPfx1Jb9H+xLNFxdp/UgnZWHgA8Dbm8rkMfJSncuOz88TlimWS4rEVF+ot8Vtljw
         clNGuuaIrI2pQpUmO7KPkB5ytMNxWbdlWO+OuebII0x0BpZLOqSmPkcvN61G0YAfnlKT
         Z4x7R2tGkJ7OKA55vgc5Z2Ly+W+rxqdRwUYfEPzZSsUICmNo+9lAybm2Uz6B0h9OTR07
         aSKsqvvdR3sGeWh6Qd0dkjahJlDi277drn7aIxXwaxr9xLroYTwa2oF0XN04U06V+8lY
         NNt/Bnw3WVdflTughQAAvAcRp1Umja6NUB79BFU1riC8fuGnPnCHBYxWDT55XysFc/m/
         TE1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040763; x=1796645563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1m+Tn1YtnLn7wL2Odk2cRwJfueTcmgOxUfRea2vNuTk=;
        b=bQSo/ZHpVird7+jZfhMY9XAX51g61lDY5LfTbEvpAcAMAnXwXutlZ5r4+pNN+QMGno
         qoQ9KvbxZFkVzuLSEp46TJrafsNKG36CcinOm9Eloyo1JcXAJVhsDpHErEy/xc+pg97Z
         b2ip/WM0jKhPp+IEZVbAC36Dg5Rh9JCR3JkfawqsrboWJN3vFHEtkTLY33Bh+Rv3K/nT
         lqSz7WJ3S/BhG0xHzUExSGrxO7BLzvcqkh5ipy8GZB14d3PGFy0jQXGFoi4zZdzmhI4m
         /1D0xJ8AlELMKYbGXH3GnW2WbFW6p1iU+jogj306JA0GTxAOUhO0dnSZcS9IWaRDxi1t
         GEKw==
X-Forwarded-Encrypted: i=1; AL+hErGFnO1bAqBMLujQ0Dz+4nmeMgGaiNLl+aYaj6DYTUzXR2aR4HulziQ8K4Q4BpRZdPGn97YKyIkunDNQww==@vger.kernel.org
X-Gm-Message-State: APuU4Z/XzBtwvjq+PATa3N4bY9KMQF4utZOHnQoLtvkZP3QB1E22BJYU
	D6j3aYaSHi0+KLLIkWElasqDSNnM0t1/fCiS+4Wbt+p8A4Sb44IL2Z1j
X-Gm-Gg: AZFdTZdXH/TMhrYoPZJW4B489Odx6x46JaicJDMWKxMOajArVYItNnQ31CgYCZr8OC8
	LeApIH2WDgmKTcxZTNQR5MdbzoPXwFMydes+uplEcEqXT0cxJWME/iRDBC03/bItYTkWt4n9T1f
	eNEJNXqr1M3PBIyiQVYhpCemO4Cmaj/AeY+wFbrm6PIOYNFlRh8lkFFVFXMwkK1xh7z1gaX4+/J
	P1yK+F6FkzF+x+8e74wKqt+sneLSDB76M7azfxOjzGyfgQE/wDiubbvpPT2JorfK71et89j9KYa
	ZayUNqLnyBbp1awKtD7Zm2YrEuwpYAyp7jSMc9kpGjHQAYEGzfnfnFYhpL/i4daF0qjlFbZx3FE
	JLS3b4YKdN/Q/884MPFEiU4HixqcZHVN8kUtfjetcQDqy5AXLxFZZmkKKEoNafNtET6SfUPxEQV
	OgpmR9H8eRHk4TgXTkXzJ2BFGzbZ0p0fAHS4ze67LFLX865ciYVDq+cQHr0BTtTY+2RZWZOdkNC
	7YAl0Nuq652DCkCHB5fUqloneu8zZc/WUSITNBjyox4GPek8pS3aOIhX8P6I6qQvstEon0YIaSv
	9jArbbbmGakFNvweSw4aVJak/pcWRPDQAbOZRFf7cMpB81QT/MyU4Q==
X-Received: by 2002:a05:7300:f68e:b0:383:d3d1:f31e with SMTP id 5a478bee46e88-3856e94760dmr31706789eec.6.1796040763222;
        Mon, 30 Nov 2026 04:12:43 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm66809154eec.18.2026.11.30.04.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:12:42 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 2/3] media: ds3000: cap the DVB-S2 SNR quotient before truncating it
Date: Mon, 30 Nov 2026 20:12:33 +0800
Message-Id: <20261130121234.2450489-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130121234.2450489-1-maoyixie.tju@gmail.com>
References: <20261130121234.2450489-1-maoyixie.tju@gmail.com>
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

For DVB-S2, ds3000_read_snr() stores a quotient of the signal and
noise readings in the u8 snr_reading. The quotient can exceed 255, and
the cap at 80 comes after the truncation. A multiple of 256 becomes 0,
and dvbs2_snr_tab[snr_reading - 1] then reads before the table. Other
quotients above 255 can select a wrong entry.

Cap the quotient before it is stored.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 09ea33e5c696 ("V4L/DVB (13493): TeVii S470 and TBS 6920 fixes")
Fixes: b59de95bed52 ("[media] ds3000: fix reading array out of bound in ds3000_read_snr")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

 drivers/media/dvb-frontends/ds3000.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/media/dvb-frontends/ds3000.c b/drivers/media/dvb-frontends/ds3000.c
index ce7ae424b27c..73210020720a 100644
--- a/drivers/media/dvb-frontends/ds3000.c
+++ b/drivers/media/dvb-frontends/ds3000.c
@@ -592,17 +592,13 @@ static int ds3000_read_snr(struct dvb_frontend *fe, u16 *snr)
 			return 0;
 		}
 		if (tmp > dvbs2_noise_reading) {
-			snr_reading = tmp / dvbs2_noise_reading;
-			if (snr_reading > 80)
-				snr_reading = 80;
+			snr_reading = min(tmp / dvbs2_noise_reading, 80U);
 			snr_value = dvbs2_snr_tab[snr_reading - 1] / 1000;
 			/* cook the value to be suitable for szap-s2
 			human readable output */
 			*snr = snr_value * 5 * 655;
 		} else {
-			snr_reading = dvbs2_noise_reading / tmp;
-			if (snr_reading > 80)
-				snr_reading = 80;
+			snr_reading = min(dvbs2_noise_reading / tmp, 80U);
 			*snr = -(dvbs2_snr_tab[snr_reading - 1] / 1000);
 		}
 		dprintk("%s: raw / cooked = 0x%02x / 0x%04x\n", __func__,
-- 
2.34.1

