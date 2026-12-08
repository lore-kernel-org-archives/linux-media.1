Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750350;
	b=csWOGFjsQ8R6ZQaqffQAHSLLGQk3n3+w7jUC0VKSQy+6AN7SKd2gH/xrdAPDFksJRkHo
	 uktgOrLIiRlA/QaTs3LVduzkOd0lWVS4Wb92hfed+U69rp8pJltna/kKcxCFKFsibFqWn
	 illDkT0IJVfXRO+u2hxnbY4R8FkJ4OSr3VTIbHfthDswX/lnROKWvhHzlNyfUjjEuspu2
	 oEbHC7d7nF5dsgS2UvN9qaWLMiYme8Vi8rxqGKnLQBfDDkfuHhQPO7/ROwJUJL87mu37G
	 TtdTxhphuP7r1g3mHNwkVUBqj7WnMXD66Vxfp4efhM3VA1Wv2pzSGFFtvNo6+XX8b+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
	b=lo8Yb9ERNAHvQ2mggwFyxlAMffLdeorvKoqfLJ/TUhK++UjT7fjWmptJ3yFaoFM2Q6pK
	 +V14w4CfXiHq7pU2sgFKr/mc6YcRxWP6rWLexsDHjcwMsPCvSxTVAp4ODCU1GQdnXprC4
	 utF00h4vdzyAB2hdJMVsSFWufh8jm39R2Tl3NRGbacT4Y0811/e6zYG8bRgufFJpxHPlj
	 yGAoWvdBFgwa6O33Kw71jHpv/SwaG4MIhntcfUzcITktufB3Qf9FvA6QWlCHhKKx1Q4tX
	 1DkA3MFNB2gmRigFZXEiEGidtSEodwo8a2FjpcNjh4YDrWBQuJEZ81lqnqQpF4KLtAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=queAbXgS;
	arc=none smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE9A606A32D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 17:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=queAbXgS
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67990a45e02so46850d50.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 09:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750349; x=1797355149; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
        b=queAbXgSW6tkEEt8yT0H9R91sot/z7iJqVhD5F7y80y/Em09xLZnzAJ4ozVWLgFF1B
         9FbhmT+RadSTq/eTX370/a8jr2In1fx1adCD3mjj5LNQVBuSTLhYh3x29k2KlyGKwRm3
         FZcdrTJrkG90aAz15oH8n6+qbwoUf96L9mX8k0sjcmJ6uI+PgGk67kCdAhVcBqww5SK8
         EN5mRr48mjULnd1ueaGAcGGePqgKh2lDPd+s6lgxBYBWNJ2yyDz7IbzEHET1brXjWC8b
         gGxLm82ZDtyEJ/4RVdP+jmBoFNpBsqBzK4H3QSYXjy3Wmtry9gw0lqWq3Mk1PglUFOC5
         L6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750349; x=1797355149;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcNK9hcAKY/A/q0efYMDf4xl0peq7MyeHgCze2C04bc=;
        b=c/U5GUYUzNIP0U9ogsDItLVqnXIEqk1f0YApVsEPLoIPVPZPfAzfePAWlBobfpm9Gc
         KeHPOqHqSxZN4hMe/4fyikkK5ajYCY/F405kBmHqQp2NU6B2WNPakMHOH9AH/gXjLBxK
         Yo4lQPJ9FzR3fZGzKNMF/RGeiPL4jXYTRNJBV/hcFTNxaTH30x6FwwY7O+mduqJZZ/iP
         p2tsQmKOO93S5pG644c0NDW5HCrgeAh/IW+APVdmg7lobFJ3RLWtY3LFA+Q8bSFJlMWT
         Epz+zRlTdiIl8J9MOqIBtRZbIUEt3T0C9gDmyBmRdP26hihP+JqV63bmHfHGPYT0GJjr
         a/Ug==
X-Gm-Message-State: AB4q+uEdtremRNBTgZOymyKEShD+Mb6SOH/khwO6kbe1QTg7hU00Sg31
	4PCY3S1KjddbCSKgxOpt8dZBLC/a0TfKPQ6siGCdH22QWu1aUj73MORwRKyZ5m//
X-Gm-Gg: AZFdTZfho3W0r3cwzoOzI58Z6B/YeTBdQCJWKhDMQ04ADAIahyDQ9AjL5tsahkDOCJJ
	aYn+W2hLfVB1vn9iJMUR3oU7WIeWMqlhl3jMb02EQtmSdfUUVvoNlGD9RcNyPkBqzDggzfSF2Hv
	UP8mjWQC2APO6bwCJWtOZ84LhuKP5eATeNn58vJn0UMib3i/1wzk5uk4CFGZmhHbQBtrf69nxpl
	HKLWFkcsR3iN1RtnmInkJvL2aO63JJJ7LnkVZGVCy/YAUSY/x5mGuQpfTo0g9FdUk1sYVWrPPzF
	LVJ4fhs9zhYpE81DV3EeBdXmH33EB6KX0MInws8ZP1yel5EaEm2PZ6//10OH5S8Z97UWPA1npWc
	3i4VzsFJKbQzLEbYShb6yOTfQd90uAaUWCVI6m0RlTmORz0ELDp1VSP3Q8ZL+CvG7n2XYjz0CoW
	lUBLZpRr7+Vc96jeslQpYPMVInnRGxnbflzr1xq3Msd9UNQaDZ5TtMN59EjrVGNV0kXgapQn2yP
	zKxApSKBVyGstsAwchr4zeyrM84uyZzhDVaXDnlUYMptI3kZNlMaftiZkLDa7r68pq89xFIkqYe
	hDtj4efmqGlFtj/8jACrRiXlvBCQLh94sPJvtmGJYcRVFjz4S8qdMLVoGPDpJo6m63en/w0=
X-Received: by 2002:a05:690e:4788:20b0:677:dae6:51d4 with SMTP id 956f58d0204a3-67f7248be6dmr4888475d50.106.1796750348671;
        Tue, 08 Dec 2026 09:19:08 -0800 (PST)
Received: from localhost ([2601:7c0:c37c:5b10::b82a])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm67068d50.8.2026.12.08.09.19.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:19:08 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:18:39 -0600
Message-Id: <DNFITXUDZFNS.19CDKETJOJFFU@gmail.com>
From: "Ethan Tidmore" <ethantidmore06@gmail.com>
To: "Egor Rzhanitsyn" <valtrec2@gmail.com>, "Sakari Ailus"
 <sakari.ailus@linux.intel.com>, "Mauro Carvalho Chehab"
 <mchehab@kernel.org>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
Cc: <linux-media@vger.kernel.org>, <linux-staging@lists.linux.dev>
Subject: Re: [PATCH] staging: media: ipu3: remove unnecessary blank line
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261207181301.308355-1-valtrec2@gmail.com>
In-Reply-To: <20261207181301.308355-1-valtrec2@gmail.com>

On Mon Dec 7, 2026 at 12:13 PM CST, Egor Rzhanitsyn wrote:
> Remove an unnecessary blank line before a closing brace in
> ipu3-v4l2.c to fix a checkpatch.pl check.
>
> Signed-off-by: Egor Rzhanitsyn <valtrec2@gmail.com>
> ---

LGTM.

Reviewed-by: Ethan Tidmore <ethantidmore06@gmail.com>

Thanks,
ET
