Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797585395;
	b=Hf8bvCEM3tJiJBBpGhXpRf0Fs8QXV3sFaVnX7qCDcs7kYaTfy/pQVi6SillhlzO6zuGa
	 eV3gWVzjvEyOeSW1wXiFHZt2epk3UYGtIS+1CdYkDQlj3kcCv06N3D0eHtSdLu+b+jpVi
	 SkCx/0d0BDjpEHOL4mkEXcXdpEiLkgH7qmEFSSxTtza0QhqwjCVntDkTQ1NsyOsUGYFSS
	 bgshhJ7VL69lkUsfNeipxtAufRDABKRbvfZD2gYcswk85+m2zZZ22o2+Ihw4FGfcsonCx
	 2v4u0VkPDykhkn7zGroT0vf2f50fOPLJbLOpVmcJmHtco7JFu6hudzcFjLJRKi7VJgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585395;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=o7Kagq1Nfp45nd4IFVUhg7ShUdUfPqsgKiVlrDXtdMc=;
	b=eM6n435ZHoiGgNDOh2vZjZhc6asDZGqIrk0wjE0VCbAMqUmDPKk5u6fcPbh0BsN+sjrC
	 uc86DS+QD+yFb6l7PiHLkVYLrG/GckHitTcvuZfIfohw4kGdMJvfMr21nyofkySd8hP58
	 xYzVDveFCPniGXvMh2U+cg1kKgQihyF+bkt3VFr44XVba11l5+QGQV/XDTF7PYBTmD7lA
	 lkGO8loObNegvVFn7zgPhw+54LPRJ8mGu8u9NJrxfux5kNy191yLW45XBh0+2fXbBX5Uk
	 ++Rc6yUIq+mpha8N3EFMpAgtwsHzz05z1GYcTM0P/dulfrjnOFBey3Dfm5Qoog8//Uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jAptoEhd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="sf9D2hp/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED945606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED945606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jAptoEhd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sf9D2hp/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797585393;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=o7Kagq1Nfp45nd4IFVUhg7ShUdUfPqsgKiVlrDXtdMc=;
	b=jAptoEhdERdqxuC73LIlHxvK+HiHsVyDFr9+VETyrN7p/jHIZBk4W2a9ti6TGiNPGzIKpB
	D8hxT53YA7UG0Dkfb2hHhi5Y0GyRgXgnb3Cs49Y5VOJ2IQ4ShTyt+mPmq49XKImdowmLgO
	v0U6sYEhSbtuyeOou0/tFdVDW5iA+p0=
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com
 [209.85.160.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-347-JtReNiN4M96zjgufTegUEw-1; Fri, 18 Dec 2026 09:16:31 +0000
X-MC-Unique: JtReNiN4M96zjgufTegUEw-1
X-Mimecast-MFC-AGG-ID: JtReNiN4M96zjgufTegUEw_1797585391
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4b6c84feb67so2208665fac.2
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:16:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797585391; cv=none;
        d=google.com; s=arc-20260327;
        b=XplRedfIUJ7ZpMRpo2IFC0hDve8qTx5hEGCNDXsXXETMSGE3e3C81MEYSRKDmcXQaV
         5qjOyzKapIc8rW2PmCwrDTTGXyTSewTVld5mGBdGuK1Q4IL7g5P1umcdz8H+mXBC+Kox
         +RtrBz0ScRuWd9chaU3Qzqlc0BPZYc5ZEfSfkwHEjp7ax2Qe1NOPo3MhzEiJbUdx8YkB
         JGApP4H29X/sKlniApvQRr7F/DkjnanhEe35vsAp2ZEgAVo6Hinz/xV15E9gcFmwzvTM
         t5RDwLp92Dzdv7gP62ucPvVYg8qmwqP6N0unqNZukJ2sP7YI+jFlQslrMGO9ErjJ4jME
         lIMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o7Kagq1Nfp45nd4IFVUhg7ShUdUfPqsgKiVlrDXtdMc=;
        fh=qcBqINFt8/ZCXBffQ1RUEDWEWPuu9oHPTH2n9EZX6ys=;
        b=KkmyE6pF8EsHxafzHaL1+XDB/SXOnMzsQ/J1CBWfu2WOVNgCDwwe0fAKg3gY52YtMK
         ivZHJZXe7Xdu9a4GGZbSojFGuSTZz5250Zy0kyEqvZulhN9h+Bb2m4n5kQdnQ5/4W9ms
         Gp5krECM8z5ASeJcUNmInwMea0njD0pfzlGubulLaPqlEiC37r2lvGHvyz/Sm3J1QhNY
         X9TXYJRyCVOJ6qV/NGWctBIJIG0FUMFzQkgHjwWRDuy9Bo6G1cwQYFTm0ZQveIypviQb
         gazbyD+mhr1dV5PRu7XMOIc+1dVqPsc6jDZ0tOxTlzy08be+mHkE1h9OiqH/TfMVlRtV
         l9dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797585391; x=1798190191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o7Kagq1Nfp45nd4IFVUhg7ShUdUfPqsgKiVlrDXtdMc=;
        b=sf9D2hp/SUST12KEwbtCmbo86XsYtcodr0rsT58Ws4byueC6hXbSdABlvJT0o89Wfu
         tT2k+xq9zV+2zUkYwvynakrrzooBcnZKvJS7QHkgP6N7iBlsAJaE2sSHAmmnRQb3GmlI
         E3MK5/52eZD9ukrhHLA5iphjc90IFId55qO8ccfNST3jX6MTO5fvKbMyqGoXnquRWiQT
         HHSKUXt9XWPhstDmDUUEiFswvUlegPssYTVIHeRLP6hPLOvj6MMLkm9gUHX1DgKeXqz2
         So8HJIGZIU28s9O2jWbLP4nJk3M3PFEnTMV0Xr1iJ4uplnzIlK84FBd410jqrO1hhsoL
         pR7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585391; x=1798190191;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o7Kagq1Nfp45nd4IFVUhg7ShUdUfPqsgKiVlrDXtdMc=;
        b=A40vynvUAOpx6+4x4xPZZwjhVUY4heYikQ/0T38/qpgDrl4ReZKrjkoHA5mnnyoh6B
         Sv7s0j0qtEGVoG9VGuXME7IoUj4lGf6fFXid0MXofxKx1XvIuy8Z8JmpfUiJhbGMzNbh
         2ICQ0mvESk+g319bB943kZOqU4af+dDR5tXRBwwqNtJakbVWGY5EiQzpqXVzTfJ5pVzU
         L+jv0e7PTVsn3Z9BrUIf925YhgDAYqXJd5UT/xVpUXB1Pf/tMXvEDfbGhA9bi1fgm/vH
         A/sKcwXhpWIQzFkzG65ydA9GY6HY8ahmwol1RZcFTEfUnZVRS9lS/cRLoMROuWeN3Cx+
         79JA==
X-Forwarded-Encrypted: i=1; AL+hErHrGDxkLbhKXPP36iR3NaxmTFZqCkiKm13mH2zjX86wcofDJI6LfWd/PnAfwEzxbQRVSz7192QgG00oQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmSFyqwKSZdMqEm2BCaLG/Cu/OrdKKeAQqAELvsIQQ7+KFWF8y
	pw0X1viRWifgQ/SI98rY0KxnmYoOCVtQkbd79Hi5+kvbvqVmcrHQIzkgF4lr3Bv4BZ4cB9Ua+kN
	AFWw7Xz84LpM5VkmGWibKOL/nbWipM3LKAu/MhVnVX4uBKosCgqH8Hl4cfsheQ+nNkISMmHcWO7
	75PnH1OvAXi/LYt1rRHqZ9h3UiyaigXEIDA2KrT/1JIV+UFEk=
X-Gm-Gg: AZFdTZex7fAyxou2xeSxoflvVAaOvoxzvXuthOAztO7Zm36Hs/ONk7j0BYMHUUf3T4s
	eNFQHLITs2Q9mh4hPjT+ODCCBNBoiDiiU6X6bqyjL8tZTObXT8QXDUkWErJWxidXW45czPyZmvf
	P/iTCFBdicrsH19FqOGqpMAu4x+kIxwe80SV9VZa4jc0PF2AF0eKMvrEfSdjokeh5IVR8=
X-Received: by 2002:a05:6808:c133:b0:580:42d8:c514 with SMTP id 5614622812f47-583c0cba50amr1116643b6e.64.1797585390836;
        Fri, 18 Dec 2026 01:16:30 -0800 (PST)
X-Received: by 2002:a05:6808:c133:b0:580:42d8:c514 with SMTP id
 5614622812f47-583c0cba50amr1116630b6e.64.1797585390302; Fri, 18 Dec 2026
 01:16:30 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com> <20261216214233.420672-6-johannes.goede@oss.qualcomm.com>
In-Reply-To: <20261216214233.420672-6-johannes.goede@oss.qualcomm.com>
From: Kate Hsuan <hpa@redhat.com>
Date: Fri, 18 Dec 2026 17:16:19 +0800
X-Gm-Features: Aa3M54r5MPpA6qb1XHJUuNxwb_HY-X3zg1a0t7BiqrxHhpTVtXHACumxJaOgDto
Message-ID: <CAEth8oExdn=k8by8Yuy9B6+ms9kz5sE9oNaqkYj4O4_CTmw6hQ@mail.gmail.com>
Subject: Re: [PATCH 05/14] media: imx471: Use pm_ptr() to set driver.pm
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
>  drivers/media/i2c/imx471.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/media/i2c/imx471.c b/drivers/media/i2c/imx471.c
> index a6994192eee7..c4a49bf29a40 100644
> --- a/drivers/media/i2c/imx471.c
> +++ b/drivers/media/i2c/imx471.c
> @@ -982,7 +982,7 @@ static struct i2c_driver imx471_i2c_driver =3D {
>         .driver =3D {
>                 .name =3D "imx471",
>                 .acpi_match_table =3D ACPI_PTR(imx471_acpi_ids),
> -               .pm =3D pm_sleep_ptr(&imx471_pm_ops),
> +               .pm =3D pm_ptr(&imx471_pm_ops),
>         },
>         .probe =3D imx471_probe,
>         .remove =3D imx471_remove,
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
