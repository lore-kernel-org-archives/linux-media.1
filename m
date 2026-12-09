Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783106;
	b=i7SmafdWClz7/cK6XAhqgzto7iUKQiZeLUj4lmvEtUAQgWfg0rNPbFEmnPfEisG4gtEG
	 +u3rUWJotSkViJ78nsW0FxwDWKImmqTAaQXavzWEEO+yqeU5E/ubc+6SgDWApsDM/OgWe
	 iTqmAsvbPABajeID9psBZ++9BbDcatyC/wqhcYDi6T61mEu4s5MAUTkxVWXFS1ADAf+lN
	 pnD9qD7KZmtO9djxqISYnrjctOiuha0fpCIs4TInZuKwLHmsMfJadbfIowD4KAfz0h25Q
	 8av7uukboDdqtUF5CxOdBG7YF4nK3bynPGfvc03Vx0+MLulgaUqZv0X2xZ9lpQrHMlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
	b=WBQ8cy2RAhyXblAV+P1Cl9SLdYQN8CddFYhDABSNUbFjNYt8z/wacrRjv/QTU0IvuZg7
	 aqdKV4cI0xxLKJZryCrfRjO7i9bfiXswwgyYzcc4B/8ZgWEsPIezbQOfK5/vSXrpm8bNW
	 A3N5vc0aSi5k0memt0197z4JyWeFKvRppEiib357lc6c2L4EputsC6oTZ/kuC8iZ7FGQM
	 vVu/NbYFXB0o5IWLXwiJmFUJgA4axDMc45GHXSkdTPuX8CQnE7P4D7Q4Vcjisua1Qcwnd
	 KaqwxPTXS8Fh6fA3ndnZkjAjnV/jnydn8nw50IeXOLF5JgpF4cEPFQo677YibcGzmuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DshjhumI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8978606A32F
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 02:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8978606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DshjhumI
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c527383d51eso75225066b.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 18:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783104; cv=none;
        d=google.com; s=arc-20260327;
        b=IaxyEgeBmPFR1SNgHGyZoRK8bhSNRu4oY25BuxzZr+cu75QbPBQSnshes4mIW+Waoa
         7HHtpmJAGleEo96zda3ROlHRuhszUHoA542dDMwbfmwhg5e8bRQPjh2R4zAlXnnJVlsj
         UDIaiAnFi3WQtT3S8fX5EgU9o9OK9kFqIq2NfNtAsmUCkd0a5nlcqSIYUkFUXHA8ixOF
         gMRmdKnONhTW8EVsvDVz0cdD1Okk7y6P8b/TTsenxlmRmQTwhK0iumWKniawKzAFrFiY
         6uOG3lAv9YatiKUiIokvBz2pTfS1J6deUU6tI5IcF7Cg0NT6H1yIVhAfLpVCDsPugtMM
         3zmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        fh=v4tHkUk5dUDkj9Jeq8MXj5kpoTBslQGIdmPNEo8Tk60=;
        b=grj1Hk/oHEOO+nICGJR+p990g4tykNn+BGBCmHJLToTN1a5FiRdn7owsCjYrxjwLc3
         Un7KB/Xfd3YTBF2Nb7Vo2RCyUtcfGTv03nIq0kqHRBKglP+tSGlLipHJsabOpU2lyYT+
         7kykOElYg0Iqc5aGFlSvquYPUQuEAQVPAViHUb5PLq6WOC2ZXjoCtEZd87/kpEp5/41p
         sDGJQ3M3xtrN2wiPG37frCBWzyvbw07CWCxGuWwjf4IJJFa0vt1dT+X2lKOQwwG0oJlq
         J3meT9ePdzmJaUV0UjR1HjHYoZ3atvonRmL0eZS/IB3OmSKyrRfK0vL5cb6sKr/8EAkM
         v6Ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783104; x=1797387904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        b=DshjhumIP+fIy7gomKsIgLgwB3Cwj3PNnxN3/doyRwBnDw7Cu6dXuCqc5v2YGdXUAX
         aU7CfTOUe0L/l3YUuM3/PIp20ZBG2ZKJzfZwSEjnkSPahubC37j/MeRQBH4Q48Ch17vM
         j4QuMq0fHh7q9dy1YH7FXfWTx1GUyl/46ouOXtiu1zbrLIuBFjomW1D4FdCfvgfZo/l/
         kRbnWBbtdjMa9pxyXEHXJQYitBAJwq/BWG24IqHce7v0S+OwhFQ6QpVpEBjpFFd0cnoz
         EebNQHEE+YYzkNXp7v3x6M/0K3OfGxVmCDa3+nc9GZtbtuk2HBhihlWgJj7llL2u7LW9
         I11g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783104; x=1797387904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJEc/yxoklrXO5rMLEeKpSgeBHEU7HormvICYGA25zE=;
        b=JcYAHH9QoKC1O2aP3paKiG2rFIh38jYzygrDhcur43+lqUf8SF1wm/CvUFOk2lLxxr
         qJxApkt/EgqRl5y8c4Bt2po3nLTTDFjkQQjwoLINbIZX6FEoFqW1myncqqirjHkDxOOS
         AOYtxrMaT4MmC2UgRj+ikSw39Vw++NZXNpnvCWynAlyxQiL6dCFJwYD1KqDUf7MKHxBm
         5Z0VTbuwBHnnYGBFMLXW1jErbJ4Lxl7L/F/SqisRRJJRA020DHYG+qxklxmMd45v/oaK
         eRnd0k4jPE917nSwwWagyIxTczA90inqAdseJUJR9ToaDrqAF6bkLfCS7RNw8Bk6ckST
         +ckA==
X-Forwarded-Encrypted: i=1; AL+hErF4ZW4z7OceiJgUfzwjU3LJjeYFdSCUmnVTECJiYGM4hFpb7Gdq22HRnPYGygtsAEc6kQxPohdSMkNYRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8g0gJt9vp5qIAjAugKTHENQuiewG/ccl4nYcYYSYplBITvt3Ke
	ikfr7BDvGvVvGcBM2XGT+apgmUvC+EU0LiF7mkvKdgy1zfhs1upXns9hqBTuVVGbN2wZAhqQbaG
	Iczla0EJYfApV1W92syPq96ZFY7BzdA==
X-Gm-Gg: AZFdTZfVzcYu6AbgiGDyHZhFUGXbFMDFrB+c5b0KhGDwkfhLC8I6sq6KnIqFkYfYUro
	lfV1xmkizKSBtKfsHv7r2/TUyPwAN03GgG36BTl3ieyk6afVOLBHlLFFdqOKuYmnMR7C8W2iLE1
	0HmvF+yHzdUSQOhhx4/Gz5vLlN508uspoEcXO8TATGdcYfRELqYGj/N0TEvlAj/YVtjXHXe49jl
	iqOt1GJjgZqWhow1u/QSlG9Bzk3cG+xwdRt5BWkfCw7wOPKQRtFmhsyFfpS4PizXqnQHXWhZbcq
	cYbQ7NOgTc2VwrMn0YTTqc2jty1ymzIWaC2ApJSRc8Sui/jRZL0RmdsBSOhpQU4BgZuayQQ1z87
	oZytepG3zSSz11FCK/CqoAiLBACWQx3E0MAo7gOaD49scQn5O3RAV5NIxUYbC8XlaUA==
X-Received: by 2002:a17:906:52cc:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c55961372fcmr74522066b.21.1796783103865; Tue, 08 Dec 2026
 18:25:03 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125194951.19072-1-matthew.laux@gmail.com>
 <20261125194951.19072-2-matthew.laux@gmail.com> <axgbqPIT46OmZJ6u@mdjait-mobl>
In-Reply-To: <axgbqPIT46OmZJ6u@mdjait-mobl>
From: Matthew Laux <matthew.laux@gmail.com>
Date: Tue, 8 Dec 2026 20:24:52 -0600
X-Gm-Features: Aa3M54qAfTV4htXxGtBj9JioQMvYOM0Ls4ox4lVYaGebA8-1yFIwq76X2NG85Lk
Message-ID: <CANkyri_iifGdwPVex-xt9eBBugCe-3OeGz3wM1n7zE2aPHfMbw@mail.gmail.com>
Subject: Re: [PATCH v8 01/12] media: tw9900: Disable regulator on runtime
 resume failure
To: Mehdi Djait <mehdi.djait@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Mehdi Djait <mehdi.djait@bootlin.com>, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, 
	Paul Kocialkowski <paul.kocialkowski@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mehdi,

On Tue, Dec 8, 2026 at 9:06=E2=80=AFAM Mehdi Djait <mehdi.djait@linux.intel=
.com> wrote:
> Hello Matthew,
> <snip>
> Could you please add a patch to convert this function and others to use
> the guard(mutex)() from <linux/cleanup.h> (this driver has some rather
> ugly locking patterns)

Yes, will do.

> Could you please verify if this sleep is really needed.
>
> I clearly remember needing this when upstreaming this driver but it
> would be really nice if you confirm it (it may be specific to the hw I
> was using at that time)

In my initial testing while bringing up my bridge driver, I determined that
some delay is needed, but it might not be the full 300 ms. I'll experiment =
and
see if we can reliably set it lower.

I appreciate the review!

> --
> Kind Regards
> Mehdi Djait

Thanks,
Matthew
