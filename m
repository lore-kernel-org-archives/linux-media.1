Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825653;
	b=qm0VR8W+1La/lo3bLaCVOjb9a8vr2ZJEQzyx0KNiALaIXiNsvhcwxbXggcSoq29EX+8X
	 R0F504REajVRHevaM60Fz1NDTWXSG/8Jv59WS5V5zz/R39jVmzdyfPfyVCDcaEyQSSauN
	 OInBM9A1iONecCxdp2Ks/egwoiB+ibK/qOz1zBMhfB9qHzbF8tWmwoQigwBvhy5sqj/Qg
	 m9U8B7vBRQgYQCAANz+DrXpANKcAxGUBm81MmhhgtQP0E7xiXqxFp1kqXELyA1U8I8TXj
	 c4tUNYwc5HbjqvnSylAqL9PyxGTEHCBPLXgGG0mFIUKHmJsaMNI6swaJF/j4sSFjgug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
	b=ciphaXzDjpUlQ1UBuTSyhs1RRiOasc2LTxGdpnuIRMWX64BZWcIkZyu60/XBQvgAB2YQ
	 xMVEMBw9+Ma3XabfefuMn60QzHXtpILYtzUkjtuPAjx7b5cbCtPMJX6CEJKm0h6GMgrfF
	 xU9IQVrBy1wgTFlYEgEVPRLPveeVCwEJswovT8ebcyu7Ige3PbpM7eR2BCpIfiUMcV55S
	 X7EAIuAVAm7FCdtk29zyc8u+M60iWnu6GtGAyeu9BkR9EgTWD9M+OfYKL5M+/6mwAP4By
	 g/ML1lQoIqCkbehQicUxP5zh7sOAstAL2cwB/cT3x0qvlJUFoC/R0veu3YvBVs9xr2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrReXMHO;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDEA606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDEA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrReXMHO
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso58112335e9.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825651; x=1799430451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=ZrReXMHOAGtT1rbZOzrf4cF02fnMHFceKT1WKoY15i6heI4ua6nb76SEGj/20Sv3e4
         wzEJUnohocheucPklVRmPrsswt08qnl1KXdm9dP3eo/dkqKu/fmQLz3buBt5E8y247XA
         qVKpmc+R0PaIIxYlTQ3lCK/lDWIT7f3SnKcbLD1s0j/4C20Zp4zy3FVJ/3ydl/Xx46z/
         MEl+hd7FWRViauWMU6ySLppXb1aVp2pZzgvhlZGaBadz7ZabtpyxB3TPGH0yyPqYAUNS
         XsfNSBDvQOqkQpAaOgbiv6PjIWRQ5aCpsh87crPGTzzPoI8IfLpBHSQ0XPdguvxcxzAP
         jlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825651; x=1799430451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=m23+cBiEavwTk/ZdDZvLruO4W0uzT7suH4bTYlSRxr7ZiHnoi58UwU8Uoy7QpNb9aa
         brA8KhR8Z1GuJHE62E3Vp1/Z5txMbHtyP0Dx70T/XlBXZ/4pukIEqJh3Pegq4n5B1Lfm
         RRcm3qy4OT3Ehh7G2goM9U5QseT2tSSsf1FybM664DR9vx1evSWCRrftUxjMOdW8/yFR
         QC7GpgbfVjb8yGXmMPw/LsSDN/y7nWOdO0aFgScaeh8jS15M2YPnntJuvH+dY0leQYrU
         EGlYMz/ZheovRmQFm5s+zabCiGK5ccNbTlFrEsUAnUMgnpl+pSCz/m1gxxHE/0nWY5Gl
         URUQ==
X-Gm-Message-State: AB4q+uGTLpMbKMDpf07OeYfwLNhY6KvwpyzmeRkZyZBqOiTW0XQc9dtq
	VN0Sd5E/Dip6Qp3kC6m2A8j0kdWef2YUNGcLPM27EdN1/F0UlCcnK5aFTu7/p3aEA9Y=
X-Gm-Gg: AZFdTZdjFsevcSM1y7sxxAInJ8Z0La1f7DBbhGyqMUIm5HTbhQOIo3HKZZ2Riwc7M32
	N0vOF8kH1HdhkpL2dcgHMJdyTCNqTRAi2oPTNw7vLPhjIPq+ZYKNwCXOHMEzSl3K+FviQqR2Nps
	O1Ynq0TwF0GtX45zZi9Jhm0VtA54KrddLrNoIuQpe5S+kOyMItoQVxnzW2W0ssiXmAs9ZB9MKqL
	gz5YL8XmHhMFJtFsxafPM+03QY5jH9nBtp77hTUcFn4NcjqER3hFg68HRVwf9w8nyvq0DDjtWAG
	zs8ulkdz2Ghk5XVzGSDdl3IOsQ4su6FNLdrxUBzFAfCHJeGHWqjip47W8ofGJfJWfPRuMkRDovW
	y2Q//3tYjystluKcG1Mfe00HFZ4VmOVNeEDWFjDdfgUwNcxP6EGDfL1bSaYSMjEHOX1TH8jjyTa
	yqBNgSHKnQPNtZvOUeGkOuMBcqC8HJex/rIhFx4VYG8AnDSk+QtzJiQI53O6zphMBZzovPaZLGA
	5d31wnQ+6lVSY0RZZ8wDhsDb61p4JA1BMr6F+EHPCeqokY0XmDeGqh3U8Eibx/dMg6xzsNcS+TB
	Wdb0e9Rdg/I0bsZyBmEDECqiBvEPEL2qh6aJ3pUXLF2sASzW6RU0vtWecqfhyH0YyrPZjWXqgFX
	LF6Y4HZpOFsso3p3HRWcMP7vUfO1texHhxB+bLnLq
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr400043375e9.9.1798825651278;
        Fri, 01 Jan 2027 09:47:31 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:30 -0800 (PST)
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
Subject: [PATCH 01/10] media: meson: vdec: do not clear the isolation of the HEVC core
Date: Fri,  1 Jan 2027 18:46:50 +0100
Message-ID: <20270101174659.883-2-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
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

VDEC_1 writes the whole AO_RTI_GEN_PWR_ISO0 register when it starts and
stops, except on SM1. This removes the isolation of the HEVC core (0xc00)
while that core has no power.

On an X96 Mini (Amlogic S905W), starting a VP9 video after a H.264 one then
freezes the whole board: no oops, no network and no automatic reboot.

Only touch the two bits of VDEC_1.

The analysis, the patch and this text were written with an AI assistant
(Claude Code).

Fixes: 3e7f51bd9607 ("media: meson: add v4l2 m2m video decoder driver")
Signed-off-by: Stéphane ANCELOT <sancelot88@gmail.com>
---
 drivers/staging/media/meson/vdec/vdec_1.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/meson/vdec/vdec_1.c b/drivers/staging/media/meson/vdec/vdec_1.c
index a65cb4959..2a61ae80a 100644
--- a/drivers/staging/media/meson/vdec/vdec_1.c
+++ b/drivers/staging/media/meson/vdec/vdec_1.c
@@ -19,6 +19,7 @@
 #define AO_RTI_GEN_PWR_ISO0	0xec
 	#define GEN_PWR_VDEC_1 (BIT(3) | BIT(2))
 	#define GEN_PWR_VDEC_1_SM1 (BIT(1))
+	#define GEN_ISO_VDEC_1 (BIT(7) | BIT(6))
 
 #define MC_SIZE			(4096 * 4)
 
@@ -147,7 +148,8 @@ static void __vdec_1_stop(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, GEN_PWR_VDEC_1_SM1);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0xc0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, GEN_ISO_VDEC_1);
 	/* power off vdec1 memories */
 	amvdec_write_dos(core, DOS_MEM_PD_VDEC, 0xffffffff);
 	/* power off vdec1 */
@@ -207,7 +209,8 @@ static int vdec_1_start(struct amvdec_session *sess)
 		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
 				   GEN_PWR_VDEC_1_SM1, 0);
 	else
-		regmap_write(core->regmap_ao, AO_RTI_GEN_PWR_ISO0, 0);
+		regmap_update_bits(core->regmap_ao, AO_RTI_GEN_PWR_ISO0,
+				   GEN_ISO_VDEC_1, 0);
 	/* Reset DOS top registers */
 	amvdec_write_dos(core, DOS_VDEC_MCRCC_STALL_CTRL, 0);
 
-- 
2.43.0

