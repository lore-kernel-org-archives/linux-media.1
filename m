Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032267;
	b=0B+YT6VeG1j/heys4mRUQlv4ZntX4W7OFtuECE6tRjECuWxssUay8S6Caa/HlGTuqApu
	 GkBxBpiyqhoB4itetiZgLTUCJhTX+c0UX213QDjDK4bpePZ7iIBXR6wF19ANtmeFeD5m/
	 MiyH2ZjUmx3id0ANpt8MF4eToW1kqNv42vooyDnIDw6jHsKl+p+10r9etJEfNHm9unD3b
	 Vtx/vgtGC24muviGFJ9V6HMuxi9MvBTwyAdr8I/HGP1dcbRmXxOrY0U1NAOzL+XKS+RzQ
	 gFH7ukqc+o0lkXipmY771cnX0UvjQttY8YxOAILiGJtIzW0LiUPRy9kis2JOjykzsJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
	b=v2jFzLC7GqZcsuO8C8WaS9qSyPm+24u1yPP6nTEPNpKFNrOAWlaJDMo8DFKEWj+qZN6/
	 ZY4cnydNS1aJtpEF7wU9Y9kGVuEDZ4hZUE/RjoJwJTFROXwBqD6EH/gRzgfrd6CYie7Dc
	 4jeX00OgRbxWtpAsW6QAshOFfilBj8v2tQ3bQJSMbHAsZLMzPskKLRBs89/MreuChCti8
	 esmq2HcQHtY1KDAokssb35QJwwSTqGbGJFpKt7aTwWuXboJBDnJdxN6R4rmygZu7D1v2K
	 qzwBYAx5esKgNljvMTwUvzkdGB8WeDdXA9wGA5XrLzMqu/N7E8TkSAe+qMVVED/v15g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A47AD606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 13:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A47AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xd13sWRV
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681fe3918beso1619146d50.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 05:24:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032266; cv=none;
        d=google.com; s=arc-20260327;
        b=mQpZRLM9pxog9rTZj03N5GRTnUh82B23nkjg9p1TxnaP9xBEkKPZGHF+isiqWIAv+B
         9s8CziUrIMgBT0437mNTnVvs/TRU92XGiFgVHkYY1ow7Um1DgOuwdJHZkIFtJolL+Dfg
         /Vvix8x1wZCS8BYQ4pNP1ydlF1p2hiN34lcYxiQf7Qb5STZf1T/UtxgoeLb5pHKWoScK
         D5w6JiJCBkSvKZhvedgPqqEFeCKnSPr4nFnnhQWiGFnQyF27HYbOrpafc9DIlbT43kzy
         DEcmTcSmtL4qov9zwiFob6W5+ZH3acwQapGrpDgrsRdkI2szG5J4UH+qEJxgpb5xQ9+b
         x/9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        fh=DVqh66UtrKTwuvYE5hRRwjEOhIpfD/nyHMUxxkhiwEk=;
        b=bgGVR8S2grrndmtTAKcb2Rahk2gsAZvCdifThhK2lNgeyCWJKFw6nH1H6GUO0kOLeQ
         ZWYZQe6NDsLC/AOMXafh8vzalwod7DtWRx6kK3S7QGHN/gV7HvyyMVTxiZL7z8WdCXkB
         VVeZcCGKhfjdVMk6XRZ0js32KT/DkA8r+nHdF5fCPbJAGvnHCKAp/QJo5h7ysESgNWrf
         OwkOJdZPby30ZkmzrkGW1ww9qgLQN7Z/DO8oQmhlybRVBAR2xPzAUPCSXD/J/8OCVosA
         NnRebd8N/MRXY2Vk2ciK/ea3lhhb/y97GCJQlkmHqyzMyZXHAUj69azOIqimtoLAYBnD
         fIIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032266; x=1798637066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=xd13sWRVwBfPFBLlKb13F5jIowd2+hhWgBDgJKaGQ/xgzf/Xl9MmPbxFvykTITvKR+
         xTnJwkQ4Ts79nxygc+yxn86w0WGaXdKUoMSCyx6fDD3o1HJHyoKcIUITUBSI3Ez9F4Sk
         X4lmJZ3ibTZH6bwc/Eb5F9I4xSVAxu4gyiHF27D6STq5iTN4BZ1R0bzRoA7DpSuLKGxC
         P0oyzwkzXrBrVPCt8it7Us3ivBfEQaBhlsaGwfktdUAtr+ijJaTFVF4VfHOawHb1VRUd
         DI4u1Px9rSIuxBiUIqmg/xQZ321pus0ysWgO30nC+KmlZsoiYCYRy+cLFge4lfEMl5Xq
         CjZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032266; x=1798637066;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4as2O5KbyY7iQ7KtzCcX4WE9nzHYncHODBgZE4JKusA=;
        b=wx38Cgc8uEmGSzYLv9PZACxwn2fNkfrXw7jPr9FUQVE+giQTqJuDE3sE9eaoynpXxh
         H91Wp0Iqer4gAXkRCtvGtNkape0WLIa53c4bZYnxdcla25EecJ8TmIUcQBGXAbqeD47q
         sNOR0gf8SFIahHnfLg5FKhT+Pe1ONYXWQ5rpVBnWzuVu9sb51gsAgSKd4bUrA2JBfE/5
         YCYzaUpdlB5SCuqCaBzxc7fHCfW494c3NcDO4NJ8cwlXU7OjBZ+IKlUwIPGyDvJ4l81M
         bdlF10UJUreTD5HSywkL9wWQXgHooFDlXGRehbH4AxHfmnERS18a020I54ETdu0cjljL
         kI1g==
X-Gm-Message-State: AB4q+uHzp2er+rx71cCbekPLtsAAcUHKtZ1U8GHmaR3toO2jzec6uo5a
	ZebezfdoUG3zorK/0ye5A8tmJOA2sWYqhSi6ToD/0m1GQ1lb0pkh4BMA9pJKtX5aP5A83XnqlGK
	gi3vZHuTPaFwpiYxcX74CHP4CZfd8I9g=
X-Gm-Gg: AZFdTZdE2MlqQaCb+J/qGsn4lFe8oV5ssD2lZSuojT11PKgc8BqlOIG+7Yg3PDGlFCu
	li6lYmEqmL7HpCVP8tQDIWJMBvquE5ORz4KYhrGN8mKtRVvSsnXJeB8QobhpvZMKPLsaNY/J1Hu
	UxWS38LESUEYWGFmYcJnGYoDNj9xDHr8nqOzZkFTSxHKg8WUNFcftJYDuG5LzECvI2IdAmiChj4
	VFvOnxS+HWIlNt7xAwOYcGeUGzh/D50LOIYAwx7egPQxp9mo7IaI6zwQd1BtdwPAbkqyb7GTbmL
	EC3+pnJ7fzsBZ3ckRdJMWxxkqwQI4m52ECSN7rYf99+NtjNeUrPC6vCjXvCwDr88q5NxSNhYZ7S
	z9Lrd19nZn7LkERna/Sv1lwJdblqa1elj3nR3rhjAYVhtvEGnPm2/gKxQzIgOm7rn2ZWg38+m0w
	Y9AdHbbw+Oq9H+yC0ahKGoRzugCPOTe/JehQQBlX/cOEJaYERGg8V+GH3uVCTgos2/E9w6eVDCf
	elBxqhZW0CqHv0/HmH7V3fpQFoLTg4v58EzAXsobrs0hPdXidxH5Fr86+J5cVNTwesQXy4W6okq
	4xVDEDsZ
X-Received: by 2002:a05:690e:4889:10b0:67c:1ebe:3850 with SMTP id
 956f58d0204a3-6820e999b02mr1527310d50.12.1798032265575; Wed, 23 Dec 2026
 05:24:25 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
In-Reply-To: <CABA-fbg0QyfjAxXbdDu3gFkFrZ4=6Ah5TVjkS7hz3Pu3DCDV6g@mail.gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Wed, 23 Dec 2026 15:23:48 +0200
X-Gm-Features: Aa3M54oR1oPWuJltk6kMBqhUWXrtQMwbIlqaZ9fu35MiJ1Dw3qTdA9bLOtUMRpo
Message-ID: <CAHp75VfqMhs0c0hvMnzMNsxUoffTV3Nu1X+6zRbnYm-v1o0Jmw@mail.gmail.com>
Subject: Re: [BUG] ipu-bridge: camera sensor loses its fwnode graph when its
 I2C client is re-created (LJCA, hibernation)
To: Robert Fleming <fleminra@gmail.com>
Cc: linux-media@vger.kernel.org, Johan Hovold <johan@kernel.org>, 
	Hans de Goede <hansg@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-acpi@vger.kernel.org, linux-i2c@vger.kernel.org, 
	Dan Scally <dan.scally@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 2:44=E2=80=AFPM Robert Fleming <fleminra@gmail.com>=
 wrote:
>
> On my ThinkPad X1 Carbon Gen 10 the built-in camera (IPU6, ov2740 on the
> I2C adapter of the Intel LJCA USB bridge) is gone after every resume
> from hibernation, until a reboot:
>
>   ov2740 i2c-INT3474:01: waiting for fwnode graph endpoint
>
> The LJCA USB device is reset on resume ("usb 3-8: reset full-speed USB
> device"); usb-ljca has no .reset_resume, so it is unbound and bound
> again, and its I2C clients are removed and created again. The same
> happens without hibernation by unbinding and binding the LJCA interface:
>
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/unbind
>   echo -n 3-8:1.0 > /sys/bus/usb/drivers/ljca/bind
>
> ipu-bridge sets the sensor's graph as the secondary of the sensor's ACPI
> firmware node once, at IPU probe. I found two places that clear that
> pointer when the sensor's I2C client is removed (confirmed with bpftrace
> on 7.3.4; the code is the same in mainline as of 204d9a62039b):
>
> 1. i2c_unregister_device() -> device_remove_software_node():
>    dev_to_swnode() finds ipu-bridge's node through the shared ACPI node,
>    so it is "removed" (secondary cleared, plus a swnode_put() for a
>    reference the client never took):
>
>      set_secondary_fwnode dev=3Di2c-INT3474:01 fwnode=3D(nil)
>        device_remove_software_node+100
>        i2c_unregister_device+85
>        __unregister_client
>        i2c_deregister_clients
>
> 2. Even with 1 avoided, device_del() -> acpi_unbind_one() ->
>    set_primary_fwnode(dev, NULL) clears fn->secondary of the ACPI node:
>
>      set_primary_fwnode dev=3Di2c-INT3474:01 new=3D(nil)
>        acpi_unbind_one+266
>        device_del+384
>        device_unregister+23
>        __unregister_client+72
>
> ipu_bridge_init() won't rebuild the graph either, since the IPU device
> still has its part (related to Fernando Rimoli's report from July about
> module reloads: https://lkml.iu.edu/2607.1/13508.html).

I believe this was already reported and should be fixed in some
published series.
Can you try to compile a kernel from linux-next repository (it might
be that your distro even have a nightly build for those)

https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/

and test if it has the same issues? (Note, you may first drop unneeded
modules from the default configuration to drastically reduce the build
time: make localmodconfig or use
script directly, read more here
https://www.marcusfolkesson.se/blog/streamline-your-kernel-config/.)

--=20
With Best Regards,
Andy Shevchenko
