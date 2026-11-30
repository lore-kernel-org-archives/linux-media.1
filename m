Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035684;
	b=QbygmEkyr5WU8NgWlRUKxz5gNTl1oI0me8xBpN+rapaDVxElSgRJnjb/wz5BShIhd+GO
	 gsUDnQIZHzZ3Op56WR1wk+SOrSr2oEjhbgB33Wmw8/MG9+kVIpFxO+VYGwYqqinhpaMvW
	 2vGaTxvE+DxK6gxVqUBV6PLWO0AIDllyOrCVk1J7G0yOeGSmhvRtaqO79EjEPxvu/Iy+f
	 7bU7Xi7HmOsO5rLzAJHWcKRWlr+jrElZgSv5qJcxIaV2nTqCdYPiNpXtKhFeMguY0P86+
	 vTDy7jv6PEYOcHHjqMNAjn4y4TZeJKHlfFBEax1nMrpf0cw2NcGy7NEdExjgWEbkaMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
	b=Q8SCOnPNJVlI4pR58z/kIWBejl0RC8vc5KJy0cI/29u6YRfpox8T+7V19i6rb47YNwQr
	 Va3851bt10HvKbBMCX2/KZ3g6vKAWdn0F96yGYCLIymdooDTcMK6JFCaCplGIq9/R11UT
	 9nfADvyGTKGh6h7QCjsjJ3DkKNmxd+RliBrFrcKefK1ACNeaiEyV2AOpbBUifzmu/2kSF
	 0kzfmssCWP3z3L8NDay6GoMCRFNwe+SgBP7GwMKc4qQApHOqYt4djh347z3xR9oy4eWyv
	 o7QgEhAzIYdMy/ydEtBB2rQPoNC1yM4E2mINB0+F1capr9JzE8ADbaT+aB5nZG3UA0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmgopsla;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA94606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA94606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmgopsla
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db8985419so12489551d50.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035683; cv=none;
        d=google.com; s=arc-20260327;
        b=VqWoLPJCC0GMEI9DNkN8Y++mHKoKp0BGFV6/VYE1H/zljMYzq/EH/ORpbYVctJ1B/h
         byNrn2p2tYbYQt9PcONFiALU4B5vXYYNXL/leCBtzqw+EU6dKiqUDROhI7MEy9VuvwLr
         /E3tsb8UQsIxfAUDGTz4IirOb3crm1PGZhq7H5fC3VlZf/zv/N0c4hIQCFc8k4RhZ8Ki
         05rJB/Be8PxPfsz8Cko9Mfi7/2l6yoecXFk8lJUZPNGP0MfyM9AJliz8gCmr+Mx4Dj2M
         SXKgXBzkWyvsCDfidgKgCFRP8nO1egoshk5NTSDUFbvR+4+gEbO3WECnzbbbb7dRtT51
         Y/8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        fh=Kg+gvUU+nHSPJIeld0glWLnpUIVyhsGaNwlRlFFtBo8=;
        b=e53JXRWniffkxHsEWMxkXTT+P5bNu/7j3x2ts+iTJxfmkW37OGfxvHv7o65Vy8bE09
         BXP8MGHMYkBOZI3Sylyp+hz0zFkB67o0RnxREW0XN+OcdxQEBu+R0NoBc7/2oW9Qgzpb
         HKd8GaDLLu/hxOV8i6kfdIW/dRot3w+VkS26la2NnUV81Xx8QexV9/wlPV7n7rCj/iDv
         LBTCc4yp4Rsc9vHz/6vtuMX3xsjoIUoE0mjh6YuzUrGoKEHL5dwD0qZgBB7dJ4ZIxc/C
         qFgDOWZUXZs64mA1IXC0MAGOgq1m/PH7ApW/5ob0GdQ7PQKezJOloBgItRwH5rzHBDdj
         rhFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035683; x=1796640483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=Qmgopslam/w3Mu0pauEu8B5fkH+ef2oUzNyQPODAYRhtuh1JwxIo2uKoOcqHRecQ87
         /AimeLGlQDo0ZzkixAI7xecv2yTvFyLankfQ9ukye5QpPoe2/hfnqVuUCyeHyihAymSo
         0Wy0ahjJdnRt/wUlxGNXWDRY5Rm3CgzhV5tSNJ/bXQeVe6BrleZbUGhRWhXtr2+serCN
         gmAzqsNrhnytkRSWihsjQ8raj1VMC+mU5xEBwkmLyHCSacI0ZfNM9Gi5yq8IJq1Iki9U
         QXghgzX1t3LEv4p7++BIOgL/itk9MkHhCk3W9BdysQEuh62JAGRmewUPENLq2V9oLdPr
         rRJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035683; x=1796640483;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPYIm8/KgLABqeqkjOCNYFtoNML/svIPYWypMGbwkNg=;
        b=MQTAD4tx6fI8MBik15d88Pp0jsXK6YHopFPrwj6TJq/LY/hcXOmZwNEUAE7ffMH3+q
         7SkxLDYetvj6+aYgDYRGkO9YPWHNDsgrgMNy+VtOwgEsarzUcZpehIqYOBsmFn35LDW9
         aaeu1P5daCnO6yQE/9o9avPIbN/GUXzLV3iGP093EfFSjYBrB0sZ1fncZv6yyHihUKpx
         d5PiDtgIrnlCh12Pqw9/aI6hQE5SnERGxzlmJUz5GNaB5QzHQvPIZLLwF2y6B2lAkD6T
         5VpFVeqMQ7ggeym9OC1/XKcIuZqapyUWA3CjvsaHGhefdwP+i++YsCiB77rDDReq86RZ
         yJgA==
X-Forwarded-Encrypted: i=1; AL+hErFFGfXTwZ+5NCifFZ6n26c1c2IPxn+kIsOO6ei5cfzuLt2vmFBFYWrOTddofM504k7ZVj/Mx5Gb++y5IA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/OeTOKK8+iLiEa7OVb4ehj+YjxtqEGWzqUp3HW5DLJjd1GLOni
	yYF9fwvzfFhcDiykErdhwdLH10hT+aeCTu1U/Mrw7o/g8lM5cVTNX+xsBxHwqR1mvSDpDx4S2n4
	EFhdwvuw+YQuPRqPDxTV1Vj17SEg4PXM=
X-Gm-Gg: AZFdTZflz+EvkmvG13m51EuWsCvOjsy/uuFuoupqAIiwv2chVwKdaKG0EJNLzM+L77h
	x76s4ytZQrfbHLhlz/Wc7EwaKh6ZEGDsIQhes+GLH28WVi/qoCmI9lO7yiNivLJM2z5PYMcE+HD
	W+R37wf48WLCFENE2+DCTE4FFgO1ZuNDpSQdMS6sf6yzRmXXUIX7dJKR6J2/DvPXoWMkZFutpl6
	SeGeGdlzuQXk9mM+FCuIcDVdcvbDejo5LrR+BnATEe09FhFMJ4k320wL8GXNvAgh0kQWnZL+oHw
	hZRaMj4gPzvio8JJ3zKAHtBh4rwXUPyDS1RoQkOWg+gQFOYYfWHaHXMB2BA4HptPTKzCqO/CzB3
	B5GWuX3M/E+S5PoL4KK2t6g+4tNNhn/kxmxCUi1iikaSsD7f9z6ad88xBZ1Jn2PGuFgu/2+Nf0e
	fUSWgad2HAU7DDW2wetYaLMM95ksjy4IZw/ltfLVCZkq2SjAZ5g06FXBL1+l/r4toHvOd6CQMjh
	zIGN/W1EhsLht5ls9Ax4oZVJA4TakBsi8bfRve9+2qRvDLgkypv0XEopj0orvhiAmPwdhCPe8J2
	nsjEZVB6
X-Received: by 2002:a05:690e:419c:b0:679:f97f:fdf6 with SMTP id
 956f58d0204a3-67df448c769mr11535840d50.66.1796035682939; Mon, 30 Nov 2026
 02:48:02 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128160716.8753-1-antonio.arias@gmail.com>
In-Reply-To: <20261128160716.8753-1-antonio.arias@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 30 Nov 2026 12:47:25 +0200
X-Gm-Features: Aa3M54pbgKSh7gAHi1qKv85CywWXAAYH8zG_lsHcjEhb8MSuT8Q_-GwH64Dlxj8
Message-ID: <CAHp75VcrWc+vZswb9zn=HHd8i5s6R7r3fkjqyuobYA0AYviEvg@mail.gmail.com>
Subject: Re: [PATCH] staging: media: atomisp: Fix trailing statement.
To: Antonio Arias <antonio.arias@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:08=E2=80=AFPM Antonio Arias <antonio.arias@gmail.=
com> wrote:
>
> Fix checkpatch error "ERROR: trailing statements should be on next line"
> in ia_css_anr.host.c:35.
>
> Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
> ---
> Hey, this is my first patch, I appreciate any feedback, thanks!

Nice and welcome! But please, study the linux-media@ mailing list
archive to understand what's going on with this driver and why your
patch is at lowest possible priority if ever accepted.

--=20
With Best Regards,
Andy Shevchenko
