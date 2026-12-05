Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796459760;
	b=QKxX3ohMwYOb+ZX0jg5hb5JAZ9zAKgkMpfGXOE+Glzkw7VXZvgQKrWC1iOFFFC4TbHl3
	 ZlsRNueCJkFmuf7OgW9x6n0p3w7EVmtFyhaAo71imNh2lz76tVyOsZQ1OpwSoICJ7t8tW
	 GpbjFR/HiL19CyhcdPxTSSZv/YmmIhfmGO+YEwsm6z/BDoU2nH5hQnSHj/8pkSNv0gNSr
	 ufRGGMIc5zNC46Pyaw9hIGS7mLeYTRzcZkgHNxRuO9PhviasRB68dI6fuXqKEANqgqALV
	 AIH/D+kkuJCMuROGT4QCAKEoDFbnKQT517I18qT4dZlFbbJu0pb+Hikeld5oKlWrw0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796459760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
	b=W1QWgguj/cxfloM5ocSa4i9i0FMxHH+5DDzNBCfpjg2pfaWZpPP3j+j8dRTjK5eix95l
	 4Pj5sCr4IVlm3gP1EGGR3EBN91tBhaIUAp6xTRtMVKlPFMOcBXqYO5ncEqLf9bA8CSx8q
	 FbyYRUeJbo+e9pEUvdmALaacI7tDg/NtZI7ulW3OvU9+d5bhovXSS+2l/ARFZ16Nsl/1N
	 /eqvOj5fhl7Fcs4+G6kZHoCZkb5ZrZVEJfQhoA0rbkQc7+kEiet1bpmVO19xlS9q5KKKG
	 dc+RkvtlUmV/LKOTnq3yjbVCNGqbTEYEzCvsDVC+Fy6Ls5HsOp3UpJCrV/uxL15HVCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9h7foML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AEB606A32F
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 08:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AEB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9h7foML
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so843806f8f.3
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 00:35:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796459758; cv=none;
        d=google.com; s=arc-20260327;
        b=fAM2BGE4O1jXyaOIUD4xWKEmap1iYqMOMbJ8Afg7pyh5THqK+mfNxNoxwJjYKw0L1c
         dOvILmrAD8XAhPw3nEErPub9ALZ5Kd/fWmWG7vVMkc1nSIhUU8onl0O1rw+3MnNs9Oa4
         zrpXfmdO4hiSvZkB/oawerDmU/TbiAKSZ65u6RkiyDBByNdxNLMKwFcDpBCqjhuCklEd
         e2+fe4YQ4QF7C4GYRfPjWdqq78SsJF4zwQmKNoqlkWiZLJpgccbwkPFhUWjNkhmynqGB
         blinU/a6FLzcT+AWRGm2opd2ooc7jWZIqWAVNQ3EX6jIxnjVOc0Au89Zxy0opGG0O10v
         nq7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        fh=SjyELwJrfUMN7bSF/NgS4pCZ7AhM734UqRcWYPQvWjM=;
        b=muMw68rG882OxkCn86E6HC4HBGRFJWVKZ/8baXeKt/G1e8gMSfU3fNzKZLwY6FgvUd
         v+C8g7y/Pq1ejiZlBr6GP51F9C9qPhX4o/bfhbPovyQt+161M+1GuYirImSes5mp0jex
         /P8XbyGydR9nRh1cZ1qcWW1wIPlLVBprbKC6HrmyKFbt/eGT8VD9XOonnr0/cx0dFtpt
         6u/ojzLcJ54ySYUfhcoJDD4cae4jG3dbkdYKghNKAYN7dxE3ki8hgxImM0yPGJCHeym9
         LLjoJfpCUzb1EH+disgvUTfLt9zHIiUjASFEzEBpLhO0ziHMtp6l6G35Qmg/GmG7BtDR
         av4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796459758; x=1797064558; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        b=q9h7foMLdkVepQleZF/47oUvijKr0Glc1j6erHZNE6Do8PyDB33BumWVhtyHOGtfZN
         pMidQCKxNaX7j5ny4li0HRtJr2gngLjYSnpB/CQkVlJy9r0GgHmFuRpOj8f01DaZbM7H
         ZyLd+CjS1QkLd5v1zuIgpSQquQ3DkrBLMx0DRrbhYOzKMQj7YndfvgavteBSkUOup+y7
         gU/brA64+fW8ltrd+SSQCKvsnimYpY2YliqHGtQdWRXHbd/up0xThqxdZbTsAWzRm7EN
         jDT+7FPFcTvtvPWq/aPRVViOv3qMNkK0es7RadB3zboKUJj2mcWyQFSE6T8NU2jKcRbf
         TSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796459758; x=1797064558;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PlIiCK5uVkTURTVV/Lu4eGW+OTZAvg+tgBpnIOpjqGs=;
        b=fG78CN+uh1TgN1z4oYC7dROWGxPajugCnKNKygEV/duBGMGuvNAAeOaEHOiNbEHYV1
         cGJOOcuza97mEwM6Gm9G1sPmBWn2Df1fyIjASyRfq8nyYhcdyI1wbKbEIDeNuNLASkKu
         gDJMzwOn8Iv0V1wbv5ReEBYUZ3th39gbZcOiDtJ9kYagLW+lJgQm4zcT9LQHmv/uhZo5
         +PgVESw1Wp65iKJv1xqElLxDEkuV4GfCbQ0ocOcNQaBHof+zaJI0O+8R76Dd7uhLgVQR
         DQCloL1frWPJ8vCIEzU2VWW5Iaj8uznW3nU8xnsIOrufAvG88ii7XXkgfGZJRPvO+Bwq
         sNnQ==
X-Gm-Message-State: AB4q+uFH6rHPNGFNis+Bs0M/feCB+CvaW+nAZSksf0j/I5cm/9yBStVR
	xYd3t2yXLTsnBKyNy4SBQpJJa++CHIWXUNvooaGp8WPGKKxik8TcogABIJ40k5ad36PWX2hsStD
	NEOReljslKOaePYSlQYd4lw/mNpzA2u5X6DlS
X-Gm-Gg: AZFdTZeNwt26w6HQq9Tv8mLvm5kLegiScKZbibtjq2+wBWY8lXuu4TGkt2G41NTFRiu
	vXOskrmxnxOguH/sRl3jL69QRqJ2p5BR6E7JsXwR+piPxytbtXAwc56ZtKfFYFFno7+bq9AWgWv
	pYKN42nzoz+RXLUdBzaI5Gx1Nq4wuo9xMj4GtLp3pt3ct+A/WyWULMx3qk50IfkuOoSOuwe5RPR
	eZTt7sgn2LIp79v/nfft9VirlO6Vum3rQL7KsE1j7b7RClGVsGEutvejfnvFZFW+c6PbLUHBxAi
	dzMZDlu8efZ/Fuzoi7Bwfa6PyRG/ud401sziqSdIjnvgkZBkqSI1lsPs3ZP5mcEWRq6qgFEqecl
	KYj85YYqigFenbq/KwZIkcqaxwsHqniVZSmF7CGx6I5uHhDejN8rewFfGG8IhCwn9qid4skwAnl
	VeQlcl7JY90O+6p24sOTJANbnNA9rMoUi+hRE6zEgdD9PL53QH
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id
 ffacd0b85a97d-4d1eb7d825dmr6286514f8f.40.1796459758115; Sat, 05 Dec 2026
 00:35:58 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yudi Kurniawan <yudikur245@gmail.com>
Date: Sat, 5 Dec 2026 15:35:46 +0700
X-Gm-Features: Aa3M54rWdePSnwRny6cjrwHqeNtn075AZwhzTEeM14LhNCKbP0Jx4W29wGbcV1Q
Message-ID: <CABWqakMY7ukJShxJEuP3L7SDzAOimaYrhPPcNRG8HrqQNga_vA@mail.gmail.com>
Subject: [PATCH] media: dvb-core: stop the feeds that did start when a PES
 filter fails to start
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, dwlsalmeida@gmail.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

this is a fix for the syzbot report "memory leak in
vidtv_psi_service_desc_init (2)":

  https://syzkaller.appspot.com/bug?extid=acc3b75c010446ad403f

The bug is not in vidtv. The reproducer opens a PES filter with
DMX_IMMEDIATE_START, adds a PID with DMX_ADD_PID and then calls DMX_START.

On DMX_START, dvb_dmxdev_filter_start() first calls dvb_dmxdev_filter_stop(),
which pushes the filter state back to DMXDEV_STATE_SET, and then restarts every
feed of the filter one by one. The second feed, the one added by DMX_ADD_PID,
fails in dmx_ts_feed_set() with -EINVAL, because dvb_demux allows only a single
feed per pes_type and both feeds use the same one.

The error path then calls dvb_dmxdev_filter_stop() to undo the work, but that
function returns immediately for any state below DMXDEV_STATE_GO, and the state
is DMXDEV_STATE_SET at that point. The feed that did start is left running and
the driver is never asked to stop it, so the mux allocated by
vidtv_start_feed() leaks.

I reproduced it in QEMU with the syzbot C reproducer on a 7.1 kernel, 2 vCPU,
kmemleak enabled. Before the patch kmemleak reports five leaked objects with the
vidtv_psi_service_desc_init <- vidtv_channel_s302m_init <- vidtv_mux_init <-
vidtv_start_feed backtrace. After the patch the same reproducer runs clean for
14 consecutive iterations.

The patch also clears feed->ts whenever dvb_dmxdev_start_feed() releases a feed
it failed to set up, so a later stop or release cannot follow a dangling
pointer, and the stop and release loops skip feeds that have no ts_feed.

Thanks,
Yudi Kurniawan
