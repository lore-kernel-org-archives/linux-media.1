Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944523;
	b=HXhHZ5wfH2jj4WzyMCk7P9E9S5ITS47tv/scEFGippkfiWgf/4Oxzpbm793PswgUmArE
	 rei1wz515mfhh4Bpu9ZvzZOu/NnjcyMSLOSSTKl1tYHiZKlBUedMPPM+dKOP4AFlZ2ZYg
	 r0b8mn9tfL6ExZ4YDwnzmyRLhbS2e3GYc1PO9oljaotGft8j+isvJugjZXipXlotfEQpJ
	 n6/GZYf4IQjrIEe2BnmclJji9ygnJFGVmZuoyR67f3UjjOGG3QZU1fB8x6egSgkU2ReY+
	 ooGzS3drGMqwbVnH7/IUQQ29E2O0xAv0TPZh/Bn69RwXMjLropHfIFcY/DACWZ81CqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
	b=CfJNlFEpqjdSCnXFNXSjgJwHjwcLkNlyhFjM/RiiJNPVThRZfvePuqRNh+VEJGxNQXo4
	 gd4mad8iNas4HqbAPfZNGt1ICFFEWBvwV1pmDk2JTeBccuwUnLAWq1fexN6Q219hBUPqi
	 DGK3PwCE+SI3soTF8AXd0FrH8Wv4CfsZUHxCAXN8s1DzEoB161DfVAmeEgzUt9vX2X4J7
	 qGBUiNtorZ90XTdJ3j8xZMibtVOmdZqLBHLqGpQgDK1JEl7yGMKc35VrsX90xAdnNR0bc
	 mGbOecbZJYmBWgqis+N/GJUONJB48eQQmKXbi81VigI4qDpqVmF+PWk0zLSVv4ED2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDNBCBmZ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97D9606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:02:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97D9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YDNBCBmZ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so5344005e9.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 05:02:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944521; x=1798549321; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=YDNBCBmZlqFuNhgLSxe1cVigUs61SQ0VmtqpGgVbQdusitLGPkYqRdm7NAAaq1Ty8Y
         hIDUdgZ9CJuTut+Sb6MDSrAn+/Yglq5b9XoUL55/v2VhcYB4IqXT/h3z8ifV63ipijMW
         57pCbb4Vh1cnSnWAXbfGkNmlFFBsOTsdY9naJgqtXXsgYNVBWcSTkrbrKWfdXWQxpIP5
         NXo82CdL6kIK+VSGFefMaEzOcpN4lj2/R+7spHWKYKCotC6PzdId3uOjvB4Ed4hYQcYu
         NPPfNYzvw7ZwLzutB2gbfBN9Xm2Ddz8iamxhrt47tAfjCWWuXuc+11YD/kMvCHd+b3Qj
         111g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944521; x=1798549321;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLsGT7Nz7dkZfZu9r/5ymq9eNX8mDlaZ11ks5RhkIZY=;
        b=W82SLv6y2dcCUjIOp6spFDcnpA+3rykt0huQAzhHDbu3l7ZqrHiygueCc6jZ0MgGPM
         Z2eL1N6opZzmk/nj2jhVejYexa5u7yfLamH24rlX2cx8vTNdO40+VURSlahsmprQK6BH
         EkRBXSbEAFXHueGS2b03BjYuzOvev1Kg/t8yQuS80J1/6jQSOuWu0CFULpHs9dtnxzMS
         BKz4I2dWFuy5HPpOvnAKtipqDAJdjcKJ2TrNe8zUduu/V8CYCKI9dWNFxcSv/gd+GaVy
         mxHEW2blnDBERS530iROJNlO0/pdQeFzDt8xb+plriy9fEhJdnilkhlv4N0hj1oxgYEQ
         Y79w==
X-Forwarded-Encrypted: i=1; AL+hErGxSCoC2yCWfhjWdUx+Ns5oyusUSneB8PmlEYXct83shLrHnWtGapp3j1+nA/2CULWZg26MkpHkupOHrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvB1iKQ3WGAvnvonmcB5yx1PegE4xmK8IwjkHh2n+DE/C/Zkry
	TDj3wIvsNohrgTTrNEyLIOxRDkD6ysfcJSmJJgrUwvqPlTywsPuDkyT1
X-Gm-Gg: AZFdTZfFWJtPCu8lLVKpnhC5mWFxY65POaiLa5rJ5+NdlUqd0nGBNmUB7R/DnAKPclQ
	4jmtBfiJ40q5bK+LQ3R/+sE/4yyN4VTmgPwErj/JtGoBkIhGavB/VnoySBNy1L/urvm+3afzzyA
	RbF2KEwCrTYE7jA9PMsbuNsuwjpJWfWkSeudyd5GOcornVj2bklP+UgcYII52yPC5CJBD5OkHac
	mbEWexn0hKemAwUoaQwZG+5C+s2hQ4CESe9avwFunuLCtBG26vIsamyJ5yDFZRAI/y//l7cHMp2
	+Q4g4OqP7ON9xvEmmZ5AkSBxrglMzZvPNh5W/HjJDKhdpUhh/dOj2m+VGLilx0zasYLTDCFyK7C
	q0QX1oAsGi3l7SQSypw5S8GpmiVuqohysVEH4m2xf+//3TgjwSAVDJ+Py6jQHOAnr7xRyQyUw8Q
	CUlIj9N8F983kN+NeEymR9BbbBqjv4j3GRUVBbzJMR1EqtfZOUdk+JInZ2zVlH54j5mGQXtnbhu
	tuD/9/xMjlLUJfBs+SIuc3eY3VY0m+KMdXarfi3yTyHk4goOS+xxbka4CQoIUDc+Lh37UAB7msR
	ZbJWWh6ITcX/fB6La3zGklVZM+9FCW5YcIOMr4fcnkZLShoL1ZdacYAej7OGcX+y7aZljOhB8oD
	Htsyv2xtVAP87/v7Ykw79kVEr0kwjwfeOyo9ZbBPwre4AmKxw8Ob3t7nGc/Bars/MJSzKytpchh
	Ywx8kdh6UccTZr
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr35294815e9.15.1797944520711;
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm215527285e9.3.2026.12.22.05.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:02:00 -0800 (PST)
Date: Tue, 22 Dec 2026 16:01:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: Lorenz Barta <lorenz.b.barta@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayp0xSla3hptcnmS@stanley.mountain>
References: <20261222123943.32535-1-lorenz.b.barta@gmail.com>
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
In-Reply-To: <20261222123943.32535-1-lorenz.b.barta@gmail.com>

On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> Align multi-line function call arguments with the opening parenthesis in
> cedrus_device_run() to match the Linux kernel coding style. Some lines
> exceed 100 columns due to long V4L2 control macro names.

So, you're just exchanging one checkpatch warning for another...  The
original was better.

regards,
dan carpenter

