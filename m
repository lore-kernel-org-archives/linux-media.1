Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797688291;
	b=xVh85li42J6J0/gcipFUcy0zkI8IKUOzgJ0gGxOF0I2IuThuFG/rbMT5OiM2JpkS2+1Z
	 1/8y7ShISt9N/fY5wGEaHqdIqXArMshQ06bQ/r+Z+7ulwDkYDfWEJaM9WRZBz6MLCQoiH
	 cGiJLJFTegBX908kOHViIGvyDwE1XFuohcYo4yvvqWIOKHLl/l8xxkCT0mHomNKoPvqbb
	 BIOxK5POhGZ0hO65NCXjgW79lnEFfLp7Bx+aQ2vGzCdduXwF6tTUFLTH4i4+8ue003pNe
	 +doBVdXTAXN/FtNdo3mU9RzhomdUbOSF146QXjtDDIy4/9zNYyGL+T3jsi5D5bNoLvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
	b=hiZ8PCTIzSWP8zBgwPOBOomp7D3QeejHi8jaz6rM5j0v7GqMGU5K1SvZfBW7IGcU+YtH
	 yJOBbc2cRFezIrt25dI1EInpTv7MhQ4/3u/TksXF4wgV7C/yzZIrlEzrhNy5sppoS1Hqu
	 DU3Crw2gI7JKYo5JESlwODP1PnhZKGW5biVUiMdEj2LrUKA8bgn2zDqJDqFIPVjp7iOaA
	 ltYs109hBj6rsIvn9FXih0wYusCP3WZ3d/rg+kjCCiG4SZfz3Mt1XrASTT5KOGokE8Pcf
	 IlVSAaCyJHnHTPV+8F5VrPuDVqTgxifXp1Gf8lsxlAsCDJhXw/0dKSOze9KHbMKPHjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XawlO2qX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D64D606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D64D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XawlO2qX
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-680a8ef2164so3059880d50.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 05:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688291; cv=none;
        d=google.com; s=arc-20260327;
        b=InmRNBFPdDkOcAsP2xUcUX+5+SXgpz0wzXBUFV4jZTxclPNIYub05snvy9ytIpjDXs
         vgpYvQdLMYEppPBdxCbdW6cYKueFSzkPVoOyIsSVoqzctiEhpN6CiDFJY8PPd5/jUZTh
         NOiZg1yqoQemgRJLNsA2MFNkP/ID2q/YR7U6u5CcCJtsB/esoESFFthcDFFd91gN7LKc
         y89CLChxhNSp0iCuAVZuwH3Od6xs1lBFYjavjOzEX7yxYDiR5ucj1vPv+9zuaYeEUcNS
         RYTFzX+X8v2RF8xSA6pGDiwhHrPb6WUQHwNCdxgsikdFT95jqcc2G6ckHArjqOr7N7w3
         e+Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        fh=9wOzAyBa/P+neVMBMema9gpARvDRSRQO/N6sNpE6GTM=;
        b=nJZLQOB6QU9Tc9QIn59zlUjJHy2CNUXo0JZV5ad6jU5Z++JQ+pJ5uOLOkihknEJHCI
         pmlcI060TvMGVg4q87YOjsMUfavoZ1TpWL9OiBbi2bTYn4ix9ZIwdHcyy7UTKFHVBZmY
         whNXMp6t00Sq+X9z4SRxs+9fo2lk2zroMw0bkYREvTKg/g5x5jx/CsaDX5NSP67yGhjh
         xT8xDUt9StpGMRCVtp9QRH9tUglJ44szBi0d8JQzq6Fq4rYY6DZH/U9tbzmKvE970Vws
         zyKj8/V+swz6CjYeyxN/KSt97ar0wMsA/CV1/eGaQ8+WfOofPW4dHvBo+0K+MiW0Ph//
         1NJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688291; x=1798293091; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        b=XawlO2qXq5VOtU95SUbMVLOkLUHn6AvVEEv21HoGWy3eB0h9pj2frBR+5QkvQnMsVk
         /AS8DQLHVzSFXpxEV9ae2s628pgak5b70JhEDHtgD4zMWykIqT7Or5Du4XDpjvGjjsFe
         9+M/PnKAju1DTsmTMlTDAfQaS/Hq4L84DgwrzbXdNOngp7e/SRmAdaIf0X2ct7jg/L51
         lsQj6oZjk9s7UFS4SiDIFvHH3I5CEsmNnV7hQlj8Dvo4u4io5WZru1G//WTKQT5IXHfv
         kfeFwNxHULutjs4IVpx2wyTDGhDhQVYgoFvlpEexokgYp89HFjb3M8TTKiAUzazHORkN
         pFRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688291; x=1798293091;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1o98b/aG05HdDtpSJIaHrkoD58ZEmAK3c6H9+w1fBwk=;
        b=u6rH+VOAKtbcmWFK/PEMyKoEhx6+v+sFj8ODth/b0/+uQaR0NOcKwjwfoMsShZQZ7A
         g8CKSd5yKng7FZ6j4eD0SI/S/rWkKH6nMxHC4n/d3asV30VZHYO1R0+7hDZG6viwOAe2
         /kHKmXMUWShFeXN/IM+kpr1cxG7IFOz0vUXb1QXv9VxqBkINS/5ZykXI/ciojGG2n9v3
         UsxxUis8+QSdyXjopY0NRjbL1BHwkOJmAfHKQcdUsN76hCBSBrtezIuZ5KqN8GSBmQBX
         heZMs3FsdFqIy1HUuzWsTFvVwlLG6d/oPEsFxNTxVD48V4FbWercWvWMyPSGRdedz3/X
         MlJQ==
X-Forwarded-Encrypted: i=1; AL+hErF9AqBIIA8hh0cawpQKVBUUtFITcs4JSEsEWOwt/gXf66jgdoVlIN5Kg5AXowKo7MHm5V4vUJnht6Uaxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMHoGja4p+Ks8lt3kSf0MBgHeRyCV6EJ+S4VwQKddErhGrAHbF
	iBaoeIYllWkCw7IH7UxeUARuVN/BizJH1H9piL2l1d5RdwnUx0UMtnInQGVt8Q5ks95SKPdkL+h
	/BCWG5uxyecZciBP7EUPIEysgztOzJJU=
X-Gm-Gg: AZFdTZfSIF7fnzVu544m8MRiCZYu1q1ox3X8KOoVB0ydsBzCXBAYoo51OcX3x66BjC7
	czf/G5PVwD3GBOFuaX25c0NlzfBavSs1L4gjd2k0jJplnlPAACMzsbcPiTVL5lkQdHECedWviNc
	VufQX6uKmPnpqHM5VvOM9s8XkHcSV6Nlfzmz6klgjHh6QO3Tn6MOv4QYmRjpEAmn2p3R2KUbnmF
	KY1PgcZ4eidkFUMgBZJRVnNkQcXpNeRuCpUW2ma4kodiPvxxn/HsQklP6D1Xs2MSJmqus5pRyRP
	36Zlx7sC3vQ+R9ydbK44bC4ebghVEQz3q0ecAX+rCCHcVDYlTm8mkFdk7yNDK501NmCF+QLpVMA
	kHYQuI6lkMQyxJgYkJlsu7AnfHyqD+lMnFCqMOejZYszB7VJZ4l6RijjZerc2
X-Received: by 2002:a05:690e:b8e:b0:67c:cab:bd76 with SMTP id
 956f58d0204a3-681da8faa27mr578696d50.72.1797688290328; Sat, 19 Dec 2026
 05:51:30 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 22:51:19 +0900
X-Gm-Features: Aa3M54piMkOV2HzCUOwsNBC-ifYuXnpXIVbFMaUjTsgzjyL5u4XHpB2paSq4OwY
Message-ID: <CAKbEznu0o=ffG_0x=_zaf4LJpwHkSqoEzgJDcsU93fmTG2-yZQ@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
	Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
	Jiwoo Kim <arpe1618@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

This series stands on its own: it does not depend on the asynchronous
VM_BIND series that will follow, and can be reviewed and merged
independently.

- The four map/unmap paths each order allocation, application and
  release in their own way, and the bugs this series fixes (three UAFs,
  the pvr_vm_unmap_all() hang, and others) all come from those
  differences.
- Patches 1-6 fix these bugs, and patch 7 routes every path through a
  single create -> apply -> fini sequence, so that the same kind of bug
  cannot come back.

The issues Sashiko reported all need only local changes and should not
affect the structure. So rather than sending v2 right away, I would
like to hear your thoughts first. Any feedback on the structure or the
direction is very welcome.

-- 
Thanks,
Gyeyoung
