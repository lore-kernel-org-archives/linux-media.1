Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007756;
	b=4hvrY1nO5sHI0FfaCmz/lWpHha3PPDL6bME+E1vxACEZjb/W34QXm5ByycC7Wv/phhwL
	 +TVRT0gAHuIWU0onmF3pxh0TdBqmxIE7R5AKtgNOCOdZWtmIUIulrncNfEVsvEKEF7arN
	 rcgRdA8t5Geh47IKjdoxJGBNfzirJBvS+urr+gKbeazPsQLyuD9pV7aviLuEa3YEIVN8U
	 x5XnX0Rn5HK4XTur8QVbAMXQeLD8KjAGy6ualHJxSy4McAa5qq9w+TDimquuWuKt+7PlY
	 VPHaVa1lrKeHWfWTKLoGghfeen1PFrwQniAI8TKzg1/Wcxq1imBVd7n91+p6jttF0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Pf8GxfojjnI+t3JCAy1n1/6Ow0CvCjB3ydTDmMWqMD4=;
	b=1A2tisVTYL/Cvd4N3U7ccZaNcwgC5XG2eJYZ6ij1RNFwq8BTRHusvLR92TWTouRYlC2a
	 fjYf3qUlfWNxrzd01glpdPJHW8Hfkpprqfa4dXm+URVL0G1zREIlv52m4AHIMJuNb4y7N
	 0PqDzIz1WgSRdnzAEEwYd+umwtzrdQZJiYKG6l3n7yuoQeLO4Tl2gXa2jgZsr+bdifdtt
	 fmnv7lqiOWgjCx/lQVKNVYiHTovnwIGjs+5Sm13BP0mWWhbHxMykfQ1QNaKWAlUhKHEb6
	 BavvMEwA5znH2sj8RsU/V5LVmYFL7lAzrKPlGOvD6Ojf7Vuy3RabHXHOHDQnI1eatSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A8E7L/Ti";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B6AC606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 16:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B6AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8E7L/Ti
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc20334795so10714095e9.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 08:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007754; x=1797612554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf8GxfojjnI+t3JCAy1n1/6Ow0CvCjB3ydTDmMWqMD4=;
        b=A8E7L/TisMPylVeZGjPLoJWxEr1Xj1kPFZCRr/HiHAife+Eq3LeoYqchGOydvux35K
         qQLn/PywzlAZri9SX7MGM5QCeMG/n4VTr0NeXGLf1GpUGjHr5GHjAdVvYCZVCpd1302m
         ga8TEgBoDBGLfdzWYmPH6dZ0NiH29Cmo510TX1T7AkzjQQeUyeni0ABHCp1OtWZP6hKN
         +yQYaYJ3xKI6zKWd5W0tnshbciwKkRDMGrojAd+X9STeDsrAHJ/KWBIZxA3oDbi01jSY
         V30sR5NbgbNXlK7WKD2TPiNxa84vtbEeBQ/FwWon0LPl1aAjkmgAZn4taFtDeF1Gnwjg
         I2yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007754; x=1797612554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf8GxfojjnI+t3JCAy1n1/6Ow0CvCjB3ydTDmMWqMD4=;
        b=yVCkE+tkSxFN/QVHfUF4EsALRldDC2AJpGMt/2vBFZTmJiCfOhI3CSSSxu+JoP45fk
         YYA3WSbq3tU3x5QpzqONQFE2OrNDJN6jhqeDX2FCIl94fdskaJncHEQsfQu8jKQ45Toa
         r76BKc/VRCMkkrLjx7qzpx/1eJbD5ewIKGUqPwJ2nls28SrqyAX59cQA2F/HFb5VjVcd
         17zyKcWnbA5gyGKHTRJkDE00FdA+XL/wQgIVep6yIi//HIRlo+6UtY8knX9FGVFM2Spu
         k9Gb538P8+Ax0h+z3aYm6to2kpQOc6ORLo444t0mnNuo0zuKBqCFqhQ3rRYEumHtMUoy
         +yqQ==
X-Forwarded-Encrypted: i=1; AL+hErH7Zy5i+y+tlc0dWcpHbcaT16t2rJNpYggua5mSei2JXuebLvhRcs8uiZ2Dbgf1XayhbjNL8/CVKct/CA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WK8iKHg6qhpP8S5NitgkG8ohXRgKbmXvITJEumD7tI3qOOO7N
	FuBh/ygfQf9A5vLfoFRBwePpugWuXuJia0loTlzEINUbvn5/RELudZc7
X-Gm-Gg: AZFdTZfkwWNdyRaAb2LSXqFRylp5C/xjKD7bYAhsMYMGr+px2Lh+jNAA0HpeR1P/t4D
	TU/qHMng+Asv09sLQ6JBB3cRQEqVPHCCmj1U5gr52rkPVnoAwnaeblWoDF9Y0xZLsSvUjMhENMT
	BNHmVau5SbxaZ/jAjgcIND9V4Iu3a9uHRxdlm3EqGJ/CfuvnQHFtCwEaG+XOVpHOQpM2EeWRB/E
	/XQnab8HkJto1GzVKv6SZfII0C1Y/9j36DnwhbmnFOwkbX4pDy/tMTcjVthm1Cljwia49SAm2J7
	QMMRT5Z3uYdNHXywKcycdThw1cvA2ohxsXR5GhL0DxnblB+Ysd9NkVkzIAeoAt8K8UrlS6gmnay
	hi32MWAhwG6M6aEXE6kPd9/MNaqp15dX187c5YK5CJEtmMk6XtkZG14aMORAJuCkNJDWBSV7zpo
	hki5mRCIEORA4/n4oXN06LpWn3CbhM5royyEnCNLXO+OggM9H+juqXgiSQ90ppWh9YIFy247MYq
	eLhASYYCs8WMUfBBmIr745VYK+SJU6yl9h7oQKCXWduDzIyqPAn5I2x3vZgE9ipYelRgP+A2mr6
	r9DwRCR6ye4nsBFvkMAVInkSffqYrOusWdMDwa1m2ayxp6zPLkQHpkywsseCCLFMQwWA5Px02yV
	fzq7BswgXIyP0Wrl9ptVVp2MCNrAYZVZvkHSU/HZeYFyzEdSu/zfIsMbqZ1Baegbv0yZvFVqC/w
	==
X-Received: by 2002:a05:600c:3e07:b0:4bc:277c:1fcc with SMTP id 5b1f17b1804b1-4bc27a58b12mr70942155e9.15.1797007754380;
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
Received: from john-desktop.home (86-40-67-107-dynamic.agg2.mah.chf-qkr.eircom.net. [86.40.67.107])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm65544935e9.15.2026.12.11.08.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:49:14 -0800 (PST)
From: John O'Callaghan <johnocallaghan@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	John O'Callaghan <johnocallaghan@gmail.com>
Subject: [PATCH 0/2] media: support DVB-T on the RTL-SDR Blog V4L
Date: Fri, 11 Dec 2026 16:48:45 +0000
Message-ID: <20261211164847.1091869-1-johnocallaghan@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The RTL-SDR Blog V4L is an RTL2832U dongle with the generic 0bda:2838
USB IDs and a Rafael Micro R828S tuner on a 28.8 MHz TCXO. The kernel
attaches the tuner as an R820T, r820t_set_pll() then programs the wrong
PLL divider, and DVB-T never locks.

Patch 1 makes r820t treat the R828S like the R828D in the VCO fine-tune
check. Patch 2 makes rtl28xxu recognise the V4L by its USB strings, as
librtlsdr does, and attach the tuner as an R828S. Other R820T devices
are unaffected.

Tested on one RTL-SDR Blog V4L with two Saorview DVB-T multiplexes:
before, no lock; after, both lock at C/N 32-34 dB with zero post-BER,
all services scan and recorded streams play. Not tested: other R820T
dongles (no code path change for them) and the full RTL-SDR Blog V4
(R828D at 0x3a), which this series does not touch.

The V4L's switchable HF upconverter (GPIO5) needs no handling for DVB-T
reception: lock was identical with GPIO5 high, low or untouched.

An AI coding assistant (Claude) helped to diagnose the problem and draft
the patches. I reviewed them and ran the tests above on the hardware.

John O'Callaghan (2):
  media: r820t: skip VCO fine-tune correction on R828S
  media: rtl28xxu: attach R828S tuner on RTL-SDR Blog V4L

 drivers/media/tuners/r820t.c            |  5 +++--
 drivers/media/usb/dvb-usb-v2/rtl28xxu.c | 20 ++++++++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)


base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.50.1

