Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770412;
	b=QREVj5r3FZltC5CFCaZseSpNjWoIDQm4QoMrYth4KmPNwRp9URzHVqS/lLjP8aLYRUn+
	 WsQuK6AIFpRWjwINYleZLESnBn4hSpMiMcmRKK7kHuvaKiXJel1kz99N19DCnNQYuOd3O
	 NBL7ODU8x3FJdfgWygRPb8p+TB/kPIg42Uw2I78htYmcvtNdcco6aD2xf3hnhGuCi2KDG
	 kKlBuWL00m/nu6t4LzMeZku0vDXCbnrW6vzlM7IH+qnlubU5kvm8CNa7yHX6OLx+qztXU
	 GrJsDkAZx1k+RntKEVWgeUfWB87+KKsKa0ydV62tNjz2Z5LBRkNJifECUq24Zg26puQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
	b=Rl3qRxadM9CDkf6XXQVOPJlOpQ7Dx1Ht0B3n1KoVDzLsW6ysLG6f0lz3zeAkQpHanM1N
	 iIIRhjlHmM48nMiTANdHOqTej/Bw1Sv31Hs28yMseH5Edj7ASckppJ0VPi1XPP6fTZUVY
	 u4djBLPl1fqa35yk/EeBftNjqOFl7a5NfaMuI1rARg5uNwZXEbYZ+d/nCGJlmu+T0dSMY
	 9d4jOqfr/T0qi5UPOHdizkBKTXH3W+JS8qRC3trnG/GUtJEcd1VdggLdHZnWjScTCK7ra
	 f29ZmyT9YL/C7RsUrv2j0fbvo7Mx6aUyzyKGoeFjDj8I34tNta38BNzorrbpvHnACpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpGRm4I+;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6506606A68A
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 12:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6506606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpGRm4I+
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1954762c88.1
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 04:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797770411; x=1798375211; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
        b=WpGRm4I+sJJfZE4vRJeyrF6h6c8dSH+waJB/27R+sM2ZhNzvx35w0HqkOt2Ffq01W3
         t5Ucswb+MYAwfZ56PaDYOqUkj2oJRRiwgJ2hHdoIN3tb4/7zClIOUyVxEpD2bmWWNerN
         fpiK2G4AMNb9JukjczFUOmKuEhpNUnkQY2F6c1Ujj+dXme0C3+0yp5uRKFb/Wts2V1wj
         nS2eSqlrvHRXQdFYCSkzOJ3j5XGId/Owd1ZpQozEZHCgfGwab2KCzGMjeQGwoac4un0H
         CAu+nYC45zM/qqRcUJPlCJ4drQ+qs2rJVMFNyFNzJ4/2tGhTgO6Wa8AgbKad6XRT+nEA
         OQiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797770411; x=1798375211;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZoesofqihCELu90P3cjSUD1dKmXYat07o83G8B4Z4c=;
        b=uSmSxEl2qwiFghnteuYhsKGmfxtGfbQCPxNm0kmj4as89fQoWW2QKV/tsl3kHPr6Zp
         0xLBtDw3cZtc4WTzLoXEefuf+BhJ8P9uqE8GOhPKVvAsGIXH2dpxTCbnnE7WcO0kpty/
         c/gyFPMp3HRECqIDM7uoFR0NIKIY5CNqS6aEh/ltT1sqMdwBlT7N9chzcVwfWmkVORAl
         YtL5cmLOmvkLXReGMKlRBZiYccJXQSwd21Wu1oKulnqAzANstarTg2RnikluhUqconA1
         fNvxUL/YaYaFVSPDZo5dJ/eK2HES1DJvJnZOvW4MUeThEzQ3bQfZW+9ZYOdBKOm2TH6P
         Jb+Q==
X-Gm-Message-State: AB4q+uESritR+wucGudwxZvc+gFR+RqHc5G5wrXfnv+MUZi2cKKPGcAR
	cLxYPgDKHYuXXymyenGqcnyqnInDXRVkQIXWI8usN+uNWyHinAdgOKyO
X-Gm-Gg: AZFdTZcewKMak8HGR0ITkLYIzU+sS7G6UWZ6icz1UIksP2msrjnZrELZrulIgDTreCm
	LTybRFJzMSv+a1fjZKj+wpnj3Ss/wC052JTh046UPlDgqdW8OLqVBmUjOMNCn5eB0OvKa/MEc3C
	pAr/bs0fl/EYSTzieGD9G63y9RgJcbpLJJ8BtqtGCZ8tF8vVLKMcVTDHTfXBDPSISM+zvtoQz1A
	YAe2KmdiGK1T0abME2W+Xh2dBdRmw3ozY0lpXh+Actkmaey+GZ2R+sGcMhemODQnqL216OE7sB1
	n2DSoyCDQ8OeD2eZfuAefhT/GhJQdvRxtVrkffPcW4j9rar45UiAkBQhmGOdDQNUQtnAUqgNxox
	s2leZOZxA7jmwwGmNhhQXS78SojK9zU3a4J41yUPCsONyDcG27hJstT2eO968bZNFBpAKE7fm8L
	ysDaxfrcM9An9y5sECdidTKAPgaV8Gz9PhzanDVFMvDFYYN6uv2h33ZNBNtZq+/noF3x3mAMUrl
	1pOTE2J/tIDNgt6GFsRkW82h0erqCxfYxGB2S1QkSwdgCwp3mE6pyN6zm/1hyXY8R+AmGqE/ozg
	K6e4Y5H2dm8F+NSsfM8XxqV4xCAJM+a3kqjoUxjDIJnI/NutMdQX6jF9d570qAJ+9wBcxcFjYM8
	pzPj2tvJgi6giXrpvJ7s=
X-Received: by 2002:a05:7022:b045:20b0:1ba:e55e:a51f with SMTP id a92af1059eb24-1c0726377f4mr5840593c88.8.1797770410798;
        Sun, 20 Dec 2026 04:40:10 -0800 (PST)
Received: from ?IPv6:240b:c020:660:7b32:9bfb:1be1:a7db:69ad? ([240b:c020:660:7b32:9bfb:1be1:a7db:69ad])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm15716527c88.0.2026.12.20.04.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:40:10 -0800 (PST)
Message-ID: <666d6ef1f0633e9b8198713c75e119b27f279caf.camel@gmail.com>
Subject: Re: [PATCH] media: pt3: fix I2C command buffer overflow and copy
 size
From: "tskd08@gmail.com" <tskd08@gmail.com>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>, Mauro Carvalho Chehab
	 <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, Bin Yu
	 <byu@xidian.edu.cn>
Date: Sun, 20 Dec 2026 21:40:07 +0900
In-Reply-To: <20261219121728.307697-1-26031212453@stu.xidian.edu.cn>
References: <20261219121728.307697-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="ISO-2022-JP"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,
thanks for the patch.

On Sat, 2026-12-19 at 20:17 +0800, Xincheng Wang wrote:
>  drivers/media/pci/pt3/pt3_i2c.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/media/pci/pt3/pt3_i2c.c b/drivers/media/pci/pt3/pt3_=
i2c.c
> index b02be789a..dac28a8bf 100644
> --- a/drivers/media/pci/pt3/pt3_i2c.c
> +++ b/drivers/media/pci/pt3/pt3_i2c.c
> @@ -101,7 +101,7 @@ static void put_stop(struct pt3_i2cbuf *cbuf)
> =20
> =20
>  /* translates msgs to internal commands for bit-banging */
> -static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int=
 num)
> +static int translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int =
num)
>  {
>  =09int i, j;
>  =09bool rd;
> @@ -116,11 +116,16 @@ static void translate(struct pt3_i2cbuf *cbuf, stru=
ct i2c_msg *msgs, int num)
>  =09=09else
>  =09=09=09for (j =3D 0; j < msgs[i].len; j++)
>  =09=09=09=09put_byte_write(cbuf, msgs[i].buf[j]);
> +=09=09if (cbuf->num_cmds / 2 >=3D ARRAY_SIZE(cbuf->data))
> +=09=09=09return -EOPNOTSUPP;
>  =09}
This seems redundant. The check below should be enough.

>  =09if (num > 0) {
>  =09=09put_stop(cbuf);
>  =09=09put_end(cbuf);
>  =09}
> +=09if (cbuf->num_cmds / 2 > ARRAY_SIZE(cbuf->data))
> +=09=09return -EOPNOTSUPP;
> +=09return 0;
>  }
> =20


>  static int wait_i2c_result(struct pt3_board *pt3, u32 *result, int max_w=
ait)
> @@ -193,9 +198,12 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct=
 i2c_msg *msgs, int num)
>  {
>  =09struct pt3_board *pt3;
>  =09struct pt3_i2cbuf *cbuf;
> -=09int i;this
> +=09int i, ret;
>  =09void __iomem *p;
> =20
> +=09if (!num)
> +=09=09return 0;
> +
Is this check necessary?
It looks like __i2c_transfer() already handle this case:
```
=09if (WARN_ON(!msgs || num < 1))
=09=09return -EINVAL;
```

>  =09pt3 =3D i2c_get_adapdata(adap);
>  =09cbuf =3D pt3->i2c_buf;
> =20
> @@ -207,9 +215,11 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct=
 i2c_msg *msgs, int num)
>  =09=09=09return -EINVAL;
>  =09=09}
> =20
> -=09translate(cbuf, msgs, num);
> +=09ret =3D translate(cbuf, msgs, num);
> +=09if (ret < 0)
> +=09=09return ret;

>  =09memcpy_toio(pt3->regs[1] + PT3_I2C_BASE + PT3_CMD_ADDR_NORMAL / 2,
> -=09=09=09cbuf->data, cbuf->num_cmds);
> +=09=09=09cbuf->data, cbuf->num_cmds / 2);
I missed this out-of-bounds access via i2c-dev.

I don't have time to test this patch right now,
but I'll test it soon.=20

regards,
akihiro
