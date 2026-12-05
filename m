Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453912;
	b=DkJ8J9IcDxhQp+Jl9oNNL7kQChRxaLTNYkgLj8BQBUHdjhgUkW4roCzX4C0QRvY6V56i
	 r+uSugvgkin+qffGfhxTjRp+EteP+c3Pk1Md5V34Q7RibS35snR6Ccxag/zgFxzOpgYik
	 HhrfrnHBw6jaKXQ0iR3wqUEKVcap2UwWrbRO3v/qNYmXx91ph0W3q5Cr/A4hZuQe/2BuM
	 GiJ9CSRe0kX6gy4JI6dwuT7dEWMR8BGS7QFne0o5fIE7IjNsdjcVblA8y2OmPMYt244Bc
	 gi43AYFwkzJZ2caISLzf6HsT+qEKEmVUS+CDW/uXmfHa7rwgAHIEa/1l2onEFhPJzGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
	b=K1pe7lwl9rS34NA1H7JdQX3AzONzYU9h2in+4dn7U+KfdWuIsnLTMnwoJ5t9J3gon6rj
	 CGMYOEGgZR8gTs3x4PzbVTmDn0+VOr9OaSr14PdBCLHsK1mMlxgP9Vx8NWIaYCGx7Iq3m
	 9uEor1fkseUUzJirSmNSkU7mhtLMi9OWH95Z/iMkY/uEe+wS8L4FzsVSpbSW4OaGqQir5
	 1Q7PPchy4s1id8bm7FxR14sm0Wuh4J0qm0PN/XQimhVT5f3smU7Lgz+ML0qgJjOoGxLc3
	 3gfIe+xW06G3UpUwKlR558Ga1bRJHP5bb4FXiZYITPQCoRMCdKIivXXSGfVybzuQonw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHXTEce0;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FDB606A32F
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 06:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FDB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PHXTEce0
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1217603a91.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 22:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453911; x=1797058711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=PHXTEce07/3P15hRot/mToA07GfIOdJK3gQ4Ws4vr9+RC8jTSUJrXOIDbmTP40xzVo
         u2MSinqjn7kBhMey4aN4rklUNNS8QOWK140v3G3oSJBc22ijdLQPvRGAs8juxUK+kJD6
         BAgnbrJ5MpsEzKoRjGWOUnEUvKwCSG4jnrp77k+kmf7M8tyUVzeFCcjbczU3d/Tc0m0I
         CiM1+thiwxay2l7/q9rXq1ukiyr7IqG3GfB5CtXCNDfgjF6cYxFcRmSjwn30qept6FM3
         mf38Oo+bhq6Y+mnp4npiXboy0sXIwumyPecSzSY9mb+BGrT2S/flmHvMhw9e0QmMs61z
         PjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453911; x=1797058711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4y7X1895vrSqteiR3TUFc6V19aP6fkqulI/d46KMmcs=;
        b=K4V28mzNDZ8R0efouoCVsVj2K7uSdSa4raoWor5jnKocAbrySB4bwe+9n4nt5JoxFG
         iKnWZteVKsZcNC9XdHthKhJSGf7h9vaDhGY4iIhSBjarwMBDnjzkqoRP/B0QtH1LQyrU
         3r8xn91TpBMLph0QaQOXkVtnu0U97ZJxu/J6yBnPK9DjX0IbUkd05r7gg8GPJLKYGSCY
         QGlaZJSRNSuDkn2JD5x/5oEMFdzoZ1U2ux/MQqUOuW9f99UCNnH5Wnidg6hzt4XTMX/3
         LfNGwP2D/mRs2+jBGovqM8Rvz+v3BLdcRd43cts9HM2GVnB7S+vhYUoXEgXrx+G6xHuu
         uGFA==
X-Forwarded-Encrypted: i=1; AL+hErGUN07Hmuv+osKPCTI99oL0J1nWcGhraa4KmLFZLiIl0xNdD+83iZ6NUQy2MsOnVtFeskCA1uVK4Pa7ew==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ34aXKI1vsuu2dDxQZ8BF5C/eU1wsTBT9G+X3LlZ/rurPjWzp
	YWg7dU4Jg+DOrzx3cEPkDHIz9dyOT+6o9fRBO3hYwiwAUvQ9wi1j9EcM
X-Gm-Gg: AZFdTZcdc41Pzti30cFQNWtDao3j0eH3yTSapbBZH6YofH40ID665qPWqpcR1nskOMf
	QKWG9wiZsvQoH6N2XH3MyjmNH49QVr85qDckxr0KDegFX5wFXWv9xHLjpKLADxNFxeI7itpOXe8
	jLnGoNXBOWnFdHSdYaZMc4iAjTQ57MSr5Fpwpjvqh00WT1Q6ZnaezWeQ7pA+2aZCjNBAL15p/UL
	FE+x60wBAPbFAx3NVGPqxHP47NAXqy3K/H/egQeZ+Mp4WKAPauClQSnNjNSoWnffvh3qEzmc44w
	xR0JP0nr9rTHfqJzoIRrCfze+L32upmBb1FR6eKN7h72pII8vrm+jR5GOYKxsa56l9iKj6qX2Cw
	Er/hLIWveSr3RXaF25gwUAO6mrf9NeRrim9H/yJwcRtl76vpZABLoulYpqs7lQVFVUm1fe5X3Ks
	BT2GnG0X6v+SuGjpZnUP5XgZDaph3rkMNndx50NayQLv782U+0C2o8b+35ZTeymTocgfDFR7lD5
	zgG9KjN88RT4Iz9gaNyEh4pIefzS7Gg0if18w/KL+HEvRFJ79XvsiyET723swKPMPF75vSrnv/6
	7C1/2PYuDBaB+FsdV1IQds/7bwMzlt8AzdDzOe239DuZVTXOc5s0EoRPpyuO
X-Received: by 2002:a17:90b:1846:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b5e0659d08mr3113120a91.58.1796453911478;
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm2885905b3a.15.2026.12.04.22.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:58:31 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] staging: media: atomisp: use kvcalloc() in ia_css_refcount_init()
Date: Sat,  5 Dec 2026 12:27:35 +0530
Message-ID: <20261205065735.382138-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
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

ia_css_refcount_init() was using kvmalloc() and memset(), update that to
use kvcalloc() which returns zeroed memory.

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../atomisp/pci/base/refcount/src/refcount.c     | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
index 168180f3873e..b4be21955245 100644
--- a/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
+++ b/drivers/staging/media/atomisp/pci/base/refcount/src/refcount.c
@@ -59,8 +59,6 @@ static struct ia_css_refcount_entry *refcount_find_entry(ia_css_ptr ptr,
 
 int ia_css_refcount_init(uint32_t size)
 {
-	int err = 0;
-
 	if (size == 0) {
 		ia_css_debug_dtrace(IA_CSS_DEBUG_TRACE,
 				    "%s(): Size of 0 for Ref count init!\n", __func__);
@@ -71,16 +69,12 @@ int ia_css_refcount_init(uint32_t size)
 				    "%s(): Ref count is already initialized\n", __func__);
 		return -EINVAL;
 	}
-	myrefcount.items =
-	    kvmalloc(sizeof(struct ia_css_refcount_entry) * size, GFP_KERNEL);
+	myrefcount.items = kvcalloc(size, sizeof(struct ia_css_refcount_entry), GFP_KERNEL);
 	if (!myrefcount.items)
-		err = -ENOMEM;
-	if (!err) {
-		memset(myrefcount.items, 0,
-		       sizeof(struct ia_css_refcount_entry) * size);
-		myrefcount.size = size;
-	}
-	return err;
+		return -ENOMEM;
+
+	myrefcount.size = size;
+	return 0;
 }
 
 void ia_css_refcount_uninit(void)
-- 
2.53.0

