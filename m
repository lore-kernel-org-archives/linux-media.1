Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275569;
	b=hRtJ23GqvYXOS5JYrOjrrUHovAAEcdj1tQ7iTqbiSdz/9/9MV8rvTwQgs51ABh6uz+zP
	 Ar2efUJK5M78MUU+GAMDEwSv1NTkhmIv6dnMn03doKyzd1uXlOJPJz/d9drw2S0LQKdMz
	 vsJqfYFHBZWYyhFCtb46tOzNeU7An1y/RdUqVSYdCOP/upiqL+Kzw+4MxWqoFmjWaqrY4
	 cGXMFlYKc61D0HeR1vGTgmx4fFGCmz73J5MavjS/PQ/c4JVjBeTarZZwsLjm7v5lymFgJ
	 E4ERvKnoNeMQuvd4yti7Mvy01x0pZIImCBakU85aLocfb0dNwRzjCknJZ+/96SN7GZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
	b=QMSrwTiknqfUliBG4EnHgKUN35AzTB/WWaR1v4CO5mQ2u5pjoKR8oP+3Ir8XsB1WnD6Q
	 y5buFJs9IF63izcS9VTqhbr963FkVmn2lOM+hsjP6SzMEaPL8oXCr++G4KWUH+5Kx3K++
	 Ue4ySmqzvzs1aJtveEqYmTQue8KIUX4J1pwHxibADeF03T99hTJ/OaasHoEmCF077r/R/
	 kkUc+ILl2c/eWLWyeIydY+Ap1/VGJYD5Fvnyf4dxRQwoGUdpno61XlJQxXmpO41LvhZR5
	 CoL46jJMD+rcVH2WDjrFk67IskJ/JOHjhv7pDwbvRkt6mIu0YTHKpwCU0PoNpFNMAWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD086606A31F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 19:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD086606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5361e313e63so43197491cf.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 11:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275568; cv=none;
        d=google.com; s=arc-20260327;
        b=dmEN6H1Z0qltXwQPo3YoFNUU94wrabmP62A3gX44Q+V0aw3sJyzuolphPmMDgwEOg/
         RcMtGoVlEeHJHv8L5TeW+wniyB39QZyUy6BFeC+TLBJIaeGl3RcINgm1NbLQByItQaQz
         ImXxwHbu8IF1j+WLbPhL4Wuau2g0/PmtTtFV9rPJ3aX7HgoMuMXpCBu08gDjank2PvOL
         T18I6FL7H36hhBegj4sY0IohIAtc6zuVISVjqgl+2mnsqCVFxc1PCxDzPnpbxYRSAyZr
         d7+PDOig2SGs3IEdCOnGyHrFaXw51XSzrJ7RV4MqbAwLeY7FKtn1hRO0WOGlWtBIfdzf
         D7Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        fh=08Y7omq3T5Nd5djVzh2HiBPZlKocuGByzI37ykT64qY=;
        b=HBm0Iq5O561We4cDxAj73E1MlGb3SjndyNC6qqdSw0fqMJ6ztIj75lpDO0uafYlrNs
         GJxhA66zSBS16H23OSp7sbkaV5Rs4VTJTFd94t+oOP3hbf9cCCD8cHzt2bjuxcUtEJeP
         jEGoaBBNAn9kGM1AGW5bPybn5BsCTBbu1Y4du/23qgBDw4eHVjdCcQnVprMz8FypdW2m
         rnw0yIjjPkld9FtTBVhPMNDSzOScVgpzI3QyuRvtA3CXUU+JseNuGfN6+R0Irvr3sWaH
         XP8SmLQZ00tXA4jENlhHDmOTwr7KZY9zNJs3Vo/yXLeO5/AkPQ43fgEv5rMBSKJrwDSj
         laTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275568; x=1797880368; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=hANysNNSkSOu6SHod7wWARC1X/XJUlC0uRphajW1KqC3Zy2O8EgLofHrdGClt/AZqQ
         6qPTaBJuAirEHvIjG7y250f6gTeaPIVyy1q85dE9PZVtSn2jpY8AA0hUfU3V3qFVN8FQ
         WnvAqKSK0OUcNE95yefX3L5J4OKJvcUEIge8rBkUUbRMt5RhTr50fNi49seykEAFSGhz
         rRTSr3Q1lV3o1dyMXgt0BhQW2BdhfTf/O05zH3iJ3E7XOpZGQRVbjPFRPYH2uFynPQT/
         kC/lb6F958S0qDWGsqdFF/JenTHty1Fc55qbVXiVcvXdRKuHfSmqhrmx3/wjJdzgr85b
         eheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275568; x=1797880368;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=SwNPxmcPeqyeaEalALgD66+SjjYML/XiHXwK2A/jzjgYU2SHoJDRr7Tcuj0bbTeLcR
         Gtu4DPdCP9ZH6pcpSBhKqkW/I4cT4mLUx2KcKehp2N/tGH2FhyVvaduEjb+RBKc3XDcM
         +NsfUxuKyeWJZQOYqscCRiQETuyxQFrKu7tdRM1KXu1lFtsgnJYGiW3HdbuJ9IjyeSyH
         G0j3MVA1LJyAaXqzTqs5xvwGAvAJTH6LCDlFkI5tK8p1XD95g4UFxQpGR4XdmqWbREOm
         6ADtmuLMEW9CHYCoR4uRAI3HDraUdAZfXTfjsq7fp08xHYrdQSd4mBWPodfc2T5TwL9B
         TGFQ==
X-Forwarded-Encrypted: i=1; AL+hErH0Iida3W547HLVXTNVoePNkBqVpbmpcIkmOT9BXAbw/MquzQxGEVWzhv4bP/Dcv1ZbXDFKL8sO5RN2vA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9KQwsnzeKZpDSCRfwmgZ6xn4x0Rge+Pt0qmdREWp67DxwYBOmV
	bHiLYj/jhgvoE3WCaUrqr3X4rc2W3oR3PJsZSG7N0gbvQOcrYHFyvjfP4DNXNyy3crbx8ityKQH
	DONal3QTa6EeLuBKV7S1snjMlStj1zIs=
X-Gm-Gg: AZFdTZeRd1ryYrBQANyY+UQq0UkNZOFyHTtvr4LXMMVtt+vSCh43NUTVFVMKsKJ9Myu
	e6lXRHXnLCJj54xRk2veqcOqEL8fiWYYs9vNHf5cw5UCkFQgksZcy12LdeVznIU+5oq71X3Qh7t
	DEztrbqzqACVhCTwS5/0ZL4lfjfKqHcuseU2C7wKusb7++YA/lo36ZDROSQ96XwpW3Z9jvC7XWW
	9Oob1It7a7ektqNnZjqpLJT1CB0soi9uhm4ROzFARRRGgVnYzd0NqvBnBo9o4jjCu8hbDrA4rLs
	6pvr4FZw6Nkomgur3rjsfZ7JpyJWY8NjaV87aJHjaF4mLVX2spEx5/jdPeXy3+xd2g9Vd37yOE0
	65C7wdBvNezE/8kHjurafPKcKPvfOIST/zC0XR44X8RURhxJWsd6iwLjXZBEO+MeIX7cQ7vS+OA
	==
X-Received: by 2002:a05:620a:370b:b0:93f:57c5:3e38 with SMTP id
 af79cd13be357-94afdf073eemr1541821085a.65.1797275567700; Mon, 14 Dec 2026
 11:12:47 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <cqJ7WiBeRvWjRYLwGdIA0qDGq1RTPaWvYO1E9RRwErbk-FA2z7AoYIfG621GUiq4jAOQ8BOSRob_SREUGusL6g==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com> <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
In-Reply-To: <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 20:12:36 +0100
X-Gm-Features: Aa3M54pGttlsdMrYSjP7iKj3L4ntAGBY9VxQ_4zcSDgobAoRvQikuxHtSQrrlpM
Message-ID: <CALemegFWE6V6vb9QS=iF2BS46eyZjSAAVTxS4xOwruH1x4cSbA@mail.gmail.com>
Subject: Re: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU power-off
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Appreciate the pointer. I'll drop 3/4 and rework the locking separately.

Patches 1, 2 and 4 apply cleanly without 3. I'm happy to resend
them as a v2 with the collected Reviewed-by tags if preferred.

Thanks,
Lorenzo
