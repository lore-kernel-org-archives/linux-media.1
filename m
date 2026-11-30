Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046207;
	b=Fa0qmT3iAfk1elERfptNhdpYLWhUjBIWpgTvgscdektR53zM9XR0pxNJsYCcELM6yeDd
	 AQDGjl7AiDa7aDbNi1hgVVqUvdsYSDcEzTaZYuD86kNADrUZOJjZbt3u9mNJ4MYdCiEGx
	 2vtc2Mtzt+UzgKR/q5oIXNm80R5P486LTYs6ao7nvucRixxOSLRkg5k4aU8uY+17O87kl
	 kEjRjUP23EHk4ifLvgscK8XQ7WtZ6zj5kLgoyMBgIn+mNYtdpXBssdtHJ7HYB6ioMRhkZ
	 qzbFFvMCUyXH74PJ4Dm3RgqjvQHpLaWx2iX6n0+bNI0cn6bcpG6sSi8ldBs3n4DoKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046207;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uaRn2S0/CkDOOcddAaYc3dh1lz6XWLhU+07sIWilpR0=;
	b=sTARMhLxTBaLFUsPSamLcsKOqdbDAFLL86oSXEb2XVSDWISh3r7oKpLsUFzdGotAP4G+
	 bFB5aowAW4aDkZ/seAKpI8p1PieKW2ek8iqMUA/wlcf4aXD9meb6ynkutIqQx1efOeRUx
	 ZeTiz6FQzWnWqLf9yOMYw0P3LAG8EOpeNT5QW7fyskNgg36uxA2RGlOy91LWEE9Mo3anx
	 foDrGfRualMHIbXB8pqmPNwATSZRRwwFP9bbmesOoS6EeAz9XGd8BLzT39Q81ez3YjX3j
	 uUo8E36qB3GT4+n9gz/LeXhnjBumfd/QGdx9NuvLFKjYCwb9FeZeawBxQgRUyWZH2Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75C1F606A327
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 13:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75C1F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uaRn2S0/CkDOOcddAaYc3dh1lz6XWLhU+07sIWilpR0=; b=64NH2k4Vk2Thm
	TSLO/b38bVfJCxveMvY/UgTsVOmcQSsdf1NedPDB+eI0twGJCv9ZzJnOyA/5h2Z4
	D+NM6kWD320F0bO6GfjLlkoKWLS6+zZH9k1KnejvWQB16h7CLYf3x1p6tSWt4BVF
	xkVGnFgDoYF6i8SsEfCfA9kyijD/0c=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:8410:45b8:6483:1778:838b:6eb1])
	by hzbj-edu-front-3.icoremail.net (Coremail) with UTF8SMTPA id BbQMCkCGjgFmfQ1rN_FoAg--.45043S2;
	Mon, 30 Nov 2026 21:43:04 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: mchehab@kernel.org
Cc: hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	syzbot+09b54b89ef0ae7af3c2b@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH] media: v4l2-tpg: check bounds for SAV/EAV markers
Date: Mon, 30 Nov 2026 21:42:59 +0800
Message-Id: <20261130134259.3057600-1-26031212468@stu.xidian.edu.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BbQMCkCGjgFmfQ1rN_FoAg--.45043S2
X-Coremail-Antispam: 1UD129KBjvJXoWxCrykWF4ftw17KrWkXF1UKFg_yoW5ZrWrp3
	Z093ZFkF98tF12va1jgr48Xryqy3Z3GFyUJrW7Gw1fuw15Jw4Iva90kr1j9FWYyF1rAFWa
	y3WDAr429F4fu37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9j14x267AKxVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwCY1x0262kKe7AKxVWUAVWUtwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvf
	C2KfnxnUUI43ZEXa7VUjJ3vUUUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAQUNEWsMP9rIAgAAsQ

The SAV and EAV insertion paths write a four-byte marker at an offset
derived from the compose width. On a horizontally subsampled plane, that
offset can leave fewer than four bytes in the line. For example, a 16-pixel
chroma line has an img_width of 8 bytes, while the EAV offset can be 5.
The final marker byte then falls just beyond the line. If that line is at
the end of the final plane, the write reaches beyond the vmalloc-backed
buffer.

Check that the complete marker fits within img_width before writing it.
Skip the marker when fewer than four bytes remain. Apply the same guard to
SAV and EAV, since both paths perform the same unchecked four-byte write.

Fixes: 9991deff1ac9 ("[media] vivid-tpg: add helper functions to simplify common calculations")
Reported-by: syzbot+09b54b89ef0ae7af3c2b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=09b54b89ef0ae7af3c2b
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c | 48 ++++++++++++++++-----------
 1 file changed, 28 insertions(+), 20 deletions(-)

diff --git a/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c b/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
index e1d5c220f738..2904d7f02c0c 100644
--- a/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
+++ b/drivers/media/common/v4l2-tpg/v4l2-tpg-core.c
@@ -2417,33 +2417,41 @@ tpg_fill_plane_extras(const struct tpg_data *tpg,
 	}
 	if (tpg->insert_sav) {
 		unsigned offset = tpg_hdiv(tpg, p, tpg->compose.width / 3);
-		u8 *p = vbuf + offset;
+
 		unsigned vact = 0, hact = 0;
 
-		p[0] = 0xff;
-		p[1] = 0;
-		p[2] = 0;
-		p[3] = 0x80 | (params->sav_eav_f << 6) |
-			(vact << 5) | (hact << 4) |
-			((hact ^ vact) << 3) |
-			((hact ^ params->sav_eav_f) << 2) |
-			((params->sav_eav_f ^ vact) << 1) |
-			(hact ^ vact ^ params->sav_eav_f);
+		if (offset <= img_width && img_width - offset >= 4) {
+			u8 *p = vbuf + offset;
+
+			p[0] = 0xff;
+			p[1] = 0;
+			p[2] = 0;
+			p[3] = 0x80 | (params->sav_eav_f << 6) |
+				(vact << 5) | (hact << 4) |
+				((hact ^ vact) << 3) |
+				((hact ^ params->sav_eav_f) << 2) |
+				((params->sav_eav_f ^ vact) << 1) |
+				(hact ^ vact ^ params->sav_eav_f);
+		}
 	}
 	if (tpg->insert_eav) {
 		unsigned offset = tpg_hdiv(tpg, p, tpg->compose.width * 2 / 3);
-		u8 *p = vbuf + offset;
+
 		unsigned vact = 0, hact = 1;
 
-		p[0] = 0xff;
-		p[1] = 0;
-		p[2] = 0;
-		p[3] = 0x80 | (params->sav_eav_f << 6) |
-			(vact << 5) | (hact << 4) |
-			((hact ^ vact) << 3) |
-			((hact ^ params->sav_eav_f) << 2) |
-			((params->sav_eav_f ^ vact) << 1) |
-			(hact ^ vact ^ params->sav_eav_f);
+		if (offset <= img_width && img_width - offset >= 4) {
+			u8 *p = vbuf + offset;
+
+			p[0] = 0xff;
+			p[1] = 0;
+			p[2] = 0;
+			p[3] = 0x80 | (params->sav_eav_f << 6) |
+				(vact << 5) | (hact << 4) |
+				((hact ^ vact) << 3) |
+				((hact ^ params->sav_eav_f) << 2) |
+				((params->sav_eav_f ^ vact) << 1) |
+				(hact ^ vact ^ params->sav_eav_f);
+		}
 	}
 	if (tpg->insert_hdmi_video_guard_band) {
 		unsigned int i;

-- 
2.34.1

