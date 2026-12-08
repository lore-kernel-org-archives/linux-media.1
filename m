Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772779;
	b=xFAvOuUFiju3brgcpdTMc4KHhiK7F6RzXJg7tZ2hHgkLmBi0Wg26S85rTxXwS3LY/UyQ
	 8lSSgRjX/10UeKuy7Qx1bTLRuIhWnowu9/hSDsT4DrfMppKEtk+OoxWWhTg63XX7NLIw7
	 xxJzDHVEFY43y8JBJp1WAIJ2RYHcxHmaXf5LFUQHhww5EByUeu9GaVDcK9bdKn+SEhDsp
	 4BiU4vt5MmXZ9VzmyeOxdauYRK2e8U0ofSkW8+uTZH3p5nBmEAZuYF5HNTV+y4XFsl0dA
	 Ul+2pPjJUva+JRWvqRartWPdkWXk3QRH4hjt7XRXITkRgf7VaFutixLfNAqD5l0SwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
	b=gJb5iE6RlQM1d4QiE6h2peUpcVkVKcAuSQCBH25aBmbTG447YAFkNgZX0zt+wfwZcXbY
	 SLBm3zxBb7CLNTjWf2e9mwV13eKCOJC5bGrzi72h/LtwG5uxtnmQCObfJFU7ZFkV+VGuO
	 n+M+Ojp2RwoPUR/tzeyygnYnuDhAGPTOjZCTmNNmGMERNRxqzTuH1j4tyNFTDyzpUuaBu
	 MHmQiuVSo2S6sbXi8tRPXYC7rgoyKd3FgtLN0l0/Ae+AFOiETYfwMn5d4ZtKOZMW8W2I8
	 Z9Qk2Rxhg6zQOEAo4FzRvfC4KAOP+OEGUswzzhpSpYBu0kWNIYoWFuY8fh3LbYICDUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHuUGRIl;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749D6606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 23:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oHuUGRIl
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-46f178d813bso332629fac.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 15:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772777; x=1797377577; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=oHuUGRIlq8NXVkseCkTb5lI6OruNpQ5ZiULpiEkIvInxl5uszg1kexrA840IzgULlz
         ByPi4cRtKl9CQX38LaerhG/pyjzeCeKpKaYR4JDsI0aasuksD8gU22Nw7lw19h4NHgjL
         xluMLBMfV7WmDO6jAaGptoV2YETqtivg0xncs+wMnjepuYAVfaIM5iSEUFiCV7OGansn
         6Hv57raLs+JS7sXaSaJ2yDkM+1SlmMJBy6IcFYsMzfEZ6j3dDaof9LsolgzW6ZVfY38V
         dsXPQ02lbF7um/IgH4q0zalMKcIb9J8PXI5dgdhwdBF2ep1L6ZqjXd30lBnMDd73HGgx
         X2Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772777; x=1797377577;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/BkyMiaSA26lRu+qPSQPBLIpBJEVDWzDObXuMTZOXIE=;
        b=p1WnpiIxuSc0DAscNElSSWWepRzaTcwhFWvkzJzGqpzf/3MkDl7WZxhtI7J6LMcAg/
         MQCnYX4OeMnUZ6T/FSCsmHssgEMVZG0YMBjtdFC9x7/SXULQ7GnT1ew9GYYguSYoQsCP
         1BP3ptc9EI59m6TshsJXcILS57vDAGQd7AhHGXnBJmlyCP9SpcoLO+2OL9HdGnHMjULV
         iTLRsn/b3k2p/UmyTVoQ81NbM52J5sduTE3gfM3eYM0qOzpkv2VuDqERV33iYJNnqvZg
         rAJJQExFvdDrzoZCr7Nfw9q/8eUYihwJbmTyMzow2F4DyiAc37xN84rNIqhkdWk7J775
         FgNg==
X-Gm-Message-State: APuU4Z+Izwo4uZ85rLHulmfCEcmUvnfXgCSMtW8o7nTRtkk0qL96iMUf
	oFBcmFTsz+NqE+Zy2LZC5IH/g7yIQ4Las7vaA2PQA30+ZnqzcLh/HDWfsIzNpRGSdJFL0x/hRCB
	vxw==
X-Received: from oacgd24-n2.prod.google.com ([2002:a05:687c:22d8:20b0:4ad:864c:9c16])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:b4a6:b0:4a6:d647:9bb3
 with SMTP id 586e51a60fabf-4f516215b31mr453604fac.57.1796772777098; Tue, 08
 Dec 2026 15:32:57 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:52 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233254.1891985-1-elkin@google.com>
Subject: [PATCH v2 0/2] media: s2255: fix marker scan and bounds checks in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

Changes in v2:
- Patch 1/2: define S2255_MARKER_HDR_SIZE (5 * sizeof(__le32)) with a
  comment explaining the 5 header words read by save_frame(), replacing
  the magic value 20 across the series, per Hans Verkuil.
- Rebased cleanly onto next-20261208.

v1: https://lore.kernel.org/r/20261125222102.1430675-1-elkin@google.com

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

Elkin Cruz (2):
  media: s2255: validate transfer size, payload, and offset in
    save_frame
  media: s2255: advance marker pointer and use unaligned reads in
    save_frame

 drivers/media/usb/s2255/s2255drv.c | 84 +++++++++++++++++++-----------
 1 file changed, 55 insertions(+), 29 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

