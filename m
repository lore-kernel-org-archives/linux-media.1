Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045336;
	b=pYDV4Qr/G4M8VA4Jtvl27R12G86nFg/HcMTucXgVbh4zCOZjAi/a6r7Mh2bn4Y8JWD3t
	 ru8DknW2W8zzEWpfwzthuxXTY+f5L86ra6p59rQERRY4sfTzCtzRPdSDF0TstP6X7oDDB
	 oEEkBUDn/253BTFFqeOzgyD/tM0xpjbhB+FX75hLfD5PlpayShAFeN3LVXtE0WdfdEu3u
	 0wb+voCvsUKPbftQkJ7Hgp6d1ii4wAtr5Nxz0+1RJYXEjDTvtfFWZ2Kwax7P5ay2Fp3lC
	 g95xaQ7GPWTGJIoTY6r8kjF/pkk42xpPk1lJnuiVC+MjxQ3p/t08GslrfDB2wmzQvqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
	b=lP29ipzdPEVgAH6JkRQfGThGOa9qqBFdcYGK6bCuNYfZCbq9K7JtM46AYS4W3rd7rY+V
	 7b0aYumrP9iyHu2+Ancp1R2aJWRmsbm9XeP+EK62aN5uUe734HdBOPyYStxE2KYPkfobi
	 3T/fUzuu2ICBlzpVskEloot2pwrLOnzWTMmwnPKQPzQDMo+837aQcoUBKiQUDca3i2Q7u
	 QbjP4f5U2BSuJBTI0pautgCI92yng6CXxURNWgJCm6PvC4UYIyR8JEbYrgobfkHLm6brv
	 ikT/YPfA+jZErRudTlRBdJmQt0zQShEr5yMjV7lxmlPMDAkILigM9WiQcXxdTc53nEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEZEbh4A;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E027606A329
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E027606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEZEbh4A
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so6092642f8f.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 05:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796045334; x=1796650134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
        b=dEZEbh4AI+KOcSwW7e0ghp4912UudkJIO3aJFtVZgvoML/IUklqWO1ycJXNmpIR9A5
         HlicvjPaWfUce9JpG15HoVX0d3gSKIepVWccGswSrTMo3yqqiO33tJF/EUTMg8la3/bX
         L6Fk4m8eKwq4vaTN+Sbq0yS2n1DPYvrnDK8X8FSEoaAmD4r2hSC3qF0+kUTsk5in4N1P
         v1j0v69Mcz7JEKQf1xTLfPUxrlCnfXOOsURoQIKY1g2dkZ9qpujrdy/XDbJu9W/nuB/L
         Xt+Lp9Ekb5amWot/o5S0xgY5OQlMXhcvrJ1GTEzamj4lU9WDLk7/SOaoY0OBa9zNdYSR
         7cMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045334; x=1796650134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eCRImD1gjfvlI1mZgaspa4Zxr7EP7EAA4maMHkmPC9I=;
        b=hJ9Kx+I9X7p+5sheEOn7eNcDLm5CyQrPIAgTb3su96fA7/PdVt1WveQ0+mCWRApQ/t
         MADOwiTfCroZiH/m/E+6/Yk/7TxVmNBTAevsFCdN2dAvNfNQNSPtdqIYE8+uN6s08d6C
         ReuLTqUN1EqiE+rrfxBwXP+NQyZL4QbsKKj7HGSiadFAxOgOf7nzS+Omt5Dt+XIICZu1
         rIHqKXbIrTlF1h47lHwNd2m3E7tddACCWzHuSS6bFt9Hx1RwXT1sl4YMfNMwMXZYiYFU
         s8SQEeR6nnVaTUJtHhBXjYEDe9YOevDK+qAcW3M0yyzky99mcv3+mfefPRblE99s8zUv
         6tig==
X-Forwarded-Encrypted: i=1; AL+hErEpLA50vo2pHyHDkCwDL/YNigU4Lwy2xSV2yX0PjPN6AAoa3sFeLEeDDxi3rt9QpsIdmPP+iUxkWH7GaA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8943QDPzcF1CBSRISpGDVpZbi2zokrMaX0f1VFPjhovW62oebr
	pnacHfPNIqg9h9gqdR6IsQ8fhCi15ZVBF0Tt72/QErxW9+nxOAzlfXCU
X-Gm-Gg: AZFdTZc57LTmxfqRavLS2YWMXm6GNiAgDqrfo8PWOt4JCGbVOArZyT42rHPlDPtEOKF
	PBYilBrQQmYcK+NqrE8TaqSYCtU8If6PC5JNpjbdISraIzt0Ky4oG50g3SRCYFYTm/CwGP9bCGV
	s6uj8EAeByOpBkRz8Zo05nbQLgRR1Ej84IMqGTxg7Amd79fQwfw4uBFH/VE796M4iYQYiXEqcBw
	GYm2NUG2AM+ABvn6P0n8SuzFC2/JKL2fufE58ymg/4SrEEVOU2cYs/XzBRrE3C8Qc2nL2zvckXs
	a/lxBHceVAclax24JYTongtqgyYmfI7oUdfNKcgh0iVz5MWi8PMQIIOzVz3Z1wBKv59fy6Y2q6m
	3gdrou9DMcG/9fBycsDbHMvTIuW2Fs6wmP8NintQ9gRY1T6d+HQe3++LAhAilCuYg3VHbmttb0H
	F8emgu57u3x9YRfNSgvPQrCDjStjYrP1AgHTRSVCE9LZ61mBNQUb7KuD2lazxcuMMST0XSWMxL4
	MJCvZRUY9Gi2ybKUcuEdX3Khwr5HawS9yDSGDn7UrZw22qJqHqrqIHnNVPbfg+Vw76Zb8ojaRWX
	L7F+TjzhaskYXy8hBXWV9elq1GggE7OCE4Ms6wOgHMeIlGCK/ouhIh7crtuu4RBgm/HiT6WnE7l
	z1hGFX1PSz5XqVoONXcLI58DoQ3H8iWQE800v
X-Received: by 2002:a05:6000:2c09:b0:4a6:4687:2cec with SMTP id ffacd0b85a97d-4abacfea516mr65317554f8f.5.1796045333674;
        Mon, 30 Nov 2026 05:28:53 -0800 (PST)
Received: from zkzkzk-uk ([2a02:c207:3013:3986::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm80743750f8f.21.2026.11.30.05.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:28:53 -0800 (PST)
From: TriplEight <pisarevden@gmail.com>
To: Arnd Bergmann <arnd@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 03/14] mfd: remove unused si476x driver
Date: Mon, 30 Nov 2026 14:28:47 +0100
Message-ID: <20261130132847.2982114-1-pisarevden@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260909132153.1596191-4-arnd@kernel.org>
References: <20260909132153.1596191-4-arnd@kernel.org>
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

From: Denis Pisarev<pisarevden@gmail.com>

On Wed, Sep 09, 2026 at 03:21:40PM +0200, Arnd Bergmann wrote:
> The si476x driver was added in linux-3.9 without devicetree
> support, and has always failed the probe function in the
> absence of a si476x_platform_data definition.

I tried to disprove this and could not for mainline, but I found an
out-of-tree user that I think should be on Cc before this goes in.

Mainline: on mfd/for-mfd-next (5a9a62afea20) si476x_core_probe()
still returns -EINVAL when dev_get_platdata() is NULL. There is no
of_match_table or fwnode parsing. A DT node with compatible "si4761"
would still bind through the i2c_device_id fallback, but probe then
fails on the missing platform data. No board file, .dts or defconfig
in the tree instantiates the device.

Out of tree: NXP's BSP kernel still ships it on the i.MX6 SABRE Auto
board, in both lf-6.12.y and lf-6.18.y of github.com/nxp-imx/linux-imx:

  - drivers/mfd/si476x-i2c.c is patched to log "Using default platform
    data." and fill in defaults instead of returning -EINVAL, and to
    set of_compatible = "si476x-codec" on the codec cell;
  - imx6qdl-sabreauto.dtsi has si4763@63 (compatible = "si4761") with
    a si476x-codec child, and a sound-fm node using
    "fsl,imx-audio-si476x";
  - imx_v7_defconfig has CONFIG_MFD_SI476X_CORE=y and
    CONFIG_RADIO_SI476X=y.

The fsl-asoc-card support that this patch removes was added for that
board (77f1ff751037, "The si476x codec is used for FM radio function
on i.MX6 auto board"). Shengjiu, does NXP still need FM radio on SABRE
Auto, and would you upstream the DT support? If not, I see no
technical reason to keep the driver in mainline, and NXP would carry
it downstream.

Two small things for the next revision:

  - Documentation/.renames.txt still has
    "media/v4l-drivers/si476x admin-guide/media/si476x". With the .rst
    gone, tools/docs/gen-redirects.py warns "target does not exist" on
    every docs build. a3fb9a5bf660 (smc91c92 removal) deleted its line
    in the same commit.
  - fsl,imx-audio-si476x remains in
    Documentation/devicetree/bindings/sound/fsl-asoc-card.yaml (the
    sashiko report). No in-tree .dts uses it, but the NXP BSP does.
    Do you want to drop it in this patch or in a follow-up, depending
    on the answer above?

The patch no longer applies to for-mfd-next because of f06fa446a04c
("mfd: si476x-i2c: Cancel RDS drainer work before freeing RDS FIFO")
and mainline changes since v7.3-rc2. The only conflicts are
modify/delete in radio-si476x.c, si476x-i2c.c, si476x-core.h and
sound/soc/codecs/si476x.c, and deleting the files resolves them.

The driver keeps getting fixes while this is pending, which will also
cause cross-tree conflicts:

  - broonie/sound for-7.5 has 7b2c273dbadf ("ASoC: codecs: si476x:
    Handle hw_params return value"). git merge-tree of the rebased
    removal with sound/for-7.5 (0dc77105b79d) gives one modify/delete
    conflict in sound/soc/codecs/si476x.c; fsl-asoc-card.c merges
    cleanly.
  - Uwe's "mfd: Use named initializers for arrays of *_device_data" v5
    and Jiale Yao's "mfd: si476x: queue polling work on freezable
    workqueue" (no reply yet) both touch si476x-i2c.c.
  - The docs/zh_CN media translation series (v4) adds "si476x" to its
    driver todo list.

Build testing (compile only, no hardware): ARM imx_v6_v7_defconfig
plus MFD_SI476X_CORE=m, RADIO_SI476X=m, SND_SOC_FSL_ASOC_CARD=m,
Debian arm-linux-gnueabihf-gcc 12.2, zImage + modules + dtbs:

  before: for-mfd-next 5a9a62afea20, builds si476x-core.ko,
          radio-si476x.ko, snd-soc-si476x.ko; 0 warnings
  after:  same + this patch (rebased), 0 warnings, no Kconfig
          unmet-dependency or modpost warnings

W=1 on fsl-asoc-card.o is clean before and after (audio_map_rx keeps
a user). I did not run dt_binding_check or htmldocs; the .renames.txt
warning comes from reading the script, not from a docs build log.

Thanks,
Denis Pisarev
