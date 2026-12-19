Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=165.227.155.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682670;
	b=kjFxV54fc5uYa0Jt76lmO+MEn1iUT28Qwe8YQzcQMAPY3YH2aNC4elTw0xr9SMmVqDBo
	 1c1n8G6/Tp7q9Nk3pDdkfS0tc62L9sV3imbHW3jwilBcMzLF2bQZom0pEHnVzJCj/k31f
	 OSDM5QL1ARMZD/SffX6C/0b7SYXObTYtn1U7WCAeVhi+GVPG3nppVrZzJHgPuJRWtd0Q0
	 HuzGzbrfbfEgk91ycCqhsaxDkcL2J/edwuzCwMDvwY29zD3Uf/YxC8I3SJM8YNqUvRIqD
	 gS6dyJ9ExOwTWr7qAT4Mw3MHOPfChXuoMUprNzwn52QjU2iWF7lzByU8rQBsNnGomsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cQtefHsw7X36/zvUKDSbZsitsSBe1VpnNhyfNVzp2Sc=;
	b=KOXjG79T05Bv1CkLy8Ank04e4mSbLruG96pKHPOJkZLU/q0JkbnS5j41kpwwX9jJYRzq
	 eC1MlTqBuhd1PkMPbcvAIMzJhY0NPLaxcQfrdtX9DnhvstGrmhjRXzfFsVp9WI6vVzu4F
	 EgWVPP7nwWsCTP1tUKzHN5PdozcI3nPXx7XwPr5HsQ1hQ8rxGAzXS3phgnVgZzBHe06sp
	 H1eSJthp3rqO+uTCZKM1f90uNqDdg/sAG3S0SSxfzoVZ4SxdIIuSH062MfQuL+OGut5ni
	 uQVU3GiVB9HjIZVDZ8JJ/z8ZDKxYzSvEetNJf9gPVVko92N+rm44JcuiSwdFNL6K0XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=165.227.155.160
Received: from zg8tmty1ljiyny4xntuumtyw.icoremail.net (zg8tmty1ljiyny4xntuumtyw.icoremail.net [165.227.155.160])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17269606A32F;
	Sat, 19 Dec 2026 12:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17269606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=cQtefHsw7X
	36/zvUKDSbZsitsSBe1VpnNhyfNVzp2Sc=; b=Sj/i9BAMOo2Bsf1UZf0VEucDqX
	yvmm8RDb/a+kr3jjS+IcXHTtAd4vI+A2NoHYc/OulU06wD0u35agNS+Sn4/QLneG
	qWxBh/rRYAWlYlJzMCqb88o2iEjMlaov1G0z8ZwXsM2PSnTtRXKvWBh5MY0TTZ47
	1g57W4h7clKPjoIGg=
Received: from stu.xidian.edu.cn (unknown [113.200.174.75])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkBWnSDYdSZrNKIFAA--.21284S2;
	Sat, 19 Dec 2026 20:17:29 +0800 (CST)
From: Xincheng Wang <26031212453@stu.xidian.edu.cn>
To: Akihiro Tsukada <tskd08@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: [PATCH] media: pt3: fix I2C command buffer overflow and copy size
Date: Sat, 19 Dec 2026 20:17:28 +0800
Message-Id: <20261219121728.307697-1-26031212453@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkBWnSDYdSZrNKIFAA--.21284S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGrW7Cr4fWr45AF1rZw18Xwb_yoW5ZF48pF
	W5u34Y9FyUta48WrsrKw45WF45Can7trZ2k3y3K3ZakrnrKrsYva4FqryYyF13KrW8u347
	JF40vrZxGF4Iqw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9vb7Iv0xC_Zr1lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r
	15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6ryUMxAIw28IcxkI7VAKI48JMxC20s
	026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_
	JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14
	v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xva
	j40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JV
	W8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0jQ6PUUUUU==
X-CM-SenderInfo: yswqjiqsrskkut6v33wo0lvxldqovvfxof0/1tbiAgUMBWslSWFiogAAso

struct pt3_i2cbuf holds PT3_I2C_MAX (4091) bytes, with cmdbuf_add()
packing two 4-bit commands per byte (buf_idx = cbuf->num_cmds / 2) and
put_end() padding cbuf->num_cmds to an even count. When buf_idx reaches
ARRAY_SIZE(cbuf->data), cmdbuf_add() stops writing to cbuf->data[] but
still increments cbuf->num_cmds unconditionally without returning an
error.

pt3_i2c_master_xfer() then calls memcpy_toio() passing cbuf->num_cmds
(the 4-bit command count) instead of cbuf->num_cmds / 2 (the byte count),
and without checking whether the translated command stream fit inside
cbuf->data[]. This copies twice as many bytes as written on normal
transfers, and on large transfers (for example via i2c-dev) reads past
cbuf->data[] and writes past the BAR2 MMIO mapping, causing a kernel
page fault Oops.

Return -EOPNOTSUPP from translate() if the translated commands exceed
ARRAY_SIZE(cbuf->data), return 0 early when num == 0, and copy
cbuf->num_cmds / 2 bytes in memcpy_toio().

Found while testing with syzkaller in QEMU. Compile-tested on x86-64
with W=1 (no physical hardware).

Fixes: f5a98f37a535 ("[media] pt3: add support for Earthsoft PT3 ISDB-S/T receiver card")
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
---
 drivers/media/pci/pt3/pt3_i2c.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/media/pci/pt3/pt3_i2c.c b/drivers/media/pci/pt3/pt3_i2c.c
index b02be789a..dac28a8bf 100644
--- a/drivers/media/pci/pt3/pt3_i2c.c
+++ b/drivers/media/pci/pt3/pt3_i2c.c
@@ -101,7 +101,7 @@ static void put_stop(struct pt3_i2cbuf *cbuf)
 
 
 /* translates msgs to internal commands for bit-banging */
-static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
+static int translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
 {
 	int i, j;
 	bool rd;
@@ -116,11 +116,16 @@ static void translate(struct pt3_i2cbuf *cbuf, struct i2c_msg *msgs, int num)
 		else
 			for (j = 0; j < msgs[i].len; j++)
 				put_byte_write(cbuf, msgs[i].buf[j]);
+		if (cbuf->num_cmds / 2 >= ARRAY_SIZE(cbuf->data))
+			return -EOPNOTSUPP;
 	}
 	if (num > 0) {
 		put_stop(cbuf);
 		put_end(cbuf);
 	}
+	if (cbuf->num_cmds / 2 > ARRAY_SIZE(cbuf->data))
+		return -EOPNOTSUPP;
+	return 0;
 }
 
 static int wait_i2c_result(struct pt3_board *pt3, u32 *result, int max_wait)
@@ -193,9 +198,12 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 {
 	struct pt3_board *pt3;
 	struct pt3_i2cbuf *cbuf;
-	int i;
+	int i, ret;
 	void __iomem *p;
 
+	if (!num)
+		return 0;
+
 	pt3 = i2c_get_adapdata(adap);
 	cbuf = pt3->i2c_buf;
 
@@ -207,9 +215,11 @@ pt3_i2c_master_xfer(struct i2c_adapter *adap, struct i2c_msg *msgs, int num)
 			return -EINVAL;
 		}
 
-	translate(cbuf, msgs, num);
+	ret = translate(cbuf, msgs, num);
+	if (ret < 0)
+		return ret;
 	memcpy_toio(pt3->regs[1] + PT3_I2C_BASE + PT3_CMD_ADDR_NORMAL / 2,
-			cbuf->data, cbuf->num_cmds);
+			cbuf->data, cbuf->num_cmds / 2);
 
 	if (send_i2c_cmd(pt3, PT3_CMD_ADDR_NORMAL) < 0)
 		return -EIO;
-- 
2.34.1

