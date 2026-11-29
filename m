Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795951335;
	b=ds8HefYbCLpNiPHP2xnV0Ss2r/oi3wTNtqiLZxDqFrC63q8KJLz5yrtXvh2maQmFjVdV
	 Qxcl6Zv7ICwcX78qNZOQ1L0Pwv5pTNNLZne3wkZY8gQM1izWfTkp9ec8BK2w3RKVjfIaD
	 PqzwufaYzCd7eHZxxnYnz1qNg/i7Q5+o+5eez7Zg1bOKIb46AR/wGJTPvMxBtf62pEh52
	 Utjmg1gm5GMTdPYvjkaObRDcwoFXt/yeBSpd73jhzUJ/jAFlRsCqNw6qab4U+zihNMG3X
	 HLxD5l4KH0JLybu+HbRyBv59Js942zNDdpgr22KMdMXsX58E+UM/wQN5mloS9AFGX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951335;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=nDWYyYsVxxbVoyEyJU+1pN9gWznb6EaFaY/eiudaWGE=;
	b=W0ZAqj/06Bu7oRI+QpDPSoVeuNaflY6l2QY2y4zjM8YZ6E+97ixiKfRN9i19V6Cv+WmX
	 7XH5Y+2Y2aJcksD1gwENfqcXgNudp3t5R6dWAQS9Kr1Wv9JKKHGsYjw3neVF4xXLhdJbp
	 /dKgGuZaVSo5nT63fnGHmU0Ycm/nFlpFaMoRSLYaT8yzEorZyudWlURe8HEes6TEKeOMq
	 lDc/qUfvuI039+o0tNBHQMSOJPoiLfrAxgqvhlEEtosjCqjEnF5MFDTmHjFjxt7Phkd56
	 K1thxDYoyAYhmk0O6T5CZ8j4xMStE6SIz1X064u8IaPEAvujW1EPSb3Mvl/gr8t2zLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=HuedR4QD;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B342D606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 11:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B342D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=HuedR4QD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1795951326; bh=JHGWuhXKD0LqrKnBU6A5Xx2OoKTr7QuSINMkhlWiq2o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HuedR4QDP14ak5oqBwCvTMdIp1wv1o8DIZYdfbJz4zwbD9NkUTkNb7rcCChmstcrs
	 jtOXqQDkupoM3Ovi+len0DDymZfhdntrJtMqGIbYDPi9KM1Q+uu4HZrIe8+/Zz0c6N
	 gYVcusSzVu7iqAaJmQrlyhqd2bh/HWPu7pqS9ED6hhmP2Y0PmzAPoMbL4UBVofb3lY
	 ZWWYE+3tRgTXnw7zAeoDKIoFncIPMMSueIffZV9q86C/njPJK8iyThN8DXvAE3OhC7
	 d1RRjs0qhYDW//9ZGygvEJZm77Nh1jqOioRFeJyU9pWsDdGJE0e3qS64wU8DUBQa0P
	 QnIjOX3hsqDWQ==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id 4234840B2C; Sun, 29 Nov 2026 11:22:06 +0000 (GMT)
Date: Sun, 29 Nov 2026 11:22:06 +0000
From: Sean Young <sean@mess.org>
To: Laurent Tramoy <laurenttramoy@gmail.com>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH v4l-utils] ir-ctl: fix UNSET sentinel checks for send
 carrier
Message-ID: <awwK3mtZQb5feJSu@extorris.mess.org>
References: <20261127171051.1500269-1-laurenttramoy@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127171051.1500269-1-laurenttramoy@gmail.com>

On Fri, Nov 27, 2026 at 06:10:50PM +0100, Laurent Tramoy wrote:
> struct send::carrier uses UNSET (UINT32_MAX) to mean "not specified".
> Two checks compare against the wrong sentinel instead:
> 
> - read_file_pulse_space() tests "if (f->carrier)" instead of
>   "!= UNSET", so it always treats carrier as already set and never
>   applies the carrier implied by the scancode's protocol.
> 
> - convert_keycode() defaults a missing keymap carrier to 0 instead of
>   UNSET, so lirc_send() treats it as an explicit 0 Hz and reprograms
>   the hardware carrier to 0, silently breaking transmission.
> 
> Compare against UNSET in both places, like the existing "carrier"
> keyword branch already does.
> 
> Signed-off-by: Laurent Tramoy <laurenttramoy@gmail.com>
> ---
> Hi,
> 
> This is the first patch I submit through email. I hit this while
> testing IR transmission, happy to adjust anything about the patch
> if needed.
> 
> Thanks,
> Laurent

Hi Laurent,

Thank you for your patch. Nice catch - this is an old problem you
solved. Very nice, good stuff!

I've applied it.

Sean

> 
>  utils/ir-ctl/ir-ctl.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/utils/ir-ctl/ir-ctl.c b/utils/ir-ctl/ir-ctl.c
> index d2ff77e4..63aaa803 100644
> --- a/utils/ir-ctl/ir-ctl.c
> +++ b/utils/ir-ctl/ir-ctl.c
> @@ -296,7 +296,7 @@ static struct send *read_file_pulse_space(struct arguments *args, const char *fn
>  			}
>  
>  			carrier = protocol_carrier(proto);
> -			if (f->carrier && f->carrier != carrier)
> +			if (f->carrier != UNSET && f->carrier != carrier)
>  				fprintf(stderr, _("error: %s:%d: carrier already specified\n"), fname, lineno);
>  			else
>  				f->carrier = carrier;
> @@ -756,7 +756,7 @@ static struct send* convert_keycode(struct keymap *map, const char *keycode)
>  				s->len = re->raw_length;
>  				memcpy(s->buf, re->raw, s->len * sizeof(int));
>  				s->ty = SEND_RAW;
> -				s->carrier = keymap_param(map, "carrier", 0);
> +				s->carrier = keymap_param(map, "carrier", UNSET);
>  				s->next = NULL;
>  			}
>  		}
> @@ -788,7 +788,7 @@ static struct send* convert_keycode(struct keymap *map, const char *keycode)
>  				s->len = length;
>  				memcpy(s->buf, buf, length * sizeof(int));
>  				s->ty = SEND_RAW;
> -				s->carrier = keymap_param(map, "carrier", 0);
> +				s->carrier = keymap_param(map, "carrier", UNSET);
>  				s->next = NULL;
>  			} else {
>  				fprintf(stderr, _("error: protocol '%s' not supported\n"), proto_str);
> -- 
> 2.56.1
> 
