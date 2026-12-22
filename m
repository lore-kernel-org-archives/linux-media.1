Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968966;
	b=mwvHMkHUdWPXl3S5XvRlO7c8eoXJhvhyT7sc1nlFhXt22GVrnGy9Vt0Rs3ozYnIyRyrW
	 GUMY9eiETG9MMythzDDaJ2IfaWvzf8V21RD0G52ggvkJu8A9pgKSKFUR/hASHSAx06p+P
	 5FWgBz3xVu9E3BLppWOpY60ljCXZxUnoIQKBt0gIQwqRMsGtCqeWxa1fdsriueE8pdoBC
	 3vJ8bf7SP/gkZxeNY63yIQ48m2zhxtRvBc/97deVh+R+S1uyOS83asZk/FpEIlOsJUq7R
	 CaqGZyvF2g4KzTKqatKJulnWigf9noLRaLv84qZ4AJ6/ivDLDXvyYFYFH3Y7sG8JZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
	b=gjIxa/0qB46Old46ACzy1wIlUK9a1NxuKRdJqoK4COBleTvBPRMwV++erUKVKiKVGSDA
	 s2BU8KX0rY0FDhuxmDvSPwdP6gW2+qa3AFsfCgKScFcqCrH58Y3BfKvaoWy3DI1F6BihB
	 pMkbsXvXfD9gFWmNbusmFDOn+mhAZkn4Y41y1YnxYfZk3ohOQgcCMEhLqTQp29tggmRPq
	 yEu9pPXqb0fKwAZ9RMbyXw7c0u07Dy3tyQnXugqbjh/vnO1e4R1ounc7tdZ87L6yD3irl
	 zZ0NbGzGMtKEg6RkVuX/v3aDSHqbrHi2DNnCF09DNBWoNzPIuHzWcK0JNAIRwDiAkWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QVM7OI5V;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7DF606A333
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 19:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7DF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=QVM7OI5V
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c521de65d01so177774266b.1
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 11:49:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797968964; x=1798573764; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
        b=QVM7OI5VxXp17ZqsTS/Vp6t64EP+I2JkZKIMOMPEdhCtpR3XO08TV7VlWnZx0TpXVg
         TyRW4ZwwTZ08SQhJ3RPPrwor6h3sZxY4CmdOVqkMdQw+95SPjv+2/WLKEitt6lL2vtnw
         4iEmEFMOVYFeWPSAdtSloJbDDOZAqzFAp5XQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797968964; x=1798573764;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IUlsoe0zSWiopiKhN2vK436arqMVl+QFpD2EN189PsQ=;
        b=XYItyHh/oawA5YvFLGQT7/T2D6kFQ0EpRSo5zyvqyXepE437vvONrg7K+7zLYVpxEy
         luDlPQ096kU7Y1mLlIrHrsyGRHaPzSXoiAlxeT2OniUaduQGUy/uApOrl07Ng4GYGDdt
         7kj4bxgabJwJgXeWiS8KZaBoVz1NdoDdzGcaytko7Lxm7frhWdOIaKm4ZQNEt+H+l8+a
         3zWNcvrRafbAmoc0nnQhIHyRPOjKPTiEEFfktgh1FOhbURZU4l4TELvr7MQp1DHBbFjV
         rVEUNnE2ZXU10wpQ8m+8I68QOmggNGeChhy2eo2n13R/YWxqH11h8kzXQuupu1+1Nqek
         vNiQ==
X-Forwarded-Encrypted: i=1; AL+hErFGkilNeAzjU0FHZAGgYywjG62cMwMPrA9uHfB/m8lJXJQe2uJ5h/di6Q1rZxja26gP+LmDaT4NXqdCrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFfrwLL1QPHjDE8WsJi3NTFStlS7uwpQ3DyJdbFM1cPhsBh5RzA
	dcJx5OmOm8+bVxlyKecXWD1/APOpaLrXTIBDMcystYt5njiUsV5HGepNvRAR7TcJgQmxJgyn/Y2
	DSlPwQJo=
X-Gm-Gg: AZFdTZfWX4UxXTi5gpL9aDRqfl+bL0PD14VN2voEeyetY2C2NDuX7PniNUSjhdcDGCg
	voxbE4K5Nfxz+89Vaqc4eP4QPZs/bmZr2Vvz1vPwhxmkDmEExg5efAZj6uYWN4CmAKBT31ROsVk
	Jta82/ffyYacb1/8sh/8qIhTbDPePMtvhilFicnCbIM8hed97PlLNoiTPETZOzXv/cv6o3yaORV
	ghLUZIFcY6ouyqq9cgCg/ZgAayOnDSHS1mgFXEc7CTj0ISqYVqXkHz/bKhPDJUb98XrO44A1JZZ
	XWxjlA+gkFf5w15FdUMdWbt1sDnSPoOFRItXEZ2eOiwSn6hWZp/+wq66FOYq9hlVwGePJlf1bXN
	USYhMoPVxIAXdGblcpzeSLm7m5C54KR+GAEhIeoc07y/Dm2fls7JTd3C5Yns6OrwpTBqQ0l7cpt
	C5rvVQTr8qsTDaChQaiV9+rn7sECYcyhDD3q6BbzBDosaO7UB56+Ij6QjlTJedmQOUsroru4rsm
	fgD/BOeyum+5HdRDkio3sYMAyqBNsKSEOk5A4ZWd1a5ES15Q1pGURBbBOUW9edY2lVNsICYj3Oc
	Cjh1Yhz+OheMNIKUfZeoFbRmV4JG+svT6M6Fv0M9y+ax9ZC9IdXRujqcUlu3KXSf85LGnpM3tcO
	OBIOBQAYP5Vxsqd7Dz+4Iflxx
X-Received: by 2002:a17:907:c21:b0:c55:4202:ade0 with SMTP id a640c23a62f3a-c59ea804db0mr239871666b.8.1797968963906;
        Tue, 22 Dec 2026 11:49:23 -0800 (PST)
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com. [209.85.208.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ebeasm265557766b.78.2026.12.22.11.49.23
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 11:49:23 -0800 (PST)
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1318631a12.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 11:49:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAhCgjamXyCEADwxtgjx4HT3Z3bMgU297cSTA6Vo8tqCXKZhjS35PvvNX02JqUMoHJmD/RL0LPkIBULQ==@vger.kernel.org
X-Received: by 2002:a05:6402:2b96:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6d300d11787mr1716188a12.40.1797968963055; Tue, 22 Dec 2026
 11:49:23 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219165855.4e4afaee@foz.lan>
In-Reply-To: <20261219165855.4e4afaee@foz.lan>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 11:49:06 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
X-Gm-Features: Aa3M54olevTZDuNjsbDOiccvnBjX56b15sNYpxbVCZm9lrGq2K2Q7UUR21DfVWY
Message-ID: <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
Subject: Re: [GIT PULL for v7.5] media updates
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Linux Media Mailing List <linux-media@vger.kernel.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 19 Dec 2026 at 07:59, Mauro Carvalho Chehab
<mchehab+huawei@kernel.org> wrote:
>
> Hermes Wu (17):
>       media: uapi: it6625: remove the driver-specific audio controls

More notes from my trusty automated side-kick that I decided I should
try to use this merge window...

This would seem to potentially break user space.

It seems like these driver-specific controls were new in 7.4, but if
people notice, maybe the *standard* controls should be back-ported to
7.4 so that you don't have people who start using 7.4 and then the
controls change?

IOW, maybe asking stable to take

  4ea8c13d30f5 media: v4l2-ctrls: add DV RX audio sampling rate and
present controls
  2d80995a1329 media: i2c: it6625: use the standard audio rate and
present controls
  62dfd7c0e599 media: uapi: it6625: remove the driver-specific audio controls

would make sense (I didn't check if that's sufficient?)

              Linus
