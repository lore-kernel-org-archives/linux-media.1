Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762639;
	b=BC9ePsptpM4vuGYXWwtm+5N4lWw0ifhtDlPI/CehkZjB/agm68bnsc0Ji3U82Os1yzcI
	 U7VN5K/VqVzdObrjlV82QbZsItAh95yEYaWrcUlL4N3FPxMFWyi7PuLz0cH0dvj2860Uf
	 pRv6wCmtZVhwIZeGfACvnIs8vf8eNfqVQOo8MCVVLFv8+4CBwrwWclZxWyBv9a4aHbARN
	 OOiCHhpMDGW5gjh41IdYerxSf98bczHcJDMT+z6ctA6qkMB5OZM4uWKY0NMMd6Do31Ob7
	 eP2zsxiPTBp9kYH3Wqso5VGcLQI1rjJXxMzV5rQGQOIkfOTokPq5lMGWirn9mMQZzcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
	b=x+UN+PRxrlvdwJGY0ztMZf0/2RFGAEh4bkovasx8bU6m+aN+uJmc6Yadw+gOiWl/qB3O
	 bBqRm5DNdxNI8s4Z+3yneBAaFt3OdVnXW8PS4JJdMX1f7BjMZ6fAqQPTuzNDZ0L9Vg0ay
	 zvdXAer2KcWzDpq/kjNn+l3HaPzaXZ0qKXZQq3p+qQqc+IBXYvOVj8eegYJfTyJcxk3RK
	 Kgv0+3UjUETEw2THH0qaIX2ecG5pnd7ArdUHS3ZnjmdQj70wGbJ3W6dMIkwmf5w+NtsF/
	 tVgjczC1jn3XP4B+ds7TX6J9+Kci0QYwInlSdHwkrsYFaZVdmIcD2DGmg7k8iZLbrZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29353606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29353606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jpKsNC0w
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso64293675e9.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762638; x=1799367438; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=jpKsNC0wwKhFPMIr6JoWgZxrdZ3nmoRT7nQs89LeMA4AH0PqFEWI9zkOkv478/oIJ1
         7gB0Bg1deh1/uqhNmCBpnpYYo+yF94upEGX8s1mewE/c4Y8C11BoNwJEFuTvOZnBXH3+
         eXI6eDQ88ud7Tgdus+obbj5mDT2k8bku6SpI0hVcwBLldktH2fULAe13anFjS0UzP1HC
         uGc8pFRxzo01u3KPcHln+miHrLsE2jLJhHOmtDhaZ3JS4UL6eHFH3j1JXMEpIM6rp2Qb
         q7eA/9BpabUt0FY/xY2ZaPgzIwxp/uohB6eRBpuEexI9aUwCFybNpPODa+DJWNulyqbH
         Zuww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762638; x=1799367438;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjEPC1daq0fi9Pedv3qBGwQmlzFo5JEbFI/gE7IJies=;
        b=ndnOtsut02mULY7b+/MAmsLIqtinVUEtgrO+DT7yFC+rS6NJIu1LDtPVV4uLHqn46V
         NwGfmalm0rtxV634j6oB4/Djn/pk/mEdQ+0KCDiiowsDbWz8cB/ytOkc/n3dhi1UR9TG
         7XcQ7qZeD8ohzJQLO5TgNw4UnFtTd/Fu/1VWZHkaRWjBdFw1XVT3vflZEbQung6FCMPB
         desjI/BuznjQOgC8DbKcOjpT9fOLV80j/37MXAQYTrMaKQLF+4c2A7p0Tx/J+LZggUAv
         q+U5pKTUo2OiqbDMYba61VHzRnbnF/dvVKV3AKog8JXf9D8uN8f0Ja/ndkwlMjYz8FVY
         nkEg==
X-Forwarded-Encrypted: i=1; AL+hErFq5devBPk9wIPs3QTYjPXumibjiy2Bo9N3BBYif4o2uT/WO54QbuY1ZeNNVC7pCPQmlXU54GppvhzVEA==@vger.kernel.org
X-Gm-Message-State: AB4q+uErTFrfdHFe8pQTMrasLgMWzQLXtEncf2bml9vZfutJcd46pj9G
	LraWCP8rWg+Ye+cdELtGHzbZ4SLIlwhImuJw9eZEeeeZVPSC7Eb8WsR5ygo7fUBu
X-Gm-Gg: AZFdTZcForvSTKRnTpA25zXBi4WlpkrhljfbEAJeP7a2lWhAmhFwVKdEz8bzYXHJp57
	dYEGV30Js1nY13UoHCeLd1LcVw540WDMOJXF9O+UR+OjUUDf3KJlIzWJqh2PAh6Wjt2nBYxdIgh
	irEmjhEN+c4IUIqcq045AfSKU19lYr89J+AEUsaqKvtR0gegmI0poMyToA9yLyOzkJtu7XpSsPL
	obAMLLYBvDqfhI6rN99QPYh8euFTovWN7ZqSCmHe0kHEiURnrZZl52GjoVLhdY1/mg01lYm0oDR
	qBek9yf3O6oKLclx0klyWB5OonmFnpj9KCrhlRiTawU+hMH1FMmbheXYH6QrV1BUwrFaxS1elH8
	dvdR3lrgEONEy4+yMyhB2sQ7VlG2oSsGfo6/IpD3y5br2hwmlUSZQbju5gMrckge/HWAvAoAqa1
	i39sJPR7iWvRnybOZoeTFIM4vs9Z0nwixmmVrC2sQ/fxuCWdnsAwt2Pt5Y5eC4e4yJyJkNH+jYQ
	Feo+uy8fQnoQTUrNv7se8XSPE0DdA6MxotbHR75vH1lk0SxWOidrKZUi+KcAypbfs9DDT8Fonqy
	jBmYBbyxNfcBTqycpXNwTdQ+tvmXJ8dJh2wFhx1KyoAMf1fes8tf+s2SRQ==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr412347675e9.33.1798762637485;
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm72202096f8f.25.2026.12.31.16.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:17:17 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] media: HEVC: don't index the DPB with a missing
 reference
Date: Fri, 01 Jan 2027 03:17:09 +0300
Message-Id: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw5AQBAFryK91gkjPnEVsaCnh7ZAZhCJuLvGs
 t5L1QWBvXCAOrrA8yFBllkhjSOgsZsHRrHKYBJTpCZLcOSD0LPT/US79mgduYKrvKKuBNVWPeX
 8kk37c9j7iWl7O3DfD4tpJnd0AAAA
X-Change-ID: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Maxime Ripard <mripard@kernel.org>, 
 Paul Kocialkowski <paulk@sys-base.io>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-media@vger.kernel.org, linux-staging@lists.linux.dev, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762635; l=1814;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=RygpTVDBrVi4g8YXCKisiDhdL7HS6cpKaLVqC72ped4=;
 b=8cCQnVJCVKq+mJz+XB+sKItL7ms04CFE6LNzq7E+BnmUln7gDxQgy5CpQ/bLdHgYqoim+8rnP
 Etov/X+EsgVB41UHqOZ34cQRnOkX4ewL3IM3AZ5/rEFrlaDtEKKhWnX
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Commit afbe4bc252d9 ("media: v4l2-ctrls: validate HEVC active reference
counts") bounded the number of active HEVC references in the core but,
on purpose, left the ref_idx_l0[]/ref_idx_l1[] values alone, because
userspace may use 0xff for a missing reference. cedrus and rkvdec still
use those values directly as an index into the 16-entry dpb[] array of
the decode parameters, so such a value makes them read past the array.

These two patches guard the DPB lookups in the drivers and keep writing
the index itself to the hardware as before, the same way cedrus already
skips out-of-range H.264 reference list entries. Only cedrus and rkvdec
consume the HEVC slice parameters (visl only traces them).

The index part was first raised in Pengpeng Hou's "media: cedrus:
validate HEVC slice reference lists" (23 Mar 2026), which rejected the
values in try_ctrl; review moved it to common code and then limited it
to the counts because of the sentinel, so the DPB lookups themselves
were never guarded.

Based on current mainline (f69035c81d). No reproducer was run and I have
no Allwinner or Rockchip hardware. Build-tested with LLVM=1 W=1:
rkvdec on x86_64 (VIDEO_ROCKCHIP_VDEC=m), cedrus on arm64 defconfig
(VIDEO_SUNXI_CEDRUS=m).

---
Orkun Emin Sarı (2):
      media: cedrus: h265: don't index the DPB with a missing reference
      media: rkvdec: hevc: don't index the DPB with a missing reference

 .../media/platform/rockchip/rkvdec/rkvdec-hevc.c   | 38 +++++++++++++---------
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   | 20 +++++++++---
 2 files changed, 38 insertions(+), 20 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-hevc-ref-idx-dpb-dfcf6e858ca7

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

