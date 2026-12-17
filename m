Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516412;
	b=fLU9pdJXVBPtpckPMCMn4oEzsf8JTaAZ8Xbcug2BCMl1WeG8xYIdKvrT2vLGXRFHixEe
	 JJPZsaEzu5A1msgkiq8krPYMzFADenXibFvVKrYt6gXfVOyN3V4+T4PheSKVqF2WGanG2
	 T21FLYnEnzEoaSM78xrOmaYK4dsuXZBDa8jMtUA6HFNuxfufXL6oty63s6So6c6tWh8a/
	 mytHQyDZgEZMHf4gis2t01dw0sw3Ns/CgrIyXVxKh17Y/UIWJv9xxNpHJzKjnhGkbLxKH
	 4CdJMKg5RbnQE4nfgeaxFPg9P8/I7Hh5inDiwulzpSi/56Hxjm9Jmg3WYipLEPt5Cjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0rS3HtiFj0MZMSbm7X1WBnIXccylf0MjD/PwkNBBV50=;
	b=hIvBzdXz1kzquAk1Buk8HBijrC7heBgzXn3wfiJmZ3tFbCLgDKDZxvOxgWLpiSl+tBBv
	 GLuH4M96vibjjDlS8dQqjZM458HoxIOyOskW9NpInIfXTzRbA4ILClSCBKuftEerVjfLT
	 x8JZkia9Wi8h1MckMm5njGExuRvjmWuvVBgRnNy5j+ES6XcVTP/aYo4b7WIDsgl9cNy1n
	 RHKD5Wsen+7nK9B/0SNJrmJ1xO4RoAV5RAC0bGQ+cba+xh0RTWTNeJx1oqHi0g7KwUN1w
	 50eNU7RGb8LFbKbzx5Wc6KohMIowJOZs7RpNuZXVHfZjomhEMzrIDM2n2aBkaYZjytw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VifXDxnP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EA5606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 14:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VifXDxnP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so828896a12.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 06:06:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516411; cv=none;
        d=google.com; s=arc-20260327;
        b=TT9XruqRyVGAg9iffMIJGTId4ZYnohXUTcR1gQN0cB1wUaRoTFvzl5XGOqTZOBje1s
         r9s9WUyBNslDj13VRfu/ObumtyORDQUqoWqEVJ+HHSaVROQOmBAJVt72fwGSEGH7oKjf
         M9vSTwDqPUmZvXjmLt/wei0vyi/t0qr+tcdVFcj9Sv6Qbu2hIN03L1Oq+EkOeirnIp2S
         fkGsZU3ojgmGiw+a7Dza/wYGinLRC2Ownn+8QcMjxNGBziXd+31jiQpHQSbRFi3Ulp0i
         DGvIWrMV8RLaAH2AeI4pbYhDSewv7JYis7C7YqWwhLA5ylGABPtlpRPgQgPUxbT8q0oL
         Y6fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0rS3HtiFj0MZMSbm7X1WBnIXccylf0MjD/PwkNBBV50=;
        fh=YJoC+GMK3KLiJ26TsGWb47YHOlz81+KV1orNX5Y7Sk8=;
        b=HGjcOHOUTm29BqXDJLP7Sjuf4dnyiEB32IkpIuwNf4OhVJBltTp4pTP0qTlZtYXHkC
         JTwX9q4+DiiEOfT59MjOktTYkIjhbJdWMmyu/fgLPvAZfI8EMTEkpVeHf1uQsjHyoTgR
         30crLr+C2mVH7Z1brgC/AGcezRP/ilSjoz1pTnVyLn+gEXcW+FHrvblRtfi47Wlpb5j3
         0pHVUVJXAVkob2Nqvtr1duA5HBoetojbGczCi0El+W0KsI24te5N5yKDezPFZ3VBObtd
         0SiZDCMQlW1dPNofUN1Jc2iLyNEtIQDevOk3MLczBN4KMv7Kcd0lsYrY4DX2NFSpHm0s
         zTWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516411; x=1798121211; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rS3HtiFj0MZMSbm7X1WBnIXccylf0MjD/PwkNBBV50=;
        b=VifXDxnP5qcyAdTH0xmADV7haaoOSNULgTawsepK3XmUUNLgjvFxGURM15CiNOXG1d
         xiVfcUY/fmmcjMzPONCQe5qEaj0Htt+DHrnda+VT31vfxVOh34R057VoI9TAXWvQjZMO
         +3RmrQ1VQ94JMG14HNXYCZK17M0hEpJfQdIkvZPUKdEUQ7SR8L5ynl/VlBEHKDgm/1si
         q9kkTMmyRqSUjEiQy0sPLNHJjlOY41F6rsD/cAdylOewB/Kez+RrKrn7EAIDxd8tCrW8
         R2iv9vFnlWNoF12nCF8hO2z7xYCjVwq9SES4zmJZRysgGRwdlHPgClPwkMGJLEO7O6Ls
         /Hjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516411; x=1798121211;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0rS3HtiFj0MZMSbm7X1WBnIXccylf0MjD/PwkNBBV50=;
        b=Ub/zKl+zrZOLSZNavLGHSf3KpnEFGeY43I4wlJPsU5VJ9jEYwIjTdKv9jVMtRqG7VI
         0FEG16pyYiIL1VvZE9URPb3mUQJCS5wKlRPn6ggn5QPlrZT8/VITNpw7fihCyu4SkoqN
         pSjH9RL3guB/yJXUYVM6UiYIm4nYt9S84UjywctYS/jEQ4cp50fbtt5OkzoFyS+cCiZy
         IsG6c/WMK+MQCH1fjpxFZzONGH0KW8cSK+LB7IdR0xcf82SnH6+uPew6yHCRmVbhsXjx
         Vtyw0xfD0YjvCS4eSNKdOrp7JQDPPYIfK2alDMEPvucB82MRpM5nlv5bGanlG08TfV/0
         CsLQ==
X-Forwarded-Encrypted: i=1; AL+hErFEh/S4RRCgXrZbwRAh20+q7j1JztkLxCtRQc/xHaeOxwGrnxV1o1/25uFL3sRohwgBmAS4PgDsnEQHuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHomk3K5zuzCGLw4Y1IC2r24OdH7PikRLKD1WcjV3uiR8R7anjP
	5jXLeY/IdR3aqMcMBdKaM9kRGLlbxxV0+v/g26UU6So+VJbqLSz33YGi0CDdi19ydBQdThK+YtY
	q7wUdRXqXG7smCMgleg1htBlAkFYUDYY=
X-Gm-Gg: AZFdTZctX25bHPlUrU9wTrjyqRUo+3OXt0ccvEoX10HrdvbCJKLq/HeJk1YLwxOBGBe
	1od8SkYpYDa+6mlO/FLJ2ghDtyA7j6Pj7kf/BSna7V7qWombHSH8hlBuylQZMsxPm4fo3rxjlA5
	n7dpmkSnXoLkdVnmLvT5AcRG4wL4VdIbQ3PMqRRhhLW+Q7TcrXxtBiIoeNS9S4hwpOmDRBU62NZ
	OvlqYAKQpey/u6wFMRff3dwIV53ATntAsAHhXC/cn9g852bpXTwFOeEJjySYTSDneJPq3N2Kjce
	5lMkJicq1hHJts7RogJN6sfroWCRhlR9HIE4QLpasUWoTPKgRsCGrCPqsuIHM4VncgJ3pgrVrhi
	WYvyxpceuXU09Ti74LBxB20etrfrSoJcvsGyEJq06ceHGmSI70+uJXnrjzTMDPykNDfk3XyGJXD
	Ejrl/HZV0Y5ILJ
X-Received: by 2002:a05:6402:c43:b0:6c7:2fc6:778 with SMTP id
 4fb4d7f45d1cf-6cb36928048mr1174291a12.39.1797516410746; Thu, 17 Dec 2026
 06:06:50 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211164847.1091869-1-johnocallaghan@gmail.com> <20261217061852.95594-1-ahmetbilalyazicioglu@gmail.com>
In-Reply-To: <20261217061852.95594-1-ahmetbilalyazicioglu@gmail.com>
From: "John O'Callaghan" <johnocallaghan@gmail.com>
Date: Thu, 17 Dec 2026 14:06:38 +0000
X-Gm-Features: Aa3M54q2c2f614GGY3xtI63oKs-6gkhZ1XJcZKIvS6c1OuDb-3xs8uHxT6Qvfhc
Message-ID: <CAJGXcDNtoRGjvWPJXCC+FN78=yq6aRmFgnEEL5kF+QZ7zLnLaw@mail.gmail.com>
Subject: Re: [PATCH 0/2] media: support DVB-T on the RTL-SDR Blog V4L
To: ahmetbilalyazicioglu@gmail.com
Cc: mchehab@kernel.org, hverkuil@kernel.org, linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bilal,

Thanks for the review.

> Were you consistently getting 1 for vco_fine_tune during your tests?

I only had a few readings logged when I sent the series, so I have now
done a proper sweep with these patches applied: 234 frequencies from
174 to 862 MHz, 269 readings in total, and every one was 1. That is on
one dongle.

With that value, skipping the correction and comparing against 1 as
librtlsdr does give the same divider. I skipped it to match the
existing R828D handling.

> I suspect that device might be affected as well

I agree, the 16 MHz assumption looks wrong for the V4. I don't have
one to test either, so I left it out of this series.

Thanks,
John
