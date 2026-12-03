Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277522;
	b=b8/6A3Q52VNnJcR2o2gG23+riCzCvVFJKb+78IVFkg1IK44oHdiQWuvwINHanb7wIvEg
	 6c3UPmAu42/AVa7oy1oP8D4dWLT39XENCY8NrtNIcThIUVZSyvlgg5jbVM+EVgfjNBGBD
	 vobRDIZBdnLvmK1G5yDhVD/7bRs6mcHC+iXPcJ2RT/Q6l0ytCCWaLIT8vS+zp29fyaWYo
	 VvozI1GSeZl2hgTRVdz7tV1Oym3cf6GmUGEgpYB+IXdHt52lhtrA5bqSqm0ZsDZkwpG/L
	 TrIomn6jT3IQEUtiplt5BVpZO3BsTnZEvGjIjLHkLLySHHGNvaNcSA7HhJRQAxlzulQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
	b=GIB0oYEMfXujdSuOkX73YEiMqyMNhjmdwB1WxX29Rybg8JZmSI+sWMQCyeugvUX+i1Yr
	 HQhUAx+kXvZok81qu2pUaJ20idJJGlzWkW4/KWvvajkVEot3wpEuSLU+zNn7OurgZBPUa
	 xWnoyLTokpIH9sFUOhMWj6c62IOuP8DUjqRXUjuPoTZ1okLSCS3Fq0SKPAnVpFJgf1Spm
	 xoqcRZnbFmH8Z6DJsk9K2kU2XOz1cudp0URhjDJFlAmoUoksAM5RpUWFoBj6QM4NNC1ZS
	 vrTgcgUVhU7cpOhzh02FrFm2WgltpXA2NfcRYH5uCqmNOkqcJT9O1UcQmXWWNl6QqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQGR0CWF;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1235606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 05:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1235606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQGR0CWF
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so131345265e9.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 21:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796277520; x=1796882320; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=wQGR0CWFLoGx2Eh9civWqKAGakyssQu5IU9wHAq4aHx8anOVVg9eyQ4w1iYuXOrdDo
         agdnUokn0rrPZ3a6lM5aFpHmaLKuIw+fV1WQAh/CUo0rygq6OzDCbnMZzoAgcCVN1Sad
         S1SExBr/GfoIq/X/V4Hb49Fg8fAZzYY1jvLEIhcSkQH103mQNhM0k06WHAuk1UuuM742
         XMAjiC88uK9fLq2qBciTXXFS32oeFVy5KhLCogP8CvGVAqcI2pz5khL+Lo4G7rL5/Gvt
         NUnM5S89y1VJet6V4pQHIeggFvojaQI/BCOPRlFMNktugyzJkSxpaLuFCmkm/4yAKnpv
         tA9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796277520; x=1796882320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AFTr4kfRa3RqFe0tOHoR45ayNl5pmG36BhRyyTTp/sE=;
        b=glxpzm9yV/3Zi6mGL7ajSWqpIGUiuXYyZrzS3YLncl1IEHYO+vWbjieQY16gH/vth4
         fPXvyYsTeIYH0J/8s7o07mcPIQaSRnnXHO5c3gxB6PdFl+iDo4CI7krRoTFvQegocEGN
         Ux6giXy9BDKDMQHgOJZz2w5ahrNxgyxFjQfjCwAd0yGnfbJRU1nK/SJknEis9fSbiITC
         QnEpQ5XVfZ64WroNhmGT8cd8j4X14BkHXITkN980sGGvwRewT5MWJtiIvVYdL90E9muP
         9Ag7FstOT5CQgRfMJpMv2ICCFgQTZxEPjHiAMQiYxVnHZgwJGVCsJG1kp7kQblRBV2NJ
         o/rA==
X-Forwarded-Encrypted: i=1; AL+hErEJ8XA9Pi5LAM9xIfh9yR2HB7W1aaIyqptVpW6kJTX3Dy3oB3fBLyq1W3kHpzZf6OrFmKRB9iYdk270gQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+sK6zgSSbP5TTbcjUTLaaOcuXdhBmjnbp+yQeAve5z8R8Qbd0k
	fG/jCZwwI5TgeOLa/fsGciSMKKksZtotshj9HKoK/FqbCdp4Zne/6ZLq
X-Gm-Gg: AZFdTZfzSZDZvnbEHiOr4LhJbqB1B0LyAAyjNEPReRRUtj6LcnNwcWn27BXlBNfwxVx
	xGfSSg6yHLGqqqLk8mr2iNyMolVg8teQjGNi/2TsiiW6I+Kmd8VMlWQg9aVp2ptkdICFVXShB15
	NVxw+Zr9QolnEqeSYtjHg5zgUzxv1M/tvhVQ9d8d9PKVmR1No7WXgnIIl7ODL0kysxXsnlpN3qI
	IKJvJkV5hma3Q6usuYtBeSWcYI2qHtuPOxOX3Q3dHdQco08wHOjinIUJr9WYOqvmz0dx8RE+sQO
	7Dc5nZgPtiYNVUpEyqskvCHAeHY6JBDdpXwrqUEl6WsjF+NEtvek+7F9shtwKZUvgc1t6O02AvO
	kQmxZpdFq1cUUVvR7H+aGGFyZP6giA+Nt3w/6BnNTRpZimu0eu1ZyM3jVBP1W0i3TTmwyqXxib/
	IKTecmtHLwaj2s8ox2/MbBOZFAQZ6qy3fhDsWkzEJ2Di2gjT1uCBCUmzDevA5OzFORHtbj8U1Y1
	9kUAY4NawmnaHZkb1QbewQW3Z3j5B0O/8QXluIlXvqv1AXN0drw7Abo+Sz+Gmun2m33ZE1hwCpm
	IWKgZLxWj/n+sStQz1wQfphaDUQBJEadciCWymgfhmpvgPJoz69WW6+OXyo9rixNpL3gzqDRQUc
	niYlNKqWiLYlvZWLDrWctBZdHDQUhwbxdRaZg7LRFwbOzFb1vEhJEBRJReTU2fA21RRTq9KG2lO
	nGMpDnemx5wUQ=
X-Received: by 2002:a05:600c:3ba9:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bb8881c741mr991255855e9.6.1796277519845;
        Wed, 02 Dec 2026 21:58:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm93908661f8f.14.2026.12.02.21.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:58:38 -0800 (PST)
Date: Thu, 3 Dec 2026 08:58:34 +0300
From: Dan Carpenter <error27@gmail.com>
To: Liam Georgiou <epikman20@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Message-ID: <axEFCv7zDCBF4csG@stanley.mountain>
References: <20261202220848.76736-1-epikman20@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202220848.76736-1-epikman20@gmail.com>

On Wed, Dec 02, 2026 at 05:08:48PM -0500, Liam Georgiou wrote:
> Removed IDs:
> 
>   V4L2_CID_ENABLE_VFPP
>   V4L2_CID_ATOMISP_CONTINUOUS_MODE
>   V4L2_CID_START_ZSL_CAPTURE
>   V4L2_CID_EXPOSURE_ZONE_NUM
>   V4L2_CID_ATOMISP_SELECT_ISP_VERSION
> 
> This works towards the "Remove/disable custom v412-ctrls" TODO Items
> "
> * Remove/disable custom v4l2-ctrls
> "
> 
> Nothing was using the IDs so I removed them.
> So they are currently missing
> if it is perferred I can come back and re-add
> them and just comment them out.

This kind of meta commentary should normaly go below the --- cut off
line so it's not included in the permanent git log.  However, no
would ever want you to comment them out.

> 
> Signed-off-by: Liam Georgiou <epikman20@gmail.com>
> 
> Date:      Wed Dec 2 16:47:12 2026 -0500

Why is this here?

> ---
  ^^^
This is the cut off line, I was talking about.

Wait for 24 hours before resending any patch.
https://staticthinking.wordpress.com/2022/07/27/how-to-send-a-v2-patch/

regards,
dan carpenter

