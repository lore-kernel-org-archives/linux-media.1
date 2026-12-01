Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122454;
	b=HMj9ClfUxMqRcNro3G8EJqr/Ma4gp177CyiXRMT0WpNdb9I3LGMb8zWqDdk0hCH2x/FN
	 ypHPpH0uF79YoSj7eUx049vELAAct6zG5FMjl9DPg9gwBBjOa2XcHtRRI+h0MpigSZub9
	 ipbfy/G1vb5hGJcpPTOUf4aSIc1GmOomnldljcrXO/R4Qv7Z6QgTb+O0QqH7cQsZHHw9c
	 SCk9owshx/6nBljnsA2WfJi9rHypmh0gXr8Qgv5qnNl56sjPn9lfNMmndIYgShqQBF7Gx
	 rbo9TVMKsqEEsw8/F8VskotNBq8a6vqpyiQBL9FkUrrDM9p6HmpJFAING9TycknzS8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
	b=dcB4p9botTRu4ljvNO4+OVw9WF1KxVS1MPxt/rkx5m3M/Knj4EYrXhH/oowA2LGqFffW
	 ARmUKhNGDd5uPl/O0RAm6AYefGcut1yhdOvKm5sR1XTVq5Af6i64lZfiHBZdUVXtWeB3h
	 fwh8RaIRABDavYwi2kKnhslfthtmm9p3/9goBgomhwepYulvc5sSkI5JnRvQ3CIJcBQY9
	 awIEEcXaJI1ZqsKfQlEkcqzANMLLF6C4VtdghTwUycTJWB1g8+Fu3EJVvNllp23hruUGP
	 HGjKmzicXh9f97HtUZ+usB1cNaW/rYiqJlgeS+PnEW9RAYdNhqF9A3umV3YkyZ0uVpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4elc+1;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB07E606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB07E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm4elc+1
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-35159e0092aso1183432eec.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 02:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122453; x=1796727253; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
        b=Hm4elc+1xEFyjZRpwJ8ihYQx/m2auAC+w6TSeJKyQvjdag5XXQlJZe6gc0UakwiC7J
         fvjuArEJIJMwS+Uj4Hu5urMX2gWmxOsqf9JJetVtq0OvxGD4Fpx43HC7dCk4HQ2wsHhh
         hoN+EbTPiYxcfbgXPM3FiHIUfdnDj0Ap/IxgHtW0bbW1eIqVKewZX5VDLyC8KjqIsOda
         cgMM6gJc12PMprGtijR4G4OMZwLklAAZmgPWdX0MuYgLp+OipJNaztzsElIEHt/HBOQ1
         pC9PoRXmCrrpEAxJgDnQQeXbCVRlA315fNd2B1JvkkEWvxAuwDWeOuh61T2qzwenZHGM
         6IEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122453; x=1796727253;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZpojM4nowq9z82gKnk0AZ1HHbQm9BAztEf+b/Zba240=;
        b=kRNrKw9/lbnb5pwmhkHdlZfNtA4WhnsWRusYsq0w/R3V1c3NFtIQKRvVGUbgbL+Hox
         EnRIwthOm+pjlSBL0ymf7vgh9j77ZqY0L22fJbg11bfFu1t0s13sFSQf5yTZBdQHRChl
         CFbGaI3/r6daTiP7UHScDZPOdAT4lR99daXpGRahWu+ZcQMD/WzuFaAcbmMmeOtR03oe
         08Lhs4fBU4eS7ansbzGni8q5krTL4jyavis4b+GMVvLr58i5E9x0LuzrNqgThqCHHb6y
         Lg9FmBuWb/G6DDEkuDh2doanpdc+AYpCYunQiD1B5iogklLsI8zwZIrho7NZnGzHN0FX
         ghQA==
X-Forwarded-Encrypted: i=1; AL+hErE1wEsDKnxqV5fSrfMmQZacNPpHcQL7uW3K9/Bz1KNyu0GHxrBhU/9cQc48ySzaTcY++8nB/jAVI88Naw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8rME56Y/RjGuEokzH0rrYlYMq1rser1KcH6Ux/N2iUp1A4zPWR
	9bNfqLw/Gu5ub/ColadtPJigEvF0LHqfsBdyJeaIjOjvvP+V6U6aX51E
X-Gm-Gg: AZFdTZeEB1lp8o0t4bwvb4Z0HgLgC8ctwzwpAVMf6d/Wfnos2GsorK+hVxoubZ+nB4z
	EYZPov+RNg9eoibtH06BZ0VAiJDiYhfhOnGkVo1SfYXoAcaGo69jgBMU9RIN1Dw6fWbcdFf2py3
	JmbNOJFQ3I0reLZVSy/6+NQKxFnAdVGF1HwojcbLy9tP4+C7rTNTrFAP/KvleWsvVsgzzD7zl59
	GV+y7ikoR0SjTBU25DHlDGzZzF+7TUSHz/IOnu1seoIRNTXKA26c//hkAszUQa222ZfZZ2No/I3
	o9kdzevbrippXN6WcaHhhsToU+hqEruSsdz6zSOzqwfWAo1Ezy1MWrTVIy3LKEaMZUdbvlM3WZ+
	PhTiwDKtfQ0/PC6vpDCliaUcO1peBuRDH7mFqxDpk+xsKgiPUDb2BI4CuF3LWn5+VGvHENx2tCQ
	X9exV6QXRVNaxkcShYDx6030yh0Chishrr+368o6bQcghhXPXtazVToGC7tFAegJZTT6g9KXrJP
	5fnW4ZT9RbIq9s6MBi10P4MD4VNoDBXExlRId32rjv9zkiS6TEVWCJJeS9PeunOmUiEO8rx1Spr
	7SpHYtXtF0Y2TeiEsm6ttqkPU75komBayN7sEDYNkt5s6FNmQvR02npv/6wmRtirZQu+AL6MF/6
	Mikpe5UBSHeUM9dytsMdAS/W70LX7RKrncWQcX9+RA93Wfbc4CHt9afYUfeqE4U4ha8sQlqV4qD
	30cPDDE4cN7bSY
X-Received: by 2002:a05:693c:63d2:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-386c9b4a666mr30101342eec.2.1796122452916;
        Tue, 01 Dec 2026 02:54:12 -0800 (PST)
Received: from esteban.lan ([2001:f71:5160:2b00:ae2a:b9d5:71b7:3bb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm75005584eec.9.2026.12.01.02.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:54:12 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Tony Garcia <tony@loafecho.com>
Cc: Ruslan Bay <ruslanbey@proton.me>,
	linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	hansg@kernel.org,
	andriy.shevchenko@linux.intel.com,
	dan.scally@ideasonboard.com,
	djrscally@gmail.com,
	dmanresa@gmail.com,
	dave.stevenson@raspberrypi.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for Surface Book 2
Date: Tue,  1 Dec 2026 19:54:09 +0900
Message-ID: <20261201105409.503504-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <listreply-54add1dd7a4c348da7bd@loafecho.com>
References: <20261113024059.1087031-1-antoine.pichot@gmail.com> <listreply-e807c0bae167d0ba7e4b@loafecho.com> <listreply-54add1dd7a4c348da7bd@loafecho.com>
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

Hi Tony,

Thank you for testing Howdy end to end, it's great to see face unlock
working on the Pro 7. I've copied Ruslan, as his series is cited below.

The "DPHY non-recoverable synchronization error" string comes from
Ruslan's IPU4P series ("[RFC PATCH v2 09/12] media: ipu6: Add IPU4P
ISYS ISR handling"). Patch 10/12 writes the receiver's termination and
settle delays as computed by the IPU6 function
ipu6_isys_csi2_calc_timing() from the sensor's link frequency. Patch
11/12 replaces them with a value reverse-engineered from the Windows
driver, but only for port 2 with two lanes (the front camera), because
its commit message says the calculated timings cause capture errors
there. Your error is on csi2-1, so with v2 that port still gets the
calculated timings.

With patches 1 and 2 of my series, the sensor runs at 319.2 MHz, the
only link frequency ipu-bridge gives it; before them it ran at 240 MHz.

My hunch is that the delays calculated for 319.2 MHz leave little
margin on that port, which would fit an error that comes and goes
between boots. I don't have the hardware to test it, so I'm not sure I
can help much more. On my Surface Book 2 (IPU3) I have seen no DPHY or
CSI-2 receiver error.

Kind regards,
Antoine
