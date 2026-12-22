Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947826;
	b=qou7jjHmvzg0D+ttAwLRq51RkMzcI1TqptlXDx0OROvafcWtwoYCKyF66oU6MsyjMZ9K
	 MWuueriivQwa2rYfflVqi/eoHQ17ZrXZy22QPTRBKwjj0bWFt+yLak4OPZVNXbgYJ1EsB
	 VDakyQZ21wu1CjPjpd6GpkL0uP6T138pDO+ITtm6radyHVWg+z/RI8K4dEjnjsxdRLbq6
	 qpWKjJcpPWUrC/lSCS0kfxB2XSqexcx5ZpH8i2uGSNW1zb9vhbftaPeiVWztFu1x6UKb3
	 NRe7yPhpi3pMAdrCirk2QyJQaXddsv2mHgSv5p3oFn+W10F1T9d47Nbz0cy+kqIZQqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
	b=2D9tzJJTy+moDazyuPwspyvQOtNaXBZo8KicEglmSU1B4KWD82HXAVLFl7Yh7EKte5Fr
	 C3tmsZyS0p2sVClpddbQhhjRO2CEfxggNB0k9bMD4lXJklOnA1TppMxupkmT8mPUZ7K83
	 6vCZG7jpuf7ilGu+4KWeo0OslztFVmapjXK+1sFxp8/EDDONQDnbgQ0bQaKQu3TolRhXx
	 h1F8gqnOa7S4qakeCS5CCskja0OHEiU/oVIORV1MWkZKY4ifa/qMA1uryPnkRLmdEtaqB
	 YouH5eQZ/0I9+YxwUhUpxXH4/Aa5pCwlZ9SjFJavOyrMjSoi2ierrSmGvAWLbsXJl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHoNgLZY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7853C606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7853C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHoNgLZY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so424151f8f.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 05:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947825; x=1798552625; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=kHoNgLZYv16FdE2sSipYFoEqzcR5Q+medZ/R9YL9/yYwqFRKW6Eqfv05cEsBP+Ups6
         gWCI0vNRD5IMlT2+gH18GnNAbmPMXqM/+I+QYshq2IeNhHSJzCtjeNcsaJ24g25xfPo1
         ZZeqsLET4Co2/uRseIORMpQu8AWlPBI7KmyKm0b7WP5qDhu4wIhKNdIqV0EoFTDXIlJl
         vGD1UZhdqSCiId40FAWOWMd5bE20WkKyNfkKQbf/SBuN4OqR1fXUleUZqpxYNkVf6QfP
         Y+g+YgPPgE4ZtiHqaklKs+6BfR+K6O36LHt01S4CHaU3YLldsiUX3wb4/yEoe+bs3Pc7
         4cJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947825; x=1798552625;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=UueRqGQLPA6zwDl2KoAoyztSLD3m/1p/br5l7s7yqZrP+6uuxzkBMZet+8fh74IMvS
         xCqssRhomngChsWrwpWGNC/AJDU/wIsIUlGP6ALSNfL7Nz3O2LLuHnEZ/tlnlwgX5Eec
         JA9x3BVNKMhBqx5nTzjBw0ZyjVmcsgl/VG6LfMVNfQLakqinqGXkBVUbRLCeZj/Hroae
         CWSjvRP59COjuekvCsMg0j3wizYNMwMdblc3iZFA2M5UnV/VCxFZcvQbEKHFqA5bfVMF
         HrAGfeT2LYfyine5QPo5x+xkVEun38nocZd/jtwvrfyVMh8tkLht/Ehyr46phhm0Cf5V
         VzBg==
X-Forwarded-Encrypted: i=1; AL+hErEM1rA9Lg1S1T1y4ehze5XEi8GdzcAGnnBTjmq+RMREpGAeOuUU5SitD4+ITW6DP2wbgqQjSlUuF42jrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHC4oxj47tnfzqO6Xyiv82d6LsNkH3wnqm4llndbxlz1C32N6f+
	mUpA+VMDFoN3cCC7aXd5KtYchjIBIf7lcK9jJTbVxTd81UVg5+iDMaSt
X-Gm-Gg: AZFdTZfvtCic+X6NBosvfWzv20hkZb/BL9svSmyj9uERfHzZ3R2Njha8GyPA5PHe8eX
	pgX3VNEK3b1JMg0YXkKwyo2nautCiTG1VfQm2o+yQN6yc71W80qeapCaIRLpb5fPa5LGFN166MA
	Mj67lJ+aAsTOC6KcfkqPveI9XE6jd4Qa5LCm4oAvxZVZ5mqxN6qymqcMsfVALEfuKQc04mvVvxU
	4uxUaaksod4wckrjRrd1t/1fyWttsBmmikGU+AoaLxte2CIK3siu/w41xIN2+S2Rf4AX7cKZIHR
	gsqfqnX9kVv9LYXU6Nzuwv6YQgOdX1T8ZBkGK4FAEsAuIH5ZdquLFWdR0yJsD//U95aYhIVl7r+
	Y5d9bF3FxYW/S84sX+9xjjtW2CGu7SLxpSxv6Nd6+PSTcb9ub5uFmSzgRXiyng0v1vQZr23td2F
	BNIwWjUEieu4p5ix2XdAZ68ytxtqi8+Te7fCLWzLNpOg+qrELs6UmN+GJJHotfRBDphC36/8kUi
	sj0yw7mDwHUiGchOHP5R8DmH5l1Pgdne3A3RyWgANp3/CP8QWdW4GMdYd6CMuSknSc/67v9wWro
	oJvKx68lZo14leXAJQ7kIqMfvArhSvUwtiE8f6XfpxkOLtTc4RdaH8ISB6eTq0hh+98QPhXXC8w
	PpwxWG6Vk0FNDT1ecaTsrKV+pHxKHWIQfnoH0+vS/1z8kjo4bDlftwGJRLpcYCqUtSJniH9pOv0
	zLPeTC/YLfgB7Wx0MGhj/Lx1s7WpL0OixqYQ==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr3614933f8f.4.1797947824819;
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3112547f8f.55.2026.12.22.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:57:00 +0300
From: Dan Carpenter <error27@gmail.com>
To: Paul Kocialkowski <paulk@sys-base.io>
Cc: Lorenz Barta <lorenz.b.barta@gmail.com>, gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com, linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev, mchehab@kernel.org, mripard@kernel.org,
	samuel@sholland.org, wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayqBrJuBQRDeLm5u@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
 <ayp7tLLkgjOO_1Ai@collins>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayp7tLLkgjOO_1Ai@collins>

On Tue, Dec 22, 2026 at 02:31:32PM +0100, Paul Kocialkowski wrote:
> Hi,
> 
> Le Tue 22 Dec 26, 14:22, Lorenz Barta a écrit :
> > On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > > Align multi-line function call arguments with the opening parenthesis in
> > > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > > exceed 100 columns due to long V4L2 control macro names.
> > >
> > > So, you're just exchanging one checkpatch warning for another...  The
> > > original was better.
> > 
> > Hi Dan,
> > 
> > Thanks for the review and the explanation. That makes sense — I will
> > drop this patch and avoid trading checkpatch warnings in the future.
> 
> Yes honestly this was done on purpose. The single-tab align is a lot
> more readable than parenthesis align.
> 

Of course kernel policy is aligned, but when you can't do that like
here, then I prefer two tabs.  That way it's aligned by itself instead
of with the surrounding code.  (But obviously I'm not going to get too
terribly bothered about it either way.  Just saying it because you
brought it up).

regards,
dan carpenter
