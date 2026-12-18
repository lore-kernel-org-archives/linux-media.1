Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554974;
	b=EzBqwClKIMRG8gU3g6/BXNEgVzxHxEv0U8VNygMXSxchOQ+8a6U6vc4byp5jlTmV+Yor
	 mL2FTgqVogHOoIij7hy+uYRW2J49fnziKpJeRJekPUYHPyBocfpIMw+bs/wlk/VX7HOsh
	 PkaCxJ9EkEcoBFpymbCzg8hIJQ46XzUAdhd/lo1dXpyNPDxQfTsUwRUL3hd53cO6MzZ3g
	 7xjalKtg8krENqU6dVXHfdawsrLgRbLYUe6ZvQp0ZPJo4A8GElt2ITzJqU3FGbIe6T8PU
	 fw5ToxvvYIdMonPneC90cnD7ADzymNSZXZXsPLTi5NPa7deZrHHX9eBBCAbTbn1YJxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
	b=ARvs3tWxXo2acB6kxg8OhHqnfGV2DN2Lkh/his1UNNCdfDcf0VP++At0of8bDf85dF5W
	 MeiSVJgG7lHOSGk1s9R10hGU3YJXlgN1FLMzVPMzERu/eGyiuH8UuO+2HXxw1EPLQculM
	 YE/ms7eICv4HUxCVvPK6rwiEhYo08ZnsQMw5IgNk+QFGlIEHs02zSZQ7ZJqjbSXE8XYHD
	 2PaJy9tN5VIRojulVKKzdlwSmm/N4DbOIRyiETsxzIMWfv+KKLuH0d81M83RMvLccPzuX
	 a2NoErkXkXt4G+SOXdXdPcLqb/s0zX7YZHzQSzzfTrxXa0NffuqCjByqgvqANxcPnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iwRck/Xg";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0B0606A323
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0B0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwRck/Xg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1908226eec.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554972; x=1798159772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=iwRck/Xg/zurox+uzhOyY5T5U+Ecvo56WjAxntmJYg+lSTcaqLFgn8H0Yp1hZxsCMT
         FNCeOd9761oIMK+9Hk4DYtx0YYg6ugEBmwNvxIK7zHxCUaJcB1RnELFiIWNMqi7FPQMM
         dfx7z0vgWz0WZuGr8UZuJtmX6+TVKO2qsZJdv11TIz9NFk7h/IwHjbGVY+BMPXA4sgaL
         kIQDLD6KHGEHjOqS6bjhxk/ju3anFdLyDf/bt3DdFCGg2OV+GGVKsA5xSC4bgAeI30cd
         H28sBwzVr1zG3ZiMGjsPZG+PtbRpAClLo7bcmLLZHs0BWPJomab/tKA0UyjBftAvzT1o
         clGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554972; x=1798159772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pMuTQn47oQzOC9mkGG5XATKzTGrGCOaQL54kLrc6LDU=;
        b=CKguqEd3NZ/EdU6dVNEjkp9BgpxfvYtiJPTcWxNvf9Da0HuvoLnNtvbHF+5Wu3c0Ko
         ifE/xbwTU9pdPwrFhXYy59t00Y+7Y66Vl1RXihyDYRO0p+rSBMTZwVOCZxAEXzfR927T
         cttDTC2B/rpLGePBPo3IBASVlQLcgUihF1/uiwjZ+HRxBD0ZQ/MqzviIVhgz/W5rVJy2
         KVl8oGQw+qphaoZubiwLGqSsPjPqtk0Ne4QGiGnPPPfNPb9GtLQU+gcQdTqnCFEDsO1G
         EKYQ6iLNLPRApeOt6J2uRAolH8YSU0mrJdy1PshcXHyXZ0a/1xs2iXR8YLNwWhJa07EC
         QC+g==
X-Forwarded-Encrypted: i=1; AL+hErFkvp+2J1bhsU5inNHDddt9tGdQk/QnI1jkfB1MtNAlcUoQr0ZMW0jNjNCjBWdHL0aAH8Bj9S3N53f7YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFddVZEy7xsslOJtRh7jaFSwnFdJGPTjc3KT6mQSAHbvneEwbeF
	0h80J6ERvwViS0U4ZGiyp21dzbO9XqeLB0jwp/mTJY6f9IsXiw4nk5Ew
X-Gm-Gg: AZFdTZe2/Gsy0TLlED6Bh6A6vHGoeEYnBc9F2r9JarW43GFA86B23NyYmGukYalHki2
	powZICr8jswYra1VFu4BSOqRZcLHhjOWpjSKav3ssimOGgCM4tahjq6lN1XZyF7hmDbXqVaJavg
	K5l05ZU0KeJYN7tRzcs40/J/wW0pv0BvC/pgx2jvhAeFq4FpEeA7aWm+ZZCSRCmBtXMT2y+kDGN
	XOgkhcrAPYkxSLD/ozJVb9/rzxgfowr5EW3u7MPEzmg9FI6pFn9gTN+nRuCLfBbXfuho6SZ1mL4
	3zR2gQXsiBHCfva3h/n+x+/LsI+WilLVHZxyIVx+6JAOcIdKAHz05n9ag72GqAl8LRMukl0Ptow
	vcvLLITNkdeaCSjRrwsr990OW5Qx4hs8OJS9Z+HZShFL4xJvoAJCyzsUUpaLKPfzwdMrHJEEKeO
	e6fW29wX+qjDUoHND3vgMh/OqOUvDWZTtl32xd4nY1Q4QGkmUM8Fs7IhyIZgFKMNz9Ph6rF9t9l
	xacsq/gbdnPhun0eI227h0qiKgKfVO8tvdUOvlCazW3TWxuImSivn8YNpU8PjPU1tJ3K3DD9+xj
	lNieIMDMiJa0DDZDD7NDC9t3wgbDfZKV/qgZm5yaZhQuykDIlO+ZvpncTH+nwiawG+h/rftOeBV
	9OxF2TLB40WRCLPt0VUXWAKzeI3t4O4GbqCwh
X-Received: by 2002:a05:7300:a286:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a7266503fmr4085572eec.30.1797554972376;
        Thu, 17 Dec 2026 16:49:32 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm21259380c88.8.2026.12.17.16.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:49:31 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Fri, 18 Dec 2026 09:49:11 +0900
Message-Id: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/3 fixes the check. Patch 2/3 makes the check in
risp_core_job_prepare() use the same pair size. Patch 3/3 makes buffer
preparation fail when the buffer is full, as the result of the write
callback is not checked by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude). The v2 changes were also prepared
  with its help.
- I do not have R-Car hardware. Checked only in a userspace model that
  compiles the function bodies of risp_conf_dma_prepare(),
  rppx1_params(), the CCOR block handler and the v4l2-isp validation
  helpers, built with AddressSanitizer. The new check in
  risp_io_params_buffer_prepare() is mirrored by hand in the model.
  Without the series, 171 header-only, disabled CCOR_POST blocks:
  heap-buffer-overflow in risp_conf_dma_prepare().
  With 1/3 only: 2047 pairs stored, rppx1_params() returns 0.
  With the series: 170 blocks (2041 pairs) return 0; 171 blocks (2053
  pairs counted) and 756 blocks (9073 pairs counted) return -ENOMEM,
  no report. Calling the writer directly 2047, 2048 and 100000 times
  stores 2047 pairs each time.
- Compile tested for arm64 with W=1 (rppx1 and rcar-isp).
- Not tested on hardware.

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 19 +++++++++++--------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++------
 .../platform/renesas/rcar-isp/risp-core.h     | 12 ++++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 24 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

