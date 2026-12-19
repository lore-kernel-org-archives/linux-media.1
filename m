Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715850;
	b=c/NYLpPdr16i/sgdfmaGaFrzzajcqN8xediZonJ5xA5ccxVi01fM1lDGcY4fHg6QoDRj
	 WEIg6l4F8UKOm6v2KRN5tJLaF3gGjxMubdNl9N7KXAG1BGY3BTeMxxvVBM9psC76zyO2l
	 dQP5un0Ewe931kUcWF/923FTE9zo4xu62CCgU+4B1OjNIzwTXPu+fubnTQ7OGSXn0hc/v
	 DZJul3seI6/rpPb44lFuS2H3A0ekgSzLHEKQpcTlcgiJAE3yCJiLd14X/eMnn5EjXswkW
	 oGzsHNjd7sPpHfXpF2upmHYT80fNJxEiXMNglF2H5OO16s2HCkek6J/HfFf64hLzheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
	b=4wdqymKg1qzs1xkqguw2o/hZLaWTXBAl+ogna+8UOxkTlCublfQKkKTAzepEo79GAbrK
	 zpJQouQHgnKXjwMi1/0lHYmerzlZFVhxQT+l9ZMkbQzK+x81K6DCAR9T1D0A2/HAwUxit
	 jCp3kkAY5UPxeA+PBaEmwrad/AVQ73yArAwD5c8/2x6BfCKiSYrFHgIvSV0IGbC1ylqPC
	 KaxqKDdhFDjuMHfzw8A3iTt1t1xDu0FJCNTjanemOWdwSvQDBlZmSsfwUGIsd0QJVqp8j
	 svqOXjIa7JNsS57OLxE8FY0twUc9O0zM6ByIN1RrH0TTLitttdXR73Jg0uBW+rN9HMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmBFB7w5;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B457A606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 21:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B457A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmBFB7w5
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so1959207e0c.1
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 13:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715849; x=1798320649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
        b=lmBFB7w5ziufMfdnyyWx+UClYrdHjzy6J7h5I6UokR+hEZmnrR3TUcBVzF5HeyFT51
         oAtf0hZpTrf8M2WvP8trEei/FPObb/G6xPrWFuCJoGIJO4GmdKrZ+Jn9tPHYlbaUeEsd
         usgzMG0uBZmMTCmPuLy5y3Z50oBOa4D3tOxyiJKgYzwUt7ZgMZAxizeUchc8ti0FGCPc
         gIDQg+P1lgPccgXOEMIttEK+gd5uDMSh73n3jpTZWYUBjw1Ipo20fpVGVY16DFY1VRct
         AQrcAcxdw9n76Hxjvy9dgSnvN6W4NV5bn2X83dz85rtoRdmjg0X8SMCcQh7PhjI+6qwV
         lvPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715849; x=1798320649;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7ubKq+LPb/XbApdf912boU0cdoeIW2Cg8Pq9V1W+0E=;
        b=zJHXafBUKn1N5/aXGllQAjqze79MH60RkIdOHUpwwf1M9Ed0I4NkIzRudvuBKhrbwa
         Rr2JJxNoSOuSRHqyDFlbJrbBmtXU1NbJHW2QKW7SOMJhwd6AzPDptgmnIeZ7zX4DNZuc
         oVj+4pvf3xZSxMRPlZPqds/VbymkhgpY0OECmaFLpuE/WMOBtOSDqHsL+hS1Ofp56Yrh
         7FZJxSdBZzT6vyzQ+knEQqoFTijm65ZmzRtpTHH4/oE5dthspJzsqcU5BW5g6nhWmSJB
         WakeiHMXCpjy4pYvBeNZRK5qFtKVDW3upMBKqqSa/ic2roGOFShCJWlybBgO+nbZA9IY
         GPxQ==
X-Gm-Message-State: AB4q+uG66mSL4mccv05vxgJXNx3HuMDQ6CPER04cFlRndPrjxJAMz5En
	w48D8+QpSY85cToXgrh0Rsq0ZBYJuhstlYO8+FDYzB2Ia/EhtYT9HywK
X-Gm-Gg: AZFdTZeHMgLFT7fKaVz8aLUISfjoWl+1m5Uce68T9ilHOLsse+XTDpOUgpHa3LIv+/1
	Zr3DdShqSt4xDRnsDeetSKdPm6Z4A9EDIaAgn4HUfYzEGZCfG2jOhW0qiKRqGTc1nbf3YIiTALy
	RGNAikykiNopY4KwKbWiY2F/1MNcX4d+y+c0iBu+2y6yV9pOpHsgl7NOAgS59ZsKz8dGr6XVGEP
	h/KWy8LyCB4kqwrw3lpIlPqoosFXga90F1At8Iua9oqrmzUqsrXzu2wGdVmaONux3a3QIKVhs0l
	wrucfsz1MFaXx4c+pVoq8dmQTj3SZEAt/mn4xvKcpmfINpOaWTiOOR0MdEEXVTL0zyV9/mdEsXQ
	I0IUdjPHPPXlIZVxLAvJtED7E0O8al/+AFJ5HSZWy/l/90YURdHndsdHYodPQUttKHzq2TZlr2h
	7TI/T21PaBaUtXqb8wR2inALNLhlECzf1okebIfWisJ/sUHu5kTH5ekXW0cHiVAdsd6CQ+R05/p
	fkuWv5MRb9ziPSIVvhPdcT0Ey2tuvhuHryyM0eSoBozPrKr3+xklg9Jp0HcT7zf3/EKA//5UhqZ
	HFLM5Zj3uaWErEaTFH5Je9XiWH933swnkEs95uq53p/ke+k3tTE5mmGfZ2TNkn4EUxNOeeo7+q4
	SwsOOnc9v7vSsX699bQlznmcb+dFQ5w49bn60i0zpv8jEWVtdJoaKP6KTLhq6SKDxAN7isStMYj
	MrKg==
X-Received: by 2002:a05:6122:2891:b0:5ea:d2de:eff4 with SMTP id 71dfb90a1353d-5f1d89947cfmr880752e0c.22.1797715848592;
        Sat, 19 Dec 2026 13:30:48 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d90529c0sm624959e0c.17.2026.12.19.13.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:48 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] media: dvb-core: clear dvb_minors and drop refcount on registration error
Date: Sat, 19 Dec 2026 21:30:41 +0000
Message-ID: <20261219213041.21930-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In dvb_register_device(), dvb_minors[minor] is published via
dvb_device_get(dvbdev) before dvb_register_media_device() and
device_create() are called. If either call fails, both error paths free
dvbdev directly with kfree() without clearing dvb_minors[minor] under
minor_rwsem or releasing the kref references.

This leaves a dangling pointer in dvb_minors[minor] that dvb_device_open()
can later dereference (use-after-free), and can also free dvbdev while a
concurrent opener holds a reference.

Clear dvb_minors[minor] under minor_rwsem and release both references via
dvb_device_put() instead of calling kfree() directly, matching the
teardown pattern in dvb_remove_device() and dvb_unregister_device().

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 drivers/media/dvb-core/dvbdev.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvbdev.c
index d753d329..44a57f85 100644
--- a/drivers/media/dvb-core/dvbdev.c
+++ b/drivers/media/dvb-core/dvbdev.c
@@ -556,9 +556,13 @@ int dvb_register_device(struct dvb_adapter *adap, struct dvb_device **pdvbdev,
 			kfree(dvbdevfops);
 			kfree(new_node);
 		}
+		down_write(&minor_rwsem);
+		dvb_minors[minor] = NULL;
+		dvb_device_put(dvbdev);
+		up_write(&minor_rwsem);
 		dvb_media_device_free(dvbdev);
 		list_del(&dvbdev->list_head);
-		kfree(dvbdev);
+		dvb_device_put(dvbdev);
 		*pdvbdev = NULL;
 		mutex_unlock(&dvbdev_register_lock);
 		return ret;
@@ -575,9 +579,13 @@ int dvb_register_device(struct dvb_adapter *adap, struct dvb_device **pdvbdev,
 			kfree(dvbdevfops);
 			kfree(new_node);
 		}
+		down_write(&minor_rwsem);
+		dvb_minors[minor] = NULL;
+		dvb_device_put(dvbdev);
+		up_write(&minor_rwsem);
 		dvb_media_device_free(dvbdev);
 		list_del(&dvbdev->list_head);
-		kfree(dvbdev);
+		dvb_device_put(dvbdev);
 		*pdvbdev = NULL;
 		mutex_unlock(&dvbdev_register_lock);
 		return PTR_ERR(clsdev);
-- 
2.39.5
