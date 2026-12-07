Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641013;
	b=ll9KIexLR1jBeRkhHn576jldOlUn76UXNEJOlvsEbaxLzDQH9ZAIX1AZyiy8NaExaWdh
	 w8dDaXD8Yl5ByechfpuMR4EK+0/xvEBDOGupN5dzrlVohklscJVMj5UeC9dVxZb8/4CuP
	 G6aiUdljzpdtbKnf8c5FFv/Vmkacbo5vSKtBXZ2xxLP3mEyH4uchXoGc759kDBWDMP2f4
	 XrEhW2IywW6AAsdfGEwWSlMiNLIup/m4hMiaET8JqzF/LVdNe/6f2+J17kBklA+6JjvqQ
	 3P6tHK2xIvStFIaJ3XCoiCw67st1OeaS25rfTVdrev6lEO4PiHaWeGI7r2+ijO8hVoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
	b=IdT7OJK2fsiHuCvy3617RLVXP5GcU5Tzmd7mTrM2+QST4783/cUoACtA16Fuv97BXGYU
	 zuC2pF5ROOPzcNA3n95nuQiEdIPk2ORRQlXsftxqweeojVVn7SoMGOZJ9pN4uBeZKhLj+
	 W73w+Whz0ivXIQxGC9yxxIyQW0wCYtDBf/rwzsKMiGhJRXQdPJbnUCxGvH2TDOzTFNuXU
	 dPHmbFoeKItoIFI6o6iCkY1ki+/eHBtvkNkp5VcdO/TdHV75W2RnE8kSAvHNOAAG4jDMA
	 eGgU5W7ZN7cts13w2Rw/8bacK29g6kkoAOLDfL5t9933BbhVlzuONKrc46zETq9VYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWhTl2w;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70849606A68E
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 10:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70849606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVWhTl2w
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb67b3a18aso1770325e9.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 02:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796641012; x=1797245812; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
        b=eVWhTl2wgusM/pEkfFEiIWjHKMWYm22cAJzX5/ZFYn5Wv1AX8EyDeR4ReYC5fsGAAo
         hypPko3CxsnaSUKKia7LcxRHah4ofdGw85GrDpftgcieevo8YtN2pq0pRUfNyzTss7uJ
         ExsL2S7qALLMeUnnNLAfTyEnjCJ8bDoHES3/dojxpVhpNY5JQB1Vp4PkI3ZX6mqH0G+W
         JJUTxjn5ZwDzGpCZzBTJXCzUuS5RPnDLBGkOghGU5FTLFNAXWxjidMYaBmGfwkhI3lmz
         DYZq0+hGeEoTOmyFxgoaeYGwsOUEB9R+4b5f94DFhOwIxOpYiOg2PZIq5TpK2dQLLsdk
         q1hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641012; x=1797245812;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lWOijF2aFFUp7sJeU0P6sjJt/8Qyc4W95Vax8sxRrD0=;
        b=RKov76g3YCKKhLj5kk59LmucUOFR2R+h9WHQ6O/wYGuAyxMNq9cJ2ITx3zmmn/b619
         vt3VynIfxcjoJfbl2BkF+S7xtHj9JFeuNB6h4909Pn1O7WZ3rfHB4cowk9fDEINQcnZ1
         am0tsuzMm07kFiqRwE9YTSk2urYU8x3TsHf4AvsKW4S8zvhk8uHtcnEsM7+gbbPeNsBK
         gFPK2dZK5agpNKYnl7nFt7K6iM1pCA4j/d86aB8LYkDDSL4j3IVOfqDStltf+sFAvsxL
         14PAhU33/p2D48YDDURHwG4afP8mHJQIzx/v8hqq3EH8kmOrjiGUAg0tZP0XC0PGOAAE
         CaCA==
X-Gm-Message-State: APuU4Z+kuLOEojMEeolXhda9ZpsZZ/+xRlQghtt2DSdSgne7Uz3nzgL/
	rsVRqeHY+zwqmPVjN4GuKcTAH8rLDxQOC1BLHUrPqwoxofR4sHY8hpVKIUd2efRz
X-Gm-Gg: AZFdTZf2Y+mpYvbUSIjvAQnGE9Je1IQqf0XEfYKmDpSeUTmebxnWeZJxRqx0kum/Etx
	YeMGp/kuOrl9wct9RQLNUOzfpyJT0rAkDfbih52NPvLUrHj3GSm3DggTFFKgFmX2SsYolkUr4KE
	op8PERbyW8xLMRp81HwwzZHl515AlvvaE1J+Mn96jQ0FVP0sYE67JwJmktoazxV+Cu/twAHd8PL
	b8fXDR78J70Ura7Nrg1xVZFC21PPJ0G67LVD5h3oSy6olpl0TMeTUGmpIczddTGwtLZTLmegZIC
	O8YszBJjPVE5jBkcel3WLGv0omrh37D57berh+XXmIFrIeqDVXcuHsyR/nAkzb6Uh3voaa+bxAR
	WjwRGDlgcSovHVoj1NL/t7S3aRmv/khSKCDG7L2JAd8ewuSIiDYtloxYtFPmLTHubERsIJoHTMH
	DynvUVc+T+6gIriqMWoIq8ptA33DUphiPojR1P/+UzifePagMJvm9tsWHukuiukjAxwPOWobFTd
	62yO9q2n/lqYk6FKdxHVko2uq+lnl3SX6Avjwo58KJ2GZ5bt1oA0gZNXKFp+zNt/DFrkJ8In5iM
	xD+g6xBieV/nMF7jciZXPkooKrvYFnyaBaWRJCI1YprEnRHu3bPFXoEKVRe5M9DXlGE=
X-Received: by 2002:a7b:c356:0:b0:4bb:7ad8:99f2 with SMTP id 5b1f17b1804b1-4bbf101f248mr98522545e9.0.1796641011801;
        Mon, 07 Dec 2026 02:56:51 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm288513545e9.11.2026.12.07.02.56.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 02:56:51 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Mon,  7 Dec 2026 13:56:48 +0300
Message-ID: <20261207105649.84315-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 10:28:10AM +0300, Bilal Yazıcıoğlu wrote:
> Undo the power-up in the error path, in the same order as
> rtl2832_sdr_stop_streaming() does.

The Sashiko review [1] notes that this duplicates the teardown in
rtl2832_sdr_stop_streaming() and suggests a shared helper.

I kept it as a copy on purpose, so the fix stays small for stable. The
two paths are also not identical: stop_streaming() kills the URBs
first, while on the error path rtl2832_sdr_submit_urbs() has already
done that. If you prefer a helper, I can send a v2 or a follow-up
cleanup.

[1] https://sashiko.dev/#/patchset/20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com

Thanks,
Bilal
