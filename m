Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945092;
	b=LkzORClwLpW3BgkfPTX0DhyahhFVQL0LgFaxB5I5J90cgRDDQjI7/7CF+EZYHQqiTyiz
	 NckU4VuOCkqRwBw3H0gwgJ6NbI/+F5XIRffpt3Oz1KvqusuUgYBTAsULSFR7kGln2Pj8P
	 gf8KHYp49MbpCWgeZQfydTusB/DfwfrGA2xZMjMeZuDpBQuhPNXGL25nPBOaXp9vScmu6
	 39X4ywCi0/7PF3iSJJbVjXMKDV0de1+iTd5tGjQXXxrfTmJuNH1d2fNFXHafY5STaLbTn
	 g5vkiDQPNK0OEohomHTooU4Tm4yvwY61KzaG/j+GpTSAhAKn1DgN6lPfy8Dy9YNo3jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
	b=uzGguzShTYllyPmkRQfn9yPZtCjfkSIYn1Cd7zDTLUqIEK4ETY8Sm5xhV7DfCDUW+mIx
	 2D6a8qI5Nj+W/dl7hgfQrCoCcj0rA93kDVCcWKVuaZWrDpwwOsXQuKrxIpqpral+H0Qdn
	 zD40R/exldzXbSTAXMA+9IAP0g/g8jAt4wcS9P2aO16OYeY+i5BfIUSNHPZg4D2dNwKhz
	 Leg5fyOLosNbdWbYblA6T6SWwHMlMjXfGE6/kSzgq2GJ52zWO5JFkIUTRxDYhfKvIWbWP
	 looivYxP5ltqAap54qhwcC93SJMi3xedbuX1dOtRj2H3xTb6hoZnr3AGA7zDH9DPfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05F2606A323
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 09:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05F2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U44893sV
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso133871f8f.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 01:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795945090; x=1796549890; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=U44893sVmJ381sImxQelEtIO8Xm+nb2nZXmMjEurDEwpvQjfSkmZqT9NKb+3SIopA+
         B6/5GhWRAYrHUczoKLt+ut+8cdx+CWHP/c3f5nksLm3ABmD+V74FOEPAXOlijvXNg2rL
         Oonhjw2N/BZqUwnIKKAo9YQ+kznyl8eCR9ItKIfp/Jngye6+MAZOFeGvhYx0l2QZZxNM
         ym0YvO13wUE/QEyuykg9B27rsHv4iJ/N/N716qiBZZOPPytJK+qiU2V6QdpgCBtWv5+i
         Cc3CsKiUCzlZCOVO0XWTJoOSjn32uOI5fvaNBxE+KvIckw3re25iYhUszwHCaSZb3GCb
         Ld/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795945090; x=1796549890;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CPxC5FHa/ssJ6vJyCjW2Po6VMtR2eoPM/EfaFV8CQOI=;
        b=fKTlZODsP66hNSCz8P7MVhSig1hLEhzhjRITRn+gmo7rP8cxs5pUyOnZwulfMO+Mh/
         pFIT4TIdCvqEdqDJ/gjkuDl8lFmJdzrxIRbH2CdB9YuVljf34GoNNNzXmYpSjXE+qqYd
         V3MkCeNMtD84FP1cATegYmO/eSLgZujzZauJlIRYnC0ljxqOGc7Ajhxq7z0h/VFqvPBK
         6abnBrWhje/agvT5SC5Xyw5YbHnX+OS48k/tWz+ExIyFdnbS7cuMD+UGPyq5dBae4Id1
         IxEhuQPkH1NtbV0j9stGMT0umktQw83euzVFoO2gW2naQQw/x7Pkjuj/vRf6GzR7EcMU
         bFZA==
X-Forwarded-Encrypted: i=1; AL+hErF34AuN1zjApCWrcq0H0fdvv0oGpugMgBZ4k69Y8j4yxQTTl3RYG8HxFxVq/vXqq5O1KB3IhSPwnOy7jw==@vger.kernel.org
X-Gm-Message-State: APuU4Z98eIQ3fNettCfXy96bF4eOjlu6/+gwMiaaf4NJJS+Z7w25+Lkq
	sLU4/wOut58qle+9uhBY3BUqF12Uk29jpOQ4cd7xRqQuP2WvzwH/cY4=
X-Gm-Gg: AZFdTZdERly857g7mav8LSKHAf5XKU3k2jKE2bUWCkOAz5zu/4mM1mnJNaqsc9pqQgp
	QNWnXa9n3L1ECiuZ+PTb/+HKt9tcakeJBxR/RaSGpUkLS4UQ9oH5bgoG4abStrFXyoGSn9CBFE3
	IvqOH//yzGgJogQlRl1Bx8GRL2pCI2d0DUUe33635KfdUP82C4BCEpfJH7D5I8YTOGBpoMKjfdN
	47pd+0r9yKGPhYkYpLNNU0mozYgZrkpuKqrQXZWfbb1Y4+e5IoxGnxvTWOG3Pe6Khzg3nlpRFlG
	lMGnr1Y2yHF0I1+qyc4RL80nilDdxvU+Ct7AbcEkm0xS0CY6PfPI1w0YwQRjxt02sbsZmiUwz3G
	JLxGDXEXe8mrOxk3bneFUm9lyhgRz6aDyC6nzv42QYqY+xNWCKdhomrRc4V4xS/AWoSxe36mex7
	K6zU3zjfnNOr11NaEBeHi0IrooDDYyEXEnJ+cpbFewc4mMD9kRmXcWchgEwVvs5qdv7ui8OdNc/
	bu0KbrU5EiX0KlApu07vhK8fePQDrqVBYZFtXairGv0bE6nyHWur2RtmdCmGMddhg+nQl6o0VS2
	LDstvuCCoQ4w9/uhsKRmqcdymtxA35WMIfwo8zD+kogMrIpCQs09Wc2FBEiM2GWsqplJ/c4nBWm
	cytNk
X-Received: by 2002:a05:6000:40da:b0:4b7:83a0:6c06 with SMTP id ffacd0b85a97d-4b783a06c89mr35574659f8f.15.1795945090143;
        Sun, 29 Nov 2026 01:38:10 -0800 (PST)
Received: from smtpclient.apple ([151.35.243.10])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm58407009f8f.44.2026.11.29.01.38.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 01:38:09 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Date: Sun, 29 Nov 2026 10:37:57 +0100
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com,
 devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <5B034F4E-F827-4115-ABC6-2FD7FA405E60@gmail.com>
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Igor,

Tested on a ROCK 5B+. The tree is v7.4-rc4, where the driver and the
binding already are, plus Collabora's rockchip-devel, my board and NPU
patches and two unrelated debug hacks. With this patch unchanged and a
board enable for the 5B family like your 4/4, a 1080p60 source gave
12 s of NV24 video with no missing buffer (720 of 720) and stereo
S16_LE 48 kHz capture with the expected tones and no xrun.

Tested-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com> # ROCK 5B+

I can send the 5B board patch on top of yours once 3/4 is in, or you can
fold it into the series, whichever you prefer.

An LLM agent (Hermes) scripted and ran the capture on my board, and
Claude helped write this mail. I checked the result.

Francesco
