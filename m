Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488338;
	b=bFOnr+YRLwdyKro1im0R/hTQT9k+zM79WysN7vYOpYSlb6j0KNfN9RIrkP5QLMK8Y5ZO
	 iJkr3PPD5oNRNQRRirich4WfjzPwo0RevijFylFZhAo/+CvxhuxVG3KoryccfumVhNNeW
	 9K1NlB4xkT1r03hM5eR0/91M3xDJ40T8lm6CRv3CXfFYgsmSnpwlSD5Ir8h0J5Kg/3l7d
	 +ehZQEmcGUdbYD/0UorrbEnhSszkiLTcOMOfa6O9s1NOrF1cMJ3aJ7AjZYE8OTE3LRrn9
	 SZTBSYyQkWAcAf4xLyE9CORJSi1iaO2Cax6Rbi5mlDMKMbWGQjrx21gdDqQlsn29Kzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9DuNjDwFqlpxJy43y642p86v8Hz0M7gDOgFucrNlzlg=;
	b=bOaaKZDuP/koHIU1/FRQX1bT69Dis7fEZ6aNIySnfHB70S0BC84Cwr/xSLAJMJR2O6ma
	 ROGbDhlrIAudo7JzrODfyH0pbqg3Mh94z6z291/8PlxcW6YqQzK8SGXB4vhrVawqqfEwD
	 joVXUIeK9z9nofgwJb8qWx0/66iOjioa8c0jRnaMSTnEvGBFBECnP+Lbr3avByUTfXr6I
	 K5r7tjYybE+/lnJVJlmJPWcBgLhyZ9tyrNxT1TFdfwvwPZ76ef27EHudsjk26dMJFEEAZ
	 2gtZo4POmwURaoyu8WBCp+ZFQKBjMR+tqodae4TGDiPygZBDoClB9XxhUq+yE25o9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0duO3yp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338E3606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 06:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0duO3yp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso322395e9.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 22:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797488336; x=1798093136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9DuNjDwFqlpxJy43y642p86v8Hz0M7gDOgFucrNlzlg=;
        b=N0duO3ypyCJ5olBzucq+ntGkzYcauXxG92fhuOvL3X1S6cKzmMDHcFS2byaVEpPloG
         l7DVJy6AovuADzaMYb8Kb/RDSVtvxTUM3yjHP92ue187/k6KFGmcz2Mnr8X2Y3HUx6oA
         fD2TMkwZsZI5lWe/c1oC59rnFX9Hqv9XBoEeaNi2fofKmN7fp/woztR3QewULuPX5ljm
         E2JwzvpSxlhoc4C+TVohp47m0ZHFpKOmm9LBFCqeClqxkcF9ZSMMaKzMWJAPZTRNixhI
         9/M+4hB+wFMS05kBJuOmPkKJnqapFgnrm8NBiwUm4u1+Chl05ktuXK3GEzv7Loarc/Jw
         tA1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488336; x=1798093136;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DuNjDwFqlpxJy43y642p86v8Hz0M7gDOgFucrNlzlg=;
        b=ljX1zwNw6r/ABPdivOSjCiP3HYl26gKrnIUw7p+bIFDnNZLD41Iy4/7BRY5z7Zu2DB
         C6iPNGeiaxDjyWQrFqOBNcs7Dib8NHQ6TO9YgVqtnS0fPyFy8DqEJSPgh1N3FU4QT6h4
         CyF8QlDxlvxRsXkAU3FWSO+dXxTmJi4xzrgokYpU4//vu8h5dTjn3wxjothEn7Ky1JJM
         019mgzAW3DvY0gDF8O8ZQEoiFsvAh8EK+8sN9JegGvMnK2d5bdarKOG4FG4+w7iIab12
         q5M8EkIU6438UuCV7TD93/47Iidiw5AQeq9H7FsYtA/Cs2tKX6bVIYP54Uu7E6ZHGSo1
         s4dA==
X-Forwarded-Encrypted: i=1; AL+hErFHA07xA5+gHGTIMbc9UUKsegWtkIfrxJxz/pJ4MA4cBUPSKkc8iLmffpCJWw0esbU2vUDQHXPrk8IDIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHlkFSC2ZKv/RHbx4QKccEAgi5zK8wbtvbZbQdSBxOu6DPZDzg
	YY61jfpr9jMsoClxOR16dwyvnLYrRHTBf9T9uHQCO7MzXrkN89STxwNx
X-Gm-Gg: AZFdTZe3GMdGNe9efNcapSIi74ffyY/mJ37W+VKLpRNHxMQNMSlUn3j1DMxT1Rh88eo
	BB0Go3hG0juEjYKMkVlDQJCoMj3HKMndVw31FMHbZhr3FrTcCFVkRzVT9tAiL/A0quvU0KV9Hi7
	PPjad9jvHm+vpHKcuHJ1PK9BfFRV1+B4V2Vf9fihV8YVDhoQg2Dnhq78Nlw/XQ3WnSPTFDath21
	C7TJl7aE5BdbI1voXsroq279IVwHkMiqj7JQLX8GmcjLziA2WmRk5eqyWHWOMBCOAwoe52COP9d
	b6FA1BpmwI4RAvSZdjXhpIVk/PfWJyuj3YdBHcuAq04p/uz0oZxaCr9GBae6dap361L0k0Extts
	YlTnk2kJJGoPFwfAWZauu2vC6mknjtOh+GUUrg05CIN3D6fPgwgmrcdM8IpjhIUj2UxyYfMq4/w
	sta74WBWQCfgNmRWmjmPRoG7nQQveWvTF53lNZrPGEyPg+G7nidZwI7WiLwa2lPNAcVMmWyFiXB
	BVBsHiPlHdFgFAmhIiNyLOsfPqKjy8e1w+wlMu15xeWfwbXdoei0fBC3S5v1hzXx95QfczPblD3
	sq8qZ3EFQ1UCiDanjrJ+7CsV4oz16MwCqS01hRvLleosSuuYeiPBwnXmyZ4T5CVuap8jADhWdof
	OotDtswZDbi5J
X-Received: by 2002:a05:600c:8597:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bd9e0aed48mr10050985e9.1.1797488336604;
        Wed, 16 Dec 2026 22:18:56 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790912sm216945575e9.7.2026.12.16.22.18.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 22:18:56 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: John O'Callaghan <johnocallaghan@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: Re: [PATCH 0/2] media: support DVB-T on the RTL-SDR Blog V4L
Date: Thu, 17 Dec 2026 09:18:52 +0300
Message-ID: <20261217061852.95594-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211164847.1091869-1-johnocallaghan@gmail.com>
References: <20261211164847.1091869-1-johnocallaghan@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi John,

I had a look at the series. No other driver currently uses CHIP_R828S,
so patch 1/2 shouldn't affect any existing devices. r820t.c already
handles R828S alongside R820T in the diplexer and xtal cap paths,
and the new config is identical to the R820T one apart from the
chip type. librtlsdr also identifies this dongle using the same
"RTLSDRBlog" / "Blog V4L" strings.

One small thing I noticed: librtlsdr doesn't skip the correction
but uses 1 as the VCO power reference. Were you consistently
getting 1 for vco_fine_tune during your tests?

Also, the RTL-SDR Blog V4 (non-Lite) uses an R828D with a 28.8 MHz
crystal, while the kernel assumes 16 MHz for R828D. I suspect that
device might be affected as well, but I don't have the hardware
to verify it.

Reviewed-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>

Thanks,
Bilal
