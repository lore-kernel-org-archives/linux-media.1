Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435510;
	b=tMTK9BC+QsLy/OVH1obWXy6nlvN07Qgbqp+Q47CPxbTJeKO0Jphx1dVqoaM5DtDmlKhq
	 LLdZoP7aa8s4eGOupdxYDNS1idKAFI8JlulBPP7LpGpmeARnQXOU5uVpiyDgVbQqJcVq+
	 dOjrhdRxlEMhC4BpiKQKGBLPibSxT28y1q2/eoj3/CRXz8LtQKVbNfGC/36ftGElq+W9J
	 toFvw5zD6ZjVsIsLXS9YEBFgGjwQQdeFjptf7EHwcNpA2axC0DfKRPDeN2Rob5kt8Ipec
	 5Jl3UHRrM/BM9En3RhfMB/DiMmZZDD3UJ1Sxi+LA1IHOGe7UUQVwnIiEHbLFBkJWvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ED6+7SGA037/HlAb2e145dQI7a+2dG0lUBlaTfloe2s=;
	b=ofa6URLYBVz1LjxuBocnZhsLo87k/rI3qWXUgTbWL7Ip/06iITcZPK0ikTyy6+OrUdCJ
	 3RD/Qpkn7H/lO1Jke6kp6KeTLSVBvAH18LRDnzCt9HiyLcmTmd+zbf8GIFudDoE+z0VW3
	 XPeauS5qU6E+nMw4Y8mtytWBwl/eUaSwKKMywZ7Zjbm6fnDFgY+Y3t/7D/oneVRWFO49t
	 hOEc0pova43UfqEaI4fOrrPg0t/nA3Qo95OhGaKdejA/G9BgMCZuPTaHhjAZn+fvcxjxv
	 DnMX/Zb4/o5ykfMp++tc5q05MeafCMID/DdeR5s8P1Y8tuZa29Vs7RQoEkKdFWfmjEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6OeA9Qd;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D01606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6OeA9Qd
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so3692475e9.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 07:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435508; x=1798040308; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ED6+7SGA037/HlAb2e145dQI7a+2dG0lUBlaTfloe2s=;
        b=N6OeA9QdcthQ5YCyDGc9rTpTmskqfnKCkXvm0TnyQgLLFhFcnBL+xjgDdei5WmkXj9
         FToa6Jur6zJ9R/0oXFQU1SOrrbozyc1i1TG/MYglP7EHRc8LS38r8c70FsjSKdCqZyzG
         dsCkUo1kHEsab4o53PfxkUriKDtjjWkVzLFVBq8bLMJ/7Gw0jbV4Cef448Mvz3PKdaIP
         vwhfV8Nu2T39LAtLq4yLu/YnqVCRYIDp86WVG3TyRLFsA5NAMuZhua/pxcGcstBwB803
         Bx2KZDPHJ8CDICf383l3M87LjBJD4bRtdKR1XeWIeau/oBcFsm/TA+R0cafmvyCpTnbk
         9rtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435508; x=1798040308;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED6+7SGA037/HlAb2e145dQI7a+2dG0lUBlaTfloe2s=;
        b=16Y3PRWzM0PxfU7vDo9LnKg3INIyjO0g5ychnvpaE0BxqkVzpD9LkOYmrjGtm5K9Qg
         KjTuD2hAhS63AppP2a1z7LTdXCnWuq1JxWhz+ZQHOj1icj0qNq7+RTD2jqYGEUZI+6Xy
         eKkEKL5fdOnQ1Q6W1f8SaZp0q0n3HAq/timPmdS+zFHH3QBOvlsrTQwf8jmdr1vs6eU9
         KRhvFOJiV3RK2WNTmR6aO62UKKYTqP5YQs/zxqibGRWhk1W0fYliABgIzg2qVt4ykSV8
         soc9xfK0+0vGZHKTAdqDZ56CZAAgd+MDwXP3Q1docQUvm/z3yRALAH0wagUOcAe6eCtw
         snEA==
X-Gm-Message-State: AB4q+uH4yY8qb6OgHYGioixINNYx9M1fdwqjBKVoYAzzQIljVuEDceTR
	mriunM1aZymzBQHCTM3OT2f5yvwHttlmqxPl2L5m6jqJizK/2Jesfq2A4fzolYzj
X-Gm-Gg: AZFdTZefHfPDTUP8SHz02A8tNMj4n6TY3lu9Fg1F0bRWJnFC5mlvY+9Kh+gwOHP26ZQ
	N64SOHk3RofmP08FT1WVRjguZ/PtQuXIeOApheXh4lfb+0gc8fCOpNDoFcBFjhUNdz3QhmSHRTx
	qeBCI+EWe4OTI9zmUZPC5a/sbSZQnqfJmJr0UAyYOPspTrtCxrDhDLE8IRNZddYWQjw01lHNEMZ
	C36iDUk8qo/dyj8I9Lr+bJnsfSwNh2YrvDU55Q4txcgYNNKKqItmbTdmgLIseCwn61y3l5FYrjQ
	SEkY+b+oTKlxo9ao+ZLgfyP2g21N2lAvEkc5t77yVnugIiLpw4P+C0zrNSaVfIaTHUa5ksaVEfs
	nSEpH43AJR4T/GlWQvYvbgsj2GyiMkmopb6BG+0E/3ewIOQ0vRjxgzDT3vxoQJnK2qk6WQqxlB9
	JF/wsSJVZaZPOhReXLLqTHXVBqI6GYIOWOG8Itp4p/J8m/ZDQ0fwZr6nESwQcRMsCn4vseDRLhJ
	TNagwz92IMKhZOto+3IpBiGR81FxbO9X2z39H3SSEwyf02WJItfGMYaYnjxEf4tucgES4AFs4g0
	flQVcuz+qn1UoRqRR390BmtmQGGbR+oanc81fKgeSfhbiHinZhHDs9TKAo4GNka8+vVn8dKisIk
	b1IK6//IRPeukaHjcWotx6E1w31CAJv0cgZSTI4JzIXhPXkC8ifdNvyIgEytEriioNmuNaJ7VI1
	TFRxIUNt00ISEFNd5dQ3GJlU9LIOs2Fny0Xidd7FbsDhWP7cLvqxh+v0XJzBLqh+wsO4aFE5t50
	5L+zsLSb9FoFQsFd5IOW4jkWdP+XqsA8xhx
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8835:d13e with SMTP id 5b1f17b1804b1-4bd92d19196mr59767345e9.15.1797435508065;
        Wed, 16 Dec 2026 07:38:28 -0800 (PST)
Received: from [127.0.1.1] (156-17.hsh01.cust.lightningfibre.net.uk. [212.221.156.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm145131445e9.0.2026.12.16.07.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:38:27 -0800 (PST)
From: Sheridan Hutchinson <sheridan.ph.hutchinson@gmail.com>
To: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Cc: linux-media@vger.kernel.org, mchehab@kernel.org, banan@ludd.ltu.se
Subject: Re: [PATCH] media: mn88472: stop the firmware download spilling into
 other registers
In-Reply-To: <20261207-mn88472-fwload-v1-1-3f95fc35d2b0@yahoo.co.uk>
References: <20261207-mn88472-fwload-v1-1-3f95fc35d2b0@yahoo.co.uk>
Date: Wed, 16 Dec 2026 15:38:27 +0000
Message-ID: <179743550746.1712946.17911745541494977048@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Zack,

I saw a substantial difference during initial DVB-T2 acquisition on an
Xbox One Digital TV Tuner (045e:02d5, DiB0700 + MN88472 + TDA18250).
Once reception settled, the stream was clean even before the change.

I tested the effect of your patch from userspace on Debian 13,
6.12.121+deb13-amd64. After resetting the tuner I wrote 0x20 to bank 0
register 0xf0 before the first frontend open, then let the stock driver
load dvb-demod-mn88472-02.fw (MD5 088b891ac9273ff8c6818fca27b24d81).
I haven't tested a kernel built with the patch.

I reproduced the register spill you described. With the stock sequence
0xf1 read 0x00 and the program counter stayed at zero. With the setup
write 0xf1 read 0x22, the counter advanced and 0x02-0x0a retained their
reset values.

With Tvheadend stopped, I tuned directly via Linux DVB from 634 MHz
DVB-T to 682 MHz UK Freeview DVB-T2 (8 MHz, 32K, 256-QAM, FEC 2/3,
GI 1/128, PLP 0). I counted transport error indicators across the full
multiplex after lock.

* In the control immediately before the change, lock took 1.05 s but
  errors continued until 5.96 s from tune, with 76,851 flagged packets
  out of 181,440.
* Across seven HD tunes after the change, covering two hardware resets,
  the first packets arrived 0.76-1.04 s from tune. None of the 395,430
  packets sampled had TEI set. Each sample included at least 2.1 s of
  clean output.

In Kodi via Tvheadend, six of seven switches to HD previously hit one
or two five-second decoder timeouts. Repeating the same channel sequence
with the setup write, none of the seven did. I also confirmed the
improvement after a cold boot.

The acquisition window might be worth checking separately on your
setup. Monitoring an already tuned multiplex would have missed it here.

Thanks for finding this.

Sheridan Hutchinson
