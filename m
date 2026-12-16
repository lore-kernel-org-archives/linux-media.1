Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437080;
	b=Dnji/pQKKIczBHd8Wb74isAzkuU5WIYVmr0YPR9ZgpQ9eQLc2psvqTX2NoKbvamU6gvw
	 TKzkAQqBvtTDuaxWVTMAj9v2ayAtY6g35vP54KcZQPrVuOrIpdCUkpB7jEGiJC2nyKCOv
	 LuRda8pYy9asvAp0FI5+1iwjjmJl1rN7qfFUJm1IE8LABz85Sj0Gvycb2tVDHF/uQP+Ps
	 RfXt6l6Dq3KTbwBeAO3WpJENCJQqEfrCtX/d5fjrWMiX4qtLIfgmsyeZC1Z518mehy8Lw
	 pPlSV6AsuXcu8OHmmfvWPgFU45YW69NPTBOwTQBD5u4VrYquoE+Ye2vwggCQGldgQRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
	b=Icln2wCi/9zNDvkhMrrtrGG6e8Im4XPLb+DwaQO1KoIOgXH0avxP3XXFnaNTVAWslXlG
	 vv2M4R3D459gQitwdIAiqT1d+lC6+RG84Ui3113tMwDr7vxGfll96XPjLZJhghvsfcLYj
	 7sSi8sq58lnpiX+QpBpy9xKCJScY9oWjdWbmdyCUzknPPpGWyWuP+m9n9tegOjRtrgm5P
	 Sw+4JQVuXBlz10PA/Pa73I2NGnD8US+EYpmrjbPVQ56VopxcYjd/dra7ZvYxJSrIVo6dj
	 /vVuDeWBdPTtS0xs3/T3yfDcXUKP22bap6W01d43kPEWLNepfYAx7A5uqMKfDS0vcuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+KBA7Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29707606A338
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 16:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29707606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+KBA7Ve
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c50aaad19fbso262101966b.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 08:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437079; cv=none;
        d=google.com; s=arc-20260327;
        b=iFlP1425NCF/Haw3dL1WMRtDixEQ/iMlGUKfsJolIJqPwNX7rUGPz7K0VeQCbk7dFo
         8a8POaedobXP0d9+P7B6sNJjei3ObQ2sHgW21nGMapUr2tgGvnZQ0gfeliSa6r1NBpZE
         fOPVRhGJ6amO+tc1a948pCDZXyK+cTX36J5UiZF4xmSdylq0a5aK/LiABaSyBycNBrvs
         2mu8LrgIHVNr5bZ9HwjGMKv2n91EkkuEv1DEhT7HDTKMTpI2A7MPJ/JLW/oQzI7nzfxx
         8Nb2SpgA/FGDFpChLNrGKUYMPf1iKeEXtQBq/xw4eFQMlHg6J9b9qLFlg7n0qsvUEOcc
         q6yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        fh=Iqovr111ARo49pDb+IEd8vMsOBbrV2C9FCOMxEPyCFk=;
        b=B+QGCKg9lQlWim+nR/RP41O0vWbGdopS0Bg6loLzm8guYjiF03sK95PVSlXws9aJiK
         QdComIgxbAwjtNtIMPI9SoiXghXD+6ls3u+BiiPew5y7RN5H8nq5AO2ZiB+Ws6cmwN18
         VV7jphS9T9jPBrmqRzgO8+xwlnk0JrdS0Kr+puh7mJwg8wC9Mhj59FrX3XNOahajbaW8
         vvQ2sSwN/vCZ/VlH1M+iY1nVRxFywbHtwUsSsK0E8g1Jgi/RF8TW1nF/CizHcRxEr6Y4
         mnRtQK35b8ITAzYrBkVdYUflOvi3+3YLhCqR/pTysmjCp6Q4YQwvOGcDdXGVOyf1BPNh
         OzbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437079; x=1798041879; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        b=g+KBA7VedSo9t3EUBMAydwv4Rfj9lk9WeEiP8mMnNIy6Zqsewrh3YLnCHYQ/g1YShQ
         22GOfgIWc0oX+BfsHlQHxor8eb49k2ip7R6JotYvba6tkWBQufNk9xNKizUbeba+LrwN
         9PLjPrQOPEY1jB9jk+AbVZLGOABj+H6aFzP3aBrEXvQQNCLf+IkyHG7hSaPzc/8MylWr
         IlKWWu8DdKqa/P2Hz6EKWfrVrRTjd9apVbFOUL8vV+CfTYAQ5FpU0v0ZcXiC8Pj/QWi/
         LhYumAHQSv2x8LBIHS1BlhwRHCVJxjXVm4jX3i1//ZtWJCBs4UIdd/t4aDbT72CR4jjs
         L5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437079; x=1798041879;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        b=WeBCCxkbLvbQF8RCNoBBDE1lok3l8fSwL2CJLxbiC/FI6NGwtSaZrqE9CwofJrBZV0
         CAvx5QXGaFOcZhPIiAQKVBkT4+XUHAxOsWeja6C0CAW08XmvgLFe2GMBRLvZhnKukIv3
         XQJOxEjnmMg6XTxtEny5tJTE5pWSmPIkY32Nf0rwRp0eQY9/W3KtTpE5MoQfsoOUDbgX
         HjhBcF1DBeedmO2TUCW6piYM7JLLhJa+gRo77Cp6GPWF7A/Wg4H058B8lbpMvRfdnkKl
         U/Tm5dv8qJrD/c+TDm0MEIBWjS4oMe1RAoOeBlh7MBt1yO6GNTpUPV5EuEG3p3tzubH7
         z6Gw==
X-Gm-Message-State: AB4q+uFt1LVBpKWD9NspVbjShxRHqhnmN4yPFpyU6/T6KEHVDM76AnZ0
	N0O63iosW1ac0F9xmuS/MnnWipT4vZ1oo1ccDLtC6nKEMBorwnpTVANBf+Nbi+7HJIMh5RwyqkR
	UjMHMoq4o+RJBxLItJr06CALYslkH9aVGXvnU
X-Gm-Gg: AZFdTZfjT69ICz+avk+XTocN0Sto1f+jXaYhkt2vbXLNXugpQOP0ddScLWJK0GY7Uwo
	DODbNRSXhGWshvgzs1XHJUSo52douuHS+3Yl5261doOGkdNIvnh3fYd5QusBz6USVGI2x6wpXN+
	67b/TN4qf962ShPXzvOJ3+ri/wcaC1Wb7KVBju1rS7wki5lG4rEyFsqAfGz/2BGpOv48c+jIIXA
	AHKd03dh3p2UF0ZEGzVFNpFMC0/UpemIWQ66ZjtnsekWfmGgMAWEfEh1bvhhUQoZ5W00MOBrrt6
	V3rMKBougVFswOqYo3bNOeKE2nzvyzD4/TYfpXw8FsDjEiRTxal118FyJ6xmaAEoN3xUCX/XWUu
	JtGyegpR6olnbAvenD5gcwPXO5GEYdbTj/r0PNVmtEKKPyloCBehMtGxpmAmIVMp9DUlDCeE2v7
	pNCFQBLXU0jYqlXyRlapaXuliFlzwMlgmqPImf2Kr+
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c566e63267amr283033066b.29.1797437078335; Wed, 16 Dec 2026
 08:04:38 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <E1xSLiR-0003Hc-1M@linuxtv.org>
In-Reply-To: <E1xSLiR-0003Hc-1M@linuxtv.org>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Wed, 16 Dec 2026 17:04:27 +0100
X-Gm-Features: Aa3M54qV-eywks6tr-47RGARfVMGviCzlxT4RD1nUkHaFnx7ND2vHy_k47BP9I8
Message-ID: <CA+xk8n-vdF6c7ozP=oXsJaMjvN4L45gtkW=vvuVrcYw1WSbMow@mail.gmail.com>
Subject: Re: [media.git/next] media: em28xx: fix v4l2 use-after-free after
 failed init
To: linux-media@vger.kernel.org, stable@vger.kernel.org
Cc: syzbot@syzkaller.appspotmail.com, linuxtv-commits@linuxtv.org
Content-Type: text/plain; charset="UTF-8"

cc: stable@vger.kernel.org
