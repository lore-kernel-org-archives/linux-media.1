Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320084;
	b=BQEMeKiPsd60T1IjDGLQuEGrPCY4Njqh9rlwIvSCZ4BpCIsO0lKPEuiH33e3AliWpLAX
	 QdPkAmlktUpwDg5/MzLuY+sicNCKPqzXBlg4xkfv7LCPUVIac/t3hypBQV66zGXjO5XNp
	 e0kt//mM8hkR3Iik0TrRfZPtBonQazc5QHZ48fMWqZMd+w3ulW1w97vr8Mg+UYJT1+yIr
	 a2WtLcAOhfRlKxA9+s5IamRGqaFneXBPj8ryRryDwL9Ps7WumCcDLTM4lAP7eILRE4zR7
	 BP/5dDm9ZHfdYohhVImIwTuTECfdlgH4H5IgkiVSZ23orraI9jtEotwT/zD/zVKvweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
	b=iNsl+xJddIjwc8srUBCe8+PrVwOimmf8q0oDegZ8GCgh566tlY42ia1qnmxVJCnia1ez
	 D+BrhUd7OKJktCHia6j9++d9o01nPDSXzS9V9eHyOXIXnSuaIWHwiqcjA63ZJ1VFP0e4y
	 v+xh1R8Wtuc3qQvYpqgJeZyZwn1iiSHepD7xoelWkY/lZkffzeQwsTfsZgh90vJR1Q/pm
	 Pv2uGwHYSswqTbOhokh+eXjFGIZp+23U8+v54WEhfuwnG82zaDplqDFIjX/ICyYaxy3zF
	 3QAJPnfn5vkvfIP7ceaCGEjD7j3sB4XSR4tnOrgkTrOU77znSfihKTZKKR0quVVahKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c/Y4/eB1";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 230E8606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 230E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c/Y4/eB1
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso112682f8f.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796320082; x=1796924882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
        b=c/Y4/eB18NtCtS/3m8bLB/zZHFLom3NlAdulog3jHODQj0FiyUf6PaigCt0ZVYjWpR
         QeDWqZFFud23ryh57TIlK20Bj6BTzpKRCjY4IggCiGLQMJVb8nMdp7AE+9xQNW1OSrvH
         HR9HcILpZhM0O1/a1FwT5zeyC7GGHN04sh2d3KKq/q7UQOC/kogRppZssrbxQStaLEiF
         Ssj8Xn/k7csL1WCdcz8o3R4jr+ZDUOfmxnXXzwjkKx06oSUN7GKhV6uUWz3LTBxNtGtC
         yQsRCaRyfZrS1U3rZctlUIQqL4C7OWa6LflZMIy6Jt6kwfoJUtpbs/qfLNagC0zId2tE
         Xj0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320082; x=1796924882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVA+m7o9yAQZIal0V6W39DMn3Iv8WL8gyvN1+AM2FP4=;
        b=apMmOgLglOxBaB/GsKbO0+77+Ng5XT0YVz/AZk94fpKecnNWwwG1IT0E0sx28soEog
         44wLLFEFXCkq9wnW95P1mKuliTcfFHpszEvcquyaRjnoZpsNoVvGuKlC0jW0ViY8fpoY
         VvqTBYBojrCSpHOku0hom6Rr9LvMH0tYIDeqZFuh9UqEHzEJFnpgFVbKxfxPzOtl9xyE
         KAqXzZ5jehH+fWjJHboqc1GJ4D1e2gtyVWOO7pWcx4IxK9KidHYv6lS+tckXax5QCV8J
         W6qV/a1i/uyUdOlR5Qy7TscSC0zy/1yeWkIZJc+YUmDUO/Ygod1hG+Y2vbVAapPR9gxz
         TELA==
X-Forwarded-Encrypted: i=1; AL+hErHNo+UNPONGV9UVOXkjY2o4/ojIsXv2QFzSmNtVIgCQZOqmQFoxdQ9ME2Hpix8oWcsBdP4CNK/KScUoaw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+uXVLjclEBhtMusB9TOhdjq7gU/d/LnHwbX7ktm8m9C/xxFVyU
	6Czzn+OISxWqiUsUUWFzrG0sr9reA03oxlmXF2vus++ybwPoXoODNw4K
X-Gm-Gg: AZFdTZfFukM6ZgFbJF2vvG48kmHn1SAWBVTMTIpy/3aElpe02eowve4S+8mqTTqCtSb
	ZVnlJmNi09M6lQwRKKAHHs5oXlVBtz62Akb6Vu0kIW6PveiDoUjaZjTr0sNPGRlXMnlQLWcqGjw
	9R/c9I/WpJnUvNNR2JZNa+RJwCKyEspO5hdMz1X7M+jMl6PNp7CDgNfho6MeVkUDlVXtq/TucpE
	bvfbhFR2FL0SXGum/45KQk4MimFfAmkILwLrJg7vRYIm+f8oRdicpcsJ1MEN5RyxHrsoI+PTRla
	U+XLrgYw943bZlUPphA5U/gnkQX4aRb+u5MkXBFIZv0jGVSzX8B9d7pRYbee4/s3jaZEZAr1a3d
	z5FK04Fpru4C2WR8yzF+MlruEMs+xymX19dUaETRHbzpOzZIJqSq1GLKj4sDsMNyZNxVGodBeQI
	0T2QXbQZARfZ4GYvHHKF4EFOD+7F9GEOG0j6j5x2MOj/nPkkk3WN/T7QXzvE2+wj8xLCf4RcRFN
	A/IWjoHyXjI2uqx/hlJ+Ka5Xav5yZYbHJBm9C6U6E77N2vjulb3SX9xmmSBlIVPVDa0W370NQe9
	4zn7Ss5QcWRsHQqnbHPzS8LVe3LyNtsPP1p6XDlZ6132iddRkz6aWwWjA8Fm1GVTAgnerH09jRj
	bnHT265oo64gIHt6l7/R8kBvaBDNanhQ1s7irTZwcCqr+7y139ALHCAJlT94F/h248g==
X-Received: by 2002:a5d:5888:0:b0:4a9:4dfa:c151 with SMTP id ffacd0b85a97d-4abb683b6c2mr79052985f8f.26.1796320082324;
        Thu, 03 Dec 2026 09:48:02 -0800 (PST)
Received: from PC-Marco.lan ([151.59.145.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm492144f8f.15.2026.12.03.09.48.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:48:01 -0800 (PST)
From: Marco Ziliani <rylos78@gmail.com>
To: Tony Garcia <tony@loafecho.com>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Simon Kruse <simon0x+git@proton.me>,
	"D . Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/4] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Thu,  3 Dec 2026 18:47:59 +0100
Message-ID: <20261203174759.58380-1-rylos78@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <listreply-76b57ee473a13c274b13@loafecho.com>
References: <listreply-76b57ee473a13c274b13@loafecho.com>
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

Hi Tony,

On Tue, Dec 01, 2026 at 05:17:49PM +0000, Tony Garcia wrote:
> VIDIOC_SUBDEV_S_FMT with which=TRY oopses with a divide error in
> ov5693_set_fmt(), e.g. "v4l2-ctl -d /dev/v4l-subdevN --try-subdev-fmt
> pad=0,width=1296,height=972".

Thanks a lot for testing v3 so thoroughly, and for this one. Your
analysis is right: with no init_state the try crop is 0x0. v4 will add
an init_state that sets the default crop and format, as a separate
patch at the start of the series with your Reported-by, so it can also
go to stable on its own. With it, --try-subdev-fmt returns the clamped
format here on the Surface Pro 5 instead of oopsing.

v4 will also fix one edge case in patch 3: with a full-width crop that
already reaches the right edge of the pixel array and a single flip,
the window couldn't be widened and the stream broke. It now moves the
crop start two columns to the left instead.

I'll send v4 once Sakari and Dan have had a chance to look at v3.

Thanks,
Marco
