Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062004;
	b=W2IYIPnBSrs2eqXVYQpcpEkFvMxfD2IwAAEYFmyQ3ehMekjTwVCgz1bHCNXDnnvMqVyG
	 2TP7DJuCZzZPvm+8g6cdFVxs52atp0WdcMDZveMaXl0RM0Cv1MDI2DLHB3Wsrzt9xZmlP
	 lp8SDzonkyOz/20MmwAl/FGvDfktjrrFxQqY+6iM+FcZBoh8bA3EjMj7rrIbIWIan2vGX
	 MH4aMQ6/AztmVBau4fln5NR5miZgXA1fIa8i8UWcGtzdbKXDIJkPbTD5bOQDVor36yUmD
	 w7a6CXY/gHlsupMSx/ZZrMjY84r9JnJhxzIsqlz083fxAxkE+V1VE4o8uXaNS/963IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
	b=UVAd8EjauDarDEuw66+gBXLHlZC9hcqOUEYnq3HpvlOM0T6NlVj1dSpluyFiFYTBcBnX
	 UDsI5E3R1FbAUw4rOLYJXPHq8cM2GYh31BWryYPHjuj/kHqnc2RnbXWve1lZFGqSxhm1U
	 aBAGkXlYeUfD+DhDjNIEX8RCOXbjadawXYfADz5UJPyOmMdHc8eidtqaqio1f4wk44aTx
	 cboq0z7AYKIncovAyIj+55VFlya/HpAtBhAO8Rh/eWZFrFgt9ixQxogeI1qfiBLU8av7C
	 JZcH4TX9VlOJdw+tnS2Y4a6MPTtcKm8AgD4Q0Be3mxienBFfvNGcWCDLfTBmMw6QF0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9B5606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94962d80d34so607537085a.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062002; cv=none;
        d=google.com; s=arc-20260327;
        b=mkapfxOvwELmW+lvhjInbssI0L8cjJ9PIRpEhCemccXLXrAusLks5RF/FsoiIWKd6O
         yjTZYMtlTFvJRrc0pof36+CrnQ4nOxP54TJBLW2cNihk4b00JoptV0tNfmT3Bt3kAyxy
         bjySGB8NqNou9/UOCNqenyHZ6zZQU/azrQcVeE9US3dpD8JS3ktXi4XOmx/0+OQsW2Pp
         23Ma+5TTqj8SuoYfxpvYJZ3RFuEhF1eXVGdl+pSAleJzYY1mWnEadNfvlE7uyU1vDqo8
         zB/h/4we30hhfzMwT5WsSeiHQ1fdYVSLllZ8BSquetWk7bk+7S/XDSzhpCi3wF5eYuS9
         +cfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        fh=F/uOkvgUN1QoBpLJJK9e+EQWrPksGafqmCKkT13RwIU=;
        b=Q/UeHiMOW2m2MkS4j5GV+FwvOf9TkSuKF0HLIpcES0f66nBndFC9E5/CYvgvSnJVYA
         IduZo+4EOd5rISWjuDq1K2bVKDW6k1HJWQiq5mn0+ntoH3tKnOnEcn4nLu/qM/GErBfs
         GhRIO7OwGNAfHzjgmllNyAbSxBciKnQLGOPtVMtJanOQy8awShjEUUFaz6mPiWyvibwc
         Y5SI60P6mJiHlukQQi8sTg7+oQzYw9yb3AVEM2w7gdhbSSjDLhLMJbCPYjagbpr9G7I9
         3MdfjEdhDQ3h/bNYo1Ern3HTrDlvA1tP/o95dz/0+yLvHC1MiS95XpOiFI6cmm+CgGWv
         RSzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796062002; x=1796666802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=lBWbXU+5YwVI7cbn1pmaPwxBdXZ0H5dDTqIRc0STAYP18Pqy941d7hVjJz3gwSkm9U
         K1bz4B/uUFjcj5Jf0wvW3ZfyZv5fardJxvw15iirIyCkP0TgqxGIVzmJNM0GI6HiWzvf
         52pzx6hO9YbbZL8c1OG+YwBhk0DwPbjYNV84+6TwTH3+/Ygl6mLTKabABatWDugdGyyU
         9Re9XYVHes4qmfm9DAwDQni4CZBlmAWhVSCy6vicVgIO+GgVsKn7X3G6Rvv/BcfAb7QF
         DB1L2eEQZ7FynuqVoqOZCicriszd6519TqskLl07w+eP7NABBkBX9mVBBM6sLVt8MZ9g
         VMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062002; x=1796666802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=DS2tfG2lTZdEiRhkGfK/UVNk2kI7+0x25b1C4QaaTxIqqQx2QL2pDP4QwZDL1EmdGG
         yGEFr/Z/3HShE7FTdUDyOfEKsPLNVuQbHJInZ8Bscec1rv0kBbixhtnaO33e8Ntv/nOR
         FRP6QXBdloOe9UL6Jqvv3XDvq69UKjF4BKZph/LegmLZaqJkeHSNqc4eHbzEYzl8W22+
         N6mzubsrlXI0mh3rtRULEwhO5Bs6sfMq0T1VlJGLFb8o9s5PoI+kABQ3S37jeD4QuMUW
         QOCOd2dHo4aBESijwcCn2fASX3ePiIP6nyFLDcx5sACgJ411R8cJa2dPJm0FRqAKsvqi
         /Mwg==
X-Forwarded-Encrypted: i=1; AL+hErHUu6AUJ4FedWRZvDf1QZW14COQ0UdMAfKZGriu4Y2RTUERPmbwOpUtvyH96atnlfIU7qPDIWgG29oSOQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6fNFoGQoHvOzbZMTDzYBGIOoCiork7etGuZR+zV4lk9ixfZ0B
	ABLy70YNsYBd9ky2IspNt+XaEXdMx7p9+BFDKx3AFU4pddnwI8KaikiUI5UnZIfIx5lfAYGymRo
	3Z1bj9Q9Oc4t35zAN0LrYndCBHcqR4NkqT8WCl4wRxA==
X-Gm-Gg: AZFdTZebson6tXbu5vozP7BNFNxvbD5WbYPv3sLmovKb6R8l/v5wHmQaQ/+nCeU99XD
	rVTG67MJxhTdnYURcDZ0RSEnKEL/XFBHjgy/F+QN7S/Ei1jORLZMqYKmfOh7DCm1GOfAgC5btWp
	4US8rQjxkEEhu2/l3pX8EfrwufTTuAboKLU17C5HWtFvXO8l912hOVlkn6XyW4a61lQKB+5zy+V
	bBH00cOEqyNzJOakc2TXkokpGFaZqvBI0n+IcrPG8wf0mYgTU7S26itOb/EUQuk3L4jWQ8vcO8x
	D/MaJPSLfEGQ2tr5FZxDQfYELceUopAJifc+nEgXopkzN3Rf7iVNCBF3lEVAtq2mDIrkOhFtppX
	7pm4ZSrGjDptiDn2KqGBgRslEeAHRvUDpiwI6EogD7m+HZivC1KQ9h4AR1SQR6ntc7097tYd5C3
	BeP8ltp/bnnyIm2n1Qzq0Esw==
X-Received: by 2002:a05:620a:a012:b0:949:e60b:e0ea with SMTP id
 af79cd13be357-949e60be137mr3875570885a.16.1796062002115; Mon, 30 Nov 2026
 10:06:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net> <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
In-Reply-To: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Mon, 30 Nov 2026 19:06:30 +0100
X-Gm-Features: Aa3M54p_ldsE3kQ2GLnW5mVGwpYoX5ScTGRfSB3iXSALF0lxrxcEKkHoWMpbFmk
Message-ID: <CAPsqS2SbdJS7KZ8RNrJMASdHGpbe-=8M6imGjJLoofKszvjeaw@mail.gmail.com>
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com, andersson@kernel.org, 
	krzk@kernel.org, rob.clark@oss.qualcomm.com, jgg@ziepe.ca, 
	lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com, sandheep@qti.qualcomm.com, 
	Bharath Kumar <bkumar@qti.qualcomm.com>, Chenna Kesava Raju <chennak@qti.qualcomm.com>, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	Bharath Kumar <quic_bkumar@quicinc.com>, Chenna Kesava Raju <quic_chennak@quicinc.com>, 
	Ekansh Gupta <ekangupt@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ekansh,

On Mon, Nov 30, 2026 at 10:17=E2=80=AFAM Ekansh Gupta
<ekansh.gupta@oss.qualcomm.com> wrote:
>
> On 06-11-2026 14:41, Tomeu Vizoso wrote:
> > On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualco=
mm.com> wrote:
> >> User space
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> - FastRPC library: https://github.com/qualcomm/fastrpc
> >>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/stagi=
ng)
> >> - QAIC compiler:   https://github.com/qualcomm/QAIC
> >
> > Hi Ekansh,
> >
> > I'm still confused on how userspace gets to execute its compute kernels
> > with this uAPI. Let's say I have a compiler and have compiled a functio=
n
> > that reads some values from a buffer and writes to another buffer. Coul=
d
> > you explain to me how should I use the uAPI so this kernel executes and
> > I get the expected results in the buffers?
> >
> > Regards,
> >
> > Tomeu
>
> The driver doesn't take machine code directly. It carries FastRPC calls
> to a Hexagon process on the DSP.
>
> 1. Open the accel node (find the right one with the DSP-name query).
> 2. Create a DSP process with
> 3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
> containing your function).

Thanks. It looks like 2 got cut off, and I would need some help to
understand 3: who loads the shared object, and through which ioctl?

Do you think you could write something like the below for QDA, with
every ioctl a client issues? That would help me understand how the
pieces fit together.

---- ioctl usage in Thames (proposed driver for TI's C7x DSP)  ---
code   =3D BO_CREATE(EXECUTABLE);
params =3D BO_CREATE();
in     =3D BO_CREATE();
out    =3D BO_CREATE();

BO_BIND(code,   VA_CODE);        /* addresses the client chooses */
BO_BIND(params, VA_PARAMS);
BO_BIND(in,     VA_IN);
BO_BIND(out,    VA_OUT);

mmap and write: machine code      -> code
                { VA_IN, VA_OUT } -> params
                values            -> in

job =3D JOB_CREATE(code, params);

/* the DSP calls VA_CODE(VA_PARAMS); returns without waiting */
JOB_SUBMIT(job, reads =3D in, writes =3D out);

BO_PREP(out);                    /* waits for the job's fence */
read results from out
---- end of pseudocode ---

> 4. Allocate input/output buffers with GEM_CREATE (mmap them via
> GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
> 5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
> module, sc encoding the method and argument counts, and one (GEM handle,
> offset, length) entry per buffer argument. The DSP reads and writes the
> buffers in place, and the call returns when the DSP replies.
>
> So your compiled function runs on the DSP via the module-loading flow
> and the QAIC-generated stubs.
>
> Srini is working on opening up a minimal example that can be built with
> complete open-source tools.

Sounds interesting as well, thanks.

Regards,

Tomeu
