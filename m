Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052517;
	b=RsaFMO2CbVmCCvEYe3a1JdKMtE7Acw/kuxMrY/sdwOmuZrGX4o+JD3jWM0/aUlt9yiL0
	 WpYJ0R8tPWjUFzKllQVoPuPkR94oymJRlwapMWH784L8+UkLwGvCteH9CCU/2d56l7p07
	 EPVLizy6/XX+OphUhuFiV/YDo2s6Y/zmFruoY9V3a27GFct030C46tZpP/iyPSDdSD0Dh
	 nBBclc+LDYKI4Vb1IO7LJnLvD/j7G36rPwY5xvBoom3umUNj77sWfw/cVdwxxuPjmng46
	 x0B68v0rJrNrZURQjOLsyoAGO/zXLiAjA2risPxb/oRsDSI1MBem2PV/JsED+oi6zLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052517;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
	b=0F6mTqokCuLvCztlqp6XHVLUjSfMGLrNMSKncxCPjP3bnwnR3aOq6L+4X44lApr+8/gL
	 fwGlGlj4v7D7jzBpOuEsXG1uO0Xr19DRTgt3qh4y5A2TmkvnHn2cdPe1zX2ueNg56mJ+a
	 XiukE+jeyJO9Nt6Uizcvi6CsfKEdYC9YmzH5f546/Dxu5/wqGz+QMWBL40EagP/IlRK5g
	 YP0XzpLs10azOrOhjbyiS90/ZYHRJx7tRAzvuCVR8emHDuFhnijMAHYRSmkuYPyYTHKLo
	 iG421nazIyXGXyJnfhSB8ADgDuxnAdp+1yT53IWwTtHgy+BOTYnGExZ6GQ1WoT6+tHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA439606A337
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA439606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9212dac247aso106361186d6.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052516; x=1796657316;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
        b=kC4pI4zMNKDYlyUMgzPrd+d3FsSJro4FJQTNFGNm3Q9qY/L8INmr6uTHBqn7vKBpvu
         A7zDOoW+twGAnkMleeUbyDbIe7zsROrdS/5fON1vpjTTvDcDxHLu2acNh70wkdpVnnvc
         DMbQ468qaj0ZN0q6DnkAZpRJLKYhtBFE4K1N/3HUUfCX1AWB3yqEJmtflqv0UoBFhJMu
         lrD7t2TB+7d6Y9nJgN57Xef86g+dFxuT4gNHvA3luhofp+Je6wpfva0T75J5pASDZIme
         19pv0xWj1HL/YKvjuzV+/jzWnfCpKbq+dgSPyLAJ1WrSWqKsLN2hyjjjRdk2oOniQTdC
         oocQ==
X-Forwarded-Encrypted: i=1; AL+hErGwkupGRe8Tc9JIDGCvku1yG4PB/BYntfUGhYhZwVvol6GblnhXLpO4V+YUGAQ2Y77V2zUTTWx0nF8N/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KjmFNursf1BZjofUty1LhgwyCVvcaBAvNPzmnugsvkP7zRXOF
	wFJRjkG2/5diBh2tsvKJXKdXIXat8VqICIi44dj+RB9GdpnwqcqOZcBlrSbDpcrb
X-Gm-Gg: AZFdTZe+FodDnSnUTuPnb5xjtLfMhnyBhdJ4imfDIWbG5C1t9qKpAUX9BiylhSbZhSP
	yCUkP9l/kmFgK8RZqD34nOWTHxPNUc+cUjTq/5sfYWdZqAJVIQywl4MNAdOCKlMPXJKO5g0/Adb
	XM4iBkpOe/SmE+k9FrGlStUVmwfa489zUyHgfSAWXwwn6qcPUGZOZbpqhq9S/rwVJGDnyCDr6db
	1pg13utM/ZawLm0PY5E7lwPhyhDDYI7cbbvd8eMATxLmDjAHEjWqbRuzeGYyWc1eYT558W3grDb
	CPoryK8NG4fqQgS0pUrYckA4c/EVpPlkBkJ8zDuWKoZos8IRUlEoqAfOfV10ffVyXg8PQhucVjA
	CCYbaBfYYa0TbsELC9qI1zdNipH3MYlBFObSEwzCwcya6RPMOqS3X72WJDZrnej9U5pLfUfoxSk
	DhPw8R4s+9RpL8d/3NVrsvMa/3opf8DsNwMZ6X1YwJu2IiEVsIusCI9vZ8Ugttww689kGYYtoUj
	zdVrwjwVdqn8D3iEnrNST6TtM/x2rVyVHh/NwJn2jZOqaABv4gH8riR67uHb97+yW2IJ3oQMYkz
	dzOwKSQOIsPppRQ4C6dVBcSb3VAn0rS3GOuryunDkcEqFtfKjY+4BK5piovijXOI48A=
X-Received: by 2002:a05:6214:3288:b0:91e:9db6:c32e with SMTP id 6a1803df08f44-92134a873c2mr600174176d6.36.1796052515737;
        Mon, 30 Nov 2026 07:28:35 -0800 (PST)
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com. [209.85.222.42])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9213515f467sm296471336d6.41.2026.11.30.07.28.34
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:28:34 -0800 (PST)
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-990703f817fso5504365241.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:28:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHm7nsJ6wGecl1fzUA0Bf2pt3xHvfWF6/lQogMtecIpRGKfR8D6R3l4zyGvpV8ROnMbCYyI6eeEzG1DDg==@vger.kernel.org
X-Received: by 2002:a05:6122:616e:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5ee8af08643mr22633285e0c.15.1796052514218; Mon, 30 Nov 2026
 07:28:34 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:28:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
X-Gm-Features: Aa3M54oIen4QJEUplZAh7bdl5qLKxUeStf0w9KczcQuparA5SE8xuM1jnDWMfmQ
Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
Subject: Re: [PATCH v6 5/6] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add
 ISP and IVC nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add nodes to devicetree enabling the ISP and IVC that are found on
> the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1 and sort the board overrides by label.
>  - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
