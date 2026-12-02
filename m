Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209801;
	b=kcwsvT864a3K/oM+CendoPxAkvC+JWqpBSeL7C2fzRbE1EnwXK2o0guMq45TOp8qOTLH
	 09xM+kLWSQr0yH5QCvm7M+abL0oVKRV1LAuQKU3ru3AkHXxEAPZiPJPBe1L2nlvpY/aDb
	 NxcsrQkKgKb/+avKN9M1MGVmS6xpd3zHB48sV6dKOOvA2LtH4gXXhnTV7LNiYcqo+/59X
	 QLJj2yaCQ0Re67y190iRIfPjaGBTbwd5YvgsVNhNEQ+IGc/silQb/30QaBSYqHeC2bj98
	 8hY9CFarQzMax4OAXaCexeuNFbuRhiOrBxybEj47bNe71s6fpIaGGJjREvWz3tkHt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
	b=T2X+XFi8GmSYdA3UF9fbuux8I14Ak2dWwKJkiNp1TYDxCq2hW5sx68G31p364lgVeLMe
	 Z3mu9iTvJ/I9Cz4f96wfjL6t9hXZCTelTZ6ZiKdGIquqwq9G6b6+9pEMiie/UvCH5JUiM
	 PlQ2VqyU0nqNc25y3DGKHvk1FsK2lENQ9NfgewWASyEw//qbWYC0m1HqVtj1vqlIfHfgN
	 BAf/b16i1qKue5frymYsBllqU40hGnoBf8JHq1fcmr0mB9h4Et/womvYj0NnA5DkpwmZ/
	 M/xC4qO2jr+yT/V4LH4pLXENLkPyTSyDwYfHDQjWj0uAl0SPNdEYsoG3f4R4fsacHXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2ZCMtSB;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D62B7606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D62B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2ZCMtSB
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2388341a12.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796209799; x=1796814599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
        b=d2ZCMtSBAS3vXZwy6gUadlaoxmLyq+g19BdvspooScSh1IAchYmNuvC38MSgqyUzim
         Il5q/FzER9cC/vcHVHdLT9NJ9nJfekuxCCNU6qq3nd7xfWffAhkNtaHutL9O+KxnvlLW
         ISaC1gdjh6nC9+Plfa6Qf0h7frhW36sl2OdR9/FpZhk2nasucppBBnq850pK4ip7dQSA
         zFoIjvCQ8KdpU/qeyUWyJPePASRYvz2mM1NVH3dYLfNBvV1UjsDZwDoqeDEhuwVESSMp
         hsWK7OUwA6EsyS/Sek/eWtV2WewTTj0opuMoTZ24ZcPHo8xohh6nfu21rFCWlOX3HnYd
         GgNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209799; x=1796814599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLYrHA1uoQUtTJgM3/TYIUg4w9ePXfgLxgWylqwOZWk=;
        b=s9fTAc8shBd7Xo2GTLgTw7AF5StK6sdGm647l98G8G29Pzs9I0ftTyihmv8WfyYgeQ
         A8X5/HCI3PLsK9A7hZv+nERBqzgmDFwWDG1rcPgWTcQxsa6bUXuPw+6P3Nt3R3i2P6TT
         gu69fPMHxGixIFpLBpG+l6D1VYIi7oHwicx6HwVwDVm4WflF/5x7ek8/szV0Ht8pMTr3
         KWK7zj4LLMTHtBe8RD3F3jJG/NlbbksD0VGTY5gTyYoikLp4iXOxxvzRDkrWh/3VaN98
         ZVLQlN7+caf0TU/9RgPCOAUzz40aYnt8Xbncc44Uf0iVjZEPJYBC+OWL3B7tDy+1h5Yr
         bh5Q==
X-Gm-Message-State: APuU4Z8Mijahh8igt1TkckHa0GiOZOosavvaZ1oagbmZUqCGeGp7uk0d
	O8b0YqAmg38WmwxxfPCxXPDRFsDeszGRtvL7sppwNDmxUQIlM4x2TuzKwyDg6pkgbqk=
X-Gm-Gg: AZFdTZf6A8lEsd5N7zHLR74tO4CJa1mHyOZXk+bkNx1gYA8/EzIorwHiqL+d2+5atec
	WctKGgRVsVC1y50oV6sqmvCX2L+YSX8QYEgB3GvguuUOzaaFGoLL/oi/ltoa2e+hCjXOQB9wQwD
	pfdo7GUToVQzb8tzQ2htgp6QGzflR9yfwBCdmodjypokDEP2XB/qgjUCrLBIfbeDzpJUL39N2/d
	Ts/db17q9aAV8o0D4PKa2RB/THCollLqocXRQhz0kxUXFpBfXe5xPEadx75Z/eL0thgTy14jlOo
	66qVWhPoHxKwLx0zPj89XF+KPH3X2/DH8p4468pqIe/0y19pEq4kQxEe0cT63ALQzvgJ5Ww/cHr
	40JCUUyM2ZlLwLsz64vXS0Rw+9Egl0qG7sv1PmmroRbjlEiNNN4VD33tYw9LOVq1p03iG2wuAsY
	Sm92kEXOcyZcrqFp0npvOQwcoaC2FPI5V4jVXQNzHgA8uiNopQHyJZ2kTwfmIKocAW50wXzFTT5
	tMSU3f7bj0vWMU8K7YbnY7Y4FitEYFiX5dkmH1YOaWTn1Zt1+gqz2rKUhxKKa9pxs+6PeYE7WmV
	xwvOhce5tD1L3w+bPlA+10C6zR6sjMvZgNUbCkGm/lvm9q+RDRF6pCVivMiB62yBC6f1orQKq14
	HaAo9vIFg5ecOYGv4S0Cdv7+dwJ0iPyb0IHkDQe7k+fpr+46UgvWlJBMt1Lomnkuas07gf1QS18
	DxFilP37WPeaoDvtpjG+HdzebnDmTbkN9atnvOSmsofAHEHd5uOGPnhp+/PZzArgB7J/Y6ZHeTq
	JHYQK0+HPc=
X-Received: by 2002:a17:906:99c9:b0:c48:a838:c17e with SMTP id a640c23a62f3a-c5131848f19mr3136196366b.14.1796209799112;
        Wed, 02 Dec 2026 03:09:59 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1314920966b.37.2026.12.02.03.09.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:09:58 -0800 (PST)
Message-ID: <58f4675d-7cb0-4517-8837-427c8ac78880@gmail.com>
Date: Wed, 2 Dec 2026 12:09:58 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: dvb-core: avoid dropping device ref on frontend
 open failure
To: Yousef Alhouseen <alhouseenyousef@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, syzbot+40339ea82afa8184ad5d@syzkaller.appspotmail.com
References: <20260628091844.37577-1-alhouseenyousef@gmail.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <20260628091844.37577-1-alhouseenyousef@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 6/28/26 11:18, Yousef Alhouseen wrote:

Hi Yousef,

On Sun, Jun 28, 2026 at 11:18:44AM +0200, Yousef Alhouseen wrote:
> dvb_device_open() takes a device reference before calling the frontend
> open callback and drops that reference itself if the callback fails.
> However, the frontend error path calls dvb_generic_release(), which drops
> the same reference while merely trying to undo the user counters changed
> by dvb_generic_open().

The same double put is behind the older syzbot report "KASAN:
slab-use-after-free Read in dvb_device_open", open since December
2024. With vidtv it can be hit on demand: open the frontend read-write
while another thread keeps sending the opener a caught signal, so that
dvb_frontend_start() returns -EINTR after dvb_generic_open() has
succeeded. On v7.4-rc4 with the syzbot config, the second such failure
frees the frontend's dvb_device while dvb_minors[] still points to it,
and the next open gives exactly the syzbot report. Failing the
kthread_create_info allocation with fail-nth does the same through
-ENOMEM, and a single failure followed by an unbind of vidtv ends in a
use-after-free in dvb_media_device_free(). The syzbot program itself
gets -EINTR on every frontend open, which is why it hits the bug within
seconds. I can post the small test program if that helps.

With this patch on v7.4-rc4 (it still applies, with an offset after
the dvb_frontend_open() split), 200 interrupted opens and repeated
-ENOMEM failures leave the device usable, a second writer still gets
-EBUSY, unbinding vidtv after a failed open is clean, and the syzbot C
and syz reproducers of the older report run cleanly.

Two remarks on the tags. The double put on this path exists only since
a2dd235df435 ("media: dvbdev: drop refcount on error path in
dvb_device_open()"). With 0fc044b2b5e2 alone the dvb_generic_release()
call balanced the reference taken in dvb_device_open(), so I think the
Fixes tag should name a2dd235df435 instead. And the same patch can
close the older report:

  Reported-by: syzbot+1eb177ecc3943b883f0a@syzkaller.appspotmail.com
  Closes: https://syzkaller.appspot.com/bug?extid=1eb177ecc3943b883f0a

Tested-by: Krystian Kaniewski <krystianmkaniewski@gmail.com>

Thanks,
-- 
Krystian Kaniewski
