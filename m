Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892873;
	b=aX/iE5rC42yS4YrYOfRdlqFRMm7+PtvYUfzkAjE0pEwajRNqj5OCk5oG8GS2mPFcsf01
	 xwmMKPRB99YephnWNM1Z2u4VrCa/VR8OIhozPqs+LE1zYO4QW3umEr/PjW4WPUtRWCLrP
	 16oyeaVmulmc6YoxO7ttnHFM4HkojxPIg6+a/Rdo6FKhl33jF2owFNWDQHnSEyh6HRh03
	 CMBOAoJygYO1lFvIZUb7GUAi0dL1OzEG+qO5fhdk8rwwPaoyBWnC0Mtfrp8nYRyYk08Ow
	 qHm6Cr5t/PZntvN92ipqEYF+b8TL0RfKuXcc1PR360MHrfJYW7MOOFAcr6EBDXay3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892873;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=BA/xKw5nhveMbKoBrOhFm5j+sYooJOTWngGgn5uMJRNQu6mFhab6NdhavNh9wWBnuvWz
	 tUHnW4ZlmCGAj9GBCUD7S9F73eaHXIESWHhwm49W81cXhOoVVDHGCFOAySrG5x0/dFwT3
	 SRHyZRoMbt44Vhb5663q6I8qO623IGSqIg4XF7ueW5KcF4ctCwLbM9RYOJiAdXzyJsWiZ
	 Hm9S4NlE4EPCL2yeEy7hoWWCUMXiJdGA4zxYmuUJTLPipp6/tBZzuZ3FlUqe8qULa9cRd
	 5u+Q/BThrr2s1W/tzgy39jHlGwCrLiJQoHzHSYQc0CClH58ug5aYPWl+RRfDaC1dyww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=00gvbqUA;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BbdWXOpk;
	arc=none smtp.remote-ip=23.251.234.6
Received: from e234-6.smtp-out.ap-northeast-1.amazonses.com (e234-6.smtp-out.ap-northeast-1.amazonses.com [23.251.234.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4704D606A68E
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4704D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=00gvbqUA;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BbdWXOpk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892872;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=00gvbqUA4FPwBildpG/briYG5+r44E857pJulT4nfiKZuX+pMsQXGehlHlm+K6fj
	y7Leu+MktfOoFv/MR3522gItccN6gWKIXrF3pWmSnlITls1H+n8B2sRMwvj2fOEf92M
	KJo5QlfQOKAYVIvdTmUdWNkLHjs/qlhxFk2Ed3Q7utCV/CoGX+LFQ+gQFq1AatkoqeP
	Jz4Dx9SF/rKKGoioNSjjvDTBnNfaifUW75zi/9WA309pFSqozjCCgnX3lA38yEUXeG6
	b16YcI/2rG3SSojXJQ/kEyoStFPaKXrY2AhYbO0F1fYYB6rLZ9Wn9W9wkmotOYTw7cy
	FUPe5sMLBg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892872;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=BbdWXOpkxqK5gtZw+hvs4gQFEL0NlgGr+/TOOY9CubFtekJoD4fmfGZ7ALnVvOVI
	NmKceZA8ZGHVvyASMMDVjXLvxapW+2lquHKe/8LNT7Yq2xC6+GT/KuozRXctPwiIfrs
	j+6BFVnZwBN6i8aARsZCcLHOGU0CzXNahqlcHM/g=
From: Customer Care <care@chinamailservice.com>
To: linux-media@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8D?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f294d75-8591d5b5-2838-4357-a397-86773cd36fac-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:54:32 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.6

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8C
