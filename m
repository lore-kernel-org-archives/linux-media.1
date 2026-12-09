Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780926;
	b=jAV80+aIxPEl3XVSIs4ONoDDsmOAy8RCVqmrITtRZEnzcsFbXuUuBvmoD50lAiV9pwOt
	 MFHBqyyBa2LTVCNcnXb2N+2UWcxJ66HmtWyEMqgIbMQW/9BTzio8S6rtb4qlJBINEbwIn
	 WH3METfG42w31aEXDoErc18eufjtK1TYslBJVTo2SQIZoK9hKkozWI+IFlwc/9FgZaSWo
	 alK35WgNUATWdkxFVkkYCv8h6rzxjkPxJ/O+Xo7QsPJ1Dv4Ry2HCaS96+Vxh0bUZRIy37
	 4MWPYFlvgYU65jwWFtJOYdax1H8Wf3VS6WyL9RwQVAJ84NaQtafN4JFyiJtWmVeCK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
	b=sRR5I9Hr6Ug2dJYo/o7FXGIosXCHhGZLQh2SWZYpGVLwBiKzyoWjL8rXoZHMvk7Hh2q+
	 9mH2+s8w7l1hghopiY6dyJY/stl0uVdjKa4czrj1jOPGkRO/b/bC/K51GuggB11Ezvmn0
	 8CkxfKT52PnPkpILUBlVMEvXUfHjC8D1aBv98gJZMbAJj96N6o2rreXFc/k8aXlWhPGmz
	 THbXVH6jJGD2+KYE5WgAQ79rOcY7wfuP1CWCch70W9kjRhWbntWjEvNPq5oydLrrhMWQm
	 5wqmSqcw9LkcMKulhlC1hDxDR7ohUnTC5R5vLRHXpUbFpzI+ZpY3ftbmk4AAK2HytHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOhVaqcO;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E717606A681
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 01:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E717606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KOhVaqcO
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso333817c88.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 17:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796780925; x=1797385725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
        b=KOhVaqcOqRss6Ft0gKuQVd1G6Z9aLMkzMSO8hJ+4Bsox6p/psE9WPlCb1l2Og6YAeD
         4mrrXgFO5nxdOc17EmaMx6JozfFy8lOk8RaVEkNetNdc9goiPsIhaSUO+sqRj15oRqT5
         2KgTyFuV0N8W/fqklFckbfjj4B5HWOoRpln00RrzCe+y1L5BQEdnifCsSFiP4kXKrR+M
         fU9gZ2jYx4fyYM1y1XBkCzG+ks44xqMfGtGmU6DxT3F/uIVRiRLuwSuOdmjN80+wwf6m
         Gs/8ZL/PxuROjgOMg6DLyW3A14NqzdA1H9g3h1eD4z7YEjV+qT2s5OZSSN6RRB7UsTu8
         ZRAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780925; x=1797385725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkHpGSBWYzxx5FMiN2jh4ji3fdg5RHlVMZVhcK9uvgo=;
        b=mQzctTedJyMbkVe1TovfIoYAykSms4iJokUCogHa8Zs0vsCl94dyHZnMDiRG3bEyRy
         2qYpdlWHx1aE+JivpQE0fHYY5LwRrWYEaRVI8Ss9MlCXC2kDcJr+ElWtY06Q8gmKbaxM
         shLeppU/erGnzvZEuEPGkeVB+upIePBAKEJogOHdBMafvnIuC5ZSGSrlBP+HUJttExRk
         jsJyB5mFIfjm1sVId11RtU0ujOejtSMJ6yseIB1FRUote8vPtAx+U9K6/sZLSwlp/M3d
         5p4FFgDoZ0nD+IaHgwy5ThuoSQvUzNX2q22wXSNvB+xtpgljNJu3satT39gqYHhB9i91
         YD8g==
X-Gm-Message-State: AB4q+uEjTptkm6hmNGBlob1cd+7pSujExA5VnpDoVc+Hgq54TWOcDH92
	AhfYh5+LMIGhmiaTwj0zlnJFMQQIEs+eZ74nCfHsUnU/df8W8f4iHc4B/dJjZKuu
X-Gm-Gg: AZFdTZcs9gN21BR/pmTYBANK7dxetKGkRrrb51XUjyE+UZvv3P7wbF4FjebCWggjZ9w
	1hrXFzIrLiNWOCoCDvbnrzVj2oAFcE3mb7hX6OfhFq+0xc2XQKBoPfUTJ3ihu9t3+B/UQ0Atk6r
	c9TdYlSobsP72tEc7Qi8Xtjje7A6iTiVHDxO/DDIb6ImEYKLkmKAVtXggvTu/YHvAKQaNSz7UV7
	Lzp/KXC/WrSGL+TPv5QRjxfwg5GeEJg4vlNudxEHDune9G8DVjJf13maWxrAhfvBqTPyJ+LThGu
	FHsrIJp7SXjyT0SkTARVP2Jax6vRvnKQahUeOENqSam+lL5ZGuz/xllALwBznpbznrFQR5l2wCb
	6dBx9fhSC7ehOfpYc1jmbJZfKUBjO53fKcXrFYXYJgMruGRku3rBlrKMNXkcCIzzE2kB7u+vxo8
	2PfdzPalfleKU6M+8SWZnpbxzlNFzdt+K0HAXHqNbAFUu4RM4nTiHtkdRhUmB4CSHYWKf5oA1Sy
	fog9UwtBaxtuyI8dKd11II//eCyF9eyEfMliHDdjIIbGrpURht38NreETui+6pnAtBNaYXLgnJd
	AdFO3/juyzUxMv6RdypgWsFPgoC6rkDe4ylQvbOQhW5a0eoCsa1yRe2pUNzOs6lFgPbUWq0O0li
	MVfaePMZhCeGD
X-Received: by 2002:a05:7301:144c:b0:375:50d9:474e with SMTP id 5a478bee46e88-389bc408bdcmr1332386eec.4.1796780925045;
        Tue, 08 Dec 2026 17:48:45 -0800 (PST)
Received: from Stonking ([2401:4900:ca93:75cb:d7fa:f02a:4c73:f9b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm2057995eec.16.2026.12.08.17.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:48:44 -0800 (PST)
From: Rohinthan P <rokinthanp03@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: dw2102: validate I2C message lengths across all xfer handlers
Date: Wed,  9 Dec 2026 07:18:37 +0530
Message-ID: <20261209014837.14087-1-rokinthanp03@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Several I2C transfer handlers in dw2102 read or write msg[].buf[0..1]
without checking msg[].len first, which can cause slab out-of-bounds
reads or writes when called with short or zero-length I2C messages:

  - Check msg[].len before accessing msg[].buf in
    dw2102_serit_i2c_transfer(), dw2102_earda_i2c_transfer(),
    dw2104_i2c_transfer(), dw3101_i2c_transfer(), s6x0_i2c_transfer(),
    and su3000_i2c_transfer().
  - Fix two warning messages in dw2102_earda_i2c_transfer() case 1 that
    printed msg[1].len instead of msg[0].len, reading past a single-msg
    array.

Signed-off-by: Rohinthan P <rokinthanp03@gmail.com>
---
 drivers/media/usb/dvb-usb/dw2102.c | 61 +++++++++++++++++++++++++++---
 1 file changed, 56 insertions(+), 5 deletions(-)

diff --git a/drivers/media/usb/dvb-usb/dw2102.c b/drivers/media/usb/dvb-usb/dw2102.c
index 4fecf2f..8c24479 100644
--- a/drivers/media/usb/dvb-usb/dw2102.c
+++ b/drivers/media/usb/dvb-usb/dw2102.c
@@ -265,12 +265,20 @@ static int dw2102_serit_i2c_transfer(struct i2c_adapter *adap,
 				     msg[0].len + 2, DW210X_WRITE_MSG);
 			break;
 		case(DW2102_RC_QUERY):
+			if (msg[0].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     buf6, 2, DW210X_READ_MSG);
 			msg[0].buf[0] = buf6[0];
 			msg[0].buf[1] = buf6[1];
 			break;
 		case(DW2102_VOLTAGE_CTRL):
+			if (msg[0].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			buf6[0] = 0x30;
 			buf6[1] = msg[0].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -334,7 +342,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 
 			if (2 + msg[0].len > sizeof(obuf)) {
 				warn("i2c wr: len=%d is too big!\n",
-				     msg[1].len);
+				     msg[0].len);
 				ret = -EOPNOTSUPP;
 				goto unlock;
 			}
@@ -352,7 +360,7 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 
 			if (2 + msg[0].len > sizeof(obuf)) {
 				warn("i2c wr: len=%d is too big!\n",
-				     msg[1].len);
+				     msg[0].len);
 				ret = -EOPNOTSUPP;
 				goto unlock;
 			}
@@ -367,6 +375,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[0].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[0].buf, ibuf, 2);
@@ -375,6 +387,10 @@ static int dw2102_earda_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg ms
 		case(DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[0].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 0x30;
 			obuf[1] = msg[0].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -407,6 +423,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[j].buf, ibuf, 2);
@@ -415,6 +435,10 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 		case(DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 0x30;
 			obuf[1] = msg[j].buf[0];
 			dw210x_op_rw(d->udev, 0xb2, 0, 0,
@@ -444,8 +468,9 @@ static int dw2104_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[], i
 					     DW210X_READ_MSG);
 				memcpy(msg[j].buf, ibuf + 2, msg[j].len);
 				mdelay(10);
-			} else if (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
-				   ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55))) {
+			} else if (msg[j].len > 0 &&
+				   (((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) ||
+				    ((msg[j].buf[0] == 0xf7) && (msg[j].addr == 0x55)))) {
 				/* write firmware */
 				u8 obuf[19];
 
@@ -557,6 +582,10 @@ static int dw3101_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case(DW2102_RC_QUERY): {
 			u8 ibuf[2];
 
+			if (msg[0].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 2, DW210X_READ_MSG);
 			memcpy(msg[0].buf, ibuf, 2);
@@ -597,6 +626,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_RC_QUERY): {
 			u8 ibuf[5];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			dw210x_op_rw(d->udev, 0xb8, 0, 0,
 				     ibuf, 5, DW210X_READ_MSG);
 			memcpy(msg[j].buf, ibuf + 3, 2);
@@ -605,6 +638,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_VOLTAGE_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 2) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 1;
 			obuf[1] = msg[j].buf[1];/* off-on */
 			dw210x_op_rw(d->udev, 0x8a, 0, 0,
@@ -618,6 +655,10 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 		case (DW2102_LED_CTRL): {
 			u8 obuf[2];
 
+			if (msg[j].len < 1) {
+				ret = -EOPNOTSUPP;
+				goto unlock;
+			}
 			obuf[0] = 5;
 			obuf[1] = msg[j].buf[0];
 			dw210x_op_rw(d->udev, 0x8a, 0, 0,
@@ -647,7 +688,9 @@ static int s6x0_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 						DW210X_READ_MSG);
 				memcpy(msg[j].buf, ibuf, msg[j].len);
 				break;
-			} else if ((msg[j].buf[0] == 0xb0) && (msg[j].addr == 0x68)) {
+			} else if (msg[j].len > 0 &&
+				   (msg[j].buf[0] == 0xb0) &&
+				   (msg[j].addr == 0x68)) {
 				/* write firmware */
 				u8 obuf[19];
 
@@ -737,6 +780,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 	while (j < num) {
 		switch (msg[j].addr) {
 		case SU3000_STREAM_CTRL:
+			if (msg[j].len < 1) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = msg[j].buf[0] + 0x36;
 			state->data[1] = 3;
 			state->data[2] = 0;
@@ -745,6 +792,10 @@ static int su3000_i2c_transfer(struct i2c_adapter *adap, struct i2c_msg msg[],
 				err("i2c transfer failed.");
 			break;
 		case DW2102_RC_QUERY:
+			if (msg[j].len < 2) {
+				num = -EOPNOTSUPP;
+				break;
+			}
 			state->data[0] = 0x10;
 			if (dvb_usb_generic_rw(d, state->data, 1,
 					       state->data, 2, 0) < 0)
-- 
2.55.0

