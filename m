Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551900;
	b=X3Phr25TWxHXbs936n618fnRSTvyITZ12iXRJWYywx8PEKX4iM2omXZhWoGi5CpeV0qA
	 gwsuq3AANffyP6JTDkeQqwVS1So8acTM2gXpiF5mszD55vTqmf/qmoyjHDGXROk1gCvGi
	 /a+PDInLa/6FzYJ1JJbwJ5Li9IPcKr65CGFoNvbwSmBYI0vkz8rFCSzmyhgHdQbR8YMy+
	 pHksG//Zwbwksdqvzh60bpAE+z005w3/N2UnN0h69c0gSTVu1FPHeowWGZmvDerCE7fmN
	 0+zfbDUPm0IKXIPhqks+iV6X1CztLAg6IDt4LCzqYQbFBulSu50qhx9yEQ7gKHpZEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DvO9cFh5QOM6ri8WpP98N6inRw5vgb0UkcDzji8zwNQ=;
	b=aQLaYoqDf0nUDOJuYELW0ANsgyBEL5BEBCWWgPWgpGri/nYnuJBp8+jyZNkKIwgj5ltW
	 WcafzA/uT+EEOqfv1yLX+1rflPV/1pNvdvXQAmr2Ylu3IneYgE0HNvXElgIfy65o3Qg2F
	 doWRzdH3WPchsy3s/ZnHhLFRfRqzMdt61QtuTPo5/r40bHuREm5ZthSpG9gPY07DGSq74
	 yYax/JMiDs6w2QAFQWNdV8nyBZCrNu7xD3GdJ86MbgB+W8hVAQkd3uNyu7ULakjRZVW3C
	 HeltEDULeP31v5PPthAYZAb09QJUZ9De4pX04nbf8E5/TpmuASTn1NvEMaJsXTpOkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3DVRo4M;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192CD606A31F
	for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 13:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O3DVRo4M
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso55209445e9.3
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 05:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798551898; x=1799156698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DvO9cFh5QOM6ri8WpP98N6inRw5vgb0UkcDzji8zwNQ=;
        b=O3DVRo4M7wImoM2WZMmp8FbAQxlonMbJv1vS4gHIweC06PMPPh0zX4TxG8ChxnJuFD
         FkGTARX5De5ii3UqC2l3GqmjQd6U+tm1A6xze/gbs0e3nV/wPupsYddedHM6RZq602BV
         D8erjyV09Y4Otuox5xfNWcV8wF3ATs36fNOrA98qf8tl5utriWRQTWtFJULKCKxl9CiD
         gurJmpTjpfHgmYiR5U1nJUOvMivSeAYsUp/Q1rbVRy79KusWnPGNtWsYskDn9NLeOi5h
         XZJwEukxKtqssw1nf/JmLU9jJjvLx3DcHZMI++jNMQg1GXr98ulp+meUD7oHMNrJsdF1
         ojtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551898; x=1799156698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DvO9cFh5QOM6ri8WpP98N6inRw5vgb0UkcDzji8zwNQ=;
        b=XCE72kKW2g5BE9cbOjGF7KtaXubwhTeTQG7D9kfJQov6oDcIK4lIgIbvmtuoataCli
         1fEeQ9wlF5Us5Ys2XhzkSqKwpchdBs3cI6cupDDPygqFhnxj9mVaiHCj91b9xRsylaiC
         chX2q+98bTyvCgI32l4MugkwTK/Vfd0LiqtotqDV6XW4UQnj/4iyEH6q+goeDEHh5QRH
         SVrzxdEavjVvK7i2XC9wH3BLbmhI+4zjlgiJhgwWwi7NDA+EQOGEwBz6AcwN+AMfcDV3
         utAd8nZq/VOriEBFwReut1xytLsu1czDtvl8IIHie8ZqEBk385SbSl9dPO0CrRn0p/7n
         OkXg==
X-Gm-Message-State: AB4q+uE8k0bOqqF/PCW9oe1vThvNCjkH/NRm6GLacjLiYDdKygKzpG+k
	lxqyzUGNJY+46VBlotSY+ZQBpPCsKrC4LlhXDqODlPXNLHqZqQsD5oM4huFvLJLl
X-Gm-Gg: AZFdTZdSx7Xq3vPQId/3QIzXrAnmwSZH6yjiaU7jb5Y/p8WhHwJUJ4LZo4XwZV9v5Jr
	zi+t7p0HjzOpS3kGjeSgD5ax/a4UPHyytN/TlgtR43ShdrKeYEenlal5W/gfhuSFRw/UzI2VggV
	kZTiITta36M9qQIw8kWrfzfAVLoX8xFtpL3qWstAJqytZGcCemj3+nCW9Pve6Pj1pQ4FWxJ/hZE
	A9IP6R2PFFsMV6riK/xNPhOIwuCWirrD+Uc3YUeXtfshFoefh+3WlhvxWgPTlguqo5jmkSY2DAw
	722AKfgCKnl1DyChcKDUT65JNeF+NRUsNnMyv6mdrweJEESbTwcylvsWstFtlpikW0DD4vxLlkt
	LUAaY5SFCkDxIILrgCAxD5IG12RQepzZhO7DVqlZ7pjEdnP0eAklAVUfh211IMQ4/dSV8a03BPx
	QgRt0ySqRtsvfazHm6v8Kmy4RFWz4tDsgKXah7eQxlQLyY9qEcGRw8IkM40EvuuGfV7H7nl5jMA
	ghr8DYX2770BLzbS2UBnQ2ci88mjvh9qyY/X5IQBckKMgaa3YPS46PqjwUETtnJ5IOlQqOIRI7t
	hriqAruU9Ab7UIU9NXLJw9wB671hvmmo2Z3BF6m8t0IwXR3vCmMddj/irh498BUuYJevg3CYOo5
	bvIfIPNIYTrwlfTHcQa+TNyPpSZkqZ+Hfb4KObxZDk2cekgu63TUPHWkTUhmH7queOAoP5ZFq2N
	/ZLFjnHVwQyZevQ0t8a5Q9/KzA+T3/LzS9tHfuLn2qYKbeHplJEX7/7IG2DudAtXRdyISAen55
X-Received: by 2002:a05:600c:3e85:b0:4bb:6f77:1e35 with SMTP id 5b1f17b1804b1-4bdcf8d67e4mr366490045e9.21.1798551898382;
        Tue, 29 Dec 2026 05:44:58 -0800 (PST)
Received: from localhost.localdomain (120.106.67.37.rev.sfr.net. [37.67.106.120])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm764485935e9.3.2026.12.29.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:44:58 -0800 (PST)
From: Jose Luu <jose.luu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Sean Young <sean@mess.org>,
	jose.luu@gmail.com
Subject: [PATCH v4l-utils 0/3] keytable: add samsung33 decoder and Samsung keymaps
Date: Tue, 29 Dec 2026 14:44:18 +0100
Message-ID: <20261229134421.15170-1-jose.luu@gmail.com>
X-Mailer: git-send-email 2.47.1.windows.1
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

Recent Samsung TV remotes send most of their buttons in a short 33 bit
format, for which there is no decoder in the kernel or in v4l-utils. Only a
few buttons, like volume and mute, still use the classic format (necx).
This series adds a bpf decoder for it, and keymaps for two Samsung remotes.

I could not find any documentation for this format, so it was worked out
from captures of a BN59-01385B. The name samsung33 is only a suggestion,
after samsung36.

Testing:
 - On real hardware with gpio-ir-recv on linux 6.12 (arm): all buttons of
   both remotes, and for samsung33 also held buttons and quick presses.
 - Replayed the raw signals of the public Flipper-IRDB collection: 64 signals
   from Samsung remotes decode, and there are no false key presses in more
   than 130000 other signals. There are 8 spurious repeats, all in one file
   for a cable box; these do nothing unless a key is already held.

One thing I would like advice on: a held button repeats every 200ms, but the
kernel releases the key 100ms plus the receiver timeout after the last
message. The default timeout of 125ms is fine, but enabling the nec decoder
for the necx buttons lowers it to about 16ms, so a held button is released
too early unless "ir-ctl --timeout 125000" is used after loading the keymap.
This is documented in the man page. Would it be better to describe the necx
buttons with pulse_distance, like samsung_ak59_00125a.toml does? The timeout
then stays at 125ms.

The decoder was developed with the help of an AI assistant (Claude).

Jose Luu (3):
  keytable: new samsung33 bpf decoder
  keytable: add keymap for Samsung BN59-01385B remote
  keytable: add keymap for Samsung AH59-02710A soundbar remote

 utils/keytable/bpf_protocols/meson.build      |   1 +
 utils/keytable/bpf_protocols/samsung33.c      | 221 ++++++++++++++++++
 utils/keytable/rc_keymap.5.in                 |  13 ++
 utils/keytable/rc_keymaps/meson.build         |   2 +
 .../rc_keymaps/samsung_ah59_02710a.toml       |  22 ++
 .../rc_keymaps/samsung_bn59_01385b.toml       |  36 +++
 .../samsung_ah59_02710a.toml                  |  22 ++
 .../samsung_bn59_01385b.toml                  |  36 +++
 8 files changed, 353 insertions(+)
 create mode 100644 utils/keytable/bpf_protocols/samsung33.c
 create mode 100644 utils/keytable/rc_keymaps/samsung_ah59_02710a.toml
 create mode 100644 utils/keytable/rc_keymaps/samsung_bn59_01385b.toml
 create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_ah59_02710a.toml
 create mode 100644 utils/keytable/rc_keymaps_userspace/samsung_bn59_01385b.toml

-- 
2.43.0

