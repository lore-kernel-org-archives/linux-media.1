Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798308484;
	b=UCny/5gP2aIiA6ZmQj/tL21Uf7EZi6kb2RTfRZn2RFKfb8eoUIqj7EC4vWuTySwmbOaH
	 oyFY2Exbse609P3xnQ3WZnqsJ53H75x+/wMG9zeI2BmU7+gdJLi2TYhmrmfMqXLCvwKAV
	 MxHFTqsBs/gFM+2T/B1BM6T15p0C9+Io/OO5VZcgIY9xdX8bYlI7nhQwU4W8FbHY7ViK1
	 TVrRp5R7Qm7GuYD23WcQQDyBbAVRNR2krp7Ts98RnKRwA6o8S9KdHmlPxNileOIAtwe+F
	 BRHhHYOnTNn4ELl5d4o6zfJP03gmZ9RM/EMh/c90oiBnzWA13ZeprMVocc9Or/e+TWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
	b=5GQtT5JP7UAqjn1QWdlwTz6zAOkT0COul7DiKBAfikALPTKDLgsAp7e0MqwNvCg7NriF
	 6dWR4dIhPbDSwzEYXoX4PsaChFCQ9YE5p81pcajAGQOWK4/tq+Uu406F9yN2UJqdjLkxe
	 kj7WO0gcbMxJWTGdZxgiDZwMaf/Jc35N6Zh9OLA9yS0TPURBtUuj0ZWeoxDxX/ygK9pWp
	 igCA8DW98d0ejg8DP+NNJS9ylOA5VfvLKw+whCfqjQuW2ulnbpCFGWQ88/6AR+bPq6xpB
	 KVneli4UnRH7G60/EWbdGtPGxBYuZxGnrS5bW5gBzPO8XW+AtZMzsrZFc1jpEFqfDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9RQuXyG;
	arc=none smtp.remote-ip=74.125.228.133
Received: from mail-ej2-f5.google.com (mail-ej2-f5.google.com [74.125.228.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00F3606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 18:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C00F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9RQuXyG
Received: by mail-ej2-f5.google.com with SMTP id a640c23a62f3a-c5582d80c51so286331266b.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 10:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798308482; x=1798913282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
        b=B9RQuXyGwDO1+biZWu6tQ9g0md9l2k8d4aa3ghbGcMvlUXG9R76lspQcrw5qkk0UHx
         8r2EFayR5nx8eLcLx+pwlXgPpN0Qr539JVYxy9fiGqmXQmy8oQmsK8o5bZtW3yfe1q9K
         ZOdczC7h2h924iXRs5Cp4sTw+Gw2kvTsuRo3YSOwMWolRNj1YULM8zvSXKNdLL2GZV3K
         DulttYbhf+C//3yTr8d+/M6R11DUsV23IKH4ejV93u1fka5lpfYR+a+kg3AfXJjf29H0
         ydwB4vdiP7gPb24xuW0qGr3tscVS10jGt6L/CrfTnTr5vKXsv2hocZguadE3Xd8sFJ+E
         153Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798308482; x=1798913282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3XwddJubRloNzQZQXEbX1SLuImXurK+xt5wTerZuG4=;
        b=fA1bKv9epSSc1C7k6XCDy9mtV8YSJDwogocLtEGAFJCPv4Zh+BLcJZlU1medvPQ6HH
         9HAtX3G3Xuvt4B0rmNxAS4JMt9BcvFwHp1HkaTKRBeCmHxJtvGsnte4LFL5yJqzKhRD0
         zDsj/SVQMUBH82j5IdW+F1pq+eyFSzY+VC9Rl9i3YC9xX/8VgqHhqmdWgo2jS7HJAdm/
         B43Y6qlPaxHb9a9o1kBSigEAaHNPuLyqKDD6i0jP3e2Rv4MKcD9u9Xr9LhahHTDpDNoV
         iTjKjvmNi6v9wA6Shhev34Vk5wtWEJi9+6XGWW1yaKEjxx17NYBbkybsGbAx0MzMrpVK
         9joA==
X-Forwarded-Encrypted: i=1; AL+hErERZyp+dpI/CImEvzKZyUZQGhU6HcPoilK8geZH84hA/qernPBTlSSDyOsR7fTxQCbuCvrWY03BS2fF9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEku+Vu+ggUpHR4SXS1bY4KX+MeV53zLGZxODDvpe61F1Gi0jQB
	pjoBwdJX+UXi8vwB9xPpKtpnjxMo4GuGS8Uwb69HY470KG0TZdPwbhMH
X-Gm-Gg: AZFdTZeBmTYVhVetxEfIKPy5uzCOKXrpZQAoFrYwJlw25yioptWlioCyC+faK4GA3r3
	waJUeZbwunidkxOOk1YtgyYckCb+QTwGQhywnXgY5gY0iUiDqsLgq3RVQ2qmZGKAm3P5c1Y3+7/
	BhS40Us5IbduZfXvAsSwaFCI8/41flnr3+Pd2/8fNg1W1t9RGkBO7S+fhPtbygPGoMtbDm0Ss1K
	DYBwYMVy2WDGJeLhveGQnETf0Yd7tYx10Tovkn2hwt2l70821ug10ceLcD1kMTncfEYUtTtT8VC
	vUq5Pn0cGeeRb1bom0cdVLclOPSnHCgTlu5qesu43gyx/W7TQYcFmBEVt1XHQDiZvYLt4LKKZYs
	y0erTbWyQcCBZae6EAI5bZRfJz7vyHzyHC2DzX9EAt/kHTdmvSU8Eh+eAIRm4AE3A2Z7eZ8T9Du
	k8WFVL3fy6ruxBXqM34ymDyYE1hhZEpECowmJrfpmvwjsDv49j7RnH8/lP2QSDo3WgdY4316aZh
	vmN85bOHG73csrtO05VrlJ+dEz3hAF30zENTHSh/CCtQa3Aq9cT0Wy2kZ71Qynb5+adP3WY7biN
	rJTVf+Jt4OR4s0WrZi2tYXQAwmluz2sTMaOezWqtOCKnSEHSkeM6qOZ97Es=
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr894599466b.15.1798308481794;
        Sat, 26 Dec 2026 10:08:01 -0800 (PST)
Received: from shuleo ([2001:1b81:c54:5f00:bce2:67eb:73b0:9925])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43eb7dsm622245166b.9.2026.12.26.10.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:08:01 -0800 (PST)
From: Leonid Shutov <leonid.shutov.main@gmail.com>
To: Marco Ziliani <rylos78@gmail.com>
Cc: Leonid Shutov <leonid.shutov.main@gmail.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Chris Simpson <chris@nilk.net>,
	Tony Garcia <tony@loafecho.com>,
	Simon Kruse <simon0x+git@proton.me>,
	"D. Manresa" <dmanresa@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/5] media: i2c: ov5693: Fix mode changes, flips and autosuspend
Date: Sat, 26 Dec 2026 19:05:06 +0100
Message-ID: <20261226180506.28338-1-leonid.shutov.main@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226161653.1428017-1-rylos78@gmail.com>
References: <20261219-ov5693-fixes-v4-0-3cca570bb90b@gmail.com> <20261222121426.47554-1-leonid.shutov.main@gmail.com> <20261226161653.1428017-1-rylos78@gmail.com>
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

Hi Marco,

On Sat, 26 Dec 2026, Marco Ziliani wrote:
> From reading the code, I'd expect the same result without the series: in
> the binned modes the window isn't shifted, and the registers end up with
> the same values either way (0x3820 = 0x43 and 0x3821 = 0x1f with both
> flips). I haven't measured it, though. Could you run that one case
> without the series, when you have time? If it does stream there, it's a
> regression and I'll look into it before the next version.

Not a regression: the behaviour is the same with and without the series.

Same builds as before (v7.3.10 ov5693.c with the linux-surface camera
patches and the MIPI_CTRL00 write, with and without the series),
1296x972, each capture started from a suspended sensor, 0x3820/0x3821
read over I2C while streaming:

  flips          0x3820/0x3821   without the series  with the series
  none           0x01 0x19       89/90 with data     89/90 with data
  hflip + vflip  0x43 0x1f       0 buffers           0 buffers
  hflip          0x01 0x1f       0 buffers           0 buffers
  vflip          0x43 0x19       0 buffers           0 buffers

The register values were identical in both builds and match your
reading. Note that any flip fails at 1296x972 here, not only both: each
failing capture logs csi2-4 "Frame sync error" and dequeues nothing. I
ran the both-flips case twice per build, with the same result.

As before, the test script was written with help from an AI coding
assistant; I ran it and checked the results.

Regards,
Leonid
