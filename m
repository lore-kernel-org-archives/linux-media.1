Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221836;
	b=wsiYaHMAvyi3H+OTku4QqSSXpcqOo1HbJWrqYQLBt30NZ85vKjPFCAfVU22DOvcQVlqy
	 Sm+s7xLPiM8doXQDeiW96FMF7JNfIC3ZTp0W5MirZxRXQSQBJSVBzO8y549+EdGFvwtEe
	 3HLORFweZE4yhEanOyflcFhpJI3tPL5MF/Rc2Js1gVscDVYHFx2/2V0KeVmCx4VJpIedX
	 15NKDNHAuDcbRi0KClQmDPz7TWTcIv5VN6kqEIEM2kAiYzBqjVQ/Qh4OWmI8HkB1A3KFs
	 SE260PWBbOHBgRKgdkE5KtJOauSXgFNhfS5HutEXdhObbcDMEuOiALX/e+XppnyXMGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
	b=JVN93yfPw2f5o05Bg9NdgTucJAEP3x66AATO60k1HXr6kLhW4NCIno/8BpAnfS6rJ/qc
	 te8l9IrbT53Cq34UH+v2+z4JwClkZv7+WRG1eg7v5G3G2t2hwzEi5b7khKTHQS2lPqtm0
	 JA6ulB9WQvzce7NGRtuFglLlv4DXy8V6bkc7XUpZW8YqvaTpndDtn7BuJyYHXIJvXK6N2
	 1GCzU7Jv/t9/G5aIZjNz3UAcjR6sAN0icBrV1oszqHREXgdKUOyVMFNK5vx2lfYJao7Mc
	 Pwsu0+hZqoew1ntU5iu6d8J4+YrN5JWtpPLsg2aOlHOz/SMZJ3DT9Cu/6WZ/H5RoJ+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D016606A333
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 14:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D016606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J1fpv+Dn
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so136800207b3.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 06:30:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796221835; cv=none;
        d=google.com; s=arc-20260327;
        b=RAETaX22D6WxflOfjRDAJc8Jae3mgO6taXwknAsAkPUsGAya0SQ77zWIgghNIaSpdr
         kh4FunVWXelwtwzm0p76IcHcOopNqJH/oOjKH7a7JhjiLnWsqpNvSMo1WqXbZVak5CdL
         pt7i+Oi09KQG5LgVgD8Fb5RO++PeQDNeP+HYrJ8UWls7jBtOsR2JbkrkJemh145FPYNU
         /W8OjXLJJe7bPnom5LZEbP7cdfMKf8yytd47Gajtvumq336TaJWlB4I9TQg0gmGVat/v
         VbUU1vxJV/Ez2mMy85K9ZfD0xZB5ZxBGDZ5EiM2phA59mPt7nqsc9nA+8hZyqFAWy3Az
         yRGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        fh=DN0/VnPYookGmsL6kMvHqqaWe5Z5g+fnFqXhRkP7nd4=;
        b=ojzfbIl4H3uPZslBgk5cHU7zxIP1Z2Bbo0FGly6j2MjlFYg3MN1GSFXb9rnJeJcw82
         CI1Ngi6ekq0tglH1AZyNCAWtsxbJfv88DLdTMoUjp2lL6R0NC8vALW9BRXj7hNFHZjoG
         i0EAk9Yq56h6Cc79pbTTwCjkcl4SIfmiw9gPMoEmIhZrd7m/tpuly8petEcm15B6VYWb
         zulDBlwqv59blRRjiYrJXouya5kQuV7R5X1P+3WyW4li0I5J+57CcMvofaezqYth97ss
         vJ6bpMCoWudzGYQbK31GiF+KZF6X53WXqt1VLegg/23E8hMcK5xEYVusEVDrZb59CHOf
         6eqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221835; x=1796826635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=J1fpv+Dnf8p63lqAgQIQz+xk7QaQm24ikQ9laP39tFOMy7wvsx2X1rj72HO7KLbhfA
         HMTNXPq2Dsl8Gva7Aqr42r+X+gl894J2H6ZZA/PjQImyAlxW3H9a5ZIoOYlmUQnVN5GI
         xOjpmbF+DY7+sM94sjpfeoSmnm7p3voAv/9iyYY9bUB9RkLhpHvVQzRtToObx5N+HrDA
         nCxDjSYx9TgeHFlYjOt1jppI1ksAomJng/bylSWs9Uvng4WR++SkH/S5ii4qhmCFRHP5
         aRqDz2X0scmi7bOBlpBRHqxCp5s9PuW0tbY6k10XH6bTBH4DXkeebieK5HkNbRriEvYG
         cVyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221835; x=1796826635;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ik7odVnxbvowzykcSzjhZZf8FoiC/fsvDa76Zkyv9fg=;
        b=eUCrwYlzLmqi/vEtKr5PJmXZRZNp5HItNbaLehhTYYEjXjvtO7rGUu7H8y8UlIv44s
         oupon44JZTu3R1qF1+zzhjZzhTLb6rcadL3S1aQkbylQGBA39Wqig1j6mnuYOP1v07dO
         6cA3po0+Tdqg28Ha3Qvqc4uVTWivRo8lWahkcmaCSTrk0QGVWO0RDuITLhqb+mXK5+wK
         TBfLQxlgrCEuE/5qQJclw48WuZdBBcytI8W7L04RZ7qUmuFp5i2KmnTRHH8N7wVFcdQw
         llyp4+xhsQEq3wXHRuZbimTMzWUOHJkV6r86uKAiqiYBv+5Wm5E4i/ciw6+xVHOKJLkZ
         ZVWw==
X-Forwarded-Encrypted: i=1; AL+hErGmpPJUEVLyU7uvuufPBotHGayirrtSKB/WZqRrS14VG9NS5oaL6FsNx3oMrsPzbPVfrnuJNFcEaUaYaQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/BCfCqJp/+4EjDoMCuTkjX9+7q1irsVzJXMLcIFdr8Y13obj4w
	cyRfOhBdMNdWI3hYQziewTZPvBd3PeQ/hYH9RQvf1C5czYNqF9B4H4zQZp1o3hgvoW7tFPmub7r
	3iz7VcvCNkh0gjMGAHiCuLGEERWb2sjs=
X-Gm-Gg: AZFdTZc+Oa6kKGR+aLwA/b0b05fK42s84ZvxSdz8O4X2iiFiB50qpDpHjLwaH1ijeA9
	zevRdh8BqJ1DpH9LmannbozTzoi0cxcVXKQxSdPNHDOOUR6AY+F5rGt8e9NuhVHVOIyJdQTW3UF
	3BpXqc85VFmka9cfYy9XRo0J2BX60r93KgWBccz7mMgzhP0JEFeRL01J6ImDEjpVgYAWObOPxDW
	GSoIJeIAxl5/Ng0DfRX/i6z53Rm8zTKAeccQNu18TdfdEJ7Wc4XCnHVItEzAgCPX6vvgr1sj08T
	wG8h1SG2qkcFZj5IQwtzLnKPW4Z70DmvEqL337FfiOCZzBi851CTgOpcnBRnLrJw+R4f021cXhR
	Wymun0Eu7z3DqOCjNcPMhaWEb3E7h6IVG81Iczh4=
X-Received: by 2002:a05:690c:f16:b0:8b0:a01e:2ce2 with SMTP id
 00721157ae682-8b518ec3105mr168389917b3.15.1796221835276; Wed, 02 Dec 2026
 06:30:35 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net> <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-8-003b1e3365bf@tomeuvizoso.net>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Wed, 2 Dec 2026 23:30:23 +0900
X-Gm-Features: Aa3M54q4BeEZvjWvSPE9yEbjNHP0kNFQ_mcRgxaAYV9r1pD-6MABm-BzD4Iqhc0
Message-ID: <CAKbEznuB_nMQPvFM3surM8+0gaJGYypW6BNrmfqWc--piG9Kug@mail.gmail.com>
Subject: Re: [PATCH v4 08/14] accel/thames: Add IOCTLs for job creation and submission
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, Randolph Sapp <rs@ti.com>, 
	Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Tero Kristo <kristo@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jani Nikula <jani.nikula@linux.intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	Markus Elfring <Markus.Elfring@web.de>, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-remoteproc@vger.kernel.org, 
	linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Tomeu,

On Sun, Nov 29, 2026 at 8:37=E2=80=AFPM Tomeu Vizoso <tomeu@tomeuvizoso.net=
> wrote:

> +/**
> + * struct drm_thames_job_submit - Arguments passed to DRM_IOCTL_THAMES_J=
OB_SUBMIT
> + *
> + * A submission is an ordered array of Jobs, so a sequence of Dispatches=
 is
> + * one call.  The Jobs a client submits run in the order it submits them=
,
> + * across calls, and a Job submitted again while an earlier submission o=
f
> + * it is in flight runs after that one.  Jobs of different clients have =
no
> + * order between them.

IIUC, as all jobs of a client run in submission order, even across
calls, its independent jobs can't run concurrently on the two C7x cores
of the J722S: each one still waits for the job submitted before it. Is
this intended?

I sent a patch for rocket that runs such jobs in parallel. It takes the
dependencies from the BOs each job reads and writes, and runs the
independent branches of models such as inception on different cores:

    https://lore.kernel.org/dri-devel/20261202100555.3122236-1-gye976@gmail=
.com/

If it isn't intended, how about giving each job a list of syncs to wait
on (like panthor's queue submit), and ordering the jobs by those
dependencies instead of by submission order?

--=20
Thanks,
Gyeyoung
