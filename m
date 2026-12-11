Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979652;
	b=daVu+6I2as1lBDUa6N2/oObteFWt6hJPH6UYan2eG7nPEDbsNVMahWdmkCn37CypYLRl
	 kam07R7LhMDNxI/oH9ahg7mq6zipQLcK4eoLTlBqLeYaOl/+ZiZ3xr4cvbNcdfo1GBbjf
	 qCt2AEQY3evtzsbXJOVCQDOBZdQhCbt9TccPD0SLAihXhoqvnxBpmvKo0c5/DUmcz5qN4
	 byrnmS+Y43C0K6MdLbugwxu9RkL90fC28Yk967MgquPo8k2scV8dvKO0RksEzmX2Fzzhz
	 0w2th/Kl26cVXaOpErNRfy2Wq2hR039P7nQseGUPgmCmQWA8ukgy4zywTYGgJxTPwJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
	b=QZiVXrlPHFGXd7dvmhebp3/tPsAdQHic2gvHA3+TbAKNbGkreWeWqzkJj/Gwb5RC1PGl
	 5v61E5di5+eqWPCUUW7pPEBOYs3HwlBxh2Rv5/P4GP+KPDIedFYOIlsjvXXPRKICuZ8Hi
	 oUK0owOcNI8l1hQ+0gnp0qcW9I9x9UZDSXLU9YA8VGQIeMt+zF+8Kk6bh9NTy4aa7GwAE
	 DaZmvCbV7MMydzjvNxmn6MJjKTfxZ+3OtFIDr1s2jCUV4w47sQdkOUx8fzR4CoBEva0zs
	 s4SSqPUoI/mjqBRMbKXXiYVoe/pFaCc7Ua7x953/ZVVQSxrT+x71xD17iKco61UBQPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMqR4INC;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E05606A681
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E05606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMqR4INC
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso432575a91.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979651; x=1797584451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
        b=RMqR4INC14V9Y+ZAYu7C4+UV8wl+rwsHGH0QBN3eAqaxLOLVkvpVTwZy0172eCIbmh
         I8VWJ8nTfaxw/m/fzz3+1BFgm7WFscNoBbk8NItTiB2c7lkYzP1p4h8XQdsNGQojMk/S
         EPM/964JIzDAxx8RWvhemUgKzKTQ6oJ3AZBPYj976G7b28d3pm7ntj6whiQI42dRgNXP
         x0szZK7R5u9QG8YgoAho8ZqT4JWJ69Uiz88trh5e79SCf07Qa9TwCZpvCCOwBWh3wq6d
         1Qr/EwNE0H7ZMRiILh33ggzPUoVvedZ4Ooe2sUTOm7Do4S3YqU8NoEStUqnVKn7cId5z
         CxlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979651; x=1797584451;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jRT4PeczISuaAKptqFRA/B2E0yZbmZu5tIQFk/c5PQ=;
        b=I5NH8J+Kd/dXHeQnEgK/syczAkb2ep5F8bbSMm12KgP72IuM+c7+oUjqh7e+jf0oBj
         W+DwcoZHj9knbKqrPdqH9kVSq9hP2aImizVsbcKQaP/aD24jHLjUCuKGsjkevRP1AbXn
         3HIxwSGamKD8ezUpuhGHIVi7KIU09iZ2Tw50NbYGJvitbtOdilowEbXz20nZT/E5yf0Q
         UID262Zmnjm7vm3jIPjupJ3EHLaemxIKlI12vVQ/V7phhgOB2b799SkIEFPZOm8fMJsR
         E3RE6Eq26Mqu3uQ3luMZt7X7KusaGmEY3dtyY4TkbViqX3wTwbi4FU8JW2h85DVoZrA7
         fTag==
X-Forwarded-Encrypted: i=1; AL+hErG6UP3JxEkJ8KIWkfd9N/la/RdYc8+c6zYmtiTikEmNu7UCgwcLcxMYyW6w3CNzYUaA42Uf0qoEh6Jf3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEm3kTGep+j5pugpE0xlFRdNGGgYn9CBY1rzKdRs3WWjbnYDWuM
	X+cSnxXULVr5kfQLAmHBXz/YaRVDXH5TEh1sBRd64AfMYaJKr9d0v8Wr
X-Gm-Gg: AZFdTZfg1WjD5wff6QuLIKJdQv2ZG4Gah4AapCrJb3fJ3LRhvZIgGKA1aiu/q7vMtED
	ubBHKUFsBSjDmL2CIG+xBXNufyt77Z7tRWz0aAalJka+DFVSPUlLC9k+d1RlsQ3O4b6vKibOCUb
	J+6jqIgVh2AzdIOtbP2ykk0uaui8LM2/p4lNiRo8uyPKzNhDLeHkfMBKW7DYSDZh918FH1eqdc9
	pkaacFH6YLWd5VTlf4CG0j2cSmPwhfDblk5kafLjWSPS7WwY/YRuDOa9JkgmJxmk2ocZnuVxGn9
	PU1tcJU5A4BsW11BA8Bjg4VJQjW0XpSzL1RPs35Co019DpEgeu/DeH0QMKoq+i1kjZm7YM1PW2C
	o4UWC5qZpJ9yqLgcBMepRie3iLcD2Q26/aN1ydvN3JTf1NBIjaqeUHDASP5WL76cwvgsjZY9EmG
	QfMd16u3de2MyR3qgjLILcfnamVmT26qgZa26l7I0qtvaYZev5aAGesVYJKHxCTQLsBa9/jzQKH
	+bDvbOSSPwiz1WTpuXC0rtRzEcIgebUORkbjIwqTIBJoOxETBMmsos9+PVcUTNU/lvjQWQMFDKK
	o34il+mk4wgUlDW9nzFM4OI=
X-Received: by 2002:a17:90b:164d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b8ba41fd10mr1672266a91.5.1796979651304;
        Fri, 11 Dec 2026 01:00:51 -0800 (PST)
Received: from surface-pro-9 ([1.232.94.44])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm2535668a91.3.2026.12.11.01.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:00:50 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Sergey Lebedev <lsa.uz@pm.me>,
	George Neacsu <geocausa@gmail.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] media: i2c: ov13858: clamp minimum analogue and digital gain to 1x
Date: Fri, 11 Dec 2026 18:00:43 +0900
Message-ID: <20261211090045.12694-1-26rote@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-ov13858-min-gain-v2-1-ca4c3bf897f2@gmail.com>
References: <20261207-ov13858-min-gain-v2-1-ca4c3bf897f2@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Robert,

On a Surface Pro 9 with next-20261210, both minimums are 0 without this
patch, and a digital gain of 0 gives black frames. An analogue gain of 0
gives the same brightness as 128. With the patch, setting both to 0 gives
128 and 1024, and the frames are fine.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Surface Pro 9

Claude Code ran the tests and helped write this mail.

Thanks,
Joonhoe
