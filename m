Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798348596;
	b=eZgWtr4mVwA+LHxhTGxIQUazivLpsfWNxRMYdOoP004WwNz2PFUcdwlWoYy300XM3MUn
	 GYBSgsaN4J7Ks2EC+MtG+UMD1KE4cLN9enZ1t03zOMZUPR7Z0UA6nRtPyCXeAxixMD2Yg
	 3v02x0BdclkeYVIgw3XtOnkAtAehtFK6d90RofXW3X7KyQNJLtNNl3EB4wy3ZnfTcBEb/
	 bA3JILS1+YUHmsi2ZrK7wp4hdykD/eXzF7zNysfM4m4xkR3eZglkEwCDtXuDUsqIYI3+3
	 5eXu4dpS2iSu1m++7xiGg1aSHezfH2lu2foI5S7fgoUSj+adEVcfwU2bdSnMJ67jjxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798348596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
	b=XnAPBr3R0lXgWwlqqdDRtmkLlV+aAebSGM7Xrd78WRx6PQDcX9fhqLXSyn6MF1rUHlJe
	 Sb8VSJUMTSX22IN83nXKrPJD7/5PgZB4XybSakJVga0hmYxxwLouilTU/fnW5gRaKhsuU
	 WgRUxzwri8fzAjFz+8H32PUuELmttHSvflimAqSJRu0/w0EHh3RIjfjsscnpFZ3aVFS/e
	 llu61v7zi/SGwN9+drnmaklG7XVwHokEOWycNoby88Iag/mnNsA5hUhkNnm5s3GEKXei8
	 /j66PeoRLSyoyLNpy4Vj1JEgshc6xQBGT7XJ4SwQ/tTtOeFFjzh96a/pYXGltK67+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TBHr/aOm";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDC0606A31F
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 05:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCDC0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBHr/aOm
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so3922183a12.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 21:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798348595; x=1798953395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
        b=TBHr/aOm4c/jEpqlAfs6Wk5KRJmMtkqAWrJ58ym5/46yINxh+gMp0isElOwoSD1WI2
         RCaDJoyMDV8fInzgWYt5FyazYswPRGQUbHaEOd90yrN4bbHumtTDyhOTZjMiMxt2N/wP
         lCF4HMQMyp0wsYT7XSYhv1JrC0UYk3nPcoRkCQaYy3/JVtS7AXUmhGglvBDPI9tTqSaA
         ptXo+JLZ89VKY2D8hKoOJ/1NAD89TBAkTfHIN+qQio8g6jpjZr/QfVJ7hK6WoYbNDJMv
         BEMZfLFmBCgY8QtKWqg1yMZ5NM6X8YHlVGnuXXTeWIEU+DZ+ZTbodphI9iePrmi7SM4f
         oHxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798348595; x=1798953395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ePGUxi6LOKw7Z9klM+qYByM6dyONza0PNlztKHn42Ao=;
        b=Zb3/TTeN5/yfrSrO7NgHC1ap1/jZ49zmofzDwbILHDhWJjY/8xwu+rOX4yAF3wJins
         qeMnXsuqU/yeDjSzuM2kbuYlh56ps25ofxDAkSsw629BTzhxMEQqSHrau9HIQonpTex6
         hOuvWzOE0KALl5glpkr/p/+bLbMGuAIe7Pmlgb8tkcha4kV/ll5sWvad117+kB+T3RMM
         OSWXXyNYMw2mWLogjKijoBGexEVLge0Mh4o3ZwMzPrV8A/xImGCLXJcgRUFySiAq+Di8
         EL6txCEVOzflkRn/rQF2GeC/kdYsok8pzejAJnMliTRywPlju1l/KNMN3EejEEYpFBnF
         0XuQ==
X-Gm-Message-State: AB4q+uH42bGpsmRd5/BLMWYzvYCMq0jq+H1gurh4K+Qho7ZAfhvWtXmt
	mb67kAkwk+1ItC8uy/8lqjwIBWWvUT1ovOoiCGZo1UaIroFGptYVf1vDFbSws/fS
X-Gm-Gg: AZFdTZccePGOeBtq9XOQOTlvT+Vp2FnXw1vjiXbsLxlxSx5yMe0fHfZUmOfaNI34FxG
	khlw4WDOhBaxhdC9+vaA78iV5Uh8X+mPtqHsLLpiLmN3MjSggDiJgoTe3zxzs513zRN7tREss7T
	CgfsG/gWHtMTJ1s22SaWSIRgeCLiEpXBvgZ1lNqRXDJ2abHo3/Tzuuxc+64IfgBKpGNSmtOoGJg
	Qv1y+s+1BXQRYXW31/6WPMBl/2Q7Bl9FH+05ZxrXLu9OG8WRGVBLzAQ3C1ImmZliAvCC3U/7Ahl
	aZLRQub0KBpMlgEYkbuqiJdwdwRpDEh9dl3TKWwryZa0XJnYicxk853oR3HAZC3VXyo7+KrXr7K
	yUU2na1pXD0jW/PCaiJ9VgLefvhVaPabNi6t2y1jaHL/+1OaPfH5YXJmgkBXqzX54nYZW7F85zq
	zQlTl97iMM2/Vc2BEoK/qTdn52tWfH8Qh+bf3E1aLUKLuvAqGuMDS2ntKD1m4PI/cNK9r31Fl8d
	Szv9C7OXukbok1i96CD4glggv8wiwepFBM9vVqBfcfc6647vk5KwF75JBko4NDJz94HvzcnSo22
	oBn/jKftDIQIAG9BtyS+HeOklqKYJyaT2VoJWpPzEBtcRNd5hMr2z4U1lA==
X-Received: by 2002:a17:90b:5286:b0:3bb:7487:6387 with SMTP id 98e67ed59e1d1-3bbbaebb5cfmr12725570a91.4.1798348594919;
        Sat, 26 Dec 2026 21:16:34 -0800 (PST)
Received: from Arvin-PC.lan ([2001:56a:7f05:d500:970f:9522:a715:8755])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm32468769a91.3.2026.12.26.21.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 21:16:34 -0800 (PST)
From: Arvin Sonuhi <arvin.sonuhi@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Steven Toth <stoth@linuxtv.org>,
	Devin Heitmueller <dheitmueller@kernellabs.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Bradford Love <brad@nextdimension.cc>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: cx23885: Add composite input to the HVR-1255 model 22111
Date: Sat, 26 Dec 2026 23:16:30 -0600
Message-ID: <20261227051630.8301-1-arvin.sonuhi@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The HVR-1255 profile for subsystem 0070:2259 exposes only television
and S-Video. On model 22111 rev E2F5, the supplied Hauppauge adapter
also accepts composite video through the S-Video socket.

Use the composite route and audio mux from the other HVR-1255 profile.
Append Composite1 at index 2 to preserve S-Video at index 1 for
applications that select inputs by number.

Signed-off-by: Arvin Sonuhi <arvin.sonuhi@gmail.com>
---
Tested on a Hauppauge 22111 rev E2F5 with the supplied adapter
matching Hauppauge part 6021095. I tested only this revision.

On Arch Linux 7.3.11-zen1-2-zen with the distribution cx25840 and
card 36 autodetected, I verified the input indices with v4l2-ctl and
switched from S-Video to composite and back. All four composite starts
captured 16 frames each of an NTSC-M chart at 720x480 YUYV. The chart
matched the generic HVR-1255 composite route. Audio was not tested.
The AV core firmware was unavailable.

Default v4l2-compliance 1.32.0 output was byte-for-byte identical on
separate fresh boots with the unmodified and patched bridge builds:
48 tests, 45 succeeded, 3 failed, 19 warnings. Both runs failed
VIDIOC_G/S_FREQUENCY, VIDIOC_G/S/ENUMINPUT and VIDIOC_G/S_AUDIO.
The input check stopped at tuner input 0, so I verified input 2
separately as described above.

I used ChatGPT and Codex to help prepare the patch, commit message
and validation scripts. I reviewed and tested the change on my
hardware.

 drivers/media/pci/cx23885/cx23885-cards.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/pci/cx23885/cx23885-cards.c b/drivers/media/pci/cx23885/cx23885-cards.c
index 95a8470..83263ed 100644
--- a/drivers/media/pci/cx23885/cx23885-cards.c
+++ b/drivers/media/pci/cx23885/cx23885-cards.c
@@ -361,6 +361,12 @@ struct cx23885_board cx23885_boards[] = {
 					CX25840_VIN8_CH1 |
 					CX25840_SVIDEO_ON,
 			.amux   = CX25840_AUDIO7,
+		}, {
+			.type   = CX23885_VMUX_COMPOSITE1,
+			.vmux   =	CX25840_VIN7_CH3 |
+					CX25840_VIN4_CH2 |
+					CX25840_VIN6_CH1,
+			.amux   = CX25840_AUDIO7,
 		} },
 	},
 	[CX23885_BOARD_HAUPPAUGE_HVR1210] = {

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
