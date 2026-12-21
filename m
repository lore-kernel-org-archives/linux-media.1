Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870212;
	b=ssNjPuUUv5dEQbgaqe5dc9ND/j4f6FoSvmjYVChoEmnn1yNu6nY/2sKtrsy9PE1qwomv
	 mGwZg/RRdYDkZLFjPDhzSjyyUDVHMmk3IPCe/66v6am4SLsuNFifjU8syLxjTccyWefIg
	 9Fj13VzyRoQ3JzADzHwEr5P+J0mj3j2fiGw4PZIXqMX4iEB0YzlewYjEP8Y4Zc3eBc4x5
	 YDoSUH8oWsZXxB7in9/EkChjDi/1HLv/LD8j/YQxzWcuzY0g3tE+d9mqRbqmhlSOzxqnv
	 58wnvVQevqGJZ6ONOSNUvdou5JxBFubhCUkvqcEA/p/Oh+peLmTgceOIO9n9JAqNEVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
	b=w7LvB/XiEcBFRsfmA9Dd8dbDM/zWCENCDMiTjsMHxXo9Qc7Ag0TeetMZ6ccDhT+Qockt
	 izuED9HKOzPfDGKbLusW+7ocRVIRhhovOCDtTED99KrB7FzILcmviZVM7C2rjE1KTsW9K
	 9hjGj2oIvUgGt8E9GVMqiwqkFuAJzg8trfHcdeGUGM2QWACLsqdh2sM+0QpjHcKoOwSJi
	 mdRYS1BKCjTTg0KZbephiKRgBxbzM97H3bFzGoSz7Hqdfx63HgVHFaDryamn7Iu0zMgKP
	 Lpv1YdLrShGHHhbMOSuo6FDHuLolfGCnBEZXfFQEn+h6Mdv32gTEjbEi15KpSJoWMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmL3SvLh;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C856606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 16:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C856606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kmL3SvLh
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95302c86c24so166749585a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 08:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870211; x=1798475011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=kmL3SvLhu3e0kGSMTuS0pmc5zloUgHit10MLFTVQhqZ9mTcjzzSMR0+1IN4dMXpE40
         LTdb61zUTax1efvH2thcgZ4H2xCqOXyekwA6VI5fjxvd4Cce6Gkta+yDtaSZstaItZnP
         jaetC7E6xOweHSzaVk2Y6fJjD8EEZ/nl153N3R+tQVoqRiQYJKzBCPdPjItt8t0C6X5/
         t62BuTu802ZviT7T7Rimd3y9qoIn8P3XT+lGbByOYXROaFZCI+iKAy4aQiQuh45v6IaG
         zds1dyvOgneklr8x+8YQnAft4Q1/KozinjEfozbRxQrwFbM7LThEsxCnCTqH10onSzFJ
         5iUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870211; x=1798475011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpSlj18op5AgNB9Ea4vHuGWsztznLR+uqRcrb85KET8=;
        b=mdLsxzEP5vVcr+cOhoPYB1BIt3oGwuhk3icDIaZfgrmcDVsZflXo/82i1rehc5aNU3
         Il1ffdSG/1uRFDFgPsHlsSt6QE0+1kbe1G9seWuWdgGVXpvbc+y08ZPhcEjUTV4d5HXZ
         Ki32W6h2reueEzKJkUxjiTBoMboHzuFbu+dndipKrojwRuoLdBXD6AX3a8q1lm3Frzk+
         5svljaY8UzVyxP0lri0G+5vnNhqMmKMh57McZMte9anXBHe4HqBNYIRjeI2MJ4ToqPKC
         KWu5JpsxfZYX3/F8sqjOU31AbknvYilLRO3k5BlP0IJZT2VXjptVjfXfD5QP5cVLlEN+
         sEnA==
X-Gm-Message-State: AB4q+uEOsBlSIR11fUC/mR4/eFPk3gxbJar5KfiYoucewbwASVsxXCit
	FPzEEQuutF4OWIq8Z/39/+5zRRheuJ0a3E/V0P9fgAr0qkSyi6r2qU4Y
X-Gm-Gg: AZFdTZfsh6LkY5gIKp7Z9dQe/E/fEwzaznoCfonp3C+EZTNzBa+KrS4Z0CgJISITTrd
	JgLBBgfpqU2kZnBrM1iLA0hFWy6eSC6EFaqn7AbN/d0fii7TW+op+fDU4fpbkAVgD9SdkfH4LjO
	IYRyOqDr1pO0d9rSE2g4qeRLThFhZFWLfJOfjXGDx+lRSireSt9cZ/l2T+62kBCxDieIJd24Y6k
	LDVQE/Hys2OLwapC3QsECy5+Dxh5T/LeirE/I1JSbV4oD88xdtu6kPLQbZJ8a4ZDU24aWdvyjvW
	3JBhdFXT6lT/OqMxYVE9N+SSaRndFYR4ULyC0ycxi/pxJOoUnrQaRlaiOwgYIv4PA2mCSS9IMwD
	Pc0kiQjfCP7scpTOMN1MgM/GB1MSJFXJbdSPM4PKTLD3cpfLoRbfyYYKK+41S2qJzSPZTicctab
	z5HmSjQnp8vW13fCI6L5qXD65eW9+k/CSXw8i2wHZT2dm1BLS+KPQrQ5k3LqmKJMREVl0+Uql1v
	9RH488z0B53Kw87T9497agGVhI8xAg4znpTXqDQgIkXcFHE5gRXh+ahLs135aVToS+hR1xWGEch
	3vzyq7eLP//0PEfRf8YLm2yTD7sGi3FVta1rTW+9PLzZ82qLIJLL1np5+cdC0itWKfZ2PRuLxUE
	68Va9KBltfdXjiJMV6rK4KKJcKMf5vw==
X-Received: by 2002:a05:620a:408d:b0:94c:9869:262a with SMTP id af79cd13be357-951dd4c0e1emr1361543285a.15.1797870210999;
        Mon, 21 Dec 2026 08:23:30 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef405b5sm57660066d6.34.2026.12.21.08.23.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:23:30 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/2] media: stm32: dcmi: Fix two races
Date: Mon, 21 Dec 2026 16:23:24 +0000
Message-ID: <20261221162325.10775-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012201.22580-1-gyf161023@gmail.com>
References: <20261221012201.22580-1-gyf161023@gmail.com>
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

Please do not apply this series. I submitted it without sufficient testing.

Sorry for the noise.
