Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797130860;
	b=1XZFVq+fctb9W3AIHGgcNEqzpLZdatnjbxKc2H1sSMJzDbCAnkyV8sfGWQpru/eWAZzn
	 Tqs0z4ge1j14hn2LLe5qACsc8EGf1+XRcGksqoa+IreQi2yxteOZ/IJjBvJluJcbEcYhZ
	 IGnk69vicBs2+k/nnFfvWlGLfyLX4RyK11miU/a5rxiUcXJZLqBPtlSMxtZ0wZJw9tGbp
	 5FHPSseUDCuc20I9796nOa13vWCbWFzquUl0pFKWrmkerFXUb4er2GBkTwrCQBA+1oY4i
	 PoS84mtp1xlyyK5YBguj0MR/ZZwqMlJ23jqjSA1Z/dgQ/LOMaTC5oSdA6vkdpAtG0iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797130860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
	b=26ybIQ+/ieqyqsdBwLP0HF4Ctuwwm1ll+vOBx7kaXeUV61zbL+wADK2gEvp/MWWL9ZHL
	 SwJziulTWwklBh2+HbgMih+i0JxNojM+R/UhAYE+5zp8WszwpeoHNFXr1mYxjnHlUAK8m
	 VnVwDhUaY0qddIX31nnDyP73xccAglfb/NziMiv2FvvDX2w2e0l4ncWJNB5V0CoGEohIp
	 WCBhdHwwiQYJ8KNahtCMgN6BCyqKReZhQPylY98lhRKndreTh3CZ8aBLiKvlZOVLl1ih4
	 Hn5Lnnk83IOAG63c5iTCvrGHCnDjDS0cAG4ojDuFcmUiQNndoh69S3nTc3yivWmz1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcoB2pF;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56185606A31D
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 03:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56185606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KXcoB2pF
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so3504521eec.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 19:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797130859; x=1797735659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=KXcoB2pFZxM3INZkn91VNtKKRtG/ER+tl0uBfZ9o0YAEbR3NRma383esmJfz8H0BoT
         xzZYQioTEmhrFlkMatAZaSEcilo0KVOb8R00OkIlDOgVGE48/f65dPYvBKmf5PKmfVF4
         rWGseqbANDSC15XxBkoFcnQMgUtJLFp/CmnO1zm4R4OBUqfw6hQkIvgllhjNduuIjfd/
         UT1QhQRt0YDudy2f9EghD2xBJ6JCkd+IfGD9f70uJyx8hcdB79biTqKfMBbH0wfINY/z
         gMrBKtncDr9n5Q621T2t9hOz206H+VV/jIDJRitUZCx8Izfahol0R6IiGcdEMKMzQmhK
         3mjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797130859; x=1797735659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yROPdgtUEkydMtGMGFqMuoHpVzmNmwPSMn08PVNqyco=;
        b=CfJ4pCRb4leJgqPMtn4vgSQhOdwRNU96khzCAJR1IsfWrybUJmIsdma9uYek5PFjgE
         HafI0jtyUy++xlhc55oynNewizu8yCvWrQoBrHjbFJCX8NOcOKQxiMFeWIj+TZYVr/9J
         jK0Dvn5biWtZ++bvqSff0K+Z8lgMojDPHEUkEUfMsDQAXLlyrT+PTomOoD3L7O1B8/QW
         reqCSc6HmZA03xDn/3iEoI5Bb7HP6ynIO5AhybDrlyb5NbA+VFWOm7pDeOZXEuA3bET0
         QFMlmoduIKWERjM29ts/mGDfMW9F/YoxghTGpBpK+SjVURMEsCVmTzBdAesdiT8tORAM
         q1LQ==
X-Forwarded-Encrypted: i=1; AL+hErEKW5hJj3NhW+9BvhQvWQVP+Gnr1l/ssECwvsNP65mBZOGgKC9HvgicmB59kG3Bzg0jTA8xIiTwb1ea9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMr0gYwpeTkOJjLFJaKbpwCqJSbLNgrEJEsEoizoTcFpzQ1Qul
	m1fM29j9hFQgx+zoTQTHbnawTkb4mp3dMS4bF6ZzIPUvhYjMDZMQqiWS
X-Gm-Gg: AZFdTZe7suPl5gjks9thXGACf7Hdr/V8otoOmd7EzUQN/pzK26HIDOEyUlZZ4agGVQN
	N/ghLNDTY4ArtCg2rXUoRNGJP6aj6xyyt2UV54cCQ7IquxAHsZOGr/GXNKitAXuAEjMOFA5SDME
	wBcy+ELSRYg6fJ7SGFK1hZ1rMMffk5tz/BA3TOcWJF5LlxZtgN2wWCstpezH2vnsM3fY4pzNFLa
	3ZhS7l5I+jcoOfW6DdhZEP9e4hB+ChMK6FLNmNI/QYw4pm3eFYR7vS6IhRuMSrEnv4r9x1NxzgM
	N15HPr9pFKfWolXlO+SdrGndELOZBjvQc13YRzJREl6ohnfDBCsWfe7j/PG2KREfNMQg/S3K0qM
	cjC/6V8qp1WtgvU17j9Lpg+UfF0PP0+RPuAp+vvRVOjFR0n1ZyVXzv24N18Weosau606zoJrQwq
	DhTF1i4AlpCm95gz6tPfekDDqIlMndp1XOHbR5E1c0zHlzDR/h28bg/rz1MYM2fHmkOFH6NnbUL
	y1lS5QxNDILBLmfYVct66h1TwwbXBN7C8U2GAsxlX0a9nLhJFElDvOeaVcLMmoVx0KS8KvOGzMc
	FRnWskKJagkXmiwyAVQBAF2upF+MKiVZ1l06NexJWo74roSG6EZQKhSCKrBp7Qt2ywxMky/xOpY
	=
X-Received: by 2002:a05:7300:238e:b0:387:3248:15d4 with SMTP id 5a478bee46e88-389f61e2cf6mr3402616eec.4.1797130859321;
        Sat, 12 Dec 2026 19:00:59 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm22393924eec.6.2026.12.12.19.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:00:58 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rkvdec: disable the IRQ before releasing m2m_dev
Date: Sun, 13 Dec 2026 03:00:47 +0000
Message-ID: <20261213030049.1809090-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
References: <20261212092614.2751849-1-haojiang@stu.pku.edu.cn>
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

Hi Hao,

I ran this on real hardware: an RK3588 laptop, rkvdec on vdec0
(VDPU381, fdc38000, the only rkvdec node bound there), v7.4-rc6
(292ac9b693fa) plus the board's DT, rkvdec built as a module, decoding
with FFmpeg and the out-of-tree v4l2-request hwaccel. That kernel has no
KASAN, so I could not see the use-after-free itself. This only checks
that the fix does no harm on the remove and re-probe paths:

- 5 unbind/bind cycles idle, 20 unbind/bind cycles each right after a
  decode had ended, and 3 rmmod/insmod cycles the same way. All with no
  job in flight: I did not unbind during a running decode, so the window
  the patch closes was not exercised.
- The decode after each idle re-probe, and after the last cycle of each
  loop, gives the same frames (framemd5) as before. The rkvdec IRQ count
  in /proc/interrupts rises with each of those decodes, so the unpaired
  disable_irq() doesn't leave the line disabled for the next probe. The
  kernel log stays clean. Stock v7.4-rc6 gives the same, as expected
  without KASAN.
- JCT-VC-HEVC_V1 conformance with the patch: 142/147, one stream at a
  time, the same count and the same five failing streams as without it;
  no timeouts.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

One note for ordering: this doesn't apply cleanly on top of Detlev's
multi-core v3 [1], which reworks the same remove path. There the IRQ
belongs to each core device and the handler takes its context from the
core (core->curr_ctx), not from v4l2_m2m_get_curr_priv(), so this fix
would need redoing there; I haven't checked whether a similar window
remains (code reading only, not tested).

[1] https://lore.kernel.org/all/20261211-rkvdec-multicore-v3-0-4046795546a1@collabora.com/

Thanks,
Weihong
