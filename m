Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268123;
	b=a9kaQqu9X4hrniFwV96C7eB2R5EO7zmUDwAed8Vf2HryHnatbu0RFkfVxeDb3rIwnb1/
	 haI6fmfAB6Mx8nxnLcq8fvODZl+C4V+x48x9Cjw9Kr44E6DCaUO5rhgOOuVD7CdJNSDy3
	 auokPHLkMexhaQQ1rzHAgV6f1ShOsKKQ8I3/ocXGsujOcgZ90ZWweDY1ff353gXkSP69K
	 XcCTQBFCEF0HNOFU+Jus98Sv9aXzJ5Pwn//7C6jygwDcaEBSdjjBW+Jak2lz2XpP5cL/a
	 C+H9OQEsB/voNrC6NIsvrrEiBsI10SNJTSopWOeJ+RLqOEZKVBhX/j2tZ5/4O1eycjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268123;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=UThau5ootp0knS17WBDcqC2BZVvwSJVFtxz8A8AsdgQ=;
	b=tHLT7owbQ6VE5xng3TqFbpIfud9W7NVWfcGAqbGgn1S1q6pO26eZv6QBaaSq05xASqjO
	 4bwb7LCkCQ3J29YREJR9mJ0XvDvIEK0lktBvA074hq4AX7I9k3ygY6mAey3St8gHTwTfG
	 BJcIFS9/xXjp68hR/ZTYkIsQtJKqND7dL51VuOQzDo3juvIe4JR7kuQJl3pyEbc4bsdSI
	 txa5Z6JxOGPCksfpPGOxCWfFpWm+Qc4DnDFA/97avJkoAyRVu3Au6EfCZiY1mRJw/i+yP
	 kO+EtLpEtCCD+yRaFjsCi6ppiO3DWNVXDa3sqoILzar+rDMmFnF95mh0xPLa7qBri8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9526606A322;
	Thu,  3 Dec 2026 03:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9526606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowAAn+ppY4BBrPHFFAg--.29932S2;
	Thu, 03 Dec 2026 11:22:00 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Tommaso Merciai <tomm.merciai@gmail.com>,
	Martin Hecht <mhecht73@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>
Subject: Re: [PATCH] media: i2c: alvium: propagate write handshake timeouts
Date: Thu,  3 Dec 2026 11:21:58 +0800
Message-ID: <20261203032158.52278-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20260623060942.30029-1-pengpeng@iscas.ac.cn>
References: <20260623060942.30029-1-pengpeng@iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowAAn+ppY4BBrPHFFAg--.29932S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYs7AC8VAFwI0_Jr0_Gr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jw0_WrylYx0Ex4A2jsIE14v26r4j6F4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACjI8F5VA0II8E6IAqYI8I648v
	4I1l42xK82IYc2Ij64vIr41l4c8EcI0Ec7CjxVAaw2AFwI0_JF0_Jw1l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr
	1lIxAIcVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_
	JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcS
	sGvfC2KfnxnUUI43ZEXa7VUjTKZJUUUUU==
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi,

This submission was based on the write-handshake polling path, not on
a timeout observed on an Alvium camera. I have no camera model or
before/after measurement to report. Returning the polling error would
change the result of the write, so I'll leave this patch on hold
without a hardware result.

Thanks,
Pengpeng

