Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196033;
	b=3v+xI1QBJVgNJr40vL0hjTJX6QXCDVcFS7ESYbBdGcsHME2twQ6ZazD4p3ux4WKI/aai
	 ZCI5wnn7jCEXGarB7eTe1Ysf7654i002LCpq6bB02Vr+LTMjvvvwlJxZ72PfrVedekH0n
	 tLCxZU0vzLbAbmq/ZKv8hO6WPBwGfhYl9lNafR1q6GDKW15j7Kge3EIIYB1coly4YcxhV
	 rZ/+vDdunMVMTa4mQVQFmc9XjWyOAMVm/PpPmc5FCFXzV7P+y7E7U6W5upq9t0uBehkEl
	 4QvhurDyQm6VIuBbQ6GvidnvzNrH9EOFnBk1ZzLGen7yyHK9FLlsiHuQW8yA0pIHYHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
	b=ZE73b+8qMxNe1Q4QQvyCSFFbu2c1Z2d0vRSiqp3R23wxtJiyol4E+MvWBgPtqRiQH3TC
	 qUabOQcGvqha9SpYor+GTtiKVYUlcIPpx6wGCi5NB/1Szy/riuBTnGA+O0YJiuBNJKiV6
	 3JEMO2GnxnPSxDMgdFjWxl+kEIULr1mo6zH9KHvg8ZkmiSjB3ls8UvGvUNc62SlJqIF4E
	 uRJOWE5E+ZUu+DaRb0ihOE9wlow5/nRfPtaPZx9MnDUC4ZoIsJPBvlMubbP6Uig5g5ifd
	 66f9gxY7SBp+Cj2fn36ysJ6axBq+ByD95htPLtZWQ6R93Q9JXWpzkLRjD6nObHtKleA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPL4cX7V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA83606A31A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 10:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA83606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPL4cX7V
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so3209445d50.0
        for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 02:53:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196032; cv=none;
        d=google.com; s=arc-20260327;
        b=i/jsczmaNjRL2vehvdpun0qvP8XoWSqNFy+5KYD+HevQhMyfGXBhYEaEYKQeHXavVH
         DmWdaJKXSdGsl0rPod3jbmA2N9S6PeqIyrF2R/BEhfuxN7sBwhzdBa93x0M9aro00aVc
         s9B9o0sthI4hUgJ7OgY/tW2MomFS37FEt3RV1Dej5t1PznPbJ78KsmQOGsXkK8/Vf1xS
         geVxMhOzY0W880nal7us50Y64VeEjDdZV6Tet71iOruYuJ9sxZmPJ1/MWq44Y0UrcqUv
         8446UMhgNIxA33d043S8Bqe3GsKFFsDt4WUF4RUeGpEdTBxliJtd/LBy3Ms+t6gsfpzo
         uNeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        fh=Vojyfc11m+nkHXf2+wsjaiT+NOf02jcVZTr8SgbcsS0=;
        b=J+fPnm11DANa7zG67Yda/HKe9Y82NiYmSVVlZpoiSmuANKFs9wy967zwpd6RA7tlbc
         gTrfOFuRq1o+Z87bmuWMeDwR2yR3Zui8SxGbJmqyxR8Y2ZlFmuTiA7ltjg6D6CXugcJi
         XmWO2YxYKIfi/qSVfRkudjHBdDQHtKxaQIz7R6Ih/2iS37it7qkRhPi+LDPkiDTw+yIz
         TQhmvFO3rfjvU1JhiHn91qbuFJYT8mTgosGZ6Fw4G5pSH8JoAFNpJGzQSTxHvaEpCDf7
         bzoVZS4hmTrOkyi70vDbgsxAQ5EXrJVQcS8mC1iCdXg4OOcEMpCwVNaWPfnPUxoy98yO
         E7dQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196032; x=1798800832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        b=zPL4cX7VIz0uz8lQC3We6pG4K8xzb1Y9VQL6mImebJLXqZht9ka7CPauT6MhzQQVLz
         X00htKsw5a/9oShG5v/HnkroYm0xrYmbYmCvHz2GrnKtnns1j7vLplq81ZnaKu7/yrky
         xuFK768WKqQEwQteRSW9yBcO6TMprJe9QOGjN3kKDoQUMhi478gteb5ndQd92uCA1/hc
         iNa5Jh5k7AGUrt5NHscRDuGa34a6+DVxJ9o50grRToCj6jm6bvQiyrN8ikB6Ht8QR3b4
         Pig4EdKa9tvPnpGK5n0NtHri5Zt5/uaumTRX3hqE8cA/wcaQfxfOlDT2ENin5MppEkhI
         IBrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196032; x=1798800832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        b=guTa2j5Q7Ita+O3LVdBmuQ0bRORo2SGwUdhE9CdvOxMOeU/T7X6KtzjiSRVMBomF5Z
         isyw0EkFA4f/4/X1wtXbnmhUWnFlHWzxnmQMFYTpGPyAlBZD1KcI9WizzmrOjOztebZG
         1uN6/ixSkCzqHsgW1oKFJ03EHD4ZgtIUPC8C7vJjFxuj5I9D5bXJ69s4hBJEN0vgZKvK
         X//hSa76yXO6yMWXH1HMEtEw2Wm1j+ss1QiHGt0S13r6VhId2YtbNfE56a0S4UCoPaZs
         pWfyaMUS6DnHYsle5PriKdrQzwd64DHMzRhcGUo4k5t4K8GEnSt3F/ZH+Lp7NUYE8Hqw
         aJbA==
X-Forwarded-Encrypted: i=1; AL+hErEbtf4Ws2zoHanNJs+PFdnJ0B0jExJr+KXsPzDLVNnGVh2YnbgU8MMSpC1a9B8vY2APzts5Zvbk7YZ9pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHikoeHTPaejR3cR+WW96nTor0nmPON8YdA1NAaR5zkbWWpfRx0
	dVJSMI3wikBMD8DWsoEXPvN1VqFV6H5QGZN0SbUsD8Zc6Kh4j20E6aWUQNnTGTheNSdvVq1Afp8
	tA7jPF5MJHvhjjnB6XI2AnW/tcCsbfDg=
X-Gm-Gg: AZFdTZdr4lUp8v6g9HJcqfxt/dzahxIjMfAstQACJ42fyCllOT2wgel8kA1Oqog43bq
	MuXxaDOZZjN6U5Y/3fjO+uIPapYYCRfe+qOeqXsLgvJv+tfwJsYEGxVxtNqlhaOpjQHW5+LobVr
	46QhQlQgXy9AkV3LPIBT/SI0GYY+7ByWk1Upau0VcDd7saqHLvZBCqnEx6WR9Gr3mx+aQdjaxU1
	bjsr3db1Y408KK8y1u9vN7CvY+IZBSILoVZMh6i7ZTGh6hDoN8iBJ+93BEpkBmFMqg+RPj8SadT
	VwCB8MDKcryUSl9lAKLs2VTDlpZZRQC9NcQbCCANnmdk8SSi7vOPO1IKouju5y/mrHT9KduKrr0
	+aPVl88tvMq3medzkhXRWBmIezv+jJ/+69U5f6s0dXv+Mfz4w8u2qjRMnXWaR
X-Received: by 2002:a05:690e:130d:b0:682:2f98:ebd8 with SMTP id
 956f58d0204a3-6822f98f248mr1077927d50.18.1798196032136; Fri, 25 Dec 2026
 02:53:52 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com> <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
In-Reply-To: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Fri, 25 Dec 2026 19:53:41 +0900
X-Gm-Features: Aa3M54p-G4JlzWoCs5wwGWn7X_eFEmGhXAr0sLnWovt0jP56LGe8cogjOIA6rsw
Message-ID: <CAKbEznuM0kyM_f8q9zArxZGY2FOyt7O+oqwCecFB=gFDAMrR_w@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com, 
	arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com, 
	dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org, 
	linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, luigi.santivetti@imgtec.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
	opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com, 
	sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org, 
	tzimmermann@suse.de
Content-Type: text/plain; charset="UTF-8"

Hi Ryan,
Thanks for testing.

> One small thing, VM_UNMAP on a range with no mapping went from about
> 27 us to 81 us here. That's a debug kernel and one run, so take it as a
> hint only, but it matches Sashiko's note about the flush on -ENOENT.

Yes, I see two reasons for the slowdown.

One is the unnecessary flush that Sashiko noted: v1 flushes even when
the unmap removed nothing. I'll fix it in v2 to flush only when needed.

The other is allocation. Previously, an unmap with no mapping returned
early, before allocating anything. Now everything is allocated up front,
since run_job() of the upcoming async VM_BIND cannot allocate.

This is an intentional trade-off. Only an unmap that fails anyway pays
extra, so normal use is not affected.


-- 
Thanks,
Gyeyoung
