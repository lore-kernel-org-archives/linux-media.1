Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434618;
	b=v1pxYbXgD0f2zw5oNCyGJ6h5VtZ7QA3zAUgWSvfzzCvbNW8DruYWbAtzMlTfWPFA++L7
	 dio4CQ59k/NOuD/zJ2oXX3Ps2ssNC2jKK7Lr5rfyenaSk32GPQp4nmucyGoKMJii/V9Lm
	 uNbg6Az470KmHtSbMUeXIc7v9Ss3595PHSCMaMdu04FPr08jOwdaVUniDZX/CG7TP/a97
	 cLDVaO+HHgY+9KS3dcfA6BbXlgM7lnvvN4EqcRYv4gpjVQzo0kJHON4yzkNKiJ5gpju0S
	 JAhhvVkyH4yiZxuvKv0NHXEKJhILbWuqWcJE5xOIktl1MZHT9spuhJ4Aekz2lBRzrjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
	b=hhJUvml+l0+Fe6yjyfQ9Y6ZpoArujCQaDq0XsJU3MOD1dJ+dS3k7t6j5miQHL3GvjwFg
	 dTqBgJTo+huA6aXthuQwFNVW7fUbehygTYJRRy/jPI6+5K5gsbvjYqR0l3d4DOG7EO7D1
	 G2AUD0bdjm/i06wmhLwxHgOjVz6iUnFKtmrfaHLjWznZ4NRtWtjIej4kaZ0PjrxcPKbp9
	 vyV5T9AiCO4iFQnAhm8kVFoCF54rcKWTJuqglz/BsbtzeyijROoJA+0bnAd1Gln5SQNb/
	 whUPIYr2QtEAWuN890L/iozpe6jgCTFa3z6/XazrNOetUiH8oEPh8/FqpETGNTzWIXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfrh4n28;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F822606A32C
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 15:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F822606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfrh4n28
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-68025ff7ea2so1983008d50.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 07:23:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434617; cv=none;
        d=google.com; s=arc-20260327;
        b=fT5u1cNROqVh5OoOyIlPTrZxk1EUoqvOp4oTJ1yXAIiqkJMpXmh9mHbGCwCPm/yBJz
         mZ1xR47Iffz0Mg+Wk1/xkgWLuVRbX9SkmbHRqdyEWdn5vo/ssBK9RAjooA4f9jJiyqr+
         j9YohCNfiDKpBsLeJySG+3vihCDQi9LR+zKYLLO+uGsVupiNwlFZjS6mlnStg/xw3mbb
         +gT5W+kJIz2OO9gkjkOjDJE1n0LlbRYTqF9Z9E2m0Q/FdkN/q4DU0d9/0eqmh+UNFeS+
         TQMgCAt3XaxVgTSXVu4QaKM0NRvhLXQTtZ+TmUjupGpxdoLeBQ08xkCdI8CLzj+Uye61
         VPwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        fh=04foMOneyoVqDuKNmwUL+mEwq6KmCYxVKIOhr4MhRvE=;
        b=IGvs07VrWpF+oO7GS5bBhlsPeIW+0fKykK3ZSgKUjfIsVpRv0CXuwSS33AJalkbTb8
         3w+71NVzYdQxxdfVxsAWhCjZuPApcEHf/ABbnjMDguBKinu7hcxrHFL3HT7K33prdanV
         b/ZPh8zOOnsyOMC3OU0ShTnbZL6edsZW2aERJSJ6mxEogEupTEQqO5r9ebMkw3j5q54R
         4jMbh+er39H6fH20+8aAa+2yA+Wb/YakaRH9HioCYzUcJFYsbwnK8AigVoJw/xTkp+ot
         Y1IcfacWCyKCuvHGgBRBkEL8lblDxfbYPhFUo2Ur/KpQ069eT5ZKNTsYMYsBxzkkhA+2
         0r5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434617; x=1798039417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=jfrh4n28UJQA3nAbCuvZFG/El7KaMKqx1gwNoEkuHFOVxha3nDFrQphijfX/4ZhIp5
         TTCoduGBSSJ1bRV7yLzNXmhscZN+bDvYocs+erMaS0/545KxiBKbXNyhU9v5YGlvsuBs
         mCy02HF+VOUggJZlXHw1aP0LiyuQg2Ttu2zUzy+dqj4oPXkhOQ3m1VfQJ1i4CrQXo2JZ
         SIkoKqDcLk4lgchOQT/Dv7jTk2os7Yev92f/rvgLcYCt/xK8+sG6y4vksh36sHNfdCaj
         aVlOGDwX8cctCpDn0KPjDqgaj7jX8fwPGdvWxrOet7wgegKb53CVzLwQKF5dhXGJeoN9
         PZuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434617; x=1798039417;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9it2eXhl2uCANJLfzmmi8C7HEPNRxpqQDvMkRq8o9tE=;
        b=iDbF2O/1VYd+K9Gih0emFmqVHdFLV7LPbNu6L53erzcrIrz0m6+eAv3/nJm0uqw7rT
         9y3HHO7W5T0IyHAARySnu6exJCQ5tbDfiieScw6xZtv80UMyi1XcI6j1ilJJlBFig+1e
         JnyOOw+dbwABxW9f6sJso2NtFN7fDzq1iMVkeCPy5FOyLWd0WgRNOlcPOg1Y7tisJEBy
         2oi7OzGhdeaqqlslpOFIuXZfZvCRIn3FZ7MkTmh46NONSKqkAWFyWTCBi9uyChv+SF72
         AgPlkKT6tVe14bA7oPsw9PHOom/8q1Ev0zKRy8V+2xTW9P76QCGY+8FPi+1Xl6EFJ15R
         0xUw==
X-Forwarded-Encrypted: i=1; AL+hErFuTuTEXF+TA6or6ZlbDT7kDdlelvohdV8g1AyzIwgk+Xx+s+2pT2kvRYs8Y1hZ6oEQkJ4sE4GPHL1H7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHz00ayq9fg8Gc0makBAYHWsTC0iPoK+Q6KM9cyi5id0CQEFMgN
	PrNmS3sp/ELkFMnbWVsh1r+sNuvWadQuChRFXNRQCKwYQuwCiMV/VH5AErR2trGyGgd2OM7SqwT
	1x1AocF6+n7sSDKhI3CCVhdS7kZAkNHo=
X-Gm-Gg: AZFdTZc/pur9U1lwlp2+ccKx0RCK+kkt0Opg/jdJBtciBFs/3+VuCwgn21vW4WPH2Qf
	DehlQUZcBrsfFOcMgMg/9KXr/zqnTsmbI9H0DtmGINdep7caOXh14B0A+A+mvPVxcHKzCbI+SVA
	GaAPOshpbEQPsBNZ0tpS0RGqCb524sHo8hZXBakUHtp0Uaf9eqfW7k0eJUnihiguBkCr4fkCL9D
	xrScQBQr8p/zVR91Q+05wXW5Nslv6RGdEs0sgcXLzThUZxwC9kCmussTdTIxDDX6oLrVkKiRSy9
	YD4WdOPaUtz4oXtKC9Aivjbe/uHlxYdyA5RQVQbRo1h6zXnAkg+a9nJnRGtKo1CzEKsZmWhQVIQ
	gNLoR6xUHeYn7rp7StSnEf60imc6Qfa54OTxvumfDeso3pbt7sGWYqORH88RJEN/9guYe8leDn8
	vQTP6e41hOzOJYa5A5w5Eo/O5WiVnDlD+OiGztbWZXcqu4M+TNAicHmw5irDJDeDn9FD6VOqj+c
	PSSmesHbM6ZNgwdUiwIyi7flTso3tKcUd8IuVH59XTpjQqy652tm0u8Pb7lVPyglHx9KzLZV8qH
	VSKf6lk=
X-Received: by 2002:a53:db04:0:b0:67c:2488:b2de with SMTP id
 956f58d0204a3-680a3df25a8mr1077563d50.3.1797434617464; Wed, 16 Dec 2026
 07:23:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216132522.10586-1-anandajiths2006@gmail.com>
In-Reply-To: <20261216132522.10586-1-anandajiths2006@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 16 Dec 2026 17:23:00 +0200
X-Gm-Features: Aa3M54rrMpyHU2WHRTCdfHRLsooXD8JuZE4bU5bu7w65dntitl6N5rjCMu0BCY4
Message-ID: <CAHp75VeBvXj-k10RMCJfWrHZJjW2hZC9oezHp6TrqMMca_SSqw@mail.gmail.com>
Subject: Re: [PATCH] media: atomisp: Remove unused version header
To: AnandajithS <anandajiths2006@gmail.com>
Cc: hansg@kernel.org, mchehab@kernel.org, sakari.ailus@linux.intel.com, 
	andy@kernel.org, gregkh@linuxfoundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:26=E2=80=AFPM AnandajithS <anandajiths2006@gmail.=
com> wrote:
>
> Remove the unused version.h header and its include from hive_types.h

MIssing period at the end of the line.

Otherwise pretty good finding!
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
