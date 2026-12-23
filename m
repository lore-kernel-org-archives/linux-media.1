Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994127;
	b=AfwAhOeVChZQDlllvUBnFJk2X0OGsbEkKGyUvygcjH12XRx2oZtQi598guibPQhSnmoT
	 v+UZX/94/SXyj0cJb/oycKkX1URtcQZigSQ/6WJ2gkTOvMK36SDG1UO9pm6AQ8fU2mE/J
	 7J+137+CHaabFYsxmpwUJb4iw7ii4dtYYk24o4AVZtjOKdP7FGViI4t1BGFQSsMjwg7tR
	 2TkQu9mXplezRe+w4lVNWCYB7ZNetKGf43TrzbRA+9DePR0/6eQr2X//ozw5+cRskXCo7
	 rvNVSnjqpYYYbdxi7lwsdCOFTEgdKAUIGKAtZCtLoIozSz7BC6uFQmHO0nobZUxO3Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=;
	b=B8D8xkcCwaBJQCnZqT6ZhbtKznz6wqTnMRlGh6xPcUKnYbGU3ysl+0ZoR+O4HB8X0mOh
	 9yis+/RzC7lts+/2bP/h7MFs+FJp9GGFEbRLmCyRl5opsZafJj+DjVa9yv7FD2DErQDZy
	 lXsV6T9FkvVk+kJMZ3bIyYwiSpOZdejtXpw6sFJSgID5aKLpez3SQrXFZ/BzW8LvnYGxA
	 WrLPzdxXyPyfT5trptEfi0bBlEEnJ/MW+0SePWS+AxAdZOn8CB7fM67xAtCYLaRBb087N
	 Ja3NzmFo3w3gzWPBfW13yu015z9LTYj1eSvMKziXRPrTvBDzwnMQOAsnWHlvTpHcaaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/f/bMXI";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4474606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 02:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4474606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/f/bMXI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a2761c69fbso2507565c88.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 18:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994126; x=1798598926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=;
        b=R/f/bMXIANzqA3/SQ/8jX/9EF9ZewppjPujtkQBCAhG2lKv5CNSWACgyBaxofVYfFz
         zBiyeEHFE4JIXuy61Ua7MApOJu1n9GYg3BYaL105CTL32Blqd7XZAkPVmCwRJp5OcKgR
         wVzPV0rxoyUutJOzSPXOR3bKVeHmoDTdQHHIU0dw39PKPmMgYGdzOK5HdBwY5ripSj/N
         lBSdBSpC31QC4vfe6WAxzosAoAC+WRRs/oOqz5QtJ3yGPc6nCAKVPureIuIWrdGS2M0k
         ns2sVL+DlyCkcYg+zV2wTCnoCo6dnP8veyJqGRyFPTCZCX0QqgGd8VHwCCm/EnadNIhS
         DOsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994126; x=1798598926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=;
        b=zfyFvMbLSYcqimBRvj47ALVoWFZU9wvkxyIK9ju1vw2a/mFCqLWWc1mPJSzLZ6VaoL
         kZg1cAapm6WC68sHjvU74EYOou43kr/VeC74/V5AKbiPXw28C5toq43fjbSZLW+ISDZj
         YbW465nWTDAoYcUgWTXdNPkgyzTw1F3CO826+n622/Pvo1xd5bNELfOSlyAkA3RGGskn
         2Osrl+xit6Dr5c1LNSwrapW2oa7LNx9DgSjUdIH2YwXSwY37RZ1CLqvaLax2QMm9Iyer
         irit63sb/Ylq8bpI4L4G3s1bDygzvM1EbfJP+pKyKYU+szn0xhqSkF5WAzf0CGA8mP2M
         GUrg==
X-Forwarded-Encrypted: i=1; AL+hErHfIdyCtdfIejN5lHuazG8pLheaS5ZdN6D94JHyz3Ez1KXegrXU+yUQ+5MXVMXRP1+AUWW3KJoPqP/VEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtP0hSXTANE8YtkCUAxPjN21yn1opiLUmuEdlHDAlVwBWySqwI
	lqijxv2Z6qrqcFF1MsCejYAq8/oNYdlzySvsANKQHyFDr0t7LRLrWxpl
X-Gm-Gg: AZFdTZeeiZ1NF8fKmrM+XtI6IqKPBNY+iqPB/wwOvUiu4DwP6k3wVK0hxfNAUxnUPX9
	ri4OzYEDJ0qVtxIH/yOrg/u3/pZeRy3AIx+VwW4eoxZ79PJ0/xvNw6E0nQc/qt21Y03Aicq7Xgt
	RfH0qf2ON5wmM9ynqSw6ogFHp9sb2+JZ/4HGn5+UAwCK5vV9R4Ti+fQRnIF1CH5bHCq+IW+sMhP
	MWRJxdf7TSyZ87/EoqgGFtGGh0FCdHZLGRciG+Nu20xdZyy6eqpyDJMJDyY3HbrC3axLBAfnaFR
	hPIOpF9Y1Ewig01HPKVWX56UGA2jFyCjNGZHrsO/iY2FYVM6zoCEIY9fur87f0XPvvN0nfbyD6M
	LxPdxGH9yc1zc2KYE6ygRbkyn0DcKYvfuSCQ9ebt2xj3yapWEMmKxnQ/pes21iAwbfuz7Q5Xx2G
	oDjUa0YUkLtmEC6wA0fYFRl0mrLwE1mK+Pdwe/I0vBRNTQetMwHos6Bw12VwvJFux37I3nB9K/M
	hVrVqUBFbbG6ELWP3Vk5VwmenGkkM59z7CjCbQW1u8HVYu3yHQBXYP4dwMH4dkwdpq6HW39oaDJ
	m+iPqDj4crbarRzajbkQ0eWPGLy7tj7vkcsiUlWazIaTMl4Ox81JERgOvnew3D/Vf+AmgsdeNF7
	xsSXUD7Vm1zFXlCJUXtIq2ECx6JyTnb0oEz8=
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr3922063c88.4.1797994125599;
        Tue, 22 Dec 2026 18:48:45 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm37364722c88.1.2026.12.22.18.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:48:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Wed, 23 Dec 2026 11:48:26 +0900
Message-Id: <20261223024826.1395731-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222120240.18-1-shxzhaosr@163.com>
References: <20261222120240.18-1-shxzhaosr@163.com>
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

Hi Shirong,

Thank you for the update.

On Tue, Dec 22, 2026 at 08:02:40PM +0800, Shirong Zhao wrote:
> ctx->scale_factor is initialized to EXYNOS3250_DEC_SCALE_FACTOR_8_8
> (0x0), so it is 0 after open() and the branch is not taken then.  The
> branch can still be reached after an earlier parsed header has set a
> valid out_q and VIDIOC_S_SELECTION(COMPOSE) has raised scale_factor to 4
> or 8, when a later JPEG header reports a width or height of 0 or 1.

The description matches the code now, and the two zero checks look
correct to me. I have only read the code and have no hardware to test
on.

Reviewed-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

One small thing I noticed, which is not new and need not hold this
patch back: when out_q.w or out_q.h is 3, the rectangle is 1 pixel, the
ratio becomes 3 and is rounded up to 4, so scale_factor stays above 2.
There is no division by zero in that case.

Best regards,
Hyeonjun
