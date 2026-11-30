Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052474;
	b=RoLbSf/nJEHUJq/E8i8m7GrEF/acoCzDNAYpC9xospp9vB2jE88QtULGSn3Azw/l4ZOA
	 qonJRrMRuw2bBEpcYuDlLpbZq9SweutcidsR3QHH73mmonVeVT3pTLLGfz1bju1yVgjyI
	 5ps+a+SBV+hgNvC3ASSgWboYLKYk9R4sZ/QooDcDvGyJGSK4+OQhixr3l5nzZezaPIhR7
	 MWJGliqWLQ8wJxaS9BzLKjGX6kVVh3wuscrUxvJRYfMd+j+siHFFm2BLUKfJfBGn/AWBr
	 k493AbLrVqmWl6/4qmzZGOMlvMrmuw1EvzNQ1k84c8FMIRa9GhZlj/iCgITTuJMYWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052474;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
	b=bDppwByNZH1HJariGGWVxwc5THTtHh94M9jdastNJWkIYebcYbbeCe2STMbwuoKwaClu
	 BnIE8gqihXRgCpF8JPYcIl8VGxoBw71nrry+NqF8nK2x8tupotSCOOYqUOABxSRqeb8tx
	 FnuqT+ULFe12fZ0B41PaCFtxzxQz0pT8TkdJJFmEmOFb5+Zl/0Io42I0Ke5gc2K+inRHv
	 oZJPzw9KF8/NfyoKzSJh1IyoKTrujiHdaNjbBgwfPco4dsrtnROizz5agoIgIsoxKNubh
	 lY6ShA9pNGizRP/BlgvJO2iVP1qLjzgSUwKWYmG9OOLObi8Lh5wCpGyIuR+Fn4MkRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A70D606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A70D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso90767607b3.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:27:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052473; x=1796657273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SYyml4n1OGHQbpwy24yskuOpyM+DuwC3PqCu5AtPanM=;
        b=gOd++UOcIv2MJvgMS5TQ1OE00K20Vr4F0iVQnizzGbfP9z0GUfWNMdWYyhdKs7L//s
         EByGt8CwN2dCL0LiOApLPgSFuQdA1dPKjnecWYix3H2IV8bgsK9kgTJAYHFpeZ0tf6lr
         Ul1aYkw1CpoJ1Lmb5KDZu2gnciTZw3GdrKEIMr78STUJlSuSsjc+qE1ugJkLWGobGS/J
         OeJ5o2hCI4NVklW+YVL+xkY4lY4xY2R3b3IMTyvazffyv50sWsemEwm63nf3LvIZocHo
         lSrJvLQ+j8t238y+AaB+CzR501vQn9wApQhstVodyLiPdgptpBq5kmvjIBsjSx2KANrt
         WBxQ==
X-Forwarded-Encrypted: i=1; AL+hErG8WLNEMf8OymosoUmtrWWKeDAM31OJNdjDeDeUL5qydiHIOkal2i6yGHvOcDqE+ybV++3BJFOggbpDzg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ocvp3HyWEh5SLBG0U+R+2hrsYDosT5yL7mjDkBx0WKYOwPYTf
	vqhmArGV8Rxpjqe0mAjZzxRy/TO0K9LTCzMQ4YhyzY9YHjUwyverQixiuzlqgxf4
X-Gm-Gg: AZFdTZf8lPLkDl5n6JWOFiYYS0qoD9+TgY8xbhnUlux+lFzsBMHc6GkOPTT4GRRioSi
	V4iVW8tLgETsFhg9Obn+oC2kr8OnUOYzHcM7YBGxL1rHLsrQqfsqpF6VqPwQYYHV8ucCbKuWqPI
	sJcSuUP6FVPXRuu7aFPjXKfrIJHvLxmIgdo+JtOihrACNMD1Sl7yNq4G6JBS+0X+q1jex35lNBq
	qt9vHybm0bsaVACE1LwI2BYgjte8G1G6S8lSbvgkOYEexXvHutXSpHkzIDCcBXJuE+z8LUUL9yh
	7cz0CoScFe5LktxEHiU/DsSFktfq3SBrOWwefctHlpYqyijDmjW23Q6gkokDGYEx8aKEdzuUMG/
	iZ39s58LY+xaRqbreMbgwxXpf9ER7cikN5aFsFlYo/y51SgK2qeJDeFzeLZ5nzoDbQgMVi3Ty5g
	ub7RC4tZIsb3ulmfZ+2lkhQBwTgOuHXFVJna1PnjdI9kYG4NUdbRTEig731lKFM2igGa0UJ29iF
	Aa+oefiLt7JLfVPIe1LSR3j1u/rXiMf4Tu31ZOY0BiMPoORFrWHyQ/A/iL4Cm6A0jIIQhefJYVX
	MA+i9GE9/whMwITLjb9BIWHdoICvc7rJ3X+MoAaN2BUgta9UNG309XRZ19R/2WcRgxdleOM=
X-Received: by 2002:a05:690c:6182:b0:8a0:76e8:c738 with SMTP id 00721157ae682-8b5201f370cmr140933647b3.0.1796052473295;
        Mon, 30 Nov 2026 07:27:53 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34d427sm2539369185a.9.2026.11.30.07.27.52
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:27:52 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5eafaeb8684so3180364e0c.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:27:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEjOcEuj+dJM33DkUR5Zjo/i9xsIDVj82UZj9Zadwi1RMhX6naSEYUEzccc7+fXpj7696efwiM4PZ6ueA==@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5e9:6d96:a910 with SMTP id
 71dfb90a1353d-5ee8adf0e32mr19622836e0c.3.1796052471638; Mon, 30 Nov 2026
 07:27:51 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-4-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:27:40 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
X-Gm-Features: Aa3M54pFmStyTkbkpJzhChAyGNqZwampkN3ZbnHm_9IZEIExwmKZLPIfMaf2TTw
Message-ID: <CAMuHMdXFbAtSz3us4_J+U-HfhgyE43=D+BHSQU6R5fv6V6H3CQ@mail.gmail.com>
Subject: Re: [PATCH v6 4/6] arm64: dts: renesas: r9a09g057: Add IVC and ISP nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add the Input Video Control Block and Arm Mali-C55 ISP to the device
> tree file for the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1, place the nodes in address order, add the missing
>  interrupts in binding order and name them. - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
