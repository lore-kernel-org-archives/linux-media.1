Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580264;
	b=Y1UDNA29mK1NFt5Ydsfxku5XlIDV51AqXSuM3XRsX36lcxf/Ec/zcZIt/dMMePI+p0ks
	 WrEYshnWaHt+ilADAAi6FPy+2w6JpyECmu5R4mWAjqlqvnkEtzc34UtZAcKqLl8H18JBn
	 w6ABSG/dln84SJXhw92ZqnY8Vsq1lRUqjcWoVGX6I7mrvdTMNWnMgGfLq6Y/5ExVuNIjH
	 ZKBayat6i/AKVCNQZaNg/zgGzA6BIdXgDTI1o5D/kz474AEPoqBYlx1mBXu/nsl0qGAdB
	 3UYscdXqMAZlIXn+BXu0yImZ1fRf8lUCyynb7iwN5J9g9y3Ra3q68c8UjDLR6A2hnGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
	b=qMeWZar/bvrrCiHvC0yGoFlbgIFUoc7//YIlWrbwm0bVMdJSo/3IpqowcLTMNT8PTlv/
	 e7kBfdPshqcSCBQLNc5r03TYCf8P0uKcagjAPpXqVJ8nocbTYZilmUTeJ7xW3Kytq9dzV
	 jH9h0Pl0cAQ2jucIYUi0CHY/HtIP3HAZ3A3nWRB8J6/u+N/wOENzk/hpGmc4l1nAWKZjA
	 98wClNnFNvv/Fz9v2cAi/IbtUvPRcjdyFuh+7eBVj2EneXQavM5eAmEPIJC5afgAyCUkh
	 MLvmoai5pMbE19WnXAYocSDStuKGpXmC4S+Gh2uYtFz5Gljs8caYWkS8Lqg7b4nVb4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNTTpnr0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23873606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23873606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNTTpnr0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1033397f8f.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797580262; x=1798185062; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
        b=ZNTTpnr0+DUv3ifrZdAbBUTvZRGRak3Rhn+5GZwDcEZyxttVbB2yEaDOue476zHawI
         /9Tqmm7YTZS/jN5neghE1x6um6t/cOEFtFBwqIJmiqI1qKUOsOa2yvRJAMhP0Ul9d0+M
         7exgevyZe5xnxRmU8ypg7DoZExRwMz3R3QlqxlFY147RQQAZ8tje/pE9kWkngbjNkVQW
         RKJSTjsW3IE+NU57U1u3ARaHbskYA+EQ/apE1e3rpVrewF/tEjLmb6cIIPfJbNmfJPiZ
         ORvo7I7ogX87suvCju1WKHrSGz6aiDQwHXGMk/wVdnnxVIAyuLv1Jdwlg5njeAFTQSM7
         Pr8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580262; x=1798185062;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YeO/lhf7LBZKyjJLYXPB5qeCQckk/lp5mbGnQd+g8k0=;
        b=TX5/mxZAxvsY4+CWe9PuZqlA48E7N/5+GilfdfwA7LJ+SUtlq8Is0Q8/4HzOLw+zPc
         sWuxjGKBYQly1SgovjxXMH5tiuynT3L0jmRYmB/O2j0yVmkI1Orsrra6Xqh2RA5VtVrv
         oJpN8Yevixz8kx/xQvgNjdRV/kCAoM3nZQexTFSh/JQ3qd4pDVNNKcmmgbx8abzKjj09
         Lu7QKBtzsLXjybOjLX3sHs+Vsm0eRig5crhLgE0mAbYFLJfl3tcAh8M2ipEgzZRDORWs
         v7JI0s32mf1/T7XHUoEueqdhDC0NI2/Xb/G+pnsswGUDJnrzZMo430JMXHO8V8JYdQHN
         x/lw==
X-Forwarded-Encrypted: i=1; AL+hErGdXH+CP4cr6Cn3uPkBKrHK16DrZ8Fz+KOWwYbvMsnirQ2Aie9HmBvriO91WZTqxfYpx6RcKkjHE4QvMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuvCS140y0yZBayRP07L7qQQCAtbT53TUsc0VX6Nf/cr5jIUjH
	1XJal5jYZqjsG9ztfbGgy6Gobb/gtRBKjnVT+wJtDWP2qgfvuMHnGfCb
X-Gm-Gg: AZFdTZd0h1iwUrUzPmtONGj3RYu3fLXBm5PxQoBC/xEoFg/5CzfDujXm9N6xImaUV2M
	Obh6SAgBRYc+M6p03rXZFi4rxQQcrw4wkXS/I8Ln5I/S6Pbx/QWENj9l6m9UGq1LIrExRi7tl/B
	KpfnuBxzdLFfEJlNxBGPJhtdnlcPffhm2uRgDdP6H40n0WIEmaPdkZFTnSLLCBmDLFJ6qk1oLYo
	+QoP0BKYOoy3CUnSlh9RDdzjK6yeHacd1QGJrY03p6GUJH67UW5wivCBR8rC1no7mT0EoJizUvg
	FKemz1xHPwTYNgVeDpsQa5m2Ya/dKLYJiuGf/6vROYexDP/HCN7DgVdjRnGGJ7u7l743APiuVIl
	8bjcyaVUhEvuoEHmuNvel9me2LvccAijCCOpmOmHFjS6UVWxJXoMU4e88cBsax032xrn5BuiB8E
	JvdFbVpiy9l3pVyZUMVjx57vZERu/1GYlvLcsEg5NRtzNZRJ8Zd/7f4oBEWv8nRqnM3hPydCzKB
	QRHZ+qZTWjltOaPRXHhwhHJi2QRmKJz4uHsa4NMi2YCjFBokrDKnRrlla1nfqNjEH2x00n0ouXc
	HaOL8FMCytPAVSqTjJ8rHA/fdWum3CrWtk8RZUX6J8hgrO6uwTbE/eI0Xw/oH5BrevZX1HmZuQ0
	TBs9PPIYRpFSMOnA/Mk7qdIr1PL/57CFlSUEq8LlG6E/yqMvhn6fsNUEOulwedCzDnxl/BHlv5Y
	sMdSh8iTQDx+1JGK5XES76MGPR8pqPpj4+jM6k
X-Received: by 2002:a05:6000:2201:b0:4ba:a47a:f21d with SMTP id ffacd0b85a97d-4ec1ad4df4dmr7581478f8f.1.1797580262118;
        Thu, 17 Dec 2026 23:51:02 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm9351874f8f.5.2026.12.17.23.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:51:01 -0800 (PST)
Date: Fri, 18 Dec 2026 10:50:57 +0300
From: Dan Carpenter <error27@gmail.com>
To: thedirtypanda001@gmail.com
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: av7110: rename enum av7110_osd_palette_type
 values to UPPER_SNAKE_CASE
Message-ID: <ayTl4VUQimugTYuX@stanley.mountain>
References: <20261217-kernel-fix-av7110-osd-palette-enum-v1-1-2d84a92cbbd8@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-kernel-fix-av7110-osd-palette-enum-v1-1-2d84a92cbbd8@gmail.com>

On Thu, Dec 17, 2026 at 02:33:57PM +0100, Jessica Höck via B4 Relay wrote:
> From: Jessica Höck <thedirtypanda001@gmail.com>
> 
> Rename the values of enum av7110_osd_palette_type (NoPalet, Pal1Bit,
> Pal2Bit, Pal4Bit, Pal8Bit) to AV7110_OSD_PAL_* to follow the kernel
> coding style and avoid CamelCase warnings reported by checkpatch.pl.
> 
> Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
> ---
>  drivers/staging/media/av7110/av7110_hw.c | 11 ++++++++---
>  drivers/staging/media/av7110/av7110_hw.h | 10 +++++-----
>  2 files changed, 13 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/staging/media/av7110/av7110_hw.c b/drivers/staging/media/av7110/av7110_hw.c
> index b0bd7666d48b..af308fe2fe41 100644
> --- a/drivers/staging/media/av7110/av7110_hw.c
> +++ b/drivers/staging/media/av7110/av7110_hw.c
> @@ -769,9 +769,14 @@ static inline int CreateOSDWindow(struct av7110 *av7110, u8 windownr,
>  			     windownr, disptype, width, height);
>  }
>  
> -static enum av7110_osd_palette_type bpp2pal[8] = {
> -	Pal1Bit, Pal2Bit, 0, Pal4Bit, 0, 0, 0, Pal8Bit
> -};
> +static enum av7110_osd_palette_type bpp2pal[8] = { AV7110_OSD_PAL_1BIT,
> +						   AV7110_OSD_PAL_2BIT,
> +						   0,
> +						   AV7110_OSD_PAL_4BIT,
> +						   0,
> +						   0,
> +						   0,
> +						   AV7110_OSD_PAL_8BIT };

Do this like so:

static enum av7110_osd_palette_type bpp2pal[8] = {
	AV7110_OSD_PAL_1BIT,
	AV7110_OSD_PAL_2BIT,
	0,
	AV7110_OSD_PAL_4BIT,
	0,
	0,
        0,
	AV7110_OSD_PAL_8BIT
};

I don't love the names.  They're quite long and the only thing which
is different is the number 1, 2, 4, and 8.  The numbers are in the
middle so your eye doesn't immediately spot them.

There is no reason to put the av7110_osd_palette_type in the .h file
if it's only used here.  So we could get rid of the AV7110_OSD_
prefix if it's only in 1 .c file.

Or we could just put numbers and comments directly.

/* The bits per pixel is "1 << index" or zero for unsupported. */
static enum av7110_osd_palette_type bpp2pal[8] = {
	2, 4, 0, 16, 0, 0, 0, 256
};

regards,
dan carpenter

