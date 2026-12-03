Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796294456;
	b=pSAJL7/3eUOpg0OQR4rbMw8muDGrfhdo+0TZOEvM1Q4FwAg8uuh3Mhiod7h79ajkWRp7
	 3fu/Mx75XkSIW7ON6+2b0VeHzV1KsswYJIgG9kgq3khLTtv8VQ0jEpWWVhIYB+x8LwKm5
	 5X4yt5YJZBYMipPesSCNhMbudcdRVFhnNyebSxnblyWFG/oUxdO6AhlKFe/K9z5rZGlPx
	 p3r/i+HRPgd1pcm3ANxPUKy/TvnuXkzF7MhMVOUE/OTm3oiu0aTdjlEYi9P+F/v4o08i9
	 9sjvl20lpM7yawrf6m2Y7RBToE4yLUmA9rAYz5tQv5Ts09ws9Z/KqXccQ/1lQRC1LSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=2tf5NCmTqMYaOVv8fJ6OhW6nNFq7gGM2gPhQL0a7lbk=;
	b=hGYVM5YkcjXb9qxJuU1NuIEK/9n6mNm5W2yE9W9wzAOM6ZN6efZ37211Zyng4q3GzWxQ
	 XDBsFLLig2p9e6p+JpGOd9uZOG4lR5EXeaqxQkymD57oXGakr/KNMtzMedjVLQpB/ouL7
	 m+xehHJGV3McG7VBq8jIrIOZuiCZ5+I2X49eCSDDBpNvaSYQ0bWMU+8Ca9ynDpjXfkoR6
	 3kH50LC2pXaBiRyeJsI4/rzOzinCfjpfkZNd3zsq2flxc8ewIzr+BJH8knFbhLeStsTyA
	 8twvDC40eEmJwdUeI9LSHCozyuFKUJFOxSCER/Nn3gyjI+UlTW+smTlAMZtNSGl3Ffw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd5VbVrY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F4C606A332
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F4C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd5VbVrY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso2257831f8f.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:40:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796294454; cv=none;
        d=google.com; s=arc-20260327;
        b=KI5k4xuX6qwAhOL6Eq2S7mLXFG3Ivdv5BUeTFN8B/Y/hraYRz30v91PiakspJhaCbM
         OFyiC9BHnLfVgAgKwNnYcB6C+09YS7zxtvbi8qXghesAbh7H0abP0dT3F2L8cIYZKQkN
         +HTF+oJy5v3kKME7LiQi250L972Qo5LUJ4cjyjCqP4okIsVHAJR7PUG7CKhCGzgfgP6+
         9jnUfZuCZhTdlDF3au9YC5m4gj/yanp1MFLCk05oRe64fWxv63WXk7bMJp9na1qBicA9
         ir5bWaUkUwYKhuZ+3RhxBj/4GbZ0knuWi7mVO5Mh5CXXZc3oXsyxgsaN2WylXu6FDcCy
         1UNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2tf5NCmTqMYaOVv8fJ6OhW6nNFq7gGM2gPhQL0a7lbk=;
        fh=Y4+TyWLUWT0hiyiyNyI96FhmeX0Yfb1Oor8Vd0V4uKE=;
        b=jTJKC01+6Qp4WgKn1XnJ7ZeLY0n3pZFscnawr+lxv5nOB4GAxr/Mweb266eNhB201I
         hyC7XkPBcq75mtk+QithhcR9PzbqXxFhzvsIry4cGu87H1mPa9l/O0PShHzBFaJCyERj
         T0sv4RkmjNs1CdzZhQrMEeY7CyZ1zaQHeonghcXDPrYWnbVzVAVaUyMDUPedgx/mXI/3
         oIbygjVz01A8PJnhLmN+nBINSiycGONrn6mUTHMheHJBBUoWGzPBi2vhKmAll+pdBrvq
         vHimpNCM774YzAYL/UcMQ9TEP+cn7dr6HoglZvGfLtBq9K3Q9nHMfK3JP+DEJw2ZeCb2
         bknQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796294454; x=1796899254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tf5NCmTqMYaOVv8fJ6OhW6nNFq7gGM2gPhQL0a7lbk=;
        b=Kd5VbVrYRgYFoyg72ljN5E4UVlYHhq2/tLC1fCVzZH8vrEXhMpZ5vpnClB8SL1hD+v
         dbRV1R9tvj2dup+LJQv/2L2ggERWkYY/w0UfkItEezBFDYFZhB64TxSiG9xWGSK4QNpB
         BHN4ho5Om/ZMbi9aBtDTmbSCcG1O09ysiAUVIQaA+2tbFrPqZPTkMDlrK6RzWJnsd5ao
         i63Hyn3M5BKEJjYtqZDXm+lGyeScskLHl3hyR37xQkrAUACYIN9smpjUczx/Fr1lzrRp
         8T+Q4GWF24KfVdIBao7bUYQk9i8fCT8xIcpB2mTXVzQ4xn3RxUGJOLBkYu2WNow0cEL+
         +BqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294454; x=1796899254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2tf5NCmTqMYaOVv8fJ6OhW6nNFq7gGM2gPhQL0a7lbk=;
        b=1byoF4QoW5/lLSqFUVfFU3HbIH1veFiyWIBmhSx8SnzGOmFCAUHCzaVfP/w/VRVS5H
         So1OzCpc+RD7FaDqa6YEyKg418Na9VpHGXWoE5a+3AWA7RJ5fXs9RRyeGpBmHw/n9PuR
         lixoqNbUExkthTNB+b0r2GvPYNLNR0PPLzNbHe1M2+LUTvJhH/GcgHoFum3m8Yw/1uHN
         A1xqgL2zEbu52L/rAoCHcpabSLun3N3kHwq8j25rGOfV+YVcPPDCJ2pn6F7+mkI5MnnY
         4VNKFMBdiFyp73Y+K6DyDu83BcQWOMG/LsR24xUO0tvlsjoZ5Pa68czJqqUVOuqkE4D/
         ZcgQ==
X-Forwarded-Encrypted: i=1; AL+hErGW0uZKxOuhuVtQI7ReUCbeqKF84T6c/zYhfI7iGq02FGmD3JmaynSjqnkwrKWDY67qmEHVT+I6bRuWDQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/xK9XWgG15UBlyA1pVVWBPz32nrk1S0WrwkNymuYBxVi7u7TE9
	dHOONBqxkkdMr+XbyXIAMzOUmqnf5kOCy6dDlFZvSYAvMXyIM5Hl/Wdyyo0vAIHO4OCAbnpgaKR
	fp6QA5vU5VEdvvhOyURgmkHWKxgVC58YdNbVO
X-Gm-Gg: AZFdTZcszK5EaRcZQi+H1UZS9ZtdzF970dSk9DOdDhYYcMNdcj6WlsQtOz8LbazfwIz
	F5nD0YV1gn9SZCTIaqf9zOIzl7KUTVCXzajVxzJY4EJhy/+am7sn+3HDiYFuECrU2yrqHxDVVVq
	OetmAKgCkMVNVXP4kanWlTZ6Uybdfu4ODl6HI16S+v6zKvNKoqUNM47zU7t8mTvfWT8nKVpD3zc
	nAN4WMAHJT4y/5GQx+Wi/NYVdDc0aGUSBE+5BhpyZdb1GyCsdUMVwwNz4sxxcomIF5xhLVj20XM
	on+FzvXwmJ8csfKo3tm8XXDkAD6a6YUBUMljy5Lj2XwDHmUf6EF+H/qc2Qzwz9YO1U5cRWX8DGg
	1KEZCJ9ciYApRHpiCgDZfWR9nofIEjkm/rEz6QCz/QW6hRoosJAe9QB7Paw==
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id
 ffacd0b85a97d-4b85cccefccmr55969636f8f.51.1796294454243; Thu, 03 Dec 2026
 02:40:54 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
 <20261203084704.1181994-3-maoyixie.tju@gmail.com> <axE3C5xfD3o6G1GY@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
In-Reply-To: <axE3C5xfD3o6G1GY@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Thu, 3 Dec 2026 18:40:41 +0800
X-Gm-Features: Aa3M54qGFgoMkPB9q4_2C6ogBHvdEyeoLeQqINteiQmcS8cerNT9T6B1GGzNvI0
Message-ID: <CAHPEe=G3XQkG+nuta=Mznje+XHKhJCK+yHLgbz8Bt9re3C8QHw@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: amphion: reject encoded frames larger than the
 stream buffer
To: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
Cc: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ming,

On Thu, Dec 03, 2026 at 06:34:22PM +0900, Ming Qian(OSS) wrote:
> Therefore, the reported frame size should not exceed the stream buffer
> capacity under normal hardware operation.

Thanks for the explanation. Please drop this patch.

Thanks,
Maoyi
