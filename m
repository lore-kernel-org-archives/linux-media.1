Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943352;
	b=x5u0o+M0/TG5YXnfPIpE2PVAhzteW4vwlnvaipVXc1FENS4Q5Od69EXEwW5ottlo5Mrv
	 GypZRhX8ZLfmgEIKTLBXUvD05jjC8qDEPJe7+5tpYJI3I0x/kUTSgLcyfUhKq1dtkiePo
	 Vyydtp5ty6Pf7E3JYJ+m9FQIMv71EBIR+qQBfVJ/C0jYXPsNHrRBCjbRaQSWXtYmn28jv
	 EQcOOcMBkRhM/vBjFoVhXozgCvyjSWf833AgtgYhrzwW+v1zsKc1eVnwlLoAmKpY9vEXU
	 P3b12p9lFX+i9XrPdwaCSX+lv+S3MiDNlo9SzB4jCH1b9yzo1rhjYz2B7fscVh90j/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
	b=M91BsHS+J5r2WU2mKppvsMIV/NIafI+RUpuWePlTNZnjjHTG+2KvM28AVr68KFFQZe0K
	 q6BP/R3y3RDsIicEiUGK+xv2Fck9GgZUB6nT+QJirblpm6JIFeiQgS/PzNWVcgQmWX2th
	 it4ViNiWFH1fCEbcBzslTzdos/FM88/5ueCjOf8/KXlRMLSMi1NHABMvUHVS7j7mPbY8O
	 +/jXs66ECtqqNcLg6q31Cl91PfjGIF88+H4cC0IJxsHQc68hhOZzB7VrXfUIS7k4CPqqI
	 MxsRCta8IoJf2LGvHe+Ot7+qqY3mvKfU7uI7uvQQZRDgcBAoUKbzzjITsvPXsE9dC7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCEC606A327
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 09:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TWGjHOjk
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-930c0f9c1b1so1009225085a.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 01:09:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943349; cv=none;
        d=google.com; s=arc-20260327;
        b=cijjQYt8W42wbmpkvGsEVT33cwRV/7rX5cazofE0dzEXRsM9oor+J7Wfyp7cSg1HXn
         owSbcgOibYxCiNaDixK4C8EEeUo12mZKjgeGQPedkOE/J1L0bw4seDqcNSWLYBzIc2Kd
         F3dYgAZ/RNcGfwfuPvvHdW+jF1833AcNs+epqaK9WdvVv0JWCJ4Sylz3hNPuzAjtwCNC
         ZMqI6GsTavLJJl2ckP9UbzKdLeMeZSGl5l/Rk4bscAeeT7obcnBbr5jObVYmj9jcByEa
         yYaU7YPkBmnW86TNNU5MfQc/3PtDU0qc3DKhUZ08cqT5K5woDD+KIRI2PKlsbgAqV6Ij
         k/lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        fh=ivF2LtQZnZh2vmjnwZ0nNR6hSJbYm/GU1I//XtO+d3k=;
        b=nIe1x458BIQvrMocYfPcX1IeKt1/RJd5J7fsizvY/BVOkEf0Qpi+9cm133Yt1wqHJ1
         oEOWOfw8Tg9QwhncwItDqhhfWqVjNWW+F+4VdlUCuGaVmOt+u2fyj6XKKHQn/n9LxUEa
         E73Wx/SE2bdzwuYBJYswicDvtc/gfS0ljTw+1wi+21ivl7Nb+9e/tO8wh/kX+wPntYqb
         y+/duOl20WFRfy4hg4xwf23y/9cWkbntE+k1eGCnjLeGt9AYgWimTuA7tBTYjP8Pfuqy
         gbszcfPgnccxQs5ZZzEWSAS7pOX4Vqmg2A04KhsBmLayjXDApbd6Ski/dQEoYBQ/gVgB
         Te9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795943349; x=1796548149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=TWGjHOjkCyh8i1LC9v2HrvjXDrVe8PeuAUXDz58x9noe2aBv7IssmWCGYT9rV4eMDw
         tynZD8QR3vYRGJACr64LfbBn0YHCQfJQ2ErprG0QxbifAs/zho8w49s5P1ewmUKSblB5
         23KmD1XtFnA9mndzmFBcN7855CEMpgOfu87xcouIUeQ/ceCt4irzFCdHXTHCbXbH/xNu
         dwFnBnqrMTEQQnLp/kAElZb3z6YeWahNo3b3xg/+YSx7N4G5WjnfdgVKewhr5oZhkK8Z
         ZXq8LKUcuNtAX/eJ7RFUz/70Eq7v7M0fKnvy6QJxl1k9dRnOXBdyRIMFSMLz5SHKvqmY
         FbkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943349; x=1796548149;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnDTrockLKqNzEDmdBZfACImqZFEcFoKc7MkH2iGm+o=;
        b=Q1zENnU6VXeaFCeFUnRZWRcwgoC4+jWHUozcHttq9tWQvojoq2k+TPZqQjLXmpjVNo
         DyJ4wyh0v46fkV/MEEF9vD7lq8K8sQ0DvKc91wtrL4b71b9Fr3MiC0JuoFo+nIREZwac
         81Ly9WsqgensnlgQSlcKJa55y/MoUG55KvMqPfyavQMlot8WKobCZpCo06cXuaNDe8Ae
         mwowMiVIJYhspXVLOqA3CszAAUNz8tBQniwGzytweQ1XA9x7kmeA1SbztbYVuAjXCGJJ
         tR5o+lXG+IKac28H2TLGqSHbNFRA/SkkACMkyfHJQKmpmm/7W241ulUxo9PyI3SynNIU
         67Uw==
X-Forwarded-Encrypted: i=1; AL+hErFhH10cIPMCjoNexQhD2ou0PXo3WMYvfUrbPzmZ+t5XpgllFYrQ0/jGPFCvaicJjwsmX2e2LTqHc9G7vw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GiGmD/VOi2OkuC95v874H6Uf/UWVHd6i9J9n9dNCKlncoMGPx
	i+C1m1uynz6tQb8xz0tBXot7ifBoVtjBaCuHZwNDKBRavZ31dYrkerDZdDaQA7PWb8nxC49Vthg
	I3ArKpDZVsWZp9U9Wx2dByjefvQ7yWzym7oA+lQI3qA==
X-Gm-Gg: AZFdTZeUu2sRqc7W61sS2/MOZdPDByUjF6BNhy/9K/4mGFTcHWTIdr91R7FKnoz4VhG
	dnyzNtuAjjzVOoIpZJXjDMhQd6QmZUzgP0P+8q09FZYtv+aGw9tDSwqtAukupAkC5AMjbdFCF6J
	/5z+Zg0bC5HvwrrIM2Hhkcp7FRoE6+VbstfmAly1DtdgOz4axwIggiyT+aLzJcXFP+J4kiDkZo8
	VTavwaJcT33bowJpc/J9gdPFZYvJYgJflMTmsA/q8xwCXs896sWSvfRgMvBMRW/Hi/fAFPg/ygO
	RUicCuib8DYi3PanXDuTPSzH2tALgH+4BzHgsUaik0RDK/Ad5t9gp4V9iMu9YYtlJqyhvjsa4Ma
	jM9/TMZMaq2IoVm+LkCkPRETj9tlsEpcR7NPFiVI8XlIVuQoPYFCVNBL67GTph8q6fLSPGcXdse
	PFRVyhLdB+pL/jBnP+pQM=
X-Received: by 2002:a05:620a:2856:b0:949:873d:3dbf with SMTP id
 af79cd13be357-949bab58cebmr5607247885a.59.1795943349594; Sun, 29 Nov 2026
 01:09:09 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-3-3ab40aa17157@tomeuvizoso.net> <20261026-encouraging-musical-piculet-debfeb@quoll>
In-Reply-To: <20261026-encouraging-musical-piculet-debfeb@quoll>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 10:08:57 +0100
X-Gm-Features: Aa3M54p088p2E6A7GgcpyVfXAcHpn3uSf2z8DN35tS-j3XUAwdabl24tI07yYyU
Message-ID: <CAPsqS2Rapsi407Eop8D+SqujFvc=8H1207r_B5=0G8skdMFs8A@mail.gmail.com>
Subject: Re: [PATCH v3 03/16] dt-bindings: remoteproc: k3-dsp: Allow
 referencing the timers' power domains
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 8:51=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On Fri, Oct 23, 2026 at 08:39:28AM +0200, Tomeu Vizoso wrote:
> > A firmware may drive the core's timers, which need their power domains
> > held; the remoteproc driver does not hold them, so let the DSP node
> > reference them for a driver that attaches to the running core to hold.
> >
> > Assisted-by: LLM
> > Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> >
> > ---
> >
> > v3:
> > - Initial version
> > ---
> >  .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 17 +++++++++=
++++++++
> >  1 file changed, 17 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rpr=
oc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > index d6319c8e96f8..80eaef0a19b8 100644
> > --- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > +++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
> > @@ -76,6 +76,23 @@ properties:
> >  # Optional properties:
> >  # --------------------
> >
> > +  power-domains:
> > +    description: |
> > +      Power domains of the SoC timers the running firmware ticks on an=
d
> > +      times its work out with. The firmware programs these timers itse=
lf
> > +      and makes no power request for them, and the timers' own nodes a=
re
> > +      reserved for it, so nothing else requests their power; a client
> > +      driver of the firmware holds them on while it drives the process=
or.
> > +      The processor's own power is managed through ti,sci-dev-id, not =
here.
> > +    items:
> > +      - description: power domain of the first timer
>
> first timer
>
> > +      - description: power domain of the second timer
>
> second timer
>
> No need to say that power domain is a power domain.
>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks, but I decided to have the firmware request the timers via
TI-SCI, so this patch isn't needed and I will be dropping it from v4.

Regards,

Tomeu
