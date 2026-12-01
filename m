Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098179;
	b=DZ+T2O8YDt92u9AARkfZU+SAdRB8Fz4YjhTOwNhZJfQ6K0cyJ3DExU9/IhBdrSzzMKzf
	 33hxSl2rvL4+Zo1IsXbSnjkA6YB82vLZEZcXWgyTOtS5VZBv6mUurfwCKMigrfcLW69Z0
	 3M1VcxM6IwV+AONzE3Eh9cdqYWD2lmn7mE2VDoJUy0G6cnMzBLy41FELEBdTnzsgWZlYn
	 HRmNBP34Ahzl8NiLCb5SegeMjx/fzIOkImCiMTaWDetAf9KZlnfcAAcEFc+v3VMMiD5Dk
	 QuTSpy8sVn93LOhlRwyuGqWcxBfFLqCvFnCQHpOGiA0T40RQwliwXkSsO1J5ukEwlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098179;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=oHqlBXQP26w38BoxD8b7iA1jqwBSbcrxS8LQCIDyfSQ=;
	b=FrrNmRjAg/Cp7HMUQucU7u0CLY7itS4wiO6ljGjFRVPRfXsUIvufc3ecoW0/ARdnVa93
	 TizKS1MOvW3c9T8Y88HAMMRYtPveQlkjA6PMlwQ3Tbp1e6zOjUF7bjD1EcbOF0OOxXP49
	 wL83oKZgjb/vVkNb4XBKEhQU2zn31TZjXxL5r0wD7Wb0LhNAbi+4kJfD5sYPDXK6RSsmN
	 IL5b5ED/+8YLaJeuReCB4KwJkSkGXxxx00AWlu62rhjiNC04h89mRuouIKKj6J+xd5sUL
	 F/gO+FK0QJI63hqAFxX6Ck2tA77MzKmiCcRBiJQcoMvfTpU8l7q8vhqlIkUy4VGXtYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=egTiUwW5;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=UxiKHWLn;
	arc=none smtp.remote-ip=23.251.234.55
Received: from e234-55.smtp-out.ap-northeast-1.amazonses.com (e234-55.smtp-out.ap-northeast-1.amazonses.com [23.251.234.55])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD90606A329
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 04:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD90606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=egTiUwW5;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=UxiKHWLn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098178;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=oHqlBXQP26w38BoxD8b7iA1jqwBSbcrxS8LQCIDyfSQ=;
	b=egTiUwW5nrFJBYQrL7TDKFKAlsY/0SV62Prph3h0gAKW/ytx6hye6+37/CdwCnyn
	txd+zD6Xcm+Q6kiXQRtxL9EoVOSeAD9p2Rq4kma6loMo2fpe1yPi9cqCGZSb93XHINr
	30qz79WTqXFJmNfCMxWk2xuz1viOni7qZJS/bcn8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098178;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=oHqlBXQP26w38BoxD8b7iA1jqwBSbcrxS8LQCIDyfSQ=;
	b=UxiKHWLnaYDliOt4Ue/+wHkof3jFrpIyFexp8E5zgCsWqRUNxZxHSa1Umd7fbttX
	Wj4PnzC0Tiy1VnUDJHacYkSN0NY47KQfqEark9GC/0hWgDWZFOTw/c3Z2+OR23aaXyn
	+FCtDqKFUY6nBdNmWIlT+C9kAFldDzq9oCj2GHv8=
In-Reply-To: <awbi7CelGQ5VibWb@kekkonen.localdomain>
References: <awbi7CelGQ5VibWb@kekkonen.localdomain>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: sakari.ailus@linux.intel.com, pm@petermarshall.ca
Cc: benjamin.mugnier@foss.st.com, linux-media@vger.kernel.org
Subject: Re: media: i2c: vd55g1: correct VD55G0 register access widths
Message-ID: <010601a22fcb3bda-921eb245-1473-401f-9d05-34c3f5d2a1ff-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 04:09:38 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.55

Hi Sakari, Peter,

Agreed. Peter, please fold the width changes into your combined driver
if you reroll it. Sergey's standalone v5 already uses 16-bit accesses
for frame length and cold-start exposure, and an 8-bit access for
applied analogue gain [1].

[1] https://lore.kernel.org/r/20261114095815.74012-3-lsa.uz@pm.me

Thanks,
Jizhou
