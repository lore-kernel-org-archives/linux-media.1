Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798738159;
	b=BK5zyODL9oNqnuxjXPw6aOhODtYgKXTnwPSWQdDeZkwpikIyiPstegKJMGZABuKWkTXU
	 p2uv2u7cxAo6fUd8JF5aijFcFivOi7eMj9YiyPqZ/RA9Y7nuAXA5hqjWs6wzU/p/J+Xnx
	 V8VWZO06K5EG/l2AD0lb7ubZqr79snHdY02mLPVe0kDKLuqwm0EjIi/cQfJ0X/xutNWwT
	 aajXN7Jz/2t0yaBMVLwdAJ3JZA4sZmqkVcZ89w94ALQBg4KYNg65w2MufBJS0BkUhiajY
	 Vy5yNLpBLYepgvwk7/GFyALMjTI9defbCXYURNezg9RXu1mPsf9tPTL/zZZx0t75TOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798738159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
	b=ytN9BkwtnpxWW3TvuiAg2hwmPTVv1mss8CqvdIK4u/ii5jWHrkSTRoOch4uNT7M4QxlC
	 ALDqKxFQQGzEloUGQoSN5+iOGiH1W5orpHyPxD5tZfSOK0GcBmAEDCBnhA2ueqXTwK5Fw
	 x7Y4p4kHnrZd/lsyTuBBdprTh/ma9twXnsgQdKdCtED/xw0HofzwS90qB4WZcqeT1l77x
	 K91PPQ5/G+dXklwjeu9exwWtgRvm6ZqY+Fq7+dBw9dwa9ft/tFhzzBiqQRl3n3Y1zxJyl
	 rMgkpIFutPK6WR8Z4DH4lAB5HDo/gJkB4IcSzyjb8SK9pQpsRlhJpMe1260U0LsCbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86AA606A684
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 17:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D86AA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DgfnCTbA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso3436105f8f.3
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 09:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798738157; x=1799342957; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=DgfnCTbAQuflbew1MRtURtE+b529H6y+amhS7pwJtHksUd474zb+Ct0P0uztOP1Pvn
         wfkfwnYD/emESmHANWjE1nChdOE9wnR+feP0ZrPf+wzxXBemzt1rC6IHPtPohAQGRsbS
         x+hNdwlOf4fyM06g7YR5ML5yoeEwVMwa7HiVgbM1N2JY1Lyi8gphOVW24hFawa0gdVk4
         nEXsOk1ePDllX3sWsIc4vM9Ua635fL37odMHLqiXOApSXnAmkLpN+ocYXESfGvERAJEy
         IxY4WIMZ7ulPSN4d80tmm9rBidum86DIye+03JJRS+pvMyuo3n+xrZYs0oOn8S7XLZI9
         lSrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798738157; x=1799342957;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjINkmy3+C5EV/X+6kaOxu4VRj24xRM/kls+yzkW5g4=;
        b=MbNTuD+HXlBMgZvpAsgfRxXOdRFefufeZ21gD4/PnVTATCdeXc03Uy4fREQuDHBZy+
         O3MPgjEL/OJev+fKGExSYCH8q3VRRMTyFvIqqYdv+8iJIsN9mUBmZNZ1yOoZWPwFPnu8
         pCScg3vSRIMEIMJXzGfgMRsljsCdVnsyhXmBuEYvBuKJlmOKgFPYUjYo4cZcBQ9Inwly
         /q1F+sIUXR+HZuSSsRYKJSuTUo3uPkf0gNqtB4FHC19ZsrDjY01SHfzFD/a4C4zUl22W
         Oa2g3VOMIYngUQOXBp3M1M1LI3yBGWyBzfYRM4RXNicazQ+5EfvBeCSqvZjPquxFypMb
         KcrA==
X-Forwarded-Encrypted: i=1; AL+hErGAEAz6ZXarNT41GDvd9Fo8z0wB2OKuDG0zZu9oJMxxm4AZcsXXzyFVrKSPqTMOYl67vy15K4nKvcKbPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnLO2Q/0QvWkU+dM6MWvZ0ZLoF1HtDnaY9J6DwKPKlDPeTH6hq
	Meo3pKP8VjrUXH0c0N3NhMNykInnlIopbr/MLhRA+lmjHu+ePxVTXK4=
X-Gm-Gg: AZFdTZeAv3GOG14ZyB7qrbFpv16tEHStk59r7WDCzFEVuwJge8rf8qG4UZscOHNDPWG
	9xd/LeVKwHpx7kXPeU28+5KLDSW2WEik/KKKh8G1CwLeod6AhC6rZtIyyxS96DppNTCfCb9HJqB
	c68LFbT9mK6QBTkDxQyOrY3lNZtwQRLTWP3nzHIMiaFjsWLzAnNUeNC0TiOzdcQYs6XDogtSCsL
	2iukk6yUwUYukXqMv4igZUoNeizAHxE0Zh49vct+Pmba6dqHrs7Au94P68qMFvYWgJa4bUYI/cZ
	QCF+OqX4WMWZynAS+Ig6Li/GhIMOGKZZbJOzJP8DB4La8mdKcIuNyeIVNlUbRov5/UKfOcW3Zh/
	s4swevDF2kfit2yasF1JEZit7K336nYseHse1b5SuRyB6PPJkn7NHO0vH3u/YDmhkKJRpSZ7W+F
	tdtWR53ihwqiNQ38RzAj0HdsHhbwKx7h/u6swcnB4JU6YkAg+n5XNG27I7pV2ubJeoZlguLPkhb
	d/sbusVJfwXfdh/7ZK2TNHD2IIQhNROBARlOohTegj5SUD0CoK3xcVmgcbR8Wwl0gorZUKOZgHx
	mvpC/vxvvVUeMrxe0OrIEK08BtUVw99fYJjFgv1iOky63YG+BU7zyJE+7CtBdIklI+k3PlLWje4
	2wI1lU4H4neouYqBRcc95EA/PCfxosD8=
X-Received: by 2002:a05:6000:41d1:b0:4ef:d9c8:f7b2 with SMTP id ffacd0b85a97d-4f00e1d673bmr47348881f8f.49.1798738157230;
        Thu, 31 Dec 2026 09:29:17 -0800 (PST)
Received: from smtpclient.apple ([151.57.14.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm60620856f8f.33.2026.12.31.09.29.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 09:29:15 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] media: rkvdec: Do not keep the clocks enabled from
 probe
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
Date: Thu, 31 Dec 2026 18:29:03 +0100
Cc: Jiaxing Hu <gahing@gahingwoo.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Diederik de Haas <diederik@cknow-tech.com>,
 Jonas Karlman <jonas@kwiboo.se>,
 linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <44C8C556-DFFA-49A1-AA8A-903E732E157E@gmail.com>
References: <20261030-rkvdec-runtime-pm-clocks-v2-1-8ff510a231de@iav.lv>
 <179606297701.348956.13811482124364500509.b4-ty@collabora.com>
 <20261230041724.3140293-1-gahing@gahingwoo.com>
 <20261230-062009-re-ef6aebf6@iav.lv>
 <2AA04ED1-75C6-4187-B18A-AB8F6245384C@gmail.com>
To: Igor Velkov <iav@iav.lv>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Sorry, wrong thread.


> Il giorno 31 dic 2026, alle ore 18:00, Francesco Saverio Pavone =
<pavone.lawyer@gmail.com> ha scritto:
>=20
> You're right, I missed that path. If the committed state has =
scrambling or FRL, the reconnect already does the modeset, so my hunk =
isn't needed for the case I described.
> The only gap I still see is a mode that runs on TMDS at 340 MHz or =
less, without scrambling. drm_connector_hdmi_sync_scdc() returns early =
there. If the new sink supports FRL and its max TMDS clock is below that =
rate, the next commit with the same mode switches the config to FRL =
without a modeset. This is again from reading the code, and I don't know =
of a display like that, so it probably belongs with your theoretical =
cases.
> I can test the next version on my ROCK 5B+ with an LG C1.
>=20
> Happy new year!
>=20
> Sav
>=20
>> Il giorno 30 dic 2026, alle ore 05:26, Igor Velkov <iav@iav.lv> ha =
scritto:
>>=20
>> On Wed, Dec 30, 2026 at 17:17 +1300, Jiaxing Hu wrote:
>>> The patch itself is fine, but it uncovers a missing clock: vdec_mmu =
in
>>> rk3576.dtsi also needs ACLK_RKVDEC_ROOT_BAK.
>>=20
>> Thanks for tracking this down. Please send the DTS and binding =
change, and
>> mark the DTS part for stable too.
>>=20
>>> Since this is marked for stable,
>>> could you hold it until that is in, or keep the clocks on from probe =
for
>>> the RK3576?
>>=20
>> Holding it is fine with me: it should not reach a release or stable =
before
>> the DTS change.
>>=20
>> Igor
>=20

