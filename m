Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640498;
	b=D/7/QZOrzxbhaXXifc4zgmYjY0r5L1vXrqem05Y2gvSYQLOO3V+KTnwTjyXPnQBi8yeo
	 OkAg47xeXJsBDumkkqKdladxMHBpoDAuSm8hUoxDlelZcsRpZAd6neIU61JBXE6UpNSkI
	 0+jzhuJnWiSHkW/G/lcXz4YSq84sQRrof01CYjNXteu/9OKCoT4oZ6kJR6CXE8gKb9yTv
	 kqgACB6xiGZQhmyV4KfiFy/iIN+whUM5fThM4UIV0mgCf/s4A+x/o0Tj+SIIT+YEXpTNk
	 ezmwiPwP9RendH+0i8L+KwHP0zl4QpDqhlGZtI7Suix1ZVnLIOb5dgTAaK9wpU85ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
	b=BMPsZcPDyV+WeAZz4ocW3Di0yOppJN5hXhYToVOPSLsPtIghbS+ULYtqelC6PWzEPgFM
	 W7fPxbC17pfTx8ph+903CidKw74WgMRwcFDhFxAhYxAMilnGaTZLuvxMH8mT+NBM1iNca
	 TbNl10aAUKJkCx00/eVHt5l+GAyeEe/M+9IyPL15BJGgZKofA0XHktbz3KPDTpWQxbfr+
	 VyfWZzfkyHuJ/CNpFAIrRk4gbVn23PLBLxftHcY40iwoH68pl2rpWMMhCjsogEJX8jPTJ
	 mE7nsMH+YBAKNR9nP9uTbFSTozHZuhV9bQcX8v0Q+1vO+EYkpYHTVRAdTb9v0fQ+9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aOBTZs/V";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115E4606A32D
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 00:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115E4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aOBTZs/V
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso899100f8f.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 16:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640496; x=1798245296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=aOBTZs/VUfDVItZh62i4jJA8Y9ZmpWeaZbwPU41sKha/JlZsYpjQ8SIfib41xPYu38
         zk53uLEAssKfLeYrwUWppxsbJwKTKvIKfyR34H9zbxAMsMGNpxTJe85BjDzGamMOSm67
         Rlqs746JHOyfIO6ueLyEUO0GA3XWeOTyHCFYSnFs675GLXeUDoeafq3f4IQRWwB07zgZ
         N0XSZMKqzvoiuoaihlkDUgOzLZDkqgUo+rCFHA8rJnG+5QU1Bz7gbyYxTwFBl1aEd1VG
         VEWCN8wScHUZI2Cpu+6BHXPeh1o4f07sIJOxmDZQDikZiP5+8AKF8zGHPxvh7i5PaLav
         98Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640496; x=1798245296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fDlBcslp8GbsbVIWH70ZSuBKkaWco+/lYE0YumLBes=;
        b=oLG5fTYPaPYLxb0a+BsF6K52lv728RWVhUQoJ4dK8iNo4bcMe3Yy1/djE3svvs+pDN
         7chTOg/uBgJpasddagouSUdlKXT+Q9C8rjmHb2SmQaZD3/D4KG/Ogyz88c7JD5Hd+AtU
         L+SnnifqahdOqgoJb37IF1evmSfG4VK6UlqbmPfKP1gyEMq+R0XcAwXSZBhpQ4yIVT4Q
         Pmfc+5Mm3kIL86ijaYGrBQqoeaoYZf8R7A2jLDle19RBULPPfVGWCGcTrR5rH+u1o6qd
         YMLxE0ObFG2+AM6xvqwJRMrHRpS83yt9VZhobe0M9ALG1sc+sHr/MhuKPWZyk+bE783s
         Hc2w==
X-Forwarded-Encrypted: i=1; AL+hErGXFWWUDLIL1rW9V0SDVz9JT35+n+Vz1v19QYeOHoKvr5eMDravMpRVuYmuCDSh91YOXEFtLdjsh7Od0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4uESLGmTNC3q8Z5v1eRuATqCCMrNetL5r0q0SZBZ5ioZak1Uo
	y8xnOYM/4XAfR3Hl6Mh96YXMcP3j5RyjLSAtcK+k1eFAWuYiZ1rrlZtA
X-Gm-Gg: AZFdTZc6iFFkPKEJOmd4y/hj8SWjDUcXJCaaymSC8ySZpAfxmGQWn54sWy0n9bh9Y48
	Dvpq2vXtoNEqusaMs4muYM2ooJjqP47u7Llk5XmRyaLPeqja8OITvLHpksERrjJa6EfiTXV7ctq
	EiV0CceLpnDJM8aNBBwNqkFfAY1FylE6elV6vw6pRhK2csOj4IXtA+x1p6i9c7oQ4DZFuaRrLkR
	wSjup9mIodS9v/YSWNtb7YKrupLBeOjfE4d4GRMoyxMJDFxqUYAYQiMYxRIEKNxT2EE4cB4Jqwi
	0LA800aMPcYjZIzeu5Lrvdy6NhzFiWOlQsHqfeKYYp8z76kzsK/NoQlb59gK/0JGgbxPBU3FqfX
	C0zUuqy4iaatVj4TSe0qQQDluYQkH5T29zmZy6ildNESBl5SAKIEJP8w3AEM5264a8MeHUxh/Go
	zR5mc+4x7sKDlewwmwRLXwkFNLyVUtKqjtVFh3/wKWawKqavRcakTCVNJ+vYP7lDDF52hc+N6NH
	E21iMJxlX3SniBHE4Cd56oauDzdYWrAa4RBZrCzsBPbuOFFoQxqmM0pYBipmSi3RcsdJB2EOSDZ
	TMK8+kHN3qVnjtXEQ5dmsKcuOxqVYWt7fOeDqNlvxYJ5T3oS+f5AmgPvNWq71ATjrTCXlhZof2k
	xlNLjLGSHT14ZYUUPTHJIGplm9qLInNcLxO5CMgL3aBNllCRsYJixPuJTKtT4dw5kD1JmyRDJkT
	hHu9xM8VIJ5F2RUtm8vAaOsyxZSWqtNlLwV6Hs3gfGgmuD3w==
X-Received: by 2002:a05:6000:220b:b0:4e9:a85b:f00e with SMTP id ffacd0b85a97d-4eee2b3b47bmr119039f8f.21.1797640496298;
        Fri, 18 Dec 2026 16:34:56 -0800 (PST)
Received: from localhost.localdomain (2a02-1810-ac22-8200-58c9-5e0d-cb04-ac57.ip6.access.telenet.be. [2a02:1810:ac22:8200:58c9:5e0d:cb04:ac57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedaad6e5asm342814f8f.0.2026.12.18.16.34.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:34:55 -0800 (PST)
From: Kevin Vranken <kevinvranken@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	David Heidelberg <david@ixit.cz>,
	Christian Hewitt <christianshewitt@gmail.com>,
	Marc Zyngier <maz@kernel.org>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Dang Huynh <dang.huynh@mainlining.org>,
	Piotr Oniszczuk <piotr.oniszczuk@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/5] media: rockchip: rkvdec: add support for the VDPU346 variant
Date: Sat, 19 Dec 2026 01:34:35 +0100
Message-ID: <20261219003435.42273-1-kevinvranken@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795279680.git.daniel@makrotopia.org>
References: <cover.1795279680.git.daniel@makrotopia.org>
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

Hi Daniel,

On Sat, 21 Nov 2026 16:55:40 +0000, Daniel Golle wrote:
> Fluster on a NanoPi R5C (RK3568B2), GStreamer 1.28.7 v4l2sl decoders:
>
>   JCT-VC-HEVC_V1   142/147
>   JVT-AVC_V1       129/135
>   JVT-FR-EXT        65/69

I get the same scores on an RK3566. The board is a Miniloong Pocket 1
handheld. The kernel is 7.1.2 with v6 applied, plus "media: rkvdec:
Handle interrupts without a current context" v2 [1], and the vdec runs
at the rates from patch 5. The decoders were GStreamer 1.28.10
v4l2codecs, through fluster's V4L2SL pipelines, with the Hantro G1
decoder unbound.

  JCT-VC-HEVC_V1   142/147
  JVT-AVC_V1       129/135
  JVT-FR-EXT        65/69

The failing vectors are the ones you list, in all three suites, and
all the Main10 vectors pass. FREH10-1 and FREH10-2 also ran past the
timeout here; with a longer one they pass, in about 150 s each. The
kernel logged no decoder or IOMMU errors during these runs.

For comparison, v3 on the same unit gave 80/135 on JVT-AVC_V1 (through
FFmpeg). Luma was bit-exact, and chroma was off by a few levels from the
first inter frames onward. With v6 that is gone, which fits your read
cache explanation.

Two things from runs through FFmpeg (Kwiboo's v4l2-request-n8.1,
b57fbbe5), in case they are useful:

- On JVT-AVC_V1 FFmpeg matches GStreamer, 129/135, and the Hantro G1
  gives the same through FFmpeg. In JVT-FR-EXT, freh12_b and
  FRExt4_Panasonic_B fail on VDPU346 through FFmpeg. They pass through
  GStreamer, and on the G1 through FFmpeg. Both are interlaced, so this
  looks like FFmpeg's interlaced path on this decoder rather than the
  driver.

- HEVC through FFmpeg decodes wrongly, as your cover letter says. I
  tried Detlev's WIP sps_st_rps patch, which leaves out LT RPS. The
  decode errors went through the error path, and with [1] applied the
  kernel logged this 33 times:

  WARNING: drivers/iommu/iommu.c:2257 at iommu_detach_device+0x88/0xa0, CPU#0: irq/32-fdf80100/13914
  Call trace:
   iommu_detach_device+0x88/0xa0 (P)
   vdpu381_irq_handler+0xec/0x100
   rkvdec_irq_handler+0x30/0x40
   irq_thread_fn+0x24/0xa0
   irq_thread+0x17c/0x2a0
   kthread+0x104/0x110
   ret_from_fork+0x10/0x20

  Each was followed by "rk_iommu fdf80800.iommu: FORCE_RESET command
  timed out". The decoder recovered every time. On v3, without [1], a
  decode error hung the unit: there was no oops, and the console showed
  "Frame processing timed out!" every 136 ms until it stopped.

Tested-by: Kevin Vranken <kevinvranken@gmail.com> # RK3566 (Miniloong Pocket 1)

Thanks for picking the series up.

[1] https://lore.kernel.org/r/20261026124808.642373-1-a.kazinsky@ideco.ru
