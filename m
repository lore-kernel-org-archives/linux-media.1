Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501262;
	b=oBBVzl05AkxSZ/1vcLui0h85bEAGFanWjDkm1aIlml+R3RGwNG5RVbpY5YEmNLW/oLZl
	 7NPaRZ5ZhbNgxhQcn5ZcWGMDyV3e91D8TtWh0GbK2xaK5sI+U3yekGCmUlbaRyuXxzL+2
	 Y6WX+sGRiyuxbB5ZlQ9qje+a3XOGKvGamN4duHipdhiLmJRuR5iCvDoGSr6HRhfkB3If/
	 Zxjv5SAsS3ZYmtGqckq1tKl2h1KdigcoKQFMc8f4hDp3N59C6PSyUeDhOzAt9WMCh6Fb8
	 KXtBqnBmRhYkBdXNzRMUYOZcrW4oy0J1n8Vgm6K07sV/836bMAWKWqsTqKj/sAUzKvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
	b=yE+D6pb1oiYxIRmq69MJTbHyM12DDKA1Kjk334s8LyZp677eyWbEflK9zjPd21GhA77O
	 84NSEP1Ml1jm8wLRd0HuLcG4n9BrHw1emEGbQMNQww1hgpEkiWZyqn9HfeUvntR5AI5zF
	 fn/ogQpAYo86IUtvBNbHTx/pIyQxFE4uOukIyNw5qx02XKIQL4cjZMWk6MPMAfUSyvTra
	 4WU6LMMhHo6nqoCeF8JqItP8C/Z0NoxMKtfxFdheyEdq4fou3sA+VpM+h0aAjwdH+HnjL
	 Y8R5Fc4N8mn9wII7SMjdLCXLBz/34e0/aEy/CvRyYspPkTvi4GjWAuhxWGhj4tbD4Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cI3289I7;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6276606A338
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6276606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cI3289I7
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so5302585e9.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 01:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501260; x=1798106060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
        b=cI3289I7MLdKHKxHorpHxTENb+NrpvowuS6bcJdRT8oFl/0nucTQYWl5rcg1k+wfmM
         5+ZJBUIx7udLWaVxa7VVhmD5VHkoTnRMcfE/JOqUESLbViM8kT6Gyu/NxzHAuKD9mw2k
         vHG47nF0bWvuoyi2LqsUD5PZqjPTe5VSd/Wz5YndNSapRedN+H6+EIjjsXLAgc06z2s6
         TupDqv7JG6C2JKsf45k0frV9Ish1Yw62J8Z5oKQsPKiR8rb6G6bj63Zv1izYvX8NzlDt
         BL5digx5NemFxrzcJg3NzBPwjyZa6dsWRMPYbXCKVIVz0O5uqqGs2tkwkW5ly1wXBgPc
         Szbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501260; x=1798106060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzZw1U++nPwRpK/4Sq/wofIDiwx+Pj7jO6yspZ5Izfw=;
        b=VOdcjNVHuqXm49s47ytSM9+olkfzT0SMN9F7ejySx/w7RdxB/logXETeMkZdy3Ns+C
         bh7YxCT7gogtltpgn80LYh+JPAQZv/QopIaws9VUYS5ctleYoKF+HwFYJl2GRY9ysP0b
         b+1faBu2+CXw0TThAX0LdQXVI8Q0gznWvdZ4IskiytEP9sUOObuIEzAvPXyhv4RSCbWc
         CXIPa9egHQNos1cusvqNwvs5+gr6NJXK9iFSlJ53N68nF+L0wGIuqtnGbcCYNA8iJUZx
         OnF/g+4IG5yuYAvYrKmA4cwqxnmlt7tu2eBVilxHigLpW0Jk7TDeZXG6e0QWRCG1yJfX
         SkEw==
X-Forwarded-Encrypted: i=1; AL+hErHjbAagCZfWh05Y4sv+kG8A3kezkeaRMCFoBad6fH9mgNfqmLRbRiRujXTE0VJmHe2n95flmPnZNhA8IQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFwgJYyNPDqoEAivdOSv1Gq28GrBiJK9IfJBVopRLtMK+8U/qzW
	t2IvRyLe7xLY+Qj6IsOCr52hdjEqPBCT1Vs5V6xn8fYorWLrATbQDLBZ
X-Gm-Gg: AZFdTZcTvGm1Zu3OlHBDOim0JGn219EEYTh8P5GzKB9Hb4ON7fC8DfkS0Jw68i7mKtp
	TLu/brjR1abwaNoJG7k12+tMJrdakOf3uIxeek1xZiyO0Ti5reJIrHp9PcQ2zdzzJDPw00J12vh
	Qc1bC+QbM/ZQNefUtQqWks2dCn6bsJdu3SV6NIgyAi+uqYwSPysJVwhEz6/Uo9kh3reDplVVaUF
	wbMJOXhQc0uYLzh+vNdUa+bAUbtkdzIEtIbBVJBCe3Zs0ZjWlMqgQtiGnry68dSCaeojl5DPgB6
	fbRCZ9JM1GmvytHkkAJVgJqWHXFHTUJ+KtF6Fwy8HRDmtBRUN/1Cbyzl/FrAn/3DZ4OY7AaNGSj
	ZZzlYxC3M0H2QB1HGj3PDsSCHioxyxmFVd3ikE9wzLsrugx/EOgmssNmH7Pw4rPTerGWS9zib0d
	GCcXXONYASl8pueLxvmArX1UR65cLlXNZfGpZPvRn19FphoOcT4vlSFq0gOdAOtUoF+zfif64Gr
	qCfMFoJjySDOu7+n0T1iKyIwSOUYBoAcBiv6fsW5qQaZ2gi+yodo/8kQZz77b1dt/zXvl2TKkvl
	NCf9uQ2L1ctwGQdKTIcomqrbCehTKYoOnXUTtkq6MGT2IaQlsj+WvMh3tJSL6Go=
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr15653015e9.29.1797501260350;
        Thu, 17 Dec 2026 01:54:20 -0800 (PST)
Received: from foxbook (bfj161.neoplus.adsl.tpnet.pl. [83.28.47.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm13873066f8f.29.2026.12.17.01.54.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 01:54:20 -0800 (PST)
Date: Thu, 17 Dec 2026 10:54:29 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: hi@yasunobu.dev
Cc: Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans de Goede
 <hansg@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Mathias
 Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Batch StreamCam unlinks on ASUS
 ASM2142
Message-ID: <20261217105429.0507d8b1.michal.pecio@gmail.com>
In-Reply-To: <179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
References: <20261119-streamcam-batched-unlink-v1-1-076bc02866c1@yasunobu.dev>
	<CANiDSCsdaokL_2u_74b3ADT+U8TXskK53+k+hVA8D+PtttYEZQ@mail.gmail.com>
	<20261119141956.2f320b1e.michal.pecio@gmail.com>
	<8OGwIX2InBIZLL0RsWH226msVLPVT_WeZX97FkNQlcT6-tIFRIfbaRk3oz3T6HL94zMzJN8SPqRaL7tlQdpunveTxdM32YD1sNjzena0cO4=@proton.me>
	<20261122235325.3526f7bb.michal.pecio@gmail.com>
	<179743844206.7.17114872811555218692.1866939845@yasunobu.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 16:27:02 +0000, hi@yasunobu.dev wrote:
> > Maybe it depends on burst size?  
> 
> Yes, I saw stalls when a TD ended in a data TRB longer than one burst.
> My StreamCam on the ASM2142 uses 3 KiB bursts on alt 7.
> Splitting a 6 KiB TD as 4 + 2 KiB worked, but 2 + 4 KiB stalled.

Thanks, that's useful to know. On my camera, forcing TRB split at 16K
boundaries (instead of 64K) worked so far, but I don't have such alts.

> Splitting off the last burst fixed the stall on next-20261215.
> Event Data TRBs worked too.

Would you mind posting the patches you tested? Maybe it's time to fix
this, now that we can reproduce the bug on two different cameras and
a variety of host controllers (IIRC several of mine were affected).

> Batching URB unlinks as you suggested also avoided the hang on stop.

I thought that this isn't happening on v7.3 anymore, even without any
uvcvideo patching?

Regards,
Michal
