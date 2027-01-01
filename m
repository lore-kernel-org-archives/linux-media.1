Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825398;
	b=QUh5OzJ90G3M6AV+U0tkpRAVpMZlYdmUfBghDCbhGi4MEmykIF9GiQHTqEABAXDpYsXQ
	 Z7e3cwzLN5UJk6DupemCM6IJtcEg2bJY79GwcEsYqj3cRYAyl3flBd8LNAyMboiIqp3tb
	 jd2xt7OnoaT+HMK9iTu5rZCV4EStieJl0T98AJSO3kHCN515R6dSk4nihu/NzBS63qzds
	 XqB1U0dNVMEdG2Lg234XJqPZWRMP3Vx9iTNjOLm1p+DgnCZQrxuyfpUth1S6n9YNGwhNQ
	 KBFS5Lhr7jKdWhX8fFnnsE0KMh/fLfmN7xFD5rPSYviqv1RqhPd16fbHhx2wP1dcS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3WX16xXFJwgV+vICIn4R9mSUc/yHATGumxqHcEZGYTQ=;
	b=IasM3hmH+5BDKoyLgC3amwwv1kC/cFvZo0lGQ71RqNMbSd0SXjJ0X6o1ePdqmngjuEuw
	 O2s3wGzlvKC/yUGHBgjoOlq5NyHItezpjQpHHpSqdTp7ruIWVuri2uItB7dA8w5Znz+SP
	 ZdHhNAFRgwVGgnsysNZGHp+BuMZJRhqH6PN3ytQ/zsO0VPFSK3Mzw0rVSsyUtCUXE7Y91
	 mZPL9eMfuap2Shza62d9S5QPS0KsrZwDdLyF3VCHURKv7Zwrw0RWXAjbKWzjH+ibZYIsq
	 mL1wuN0v/nTBiVadXarVGY7jdxNqduGWSPchs+JXmZX9gatNDbsmaQdj+VmlVjhPKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsoKipdZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431EF606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 17:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsoKipdZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so8643725e9.3
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 09:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825396; x=1799430196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3WX16xXFJwgV+vICIn4R9mSUc/yHATGumxqHcEZGYTQ=;
        b=QsoKipdZkiuiuab0eyD1zOBV69QnSC1K9fgVC8exMjHuxBGQi/uHPVhNMstWoL9r5j
         Glds0O7eFfVIyrCymVtiHLqUvoexKtD6HFiV263CuChCZJL4jWLTY1GD6GmBs2S2xBjc
         hve0rxUrBPuhb8L+dE5q1uc0iL/zVzk/mTgYimBLW4BSPDBT9QflXYaHaLTrzwBl6YBY
         /VVZgQOh2d4FdHtbtaRq7baoPHkXVrthMZz7lSVbEiw7ezxxcodx1D3GnU7hcndiF22E
         ffIq+DTjN7Bnr+o+7fG43VXBX4hWx0OEQGAXK44Bu1ZyMZIJ8dvJ7UHX9B4uBRFoBrRw
         eaDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825396; x=1799430196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3WX16xXFJwgV+vICIn4R9mSUc/yHATGumxqHcEZGYTQ=;
        b=eIbIfSoh3cQrf36s6FWBXiwOtxmrobsYxCu4UdJXUO5+6DL7NxZibUalye2p5X5taz
         6ajukinBnShdbsYQRbNqqNn4/ipR7J32/6kuUX3zByLgHavKIOA9lGae7IA1Go/PWYTC
         v1wm4OPrfpDdUtB8KMOCyys8NqiD9/mvKxH44jE3vFB/Ko7qTioZwnvY4l6nfMfV6Ux7
         qv5RQrC4g+p5B/c0fIgEDW56FK6e2qrdOLhWVbKFrNMLhjhwtLjqy95JrxX1bf8LH3pj
         0xPIYuHkZveu/syrBxfMlD628cTv0btkPwapoIam+85CfJgab38lJ/oYSacjzpzmqkyC
         cJ1w==
X-Gm-Message-State: AB4q+uG91INM8+uhI4HkE05ANZLfiIJJnMTZd3iNUZy5VJTAztJuH8HH
	jR0s9n+s7QTJuzkcVTkCLBF2/qA0oZgnpR1zkOhIslIFrd4E5Qmj94zj1gp/SiDEyeos7Q==
X-Gm-Gg: AZFdTZd+bmOsY4u07vKSpY/p6HOfpOXTP96mbsglZGzYEYzU3IA2n+qHc7KRPLAfXPq
	WDjVQxlH0ssaHt3UCalaG/Q7Mjcs0E/RyKz2g3TCfKta5GPICSj88WiJxtpqEcGZyTnhehzOakY
	ekaBmABcyJ0rSRIij6ErV2sk+v3X1UiRu8qG+u7S1wbqlngSAlIRl484G81iMFbp6vEx2Nxmzah
	cglySdyO1Gx3/OpnBCmJ8waMpZuzWJFIGy0W142jBRAjX7wXRgTMqW6hil3eQXdd+RYolS4cU91
	OYdyaRHlNGe7JgnvnJq0WxJajB6znXbeZ7xk8sMHZqGLkI0jsFnBCLQwoZjDDY/qRn5jWlyHn/y
	Zpg5yW9PxDigtMv1hfV12dmLc+9IQn6SSt09H6bUkWM1F0uWn3BGD3U+O501zg5aCOKMmeh6uTO
	RHnWEnswv0svofAPhz2nrTSalkwnvda4baXtAxsUK51ny5YgkYFR+ObTZTv/3GzVWpaJRoFa+iq
	gAhTqNma8U3HMBIFiUO6hTxDgdr6Ab6h6NQpCUASJZ4ysYXVwY8DPkCDWehtM6N3g6cc5Fv3LvR
	xEWw+D7SgZ7R3OELdcF8K81EC+I1k0p3HphRA0tLnczDCiV7rDr5/pGmD8YA7akrq3OphQzigl+
	KiZM4IGAoE5jdlUEChhWi
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr484568325e9.24.1798825396429;
        Fri, 01 Jan 2027 09:43:16 -0800 (PST)
Received: from scxry (mm-173-40-215-37.mfilial.dynamic.pppoe.byfly.by. [37.215.40.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm1018065075e9.14.2027.01.01.09.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:43:15 -0800 (PST)
From: Ivan Yanush <vanaanus45@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org
Subject: [PATCH 2/2] media: docs: Check open() correctly in the frontend property example
Date: Fri,  1 Jan 2027 20:42:06 +0300
Message-ID: <20270101174206.40807-2-vanaanus45@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101174206.40807-1-vanaanus45@gmail.com>
References: <20270101174206.40807-1-vanaanus45@gmail.com>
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

open() returns a negative value on failure, while zero is a valid file
descriptor. The example rejects descriptor zero and proceeds to ioctl
after open() fails, reporting an ioctl error instead of the open error.

Check for a negative return value before setting the frontend properties.

Codex identified the issue and drafted this change and commit message.
The supplied test compiles the documented example and intercepts open
and ioctl to exercise descriptors zero, three and minus one.

Fixes: e3dae8623d93 ("[media] DocBook: Add an example for using FE_SET_PROPERTY")
Signed-off-by: Ivan Yanush <vanaanus45@gmail.com>
---
 Documentation/userspace-api/media/dvb/dvbproperty.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/userspace-api/media/dvb/dvbproperty.rst b/Documentation/userspace-api/media/dvb/dvbproperty.rst
index 4247d5763..5b201c35c 100644
--- a/Documentation/userspace-api/media/dvb/dvbproperty.rst
+++ b/Documentation/userspace-api/media/dvb/dvbproperty.rst
@@ -96,7 +96,7 @@ The code that would that would do the above is show in
     {
 	int fd = open("/dev/dvb/adapter0/frontend0", O_RDWR);
 
-	if (!fd) {
+	if (fd < 0) {
 	    perror ("open");
 	    return -1;
 	}
