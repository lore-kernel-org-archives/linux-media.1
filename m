Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202194;
	b=4ikAl551xhjaN0PR05w4hZHT8A//ATa2uh9t4Aq74hdIFPXa3n8UnIvN33e7kl8TqZyB
	 BS5a4FoVdPj9ItDcC71ycM77BizZTR7RKxFwwJ5PzLGv6YxP79oEcvdGO6v3tnDnRyvGE
	 H9Xsmh2FjbC9dGdwZ227rQ9KbjfixCxFGZ3BvXU+weDdWZ/2b227LOzjHxmwjq+WByu3k
	 XDvZvpytENmLRnB+60vHuuwM3yvAMz6luNFUobS4Hca1zEMepi6UbNbEHd2oazXRwOBAl
	 WGSEK+BhMMOCXCAyhIf5KDSUKW0sitaerq7A7zCb7MmpwBEMvmTe5ZPS7V4vHlVLTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	b=jE8HGzKBvSyUFywkq+fzZBm0fgin6G8MsFu2e4DX3odNk/M4P6gTOhnH5QKMdy0lE60l
	 wOq3nixKQNqTtNo/hFglW4Yff6hJlNHfs+EDvCGF6L5XP4VtGnmh3cF0HZJ1YhdCDNR7x
	 nuEBI9F+eyj/EvQqhywnBa48kWXOQI+pbdzDTqLbQCcvzjXmJDLr1FAKYTQ4knlFqG90q
	 4T9wxSRc7HBFopcxn2i8f6TqWwwzAYyzUwkohwEIhIf753bI0w/706BR9tu+0VIGxZHea
	 zkf67S07hX9chKAKJO4O0oTxugCaQ//2QMx7jgpEf8XnyFJoFVqz3WTeRmXZkrCPbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BFF606A339
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BFF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id D8A243F1B8
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 09:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796202190;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=BboVaRoLR0nWkyRM00ME+koNBPi/se8QvmL+MMVLYNW0r0fiyBA2yLSlCgK3hmByY
	 RZ/WwOkBIlpI+zN6wenR0F155xNcnw3XBpHw6X4a/uTNB/COEfP40WXgeyI0qpANSO
	 cpfUhg7jPs15VE3TdlkFM8lunlub9VopaoMWokkKtPgg1xos66GEyW1bj8JCKfmJdg
	 Gj5GqCUzBK2GLwGTuYu3QQiqWmM3MXpqsA3bAPAL//AfvBeBynWQIMGRAdxRP+XwVw
	 etepv0b1du3NU27NhybwsxgSJ1bi3QwVCjg8b5WDIDA0gh0ev3rjImpKeCHwJqIj5J
	 DvxFe51p70tQd3DT8Yi3/UK3nzUDVAjid6Ab2BEk8OzFjuKLlqtkTfzubNb8S/MJpa
	 R7SklaxyCwLyIggYxoPgy5UNyQHlqRX7/qXdB8YhpkKJ4X/TVS73jrlM7v2m88uuO5
	 SvBJwSoluwWbL2TbOpzZxU5Vj+GBQlRi44nF2EKkmQJtnQg+MfOHQobGXjgHBkC3bC
	 Kyy5U65OZtkSWkRrVhLb9LzsXArSdlNziFZZQf6daSepOQn2YQberGhWn27QhvfujO
	 IC2quAqQpj+AejOFn1IikufE/rXRSO2WAUiiy1KYYCYwyeeIxMwqkUrTVBB+uTsyXl
	 COOza/Zvl/Q69NbYtA5uhk5U=
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0af48c18so7843049f8f.2
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202190; x=1796806990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
        b=QIcB+0XvCykTQiNLEwCEYw4ULiUpQK3jOLTQOMzZZ7rGgBl+cmRYNRaV5PvC7fIHuH
         J0CMuvh2ayDvN6WXGeS3PmrJ6SCrD9pYUjfxlmVQCU7EDze+NbYggMkDljUd5YrEviUu
         7ONj140qTksXERvqgakR68gFbDqJh1aZhbJ7iKIunfJOsTVQlruCDvNMn2vKxbOnGAzE
         4XloqjwdmfOakaoDN/L17IbL1KiDaMu+hpRJkUQ5daKCKba5kVyO65Apo33/lSNNTcfJ
         KoW+f8n3/Ev9BSnZndAhXNJ+fF/tXCV8qMjuxkP7yrE5awoi/dO4GjB+dQN6vzFWqTDz
         vcmA==
X-Forwarded-Encrypted: i=1; AL+hErExVMVKAdMdrlq8Q0eLGM/ZZEmHC+ryy6XZ8EpacFzOLRqPH0OI5woPUMvRT/2MrKiIGmksNArqTjXbjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9RJqLbdE4N5pvOP772jz7CNms31pU+cNUnw5XyYemloNV2cgDU
	9Msk9u654x4y9IU5SDJus3iK91ygjP+oQ2+3XPYXRKx/QLrKICVdFaPugpWvHjy90JcpzPFPwmN
	DIaSyrxZ/X5uVoTPlLaK4lBGazrpSwZtdq9RxgcKT7j4Bu4zpQL92M74GBBdwrqONM6mSrXb5NB
	9waoUG
X-Gm-Gg: AZFdTZd7xC1jPpjfJZP/FMCg5Jg/j64vB81GAAuqDbhBwca2odZBHopo+sPl3eAqH9h
	DJ2qM6sU3YuI56X9goleq5zwEP7LwapbIxrdkei3dgrgD7VMqu+QVupsWeu5KwdDaA4qjUFyYqd
	SmcnHUPDAvChGjFYz/qE0bfhydNU8wzRxG3kL5dfsW0n4rjH5OKdXANVFVY9msxTinQWEBVmNN7
	p7ah2tWNNtDGfbhZrbHZzojfR65417LUzIrkUp50I1ONGPEJZyQmx64auBrPvnaUElBn2nWMdve
	fbiYdu5Sk+IMKTleJ59IUKDTQ4WUND0qOfwhiu1cWh64LUbUeGUAf0s7G9Tns5E6FcUpN1ziJwP
	53Ens0//q70FP+PIkCbICsU5Uo3thhmkzkFR5MpanrLTPrh1n7mk+cr+lBbGVlOZc6BLe51QM71
	Nxm6/TLFtEn5LaT0/+7RK47JCJAoN1w9vxV3DbJSvmYnvy+RRdb8ufBIZSf/Rbecvp1q2a34p4
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901885f8f.46.1796202190066;
        Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901834f8f.46.1796202189588;
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
Received: from t-14 (2a01cb000883230047e89f5bb6ff8494.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:47e8:9f5b:b6ff:8494])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm51820139f8f.54.2026.12.02.01.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: bound section filter compare to the section buffer
Date: Wed,  2 Dec 2026 10:03:03 +0100
Message-ID: <20261202090305.3523178-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

dvb_dmx_swfilter_sectionfilter() always compares a fixed
DVB_DEMUX_MASK_MAX (18) bytes of the current section against the filter:

	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++)
		... feed->feed.sec.secbuf[i] ...

secbuf points at secbuf_base + secbufp, so the loop reads
secbuf_base[secbufp .. secbufp + 17]. The section-dump loop in
dvb_dmx_swfilter_section_copy_dump() only guards the section body
(secbufp + 2 < limit, seclen + secbufp <= limit, limit <=
DMX_MAX_SECFEED_SIZE), and a section can be as short as 3 bytes. It
therefore admits secbufp up to DMX_MAX_SECFEED_SIZE - 3 (4281) with a
valid 3-byte section, while nothing bounds the fixed-width compare
against the end of secbuf_base[DMX_MAX_SECFEED_SIZE].

With a 3-byte section placed at secbufp = 4281, the compare reads
secbuf_base[4284 .. 4298] -- 15 bytes past the buffer and into the
members that follow secbuf_base[] in struct dmx_section_feed. On x86_64
those 15 bytes are secbufp/seclen/tsfeedp (6 bytes), 6 bytes of padding,
and the low 3 bytes of the set() function pointer. The read stays inside
the vmalloc'd feed array, so it does not fault.

The bytes read are compared against section-match positions 3..17,
which dvb_dmxdev_filter_start() fills from bytes 1..15 of the userspace
filter. A local process that both feeds the stream and sets the filter
can therefore tell from section delivery whether those bytes match a
value of its choosing, including the low 24 bits of a dvb-core function
pointer (of which the low 12 are a fixed page offset).

Clamp the number of compared bytes to what is left in the buffer. For
every section with at least DVB_DEMUX_MASK_MAX bytes before the buffer
end the behaviour is unchanged. For a short section starting in the last
17 bytes of the buffer the filter positions past the clamp are no longer
compared (they previously ran against the adjacent bytes), so such a
section that was dropped on a spurious mismatch may now be delivered.

Found with AWP (https://github.com/canonical/awp).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
This was first sent to security@kernel.org, where it was judged not to
be a security issue and I was asked to handle it as a regular bug.

Compile-tested: drivers/media/dvb-core/dvb_demux.o builds clean against
base b6a9fa34ce41 (Linux 7.4-rc4) with CONFIG_DVB_CORE=y.

The out-of-bounds read was reproduced under clang AddressSanitizer on a
standalone user-space replica (the struct layout, the section-dump cursor
loop and the matcher), where secbuf_base[] is a separate allocation so the
index escape is caught: a 3-byte section at secbufp = 4281 faults one byte
past secbuf_base[] before the fix and is clean after, with the compare site
still covered. In the kernel the read runs past secbuf_base[] but stays
inside the vmalloc'd feed array, so KASAN would not flag it.

 drivers/media/dvb-core/dvb_demux.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/dvb_demux.c
index 290fc7961..498d88836 100644
--- a/drivers/media/dvb-core/dvb_demux.c
+++ b/drivers/media/dvb-core/dvb_demux.c
@@ -135,9 +135,16 @@ static int dvb_dmx_swfilter_sectionfilter(struct dvb_demux_feed *feed,
 					  struct dvb_demux_filter *f)
 {
 	u8 neq = 0;
-	int i;
+	int i, n;
+
+	/*
+	 * A short section can start near the end of secbuf_base[]; clamp the
+	 * fixed-width compare so it never reads past the buffer.
+	 */
+	n = min_t(int, DVB_DEMUX_MASK_MAX,
+		  DMX_MAX_SECFEED_SIZE - feed->feed.sec.secbufp);

-	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++) {
+	for (i = 0; i < n; i++) {
 		u8 xor = f->filter.filter_value[i] ^ feed->feed.sec.secbuf[i];

 		if (f->maskandmode[i] & xor)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--
2.53.0
