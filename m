Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585598;
	b=fNiCw4wEp0EJfirhk+OsSmrfFZWbcyyWwIhTPY84KTGD7IZQKUjKTum1O/2geyZr/C4A
	 gSvykOk2QI5PMQZ1C9KtLr61Lz2Aa3zCEueda0iXpJ5woI1G+cPK64hgaQBsyWzcEuVct
	 ojMq8dymniavS7+yBrnWlAi878bRPeyuqRE6hkvoNuRXZX5mxIbfLuADVgGYCduRpnqYl
	 Qa25V1BAF1aHyhLDxmWZleDJmveuydf/OHEjqIqRxoODJEQSuQ5aAUfqVyfi0wHd0Qkux
	 mIiQLgKB+Adu6E7aUw/W4RhC7HREcfLNhV+g21ZNQUAfLu8LjbZIZIGezDLSppRPmMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585598;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=hFAUyjQqc51o7XRixdAXKiw6Du2slSU4P687dwhtPNk=;
	b=UW/UKWm53toYm+BRQaTTVE4BR/KtdwQEXPgz+669zYGcQiLGRRseXEEFeBwNmFf1YqjY
	 sNdvUKRyAz8CFYbGZxjdQZlynTPZo4QknzgYvuP8wypHaTxotOigTBmdokImFKWC686cW
	 NCRmWviElM+iowIFpQgGjBchPjD0wY7hA3BEB4JojDbNJeHfnzK5TiirBrl9YUP865oRY
	 PXO5yCHzP4mZvbjR/qMmMzEoypThvaZYauQqA75ULi3HXsL1j9CQQvKpk4RWXaP92Sp57
	 96E+iBbw/YAxYyFXV6Q9NiElJ4LqKZTelzsFOrb0lLQjmW/PRd85tPQ3D5gTe9q6mZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UmClWXSk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IC+pjpjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D950606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D950606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UmClWXSk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=IC+pjpjM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585597;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hFAUyjQqc51o7XRixdAXKiw6Du2slSU4P687dwhtPNk=;
	b=UmClWXSkOQKnjO+l8RiFqaI/sWEgVLxwDrv+M+M0L1We1NL4TFdHdM1lZOmrEFpJFQccVc
	tdPNcyqY3mnhjLOgBMQLLAEvRqiE6gwh4fTuF7gynHVioVYUrFm52bULPhQukNhxbRE0OG
	sccdNBPLoW5MTsC0z9X4ZcdzAhL4aPs=
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com
 [209.85.160.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-144-Esg8cly7N0eM0xGNAIPKTA-1; Fri, 18 Dec 2026 09:19:55 +0000
X-MC-Unique: Esg8cly7N0eM0xGNAIPKTA-1
X-Mimecast-MFC-AGG-ID: Esg8cly7N0eM0xGNAIPKTA_1797585595
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4566537e644so2028207fac.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:19:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585594; cv=none;
        d=google.com; s=arc-20260327;
        b=o/mQasvG9ei5wdV8C931DMh1FwiArjQHFtm08vPt9bLLDtg+9wb7AJnirSRVwYH+l+
         xIsqSEUitmKEiVSB0nn5hN5KgscCpEbXLNf9IDxkEpz4hYgB0vLBvROyGjnvIF/xZnbX
         01JtbzsYcL0PCrdrAWSeEQfkZqs1V2lCXuo/cLQ52ObM3yd3O2Mi+BRswxyfDY8ARBlW
         3vfvziyIPyWsCtEijTlWfiu3h1nUYqaTnxdQStXC9psaPnHBvlPgKCc+ZuKkw19+6VaT
         XycXVhbhTfJkQreJge5O6XWs3cw2kAR5oFF7GliNlA7+71npGcyrZFZydrd4Oqk1jOpc
         tNJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hFAUyjQqc51o7XRixdAXKiw6Du2slSU4P687dwhtPNk=;
        fh=H2UkXON2mlFp7GUSeeh2IDouTO0BEcs+rYrDc5E9f6I=;
        b=M6Ft/gEl6pdrX4FVrzFBf4Xf0mOQZGTOO7I3muqCikuxfwUohHVwr59PWFajQLZRm2
         GMSQQpi2RDaR1k2xFn8mQiq3GBX8pXX0yKocLOq01s/sZPhFmphSgmYT1X+/GN1gqSu/
         sKy55Ki+I7+dS6kVGMZcaoo3soiJrSnR3z5D/6BIqHjtRtpTXYYwrYboACdWkqK8MG/b
         GBWKanNkvrvlQEciTaa0ddLhqEyfJ1yu0zzYBpMHP1EYfcT7NbGvHskRYc/Xz5xTiQ5k
         IKPA9zBV1q8cHCTD9yPJNadpdOYpKyHGDXhquBLNfz6w2R7qwaEjYPww1JecnccJFr99
         Km1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585594; x=1798190394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hFAUyjQqc51o7XRixdAXKiw6Du2slSU4P687dwhtPNk=;
        b=IC+pjpjM7WJ4mHQ0lSI2OBUd+MLMOaxWh04rFWnYpIaZ4fZGxwsNqlaokId2aAZk2c
         tlWiHtysg/oIFSxBC1OhU5VXIDYl42BrMwonZZAtmG4XlM1+nk3WUOheOVrqaqibcxif
         DzGCQI8R7nlDmiXDvVNbf2ltsoWLPKeOKFv6Pjn2e2PJcBB4WTUVHxcGAirZRxbioW0K
         7k5aD63o6AzA/I+9Zoqns+miCXVg6OFGqz7JdAUZ+c+IgZOJdO2KvNapqmj30rT16e3D
         uyfCuV7ZfLcrQ3bEiqdBMT23HsAXKlgMtCf+gDNitTii9LTznHotfsjgtJAri6b7UMqA
         eJBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585594; x=1798190394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFAUyjQqc51o7XRixdAXKiw6Du2slSU4P687dwhtPNk=;
        b=jO/G7NXhftuhUORvM4CBHHqqVTGdyPFaGDef94yujDBEWvCppsrq0RAOXNrHg/mHiR
         8jy6Utk605E6TbcHTkBdbFM8V+t/nEFyF8BwLtyd7i1vgIK4Rz3XwjRmZRDx0ZiWE9Ts
         +CzdmhEaVTNbiQE47o6gokZEg8PHJnoO0WszyCD4edkV09pp+rl7eldkfPTqSOskztAT
         D2xuqHKiWbEXxC8LFVilHmxRVWMLhhYzQPe89TcBQaXnFiqyCwDaU9p3MiiQki9luhJa
         vWgmjfUWkmLjmVJgF5DjesE2qDCmCAkDjjo4G8Eit7tFq6bs7OidJpdJvClI4N6STx3x
         Q//A==
X-Forwarded-Encrypted: i=1; AL+hErEbc3KLB2rB8O9E4JhHOiN1Y1n+YsZz0fP47+MBPQEXB4mX3rIujkySWIU4CRU0ki3uBZWliV1mrHszQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uErRVT5JXxGmUfnK3Pf2cR2mN2hyhGUqPj8R/sD8yZWsPItpCP+
	Bcz7xLPc9Y7jJ50ATF4DTVlaqX88IpkDCwEaMNjzPBLpFikR4sByPD6HmvOpfotoR+MNzX9V4xP
	smsBwBxkTIC42DGI4mT3eRfu1Zj61W/lJ+GJPhc+WMttce+gWETG/CvivrLZ+r4AI1wLAB2Y5Yo
	22dwMqwaouPKKohoVZT39SCdtjt651pI+BYf1QktQM9fEP6S9y9Q==
X-Gm-Gg: AZFdTZfMvZjkGf+9G6yPkVUv0JgDPZSycGAs78jeUsTIv9nbinQ6+6FS1Qo6LGK3CZq
	ELopq0xQN5Ab3tRxgn15Zj8rbATUy2iw9YKPvRcOBzdMZxLX6w7AtB1wR7MTDwsl2QZexjkpGlR
	2rcJgc3w/D/Y20UeowHJxH3xz5z7085+foZ7+74xgh802m494QTj2QvIL/vb4fb3NWNLQ=
X-Received: by 2002:a05:6870:a115:b0:4b4:f55f:e75d with SMTP id 586e51a60fabf-50c8d3681a9mr3324308fac.15.1797585594627;
        Fri, 18 Dec 2026 01:19:54 -0800 (PST)
X-Received: by 2002:a05:6870:a115:b0:4b4:f55f:e75d with SMTP id
 586e51a60fabf-50c8d3681a9mr3324300fac.15.1797585594252; Fri, 18 Dec 2026
 01:19:54 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com> <20261216214233.420672-15-johannes.goede@oss.qualcomm.com>
In-Reply-To: <20261216214233.420672-15-johannes.goede@oss.qualcomm.com>
From: Kate Hsuan <hpa@redhat.com>
Date: Fri, 18 Dec 2026 17:19:42 +0800
X-Gm-Features: Aa3M54qQCE-xrrUv8vPtNrdnVNehSbj0c6PxNeewwe3I62ERN5aK2BwZuTExQEE
Message-ID: <CAEth8oHv-vBSrvdZq3tQ-uJ5ZR-F6MYBp+AawJf2oF+VnoyATA@mail.gmail.com>
Subject: Re: [PATCH 14/14] media: t4ka3: Use pm_ptr() to set driver.pm
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hans,

On Thu, Dec 17, 2026 at 5:43=E2=80=AFAM Hans de Goede
<johannes.goede@oss.qualcomm.com> wrote:
>
> pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP i=
s
> not set, disabling runtime-pm handling even though that (CONFIG_PM) might
> still be enabled in the kernel config.
>
> Use pm_ptr() to only disable runtime-pm handling when all kernel pm
> handling is disabled.
>
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> ---
>  drivers/media/i2c/t4ka3.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/media/i2c/t4ka3.c b/drivers/media/i2c/t4ka3.c
> index 187206178854..d08cf125668f 100644
> --- a/drivers/media/i2c/t4ka3.c
> +++ b/drivers/media/i2c/t4ka3.c
> @@ -1052,7 +1052,7 @@ static struct i2c_driver t4ka3_driver =3D {
>         .driver =3D {
>                 .name =3D "t4ka3",
>                 .acpi_match_table =3D ACPI_PTR(t4ka3_acpi_match),
> -               .pm =3D pm_sleep_ptr(&t4ka3_pm_ops),
> +               .pm =3D pm_ptr(&t4ka3_pm_ops),
>         },
>         .probe =3D t4ka3_probe,
>         .remove =3D t4ka3_remove,
> --
> 2.56.1
>
>

Thank you for your work.
It is good for me.

Reviewed-by: Kate Hsuan <hpa@redhat.com>


--=20
BR,
Kate
