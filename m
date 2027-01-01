Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830399;
	b=UShAObAfmSxfUgl6PvpKqAhcPbCFkJhOZveft7R4WRD3MEzu6SqZAugV0k9hiHLSFRvu
	 FYLqRAXfUaDMAlqK0GoO1FvRCUK9obpKYfJKgyKQ9Im+syiev7PPpzVX45xpyk2v/EaM8
	 /+kLMDR7hDny3r3uJWzOmvq79/grWvyhFC7gJWczyO71c4jeWQUKdvOstfTJg1HlGsI+J
	 L10FlBv9l9Iolx/+io3yAN+U3iXgWBJU8haK//o4HI3LFnAg+ohPnOMvpdW7tfaghfvnB
	 D7gs8d8ozeH7fFDL0Nt5g6KmFEe4qAISi0KEOGvle3sufBBFz1m5Y4n+Pi4NFx6DVIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
	b=L9r261mbjXt/ePTsxhmGJdqCl6TjRjF1uaxWJ/BxngkWvSvGqx/dsJYfPcP01m3KJTBp
	 STKqBAdwJ0ElzChD4A3nXZObOrpHhdNHjZTXDEtsIh0J7sgrAfllEL5DAvsm8yqcLIC9j
	 gEx7U+lJ+Z5F8DE0xTszn/bUEiCcbav+XJ39u/3C6Fq/BfyRdvxG/v3LO43rOqugyHY1x
	 uOZzMJIHFzuWE/IM4TlN6cYk3uV9DIIzXxwTs9PXUHopbkVNzeyTpA/x4OGc/Y5nzFeeO
	 hMYu31LCJwV+t55Tle0Fr1pdYcL0wuRpr6utDDMLOMJGJIfPQmNtEZTqVIrP/mUBmkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz8YZ0Lq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F1E606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 19:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F1E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yz8YZ0Lq
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86652a70a63so5885499a34.1
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 11:06:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830398; cv=none;
        d=google.com; s=arc-20260327;
        b=nlmk3vxSfN8E/nnrJfmG72voMKZsr41SHChHd4828cGxnXhT+BWoZ2AiY34V/hBgay
         MvOJWamlLs3RUDPqMXDl0bjP0arWJydoQop6YEAtKzftBEHNVW3UUBAu+TrNGfijZixQ
         e3WHe2roWaqiOCBbyEECCtwGmNPPtwtnlGkjFij89IFyNnuVOhWbNmQHlHqXppp3Lubr
         QXrAf5L6VZPwOf1KdFVEq0j+v5BHoJUMDLREkIVnnGDSQ6e4q6bAnqLdk2CvFjZuHV6s
         dbeA7lHzYgMC7FAGW/EhByyPTiLKxTV4+PrsMvot0jZ4UBG+rcPx0FsbAyLtqR++nVrv
         ahEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        fh=NNtADPkVMgzGshrBYPQ8JQdVosBUu2+77J3kbrJ+nro=;
        b=PR5m7NTmr+FGZY8/HvNQb7kkmK4mErbthBECUmdwwJxHSi/R8Rcg9cxHkHrleJrm0F
         V+RjDUZj8ZLU8OtY7RyOvudTYNAzcgmY+L9BspNFKnHNS/TEVrsgE7ZtQpW53o+Phiy0
         qWeHshA+NzgmcF9G12v5FRlSrIh2wL/TOOHZxGlynTHRdq4hU1gtu7e/LIziPv1NvysQ
         OajjCnhGQlMA057ws82D6d/YUKb7K0WXYHvBWa00LxBr9RlbV0kJJj7+QV+DoVnjCYWy
         oRO5uGCn9NbgQqwf4v70VvKd6jqxcexpzatoqmLYxfQqOw8JIyxGvfukNYVZz1X8Iqca
         wwWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830398; x=1799435198; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        b=Yz8YZ0Lqv/rNOGARHWFkU7MESameIFOhpI0ra949zOdU3tVb72p1MOBjaE6pnpYo+2
         tFVsAuVn088bhrSaTvzCqCXBptWtRUb/7KepRmJ54QA+ip5QBxeKgSHScrOTitBkr/ZR
         twgGI9O6SXsaDNb7A+KhJNsEIuJ2z7cdDA2BYAlUAdGuE8jF1hAQNK1Ae7FrwRZojm83
         GHbaLWUiyK9nnzsdZQcivs0vCi0qxDcQAu8jBIHBAtZD8QWXKJTV3IHukCvfxDFeoQQe
         ozBhxZ61ahXPsEqHlDeEIUGEHXLK9eou3vVL19Xk+mSzDKaroNFLnHF5za6LWw5uhQ5b
         MLYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830398; x=1799435198;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xMcAzyMoeCd2Lps1yRbOVYqoIGl2cywlXH7o23N3hVs=;
        b=I4SIc+vmxDGVurzEOmTInRxRB+8pdf8Y57afPbZH4GI4v0vZDBSxMW+2bG8nV9Wb7o
         UCG1LljvPeRQ3VwcmThwrTmoq8U9VMQcrEUG1skdGrS+fi/OEhkwsrr4n2Du6eNCkRr3
         xtOuPq8awsUhc7MpJO0NmRKoNq0wbzIWAhUB/04/KcDJ0wa221e/YYi8oDepkfMDbWJL
         rabxdg5VM7zPvQ4ehyJdZ20lO2g1lXCfQFlclXjRpEdHp9sdQvmyAFFBdwoFPsAie3eS
         lqHydc9PSd/zR0xTFsXV9mf298cvuGuTlHnCjML6Qw5l0qH+/tkNqKF8V2uGvM2xFle3
         Sb0Q==
X-Forwarded-Encrypted: i=1; AL+hErE5qO5s5CaZuOpoGp/82GdNf6vQUmHoicXVVgN9V/2RehVFB1aEdUNU3RF54wOjYtX6CVx54yL/yTmDaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF87iZA9Cffo4mFpBM6f30RdnY5Pb04gl1HsWTDuYTGK2/Wpkej
	GePMy64AwU9lCreutMczNwiquqnw6lwCnHk33iI9fqU3H5qrtz6QPqXEVv4qNZK6rbnMlpMgz0t
	XG6Wh2TAku34R+OcETRsC9FSDamWq+YY=
X-Gm-Gg: AZFdTZcDOwh1B+itvBr+yGICBRDnCqkyJMt2fRlyYxo46cb4JYQLF3ZH+thWPeaJYCb
	k3Odtfq/FZPOx9pn+21KOTJRFadDJ/A41kT1DlgKWGn7jjn03ql5axcsAw5RZKCdgvTyY/+Ibfi
	d7L77SJmshJK0LFRR9+hKEnWSe6qSPNnJqnflKL6I2AFSCLT60/DUkJ7LxrYcz6UJZCKvg/Q4Lo
	Mep5THc2NHIjxe8folp1BKaCNWYoj8EVKEDoWnaADep6zQIPATHS9v6Tcob8EYEclRDI2OLCPjo
	1iPcByjsmoc0CO/MJhmm839M++tXBe04q1jtdcdPeOgyawyuBBKO1TNW/lsKsGkPEi+4U3HEVD3
	kMcVKlCWA1Hc0QZwpLR6RQ8F+yiNMUxjKYQVnIgBj5J4WC7bC5R1hk/fn9SI8rs7bCb5ndOwSSI
	yRNDkTl5O7WercXwD56CXHIeKcGrg=
X-Received: by 2002:a05:6809:a07:10b0:58d:17c6:59d6 with SMTP id
 5614622812f47-58d17c65c0amr12763671b6e.28.1798830397967; Fri, 01 Jan 2027
 11:06:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALzkJEKmOfH+R4GVTuO0G2p-EPc3Q1Z4N322_DD1jucemXjFDg@mail.gmail.com>
In-Reply-To: <CALzkJEKmOfH+R4GVTuO0G2p-EPc3Q1Z4N322_DD1jucemXjFDg@mail.gmail.com>
From: Vansh Kasera <kaseravanshnsut@gmail.com>
Date: Sat, 2 Jan 2027 00:36:23 +0530
X-Gm-Features: Aa3M54ocT6po1HoA7KgKDRBmFa1a7jAwd2-Gw-Fid5kZ4NW5jwax3KPKFQ3PwSU
Message-ID: <CALzkJEJ=p09wa-NOiNFNs7TnWeUtDmQ0APHes+sjbbuRs--k+w@mail.gmail.com>
Subject: Re: [BUG] media: rc: ir-xmp-decoder rejects every signal since 5.10
To: sean@mess.org
Cc: mchehab@kernel.org, linux-media@vger.kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Resending as plain text, because the lists refused my first mail.
