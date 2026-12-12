Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.187.173.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114346;
	b=H1/d9x/dd+JxORzarPrjUbQLm5BRAfEV8s2f+yiZVdaXpWzAvs5/cJbwdU/suGO6iRcA
	 S5AlOCkhsrIjxVq83zG7z/q6jQj5dWF2joSMfZJzyYvXvJ81Lz8LSPYWu9cAn1vMB+lrC
	 i0BXv24UaVDJ14vE1ZCwyI2I5BnEMWz0jm1RaYPyH9zyVZUCKW3e6Ay9KwJc98i1TgBBo
	 wKQ+84gby7yzH+V7BJIGKXoE2Nub3ODLmUffzu0dn3h99QQm010Z3VSy6QL9DtVEByLRB
	 zTxHmcVRMbQg7XD52MjhG2Izcom9ZiwESygcFdIzpenJxLwqzPsTA0+jb9/P4LVXiNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114346;
	h=DMARC-Filter:DKIM-Signature:X-Tenant-Id:X-Account-Id:X-Provider:
	 X-Provider-Domain:X-Relay-Id:X-Message-Id:X-Campaign-Id:Received:
	 X-TurboSMTP-Tracking:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Feedback-Id;
	bh=62zUrK3QfOTgyMxegWRJoWH5KRwZ3ckynsAoCpKDL64=;
	b=YkpGN0eApPZwVc6W+Osguq29AmME96SBu7lAAwZ26XYdoi6xD5bUKSH1yccf2jvDp8HL
	 qvAS8c4mXrELRL0K49R/lva9S0DJw3wDF0k7CApcegYb4gO8w+O/pPA2hvxWZTkxJEdG7
	 vOAW8I+azNiuuj/V/0+tk7PsKbW6pYM9ruq8q+sQnfQ4bzWx+r8ATUeqBqHAi+X0rLhrB
	 RjV45pnxrXPSmPYucx6OaQAqYEsz6jBybVKP/ML0AHOzTfAc8B3WNw3cfLiOkLNyQKpyv
	 /bmm6AVuf7/RCdw2w0ePWH/6UcewGO8KKCUMZuZekL4WKd1i2hTp6CSTGA5kOCz9CLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahyatoubali.me;
	spf=pass smtp.mailfrom=yahyatoubali.me;
	dkim=pass header.d=yahyatoubali.me header.i=@yahyatoubali.me header.a=rsa-sha256 header.s=turbo-smtp header.b=jeNuw4dV;
	arc=none smtp.remote-ip=199.187.173.45
Received: from tbjjbihbhdef.turbo-smtp.net (tbjjbihbhdef.turbo-smtp.net [199.187.173.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FE5606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 22:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahyatoubali.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahyatoubali.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yahyatoubali.me header.i=@yahyatoubali.me header.a=rsa-sha256 header.s=turbo-smtp header.b=jeNuw4dV
DKIM-Signature: v=1; a=rsa-sha256; d=yahyatoubali.me; s=turbo-smtp; c=relaxed/relaxed;
	bh=62zUrK3QfOTgyMxegWRJoWH5KRwZ3ckynsAoCpKDL64=;
	h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:
		date:date:feedback-id:feedback-id:from:from:in-reply-to:list-id:
		list-unsubscribe:list-unsubscribe-post:message-id:message-id:mime-version:
		mime-version:references:reply-to:sender:subject:subject:to:to;
	t=1797114337;
	b=jeNuw4dVpohfhjesY65rcFg2TZsaarnKUIsZlK6Dn+plPqAhr4jQtAYs4IJMq5sjMXxSCI6hK
	OtVSZrOsOXEiCmSIzNAW/A9Z650c9oaAM/i5CI5X7tChqNEpI2Iz6saFhrd+FiTs14vhxE2QBOw
	9APjiXooCbvxI/ntd/mdpac=;
X-Tenant-Id: b62cc40c-c39d-4d18-9720-3ff907fd1ee8
X-Account-Id: 26016534
X-Provider: amazonaws
X-Provider-Domain: vger.kernel.org
X-Relay-Id: 2243157132478439425
X-Message-Id: 2243157132478439424
X-Campaign-Id: 23218745c8fa91fca53f
Received: from 197.145.173.221  by turbo-smtp.com with SMTP; 12 Dec 2026 22:25:35 -0000
X-TurboSMTP-Tracking: 64-018cfb16-00001f214b86f8c2e001-001-34e128b3
From: Yahya Toubali <yahya@yahyatoubali.me>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, Yahya Toubali <yahya@yahyatoubali.me>
Subject: [PATCH] media: docs: Remove the repeated word "the"
Date: Sat, 12 Dec 2026 22:25:32 +0000
Message-ID: <20261212222532.1219033-1-yahya@yahyatoubali.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Feedback-Id: 26016534

The EOPNOTSUPP description in the DMX_REQBUFS documentation
contains the duplicated word "the":
"The  the requested I/O method is not supported".

Remove the duplicate so the sentence reads correctly.
No functional change.

Signed-off-by: Yahya Toubali <yahya@yahyatoubali.me>
---
 Documentation/userspace-api/media/dvb/dmx-reqbufs.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst b/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
index d2bb1909ec98..18810f0bbca8 100644
--- a/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
+++ b/Documentation/userspace-api/media/dvb/dmx-reqbufs.rst
@@ -72,4 +72,4 @@ appropriately. The generic error codes are described at the
 :ref:`Generic Error Codes <gen-errors>` chapter.
 
 EOPNOTSUPP
-    The  the requested I/O method is not supported.
+    The requested I/O method is not supported.
-- 
2.56.1


