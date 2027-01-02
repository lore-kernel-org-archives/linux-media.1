Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892074;
	b=JsaMUd8PE8qFyMDPtlYINRlUrmM2zHQ4YyhuIBBh1yoooGwiH3zNigYtyo6ECZEeqNtN
	 ZpILeXWXUc4oQzSujkoRAV60PouhXnuoS7cU36xo2Im5bUc/F98xSsbBeUGm8N25FbTX0
	 WkVYX1+62QED/Lt0POiD5dheOKj/ROr73YH97ydnPOq/ZXV8xpoAuYyaT1LHGGnToYfcB
	 XmauS3yI19HEYuVSbett7rdbDhZeChgtsDyCcH+Q69SXwuGGQHDzPcfdidjFGIpl4/6IC
	 c1XjPnPpQfwGwSohNC+Oi27/OtZKhJIlOcOq3zGVTR3NZ2k4hU7PMu3HSmgl9BA0uSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
	b=JfeRbB89QCTmAed2FEzBz1pmSE/OcxyffUDBMtLRmxxawxA2QyKVDK1+RRinQh/rvS27
	 gLlQRg1lfjEFOiPmnUE3+pPlxG1hdxSP7PjbGEFVfyo1ZTA75zkAb2cYykXDKN0J+FT6X
	 XM2z6gsVcP9vxiTzNrQqFqYsSSZeBkgKATbBG6dREGkX0hPSkFNskgDfFu8DFcuESMN/L
	 pSg0MyR9Sw2yjafp8t2e1P9c1t2H29JaEAQ6Xgkiy3MtCZXog/IJK8WnA4b8T9hyNF6+1
	 6rK4lkrXAkjQIansGpiCXhSqZUgjN6vaR1B2GQ96JgtOGTQTnZDky1m8yzt/o9SYj6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iagm+gnU;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB388606A31F
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 12:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB388606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iagm+gnU
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a2761c69fbso19022055c88.0
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 04:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892073; x=1799496873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=iagm+gnUD0B/MAQ+tsdZrQ9/dScul7DtdYpviFMA4cGN7SMa5CnaON2HTPtm62upUs
         58aGlF70/bOl5Ku184kHDgmUR/hOR3IafxvROr06NWpK9NwMHyd+MoGwbQcwXC1zo7zu
         Ykz/1wB9/cTFeT/yNijAfg76DAVxIJr3Z3KlihMWIbXXawrfxNJhTZ/m+98OdkECpimI
         Z5ZF4O4cTYkzdGBudyWee2IErAK1fRZ6bjg4xEd/TJebqz/tV0FdG6ky0fTrs1WvC7jE
         +Np4yt8MgDlm6STqrG3rRUbyCn4KM+y+4NVyrmaoGsviTS1uURDelU7dOrVqBhOdMV7e
         RrkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892073; x=1799496873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDmSYHWUq+3szfqNzD2M6Ujb5LjLYA14SGAnRvB83YA=;
        b=CCYWAQWmENCsCkf9UoNFN9NF5M7ShAX7jZemX68TOIUs+S7eyVDKp7Wv+sO0UeZ+uA
         7a+F1poKI7+BP/lYgK8h6xWMywnlSkBNC/3qrBzkuBLsWhmSamljptQJTFbvu+48jl2k
         ucC6UPCkSMIOwMPn78t4eQPLZDqgXXPT7BzANjk1WCMAetsx5Am1vctXkqZXQYoQkU6U
         poM5hrNq7Y9An/auy3atN3SlWqSMN+25kEmplzE5EW0vGKBjp6LI9PQQkW3SoL2tYNnk
         v9NMpw9XWVNZJCpO2AD5TrLCcGkDvQeyqTNBbjo/Jg+XOuhG9fOH4wpvzh0LpVEkn1g9
         Aq0g==
X-Forwarded-Encrypted: i=1; AL+hErFg24EmJTXGds10BgI5oUwIAdpJxCYU1rYJrt6fcw5pAVV0OFfO4z9snQa5bxKCCBcrHylm6ScpLc0oKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF55iaGS6LGxq8QaOmYUSqBCrNyogzbuj3wWDJ5QfWdpR0fZ16g
	5cCfsSBIfEuTTUDJzo1uPYQYRSSGIHx2muecMk8DdQ20V7FXnfhNkZ6a
X-Gm-Gg: AZFdTZc1ziLTj/11XC08vTSDH1p9q0oRPASS8YIRzvh5uLWGFCKumf1M1BNu9sM82N9
	AeqPgoLgWgmPFidmHo8A/m7j4BwLDvtMiNQiMYZlzE+cd+yLr2j1+MVUwe3LU14lNlHowKoEMPf
	7MSGlHJffB+bGgSs11sx4YWG5sE0gGpHWAWgccA4BVBeZdjgATR5uHCuQP8ArS0gHLc+ANeLuzR
	vlRT98jiOIUM59mCw6xxeH4CrGkhUhHEXgXj4D9rmfD19LHk+naCqhUP6bZ/a+CIzd3bwXEShnG
	QsUNFakpSZOkmtXn5AMpIFG1NBA8Dir+aPpYZtiMGgCm4tCqhNbsSpoHOgdo9ZjlgxkJvYAXheu
	sEba2JqSnpsgPeDddfEQTQbymVeIeekfKWEYW+viK4j0kWgxKSm5Coszk9fitzPKu6EhE78Q0ZF
	VVfP8dkxE29u0mPvc8+1vkvF9nDqt6UFNwR3++gxZTBghjtNgtz9ngYxggmpkCEuGI3tAh5fwl+
	MrIq5pcbqv0ArMwiynVPwmVSgbKNvymL72TnI7g4M4veGNxdzr3yrBSa798O2LEoCxfbnLVNeRl
	tG+AdOHOr1+i6S7e4eNrAg5njzpAGAMqRuq4SQ4c/+n2YLzfH2JQrQxiSlWHtJ/RByFi3pk9jmS
	hozHmvQ7NlOIrNOS5
X-Received: by 2002:a05:701a:cc4c:10b0:1dd:cca0:f921 with SMTP id a92af1059eb24-1ddcca0faaemr13412860c88.21.1798892072797;
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm120378256c88.12.2027.01.02.04.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:32 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Lin Huiyi <xinghui79@qq.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rkvdec: vdpu383: Set the address of the last HEVC reference
Date: Sat,  2 Jan 2027 17:44:26 +0530
Message-ID: <20270102121418.e2a14ea0484cac43@lapis-mainline>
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

The decoder has address registers for 16 reference pictures. The driver
sets the first 15 and leaves the last one at 0.

A stream that lost pictures, for example to packet loss, makes the hardware
read from there. On a PamirAI Lapis One (RK3576) with v7.4, GStreamer
played a 1080p clip with 8 of its 240 pictures removed. The IOMMU reported
page faults at address 0, the decoder stopped after 44 interrupts and the
player never finished:

  rk_iommu 27b00800.iommu: Page fault at 0x0000000000000000 of type read

With all 16 addresses set, the clip plays to its end in 2 seconds without a
fault, and an intact clip after it is still decoded correctly.

No picture of the clip has more than 4 references, so the 16th entry is not
one the stream asks for. It seems to be what the hardware falls back to
when it does not find a reference.

Set all 16 addresses. get_ref_buf() returns the destination buffer for an
entry that is not in use, so the fallback now reads valid memory.

Fixes: e3b5b77e3689 ("media: rkvdec: Add HEVC support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
With v7.4 the clip hung the decoder in 6 of 6 runs without this patch and
played to its end in 6 of 6 runs with it. With next-20261229 and KASAN it
was 3 of 3 and 3 of 3. Both kernels had a few more patches that the board
needs, none of them for the decoder.

Lin Huiyi's "Fix off-by-one in DPB POC setup" limits the loop for the POC
fields to 15 entries and names this loop as the model. The two do not
conflict: the parameter set has 15 POC fields, but there are 16 address
registers.
https://lore.kernel.org/all/tencent_686D20895E59693EE0103399340AD321AC09@qq.com/

Based on media-committers next.

 .../media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
index 6223b89e2d91..b194781cc11f 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c
@@ -406,8 +406,11 @@ static void config_registers(struct rkvdec_ctx *ctx,
 
 	regs->common.reg016_error_ctrl_set.error_proc_disable = 1;
 
-	/* Set ref pic address & poc */
-	for (i = 0; i < ARRAY_SIZE(dec_params->dpb) - 1; i++) {
+	/*
+	 * Set ref pic address. No picture uses the last entry, but the hardware
+	 * has been seen to read from it when a reference is missing.
+	 */
+	for (i = 0; i < ARRAY_SIZE(dec_params->dpb); i++) {
 		struct vb2_buffer *vb_buf = get_ref_buf(ctx, run, i);
 		dma_addr_t buf_dma;
 
-- 
2.98.0

