Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796802508;
	b=NftZnrBZChS2gLBXP/vo39UT84cEt58VSyYpSj0zDDGJYBeRCVk5AFYOZfL8xNv8DFcm
	 /IbdifR2rxHrSej6cvJx/kaCeTQa8vMStRJXSumRUvdlNtQofB/0LaGW/C4UU2BwLiG9p
	 MnStmT+M4mrAl7Dhaa85+3R+JIpcvBQR7jDCuXNIHqLOiikvCA2LKqhmKsxSdBzDP3X+Y
	 KG+zZ8mPUF1Q0AWr8EJ+nsxAjZ7FELeGALis3jYSEVVs6KCJx6cmXrQyhR5YnexPjK9Rl
	 RwxJgkItan8nByqUvSxxYjM4/JX2fBdGHm6NonOo2ezglcSZAawbsSKEeEbEF/7q2UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bPSoP6/SC9Z2tiKrsrukN2GJIxtjqGf4zbFk8XtcBlk=;
	b=mu5Qm/0CJU/7ixlcd+ILZtz/Y+YcpPmhEkUv3eSS9+eiIV5knMtWY1ndCf42+8/2P3LR
	 JjP0kYnyFRomwuFwGlyP6mO6GSss8rYuCsPHJ2JGcgoCn1DmcFnrEgl1IJwo5G6BsTL7e
	 PqSfgwgjnKNoiw/FAxlijlgOJ4ONB3JHULYH92u1l279MZ28/+fCN/PdiBaGP9eLc2vF4
	 FefRhqk3Q9iMyXcgB8OJDDY5di9TdIJmDxjBRtSEAAjdHYJtkkBzy6S/9OlZPC64/gOjg
	 PvldTDzAKgaTQJwg0YfNPEmSYn3B9FEh0JZ6oATZD5w+qs5aVTy6pKBkEpaU6wXQXIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGGEddGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42D6606A31D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 07:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGGEddGy
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so294713f8f.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 23:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796802506; cv=none;
        d=google.com; s=arc-20260327;
        b=HHSEotcdYIRAXt92uooFrUkCBRCMGCZERS1TWH989UV3NgIOSwiCsqxXldErUpjzXt
         Vub1kNda2JDVDXtInogjFd++3/ZAzaIODPmsZjhFLWfB11OP6fem/4+nTIh4BQl0ekd/
         eujfAsJtAbZyg56jtnqauFxCM3P7vC9eZBPu4S4m96aHEjCJzkIIlWp4OGa9zDabGks9
         C8bm6LG9LLdyuwaabR039Yc81p0MhA6n7Ta5uquJ6ARD8/94xKL6qle4UJavJAesmewl
         c54F62srRqTO8eMpz+wW5KSghWQxqCnk+Zh0U+D7TUWwraYxBjnSlo78XDxRgUCLEPfZ
         fXlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bPSoP6/SC9Z2tiKrsrukN2GJIxtjqGf4zbFk8XtcBlk=;
        fh=l/w/4nC1sJWBv5NHcKKuoRVkd39EmZdLYroazfVx2Sw=;
        b=jUNFLOXJ6JJzr+NvoPl5nI+rXsQn3Dr4un9yosX5cRsyqar1BzYJoFbjCwuqgGIQ7w
         f+o/LtAMUmfPQOLjoc4fzP+zJ/3i7KGzd7lP+ayUYwRJuW1AcFCAbcTgSXQFVnZFRnU8
         +s1Oujpks5ZVMR+7f/zW2PV8Q7QO7QG29I6fAQw26+iWsql2gbOaFZFe0KJQIFFGAeGu
         Xo/tCbtcs1udAx3LmEO0Z4ro+AjG4oTSBCsbd0fMPMyaYa94rR74M9ON/t8CZkiZWflJ
         hBXElxuQHGsQ6umZvXd8Ny2u33lk6xsUf53ps/XmT8BESlYGSnu2KetOrRFwA4j8HREe
         yWIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802506; x=1797407306; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPSoP6/SC9Z2tiKrsrukN2GJIxtjqGf4zbFk8XtcBlk=;
        b=YGGEddGy648KtGHlIJIFg7iOsIwCFxvg+++yPk1CObx946GH/2wmy4zfsgIvUBLxE6
         CuH6VMGNinM1RMAgaqf2MgT04Z7VAyppwfBwxcA15q7/k1m4Tub8yYNn+rO06B6Wscej
         1SaSXRQEQlpwqwnvHyxZuJ7ntVJvf7+98tyQ29QmYRtVNsMQrh+PEGev9PODjF1tcMfY
         QuO2Hii7e+IYjoldvGGPJ2ojD4D+R06edWBC+n9MHvo1Q5DdrrSkhfybfgOmIo+yvAoT
         F3kIp/zSBMDqJ6wBhP3UdgAvOJNUTjpkl/O4GwqQmZbBBLJ2pF0kBuPrxcUANreB63IW
         2ywQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802506; x=1797407306;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bPSoP6/SC9Z2tiKrsrukN2GJIxtjqGf4zbFk8XtcBlk=;
        b=k//ZGBc15FnQLIY+FdIQjLjpakOmodLS/XguIPQ4Yok+zNguuXSWjrCBGvRB4tryrZ
         thbQss1N3Z66+QsQsAqRTk1IxXTHQ1BgKehClEtFfPE3AMHLw54ovnIWhQXlkeC/x8FB
         uZWU2BWVB1GZcWxYtwe+gLgOzj4xGtuKAU+hqQ9BjYSHM8mZF2nlB1fse5XXXX3jvMlj
         QNoHgyrXbyFTMcudbRWYD9kVhxRYMUz775l8yoStEx+hsvdt26VdEFHZ8GCOcRhztxRh
         odLqMBVjJoDgW23MohdTrE/wgkE+y3zVmZi3sLPIjocHrAc3SFRn+jpFcjraMG8keDv5
         chfw==
X-Forwarded-Encrypted: i=1; AL+hErEC9PJ0geB5NZbVk6n7dpjvoJXjufpoxSFcAdfAHT7ZM3KnT1uA9oslWqqw/In7LLQDO2rEeoYtARcPpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+k10RNxVwl8YLtb9sssO0rAvUlGohMFmldQVXd2kajD5Dj5k1W
	kjPUZqFoVZ1+UoFYoB4DLjnA/MpqL/2Sw9xPNMljfy/eQNBdT2H98WqizVYWciY3paPZ5ShSDpq
	72L27y/BRmE9rZe4dXCEynTcc7hwNIHiuZDoh
X-Gm-Gg: AZFdTZdydDEJvRDPl078ZsKehrsVBnOiQ5tzGZ7DH1pfuk6u/U7/INjTEBQpxds2YWA
	+kcTiMLI1ovvFEcxeRZELHRIOVJrP4nA2UnF+9+CbH6T+xiZ/ywLXDqrWc9DomXfJTu+1IrbnET
	8jzYFvE5yUKOKXuTwHmT4MHfqWAfaSb/fBdooRFvJqvm7wWuxj4SmAbuYeBYF8Idm0F77qGht6h
	uN+ZO7buXgqDd7BRbMM07LfJ01TLPM24x7mAa39+LG+TFGnbA7RxW8X7PN7kZ9Yc1Z2KHDxBCUF
	/MeV1dm+Fk1PoGVurHzFRValcIqPZpZtI30NOKfwpPnRCNxfdJmX9Uw975s40gS/cBsyUwWdFdM
	fmQc9zqUcgoMxyYjaQiGsVuHm3+FAFssb/GzKOOa+uxnsG+U05mehWOd2RTI=
X-Received: by 2002:a05:600c:4595:b0:4bb:f682:5ca9 with SMTP id
 5b1f17b1804b1-4bc0ed30ceamr32477745e9.26.1796802505848; Tue, 08 Dec 2026
 23:48:25 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-wave5-fw-values-v1-0-95e26d68152b@gmail.com> <0707c758f6f8850f6e3ede79e08b8740328334b6.camel@collabora.com>
In-Reply-To: <0707c758f6f8850f6e3ede79e08b8740328334b6.camel@collabora.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Wed, 9 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54q38W56v70JvkRintLpDArSGGY09jBi5drE9HBnsGhVKdu5Ky2G7mGGU6I
Message-ID: <CAHPEe=EgWeCkerEowv-Ba7NdcKbityk0vnVS-tf_kqy1jB6ieg@mail.gmail.com>
Subject: Re: [PATCH 0/3] media: chips-media: wave5: Check three values from
 the firmware
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Nas Chung <nas.chung@chipsnmedia.com>, Jackson Lee <jackson.lee@chipsnmedia.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nicolas,

Thanks for looking at these.

On Tue, Dec 8, 2026 at 10:53 PM Nicolas Dufresne wrote:
> What was your objective with these patch? Did you define the firmware as
> untrusted? We usually assume firmware are trusted to avoid over
> complicating everything, and fortify the evident spot and places where
> testing showed that some version of the firmware miss-behave.

The goal was hardening, and we did not treat the firmware as untrusted.
Patches 1 and 2 are range checks like the one 79aef69bb090 added for
dec_output_info, but without its WARN_ON(). Patch 3 is different. The
decoder already checks its frame buffer count, but only after
wave5_prepare_fb() has used it.

> How much testing of your changes have you done?

I tested them only in a userspace harness under AddressSanitizer and
with a W=1 build. Nothing was tested on hardware.

Would you prefer a v2 with only patch 3, or one with WARN_ON() in
patches 1 and 2?

Thanks,
Maoyi
