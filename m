Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825650;
	b=gJHWTjEMlRckUwewDfw/wXQQ/ThZzqz6hV0AN6jMcjcSg8j6AsdQAKC9bRUkv4d+z02v
	 CNtNDaWZLOga2IJBEtxAyf3szfJyTRY27rMVcwL0RyqL9sWHp7Rh8L43Pd9p9x4VFAASz
	 MnnyjP0lyvdeVHmIvaXpP5ZbvRDQ/buZSOcQcM6PRgqw0uKdEtTms8lb7h2h15kCa3hPs
	 Bj+0IAxGc8YEgJYDLMNvV0mzg0/dG38PbnhTWN+L841nT9uZFgyqQDu6iI7mgGXbxpDkj
	 I/XGPg4Zbh0FB36DKxGfkj69ErwsGrB8LgDIL6TUz7YXtoYTquWQnwVTnI2cTvIQZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
	b=RiXFNxfY1c73kN4f+ONHB2XD2EkxFJOuECwEvsshxpoMtrvLVM3OKI5n9hmUFmtNn2id
	 ZC4KCC5yzgvCJZwt7G8BFWfzcQc4IVEECJZc0XU8f12UxmheVI/UVwiOknbDj0u+zn7+F
	 jaDaZFSldUSW83ElpFN/PcZaREBQqHXdryvx2H0OPqOl3cZDtB5H2G16PlMRfG7B3QzEg
	 Zb7/EjwRK0Lp3Y23DBOXIaagqr2ZFUDotvTYsmNpe7RvHDkAcxzPceyMRIftISzIPRzGw
	 qvdgyx1+5wbAwmPaHxZj6N/YE+p2qQA/fAmwuhhr1d8u8qbe+ekZOLxPA/HsREbOjVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOy3pdXj;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C56606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50C56606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOy3pdXj
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so63688055e9.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825648; x=1799430448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=wOy3pdXjzLqOzETlyuhUripHhjCIkwS4ZfS3207DK0kYrFFm4Rqgs+USKnqC867HkT
         6zDR10FXF1cwc/u//GBgRgJp62aGoW3UINMkAq2H9vjuAhQ3WbK0J5ugibcwHTJ1pcEL
         I6JJlPZLUccZCow1GqPmZVG99TpT0p3rxl2UyT6/VZeMvi+Q54HETxiGPvoYjtRCz5Wb
         u3CJlv8up4UsjYXeO2wfQLsXligExsT9u98UQgHPIHuJK2yh3vDPOMW5R3COUQFKp3tp
         o8r8J8i7fS/gCNYMyOJFrAMyWCxmYtn5IPLPn6PIfmUAnUX3pIZo2TCWTLlyMwpWpGql
         AyyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825648; x=1799430448;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=tyoGQLPvKXUI6IF4l/Fyc8VJupAlUKoDkGn5k5qyBTEgUsCEo+lkyA+Wu/IiShrfbn
         +5d0WRKmpRWW7TPIBBuEBJdknbG5RwUt4hg7exzGzvBGquPH2XqfvX1OyCVHH+YrJRnG
         LxeHdd1yTmRYyFEVDTOiyHDax+o9LEFz7rwxEaPo5hr//fGi+i6JdvaDu3TlJ1FcFSpm
         +MlR9eYeKyaRQnEHB5aYaUqu1LREwEdnudM2R6AXzL0nWy24aFoRlIoZMAFxae3nctSK
         iNDzGINvuQPUO31i+N/Xn8qjBK3lLdDsIqbqpJTUKPu5zkQZx/UKYmuE29EMNq4TIBbx
         uZZg==
X-Gm-Message-State: AB4q+uHMKryMDaUkn/Ft67wQQxvRcVidw1npCq3iPrhOUJWAFfNeirw4
	uL4EJxmR6A0lKWDZxZ+BeSwWaZ+v0VqVOkSkdVyhE73FBszoBgHPMg9BJj45+6TO3dc=
X-Gm-Gg: AZFdTZeSzMDzUteE6CUTcBKwHKRu+1d8GExIJJk2hPxosJZECVyzKkwkDs8+dyEqkfs
	SbU0pZz7QUnLvNT3J9YsqUJCaqVzcQXLcRMJVMTSPCJwWCoAvfjE6sGTrL/uttIxGqErtIebGoX
	TJGgCN/3X6qsWqMXGT2QASS0pBycL7bmlTfYAxoBYhhVwZE7RL/TT5ym/HJgE0NO8iYqGPnkMtn
	rLy8vmGyC9UdafrPsUk+yJuEUWwKX6bfZ/QED2yVcZVn8QdHGZ/vTVUs8t/XUKIqRtZYMV4lfH4
	oi9m9ctM2KE89H4Ur3fIvGHmQLj5O4bTRxuYuqovl9R6MATieQqAWFdxNrxDgiDg0/5F1l1gf8h
	4msqjJ6tkVduOxBYB+hr6d9t7/DbA4lauSipGte42xCSmr+NAbRpzIW1uH62UG3Gc654vLIsZIa
	3tIdgr1xx0CbusTzmA5jpjvHI8EzzGlw+PSnKuBWPY43mNQZ5E570Np9xAllXmJu9iCjqpy4HCN
	Ovee8jm4eJ3a6b3eGIZ4zYyVXQ2j8E28y6k5tYzOW6y+kCx9RIqs+GSEelRuJk99F/sBsa8YVJe
	MyMUU0AgjGWb2dzS1eTk0R83JavY0P/xzXVXYxhkISLJ6YmDNAPahZN39/O5ct3ML+7UIoY9Q9X
	h5AkL50tUUb2luO7dN6H8
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr530177785e9.1.1798825647467;
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 00/10] media: meson: vdec: vp9: fix hidden frames, stalls and lost pictures
Date: Fri,  1 Jan 2027 18:46:49 +0100
Message-ID: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This series fixes VP9 decoding on an X96 Mini (Amlogic S905W, GXL). Streams
with hidden frames are decoded wrong, freeze the player, or stall the decoder.
Patches 1 and 3 are not only for VP9: patch 1 avoids a freeze of the whole
board, patch 3 a stall at the start of a video.

It applies on top of two patches that are already on the list:
- "vp9: fix NULL dereference of prev_frame"
  https://lore.kernel.org/linux-media/20261231162520.4873-1-sancelot88@gmail.com/
- Doruk Tan Ozturk's "fix use-after-free of in-use frames in
  codec_vp9_rm_noshow_frame()" v2. Patch 4 fixes the stall I reported with it.
  https://lore.kernel.org/linux-media/20260627063905.79363-1-doruk@0sec.ai/

Patch 10 works around the firmware, and also answers my mail of January 1st:
the lost pictures came right after show_existing_frame packets. I do not know
why the firmware misses the header that follows them.

Tests: I built the meson-vdec driver of f69035c81d74 with this series and the
two patches above for a 6.12.122 kernel, and ran it on the box. It was only
compiled, not run, on a mainline kernel. Decoded with ffmpeg and
*_v4l2m2m, every picture compared with the software decoder:

- VP9 720p, 600 pictures, 279 show_existing_frame: 14 runs of 14 bit-exact;
- VP9 1080p, VP9 with hidden frames, VP9 cut so that it starts without a key
  frame, H.264 1080p: bit-exact;
- H.264 then VP9: 12 times without a freeze. Without patch 1, the board froze
  both times that VP9 came right after H.264.

Without patch 10, the same fixes in my 6.12 driver, which has other local
patches, gave 5 wrong runs of 6 on the first clip.

Not tested: resolution changes inside a stream, 10-bit, other SoCs, and this
exact series in a player.

Known limits:
- a frame that was already output is not shown a second time: a clip made of
  repeated frames gives 200 pictures of 208;
- a show_existing_frame inside a larger packet still goes to the firmware;
- at the end of the stream, a pause of more than 50 ms while the decoder waits
  for a CAPTURE buffer is taken for the end.

The analysis, the patches and this text were made with an AI assistant
(Claude Code).

Stéphane

Stéphane ANCELOT (10):
  media: meson: vdec: do not clear the isolation of the HEVC core
  media: meson: vdec: vp9: do not deadlock when the buffers already fit
  media: meson: vdec: resume if the CAPTURE buffers already fit
  media: meson: vdec: vp9: give back every unused hidden frame
  media: meson: vdec: vp9: handle show_existing_frame
  media: meson: vdec: vp9: do not loop over the buffers in use
  media: meson: vdec: vp9: wait for a CAPTURE buffer
  media: meson: vdec: vp9: wait for a key frame
  media: meson: vdec: vp9: decode the last picture completely
  media: meson: vdec: vp9: show existing frames without the firmware

 drivers/staging/media/meson/vdec/codec_vp9.c  | 226 ++++++++++++++----
 drivers/staging/media/meson/vdec/esparser.c   |  40 +++-
 drivers/staging/media/meson/vdec/vdec.c       |  29 ++-
 drivers/staging/media/meson/vdec/vdec.h       |  10 +-
 drivers/staging/media/meson/vdec/vdec_1.c     |   7 +-
 .../staging/media/meson/vdec/vdec_helpers.c   |  41 +++-
 .../staging/media/meson/vdec/vdec_helpers.h   |  19 +-
 7 files changed, 307 insertions(+), 65 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
prerequisite-patch-id: 5a1177092667d9457e7941dba453af207a6d02e2
prerequisite-patch-id: f2293d2fe360dda8f22634971878b8f457579eea
-- 
2.43.0

