Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225221;
	b=T+EO7BoVoprmdU6jcyz09CPS/i/omIOyI2JaFA0G79/JFdQLSpamcZ63P2GRCkD+qB6H
	 GfqfBRCuM4uXRXMF9hqw2whvmmTNyEeny+2OVq/jVuK+8n/I+mAGVs/hJxMnVjxek3RNb
	 6pZ9kQtLOK1fEk3/Ce/cKLiFJG/gF5CwiOGLqpLfInT7DXRkSNuZgf6pv7xvkAbVrVSoS
	 XAuH44dJESu7Uu5RD3kyfMlLOGAH2xv7BugawpnETZhpm6VPvN7uOsmmNGbMNMhcZ339v
	 kIibQ69nrqw31ZOaB1xxW7ZdS0cbM0zpfsS6BcJvT/HeTID+KKL+HIFQF/NV3v1ECAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
	b=CSFiU+vIV0P+E7uehqrIEqZ3yIeDyreMHpItu5Tz+HvZDAvf9q9fijja/lLciCq80+JS
	 e0kalOGouU+ibQ4VVplf+hQ9Mli3nj5qvzsav1/E92eoB3uwWCQNn9jxAe3HY+Lwnu7Dr
	 OcVBc6C39vCJ5+sNl8ERB91ktm7zg0R2UuePUJS7EZGyi1TEFe2kxH9H9Xn6UJvK1qOEG
	 Iso3U6+AIlS3hZtpf6CnYO/6VsToWfqiPnj4CjwFujGAIEyqx7DcD0CtklTy2KGxVuqMl
	 09pvf3Dl8d1EFNhI5nLsaWYsil29p50NGk5zgViRMvnPfAo5JsDbhcBXp3z7bk7qldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EB9606A325
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EB9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a358881793so7069761f8f.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=CZY057FwNYL887xdHmjNo7/m/1Xq1NkUgJYfO+YvhSGLsoo/LXgtZiyHkFzLOZ22z/
         2JG1xQgtH1x9i3ctJGkWj/dCx2zA+1PljrvaJ1rJOoJMGh5Fvl0wayqN2qFBkqCUTqnD
         SHrrVXAEBlcO0cyDB41LVtNE7NwMKpfmh2dO05tEU9jv81yNl7DJdiBaRs3yWQTNNr6d
         78K8XF6gEDIgJAZ6lNJMJEzWlw7W1TsWz8VNbBNOUDPx7DaO2QjMVewZWd5cqK24VhTJ
         PffrvnrtSBwuYGsx86aZXEkUd5YvO+nebNjzXnNTD/rb0M8Onc4PuY/wACxpqgeiEkSy
         BtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=I0CM6nLY9BXDRejjMMcksYUehdd2gPj0ii17U3rTpK58fGI2kvkL0e1Mmm3yfjneAn
         PvBN94HXdSnpR8AMMxMUu2q+v5QXA4bCYdAozMNQ4vh3uNlgSTBPvRvb1aqU/GGbRV6h
         SN3jaLZiaQbho2GxOJ9d7fwILT7sRymv1OaOFS6aDdAiv+cxbs+Nel1VCCknmvZbChdL
         lBM9P+iII8007H1wqu8nrziNf+2vn8OMyQ6My3fiY1/XNbLYRr86iToDNZUPUOpRPNoR
         +b5gdcaEGqiOu9mn1BQapRJHlcLVEyyk+gfsmgMlIxcJnYaMfujDk6X8/lKdP7aVizck
         ubbg==
X-Forwarded-Encrypted: i=1; AL+hErHvevw/YFlIo6sMcpluKj1pob77XDZlF6n5JadWhqmSU0MHAMzTs6i4QkdTycK50sRtqPSS5sqITsUKjw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/kCzjJA1TkQRUysYsXjSijJ3s9r5uF5Oa1oXABQ8HDfxDRKta
	RKOxY4q3RdLnrizQUp5r0qXtTC2CfhlYVVyms9YOoZvLxNAD7goVp9Rf
X-Gm-Gg: AZFdTZeknIvIYhlL/weUw5o+vFlJa12yaIHMAsiyvtyHsNfa16qiqdrs3G9g47TFyuu
	Mi5TS8/77Kwm09U9cJ4Pbu+CcJu7QfqaxKzvwl0xMT12QNqFPYFZlf7j8dEjzXanWebCJWTZ86X
	kF3EUAc0tc7Rnq9JoT/faQFN4GkXPTVi+nNPygrNYQa679aSKxqTKvGtrcRwfK/wZkaVpI/Gfc2
	2eymzTRWKFxvq+Bimdq5ab/p3LGRc7D8was8WGkp4YfkgqgQYL12zsle/JsmsrmYU0VIjRW0N7j
	irT7MNVt03tH0VFOhqkXWnYP9Ir2Xf6YrL86DcFhDdFiqcZeIDzZUM0xdBBXqLqs2fQLibUphlx
	AiS968tk1iFxv2+vBdYjqrmc34mhNDpwLGBGX9MmARJGAjQ4mpqcICZ9GZj0vA+Q3Ebv7xyHcGB
	NoLNXvbzU3NzjwE4gGf2FusqpEs8WE/ckqvpYOAKsKv4DzkU4j7Ye0aS/FvxT77tCV8NJiB1jVi
	0M8wqdTOarreQ42REhPoarUvB6sIdVyae2V2JWcy1nyPir1KmKH6qqIXuxruOcct/dkk7MShrRu
	9JPWqoKdxvdVu/NwrH3UvbtUo5GN3eKhGogZ8a1ji6LP4cxu26pWw3J6RO0GGL47rZPZBL2gibE
	LfMvKO0/9alkThLOQKrb98Zzw5QecQ1q9OqNw6bgA0YnABmtTDNG+KmxQqPixntwGFG+04V6oeP
	l6CzE2bocVTo4gZJ0wtwWNSlrVQWdJGyNuOoLUiGLn9WqXi6uM87bSZDGHtytR9hCy5WYTqLZRX
	M/tlT3kEXsUBhhh82V1ydnjmQXyHKTFrWmEm7j1fZ+GGhH0fCUno3a33V0Pgx8A
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To:
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References:
 <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20




