Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796849325;
	b=jY54jf8U09A+BStX0kcTim6S8Wl+cdKC+ASXrBLtUVYGSXnAO6tWyAQ0E2KqnGg0wIRK
	 jCOMcXRswjDNuYkVIld5Fmht5H1G7GIRX+fi5OUIDi6MuryyV6GdFMsFkr2gVpMqGTSJC
	 s3E6bikSenTJ+489SF9ek21jolgKnzmRau6NvkWLJAJhrm2mn5cYL4YSMoijJGSDkwJUh
	 /DfFKRvLoRHCDO4zCP6p4gNioMZEeyisn5v3LVNWNVFdBa+vXgMDQ2UP1+mlF7CTkqZLI
	 r6uqrc51ra8OBWnQQRRxvZE5I+6jsUL9O3+p4/sey0HqZpfeu9UEYQ0bezo8HYxgINQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
	b=AINvYkmZ4nsJlbzT7b0z9o07bC3kIKKZ8LcoSKVFi58Ko3jwcaNq9ve4CCTLofM/QqKW
	 u08CyTu8y3L8YvarPrm02z6r00K2QmHjFo5dVF6SL5CWmWN6nxTdMSTq00SSs6UZpov3e
	 a2hdNQJaWkXoyb1IXFQVJkJmjVOJ7Y/xUp4xQudqgqByc980vXH3pxHR/Po7KZrO1hpl4
	 TeA01Jch+D6PR7SS7f4oS/FmD05AHAYha1lDFroQ4xHwj3cbPXuU2VQF6Qw4gnyRIHc62
	 lvAf5RiJ99oq5b5m++m5WkmQwOxHV/ahVnikrToOP6VwY7EIma/dSwkwNahG7T/nz9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E1606A32E
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 20:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192E1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBvM9cBg
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5254be2db9so13526766b.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 12:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849322; cv=none;
        d=google.com; s=arc-20260327;
        b=Xg16GhEe75NX3CY6CMseM6LBHlQXkDhu2RZiqUD0bao+0XdwIcal7nIlRzj9t1GaHF
         c7VLtv11vW11wxMpLEPdhdukKrTtdy4PksASpwsh85kkKNFgNLgk+PfGSXihBwLA6f0G
         pZTNGhwKKfhuRYrGu0sQYOm/6u8YyOIeJfOgGNpMZ9lJafG8jzfsUZzQaoT4o/eJNr/p
         2mIvwYEEVQxFP7uvWrHDmyL/qHBqrJgSvr0hvjYgdZ+dDQj+SdyGZy5YeSgUPFpLywpI
         YlUynb+IwIZSGXvM1rccldv1gl31VqNeVrDoT0FYCGwfYAhPAKHGxrpG29L+ux2B5Bis
         NoeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        fh=BQRWLczHe+FbgaMvhVYXMuFIaMCCgkyFKtrrlLi6Ejc=;
        b=FAPO1nZ8REqve4FdoJw3rt6wyfAgPNneSbGfdOzhJqZQi5UPX28BiTSI5vqhy6wLyK
         eMx2HtO23xG8T9VGsXEYioOKRi8n57zY/BwT2bf7yXj4isvQGdrSpusw7fxW7tbVdP/N
         jKTNVSfCrJhF/RTJ8YEWAUH6chDYE8d0TrjiC7CI8BmFhgP985GimB6mF+aOk2ZM/P6D
         bYPn1VNwO2FH0YcIfCn6EdSvdX/ZL4/pjaWBN0tuHO5i3JeLKbKxHpDqejVpjreSR3Iw
         t38rf/OhnigoQrOAu0/XCh0M4axRJUvA6qklvy3+6mN7U1f9X/vClz/Bg8dBx3ps4zbC
         R/5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849322; x=1797454122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=BBvM9cBguhJUlpQXoLBJyJ6xK6i/HGs6eUfVsNmkiB98jVlF/3KFcecWfA+WF+wiv0
         uBnlpjeQZYL7vTA3Qo2R9++WmgeNL3Ikc8gj5TmryI1Wusbq+cWPrD7XElDHU3GgARMa
         kS2zBNeVpp7+iI7QktO2Gxmv++s7GyjQOIuDv88/RO2rk5VfTLbO4DVUzQshFXIqL+bv
         /SErKxuAjuEmmo3pqCppTFYaZkQRSwIvOf/QHpqSCS6ZEA5ZgTpBm/Sq7OukTXhw1f47
         /zxIuduRm83tW8njUdT5uJPqw5uk5BNQqtNmH6gV7uhQnFpQ+xtVsNY51lfTBcYBvpFj
         TtqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849322; x=1797454122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jg6eDpF2oXFCa0HS7C6HuhUVDp0PHsyFde+rSq+SC1g=;
        b=gmg1nLNCD46XNmoTEhvcQAioUm6Nox4JFzNdRNzcJbYRzSQllxIax1oAp7VoJgy9Uw
         14gYPZdMjxkk30oM15cx+bm2gRXjigqHo5zVs+RJezg9nYiBjgl4A0sskVtrwktePlob
         RxYzuUGUB7049BiRb9NfTOmelx9C55uT5uYk6JCYWo0FzoPr5EZcXOll6Jm/EjZ8EKJV
         zrljMXsEkKE2fNK3OfISYYE4gc7EW5lA1noAU2zi206fJnitO9T4ZZMcu4tF6d/O9FdI
         X4PvpIqnpWZcsBgGFmFLl8x9nGvTvhkWyB3SIn1zmIfup7SWkJaIVIq3W8Kfpd39EPAj
         OlYw==
X-Forwarded-Encrypted: i=1; AL+hErH/uVwSmjtyAM3hgpKhyrENvW/SLNZvaTyjFYhbR4AHQg21PqXlSJ+vazgajbZIOX5xz7oETJUVMRIiLQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pzibAAPO5D9TSYUs4pAHQ2jpdEEOheQqp5D1NT0Vytf5FniSO
	IhPCfVM66Mp2Vn+Tve6KG5ljW/ayZ6qs4vVQT4fC5l3VjE5aPlBHWfvGuaBJVbXFRswSBNQ03N3
	sgWHUatyVpYVIGNa2J5g8dic6T3vFiI3B6Oho
X-Gm-Gg: AZFdTZeM8PZayQhjZc+UwWgX3htTHaaNHEtIezKUDvLJXRceRyFBS3CifxEvuhWinc1
	Aa5YF0+3vz4PvYpejpE5+6SeCruiI9l2wKT+jvjZD3qBNNp3/s52qkCrgZhaoJcZgLC4e3Ppqt0
	FAfGkFKblhZ14nxRmGU2Z44GkqMzRW1GLaei6xyOCBWHWFJpPCBityhuz8r4VtfvVel6PNO0xpl
	v1j8bPyOmt732rGJT9bnWQizWmw3N7CcPSbyidDGQqQG27ye2X7llXvl6QGFidodmhNHXALGsgk
	WtBUMtXy/JSaO9H1rubuMQma1E7Z73qhWLpiB0UZ4Q+0ltj4BB5ADpfscSVMMyjGdSG1Xk5vwXt
	VFY6BO8cf2eJ9tFNG8+XZ8gs+Iyyp5sctjsLzlWnkVINdkPo7npuNaq84flZvAx2N61edh8o=
X-Received: by 2002:a17:906:fa97:b0:c51:8bf:9f22 with SMTP id
 a640c23a62f3a-c559ed4e598mr186187666b.2.1796849322175; Wed, 09 Dec 2026
 12:48:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109-ti-tvp514x-v1-1-151cc74f67bd@gmail.com> <179449196091.359704.1222472038664247368.robh@kernel.org>
In-Reply-To: <179449196091.359704.1222472038664247368.robh@kernel.org>
From: Bhargav Joshi <j.bhargav.u@gmail.com>
Date: Thu, 10 Dec 2026 02:18:23 +0530
X-Gm-Features: Aa3M54r8850i4SqA_LHY5-1Rkd9booCu0V0Ws2_KyF6iSQxlxtMc6YpTA-07bgY
Message-ID: <CAOWyW_7J246Oa2HEhRs8b0cNsOGSyo0U=n4y3hFF9GAzhUqmKQ@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: media: i2c: ti,tvp514x: Convert to DT schema
To: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-media@vger.kernel.org, Vaibhav Hiremath <hvaibhav@ti.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

HI,

On Thu, Nov 12, 2026 at 7:29=E2=80=AFPM Rob Herring (Arm) <robh@kernel.org>=
 wrote:
>
>
> On Mon, 09 Nov 2026 01:10:06 +0530, Bhargav Joshi wrote:
> > Convert Texas Instruments TVP514x video decoder from text to DT schema.
> > The legacy text binding marked the port endpoint as required, but
> > in-tree DTS files omit it. Make the endpoint optional.
> >
> > Signed-off-by: Bhargav Joshi <j.bhargav.u@gmail.com>
> > ---
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.txt   | 44 -------------
> >  .../devicetree/bindings/media/i2c/ti,tvp514x.yaml  | 72 ++++++++++++++=
++++++++
> >  2 files changed, 72 insertions(+), 44 deletions(-)
> >
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Gentle ping on this patch, it has received Reviewed-by from Rob, please let=
 me
know if this is good to merge or do i need to resend rebasing onto the late=
st
tree.

Thanks,
bhargav
>
