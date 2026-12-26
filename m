Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304605;
	b=wQ3X/l+eFO5sQx7PEDIQ7jxaCe2HSKgHpY0+BZ6zJ3M1p9YZ/nOHP6f0nnC/0pJvjruL
	 XHlqqkPFpIgoDU8XaSPCNsxskYm4X0TmK+qvTHv4+/o3gWqj5koQOhbTaVSi8sDtKSWky
	 8qz4pULrdsukziD2KAEMTaSZZcSz5XLfZ72XstPrNhcd+lFj9WOsPGAi+N5klVOn3vbv/
	 jhmdCPZjQrn7McRvg+9PI9OynhqXHTCiBDLas/k7FNQv5Oec0jj8oKYKf8sUyCaQz89P1
	 9I7so7N3FuUBBRNXJy3TQIxVHGcQ6AzUkpxOuQvcYfisc8bj86Qa2rjfC1sF0Xp5IPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=;
	b=x71kocSuzIjbzHCErcaN8bKkoLEMxzUTKan81X/ycwWixYiZt6APo83GYUJ5tGOCSA33
	 5vI35Mw42R+kAy/kf3+HqCN2/PJJ3d6E0TfvSUqOs+hthbFctGv0YnHVYAhpbXViqOHWB
	 2gQOhq5zFaBLL0hy6v1JOqsuB6XZ2yX2kQ8GRq5rn07ftdaB5C5kYixBMq6f2/COV0Ndb
	 JpeICg4OinICsHvDMWI2AcZtAbFTRL97TOoz3/NEKO/sDdG3kgAJtBQBnY+sIdmiHtCI1
	 UlloeKhav9Vf6+q2cS4k6n8W+L0hZzJXkHAP/veHVwWTzYwsG7DLV/w0rbPJLGpBsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HXqA/SBO";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91433606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 17:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91433606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXqA/SBO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso7618747eec.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 09:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304604; x=1798909404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=;
        b=HXqA/SBOiPc2XUPpDcGwWh8SWyLqEeire+m9F68otOX4B3ZB4RcCDKN2IPFAtx+Azj
         mTXT9gmzvNxCR+eb8xMWlDzLemYAt8XnXILEgdL5cIXHZKDmiihsXAO+UkdfDLt/oxpb
         CbSkputYfMhF4Uu41q7RdQoU8htKz8oA2IQMMMPmWYBSDV+0KHtflJ1TOOpggejfSFJ4
         DGrdI/8xjrpHbgxP178ZNTl4YBUCDZknN6XvyZ9/oTOPibsc3lWZtP52HyDDiQKoDxT/
         i2laaGB9QSaG+xha/7wPbYF9hW77pSLg5zSrX9shbTT3LS/zN2x/UnyPKZ2052U6wx6g
         UUEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304604; x=1798909404;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojypssfMUTkMzEX7fMR3a35QPIJgawf6MT7coS/N7Uw=;
        b=DW9UryibNkT4klw26Xu3Gr0OzDSuVfiB2YNDfhh9GszTOsrAvXV+4s1kP4ejlhaRHJ
         eHTUuMP9ntPfNJhtnZuT0oMdfHraEcDMarGBt6WTce+UVQCU1FHQ3SVjuI3m+drjkQ2S
         2Bx+zBOjrW72bC+NircS9GiIWprkB0ows1QYcagLuax64xQ83BimgUkM2hxQgZHZlNyX
         7A31J2g15ARHMPMD4PUq3J6mQXsj32xcfCcj4Eu/NYUUOXFqM7bD/yZQBQ/3c4progH9
         BLgmpi9JnTppYrs+E9lngKyGtelitCCOFxcSjOISC04aTTxxlX9kzp7fjwV91S4B3ZWC
         ZG6Q==
X-Gm-Message-State: AB4q+uHI7Bxtqxu0dZLw9cVvR2j4tpqLfl2PtqGsltcTnfsTEnu3MnMv
	pLL88TVo9hFfgSI4ZkknQWrLKvYIbiZU44/FvGbBtT6xC7ctMbRgsn2cETDkBf13
X-Gm-Gg: AZFdTZdXLuiURnnb5CXLwH5cqccliU8bbEGUoVofAC5bNwzQL4trX2tnBCl1OY74P4+
	5AZD12aNrVTXoXipucIild2O8YnihmFGnmEVP/sLDrTgKdw7AulWYKGaKYigLE9vP1b9K/pKAjW
	e9SFjJSBk+o3v7RDgL/ySfQCGcbgfqv9gFF07spSZeSyZgirBLEEl4aRqRYCzmz/g4gsCH3SRbj
	+FwcoqPwPTRb6Jqum9Yp3Bvlj9RCbS7V2w9yDjLQ/iUvHZE8Bqv46hsd//+wyP0fEMj5S2YK2Ub
	wt0WWUZQcmk6pWrKRnxW2uDGs90bOslndL2fcFlIXz1+d2vABNa1hv/ySI1XGbFAVkdWP3LlCNk
	NHa9O4Cp/v49Vu7uBAJD6/X+4LwvYnXopYcj6sJNqkWExyDRrRgcQptmAsNIILoRafg2Y6Crjar
	Lx9eMsCtMzvtE7T+gCu6BRJXG/6czo7fx8ecei8cpr1qYr35WixV37HvYmrSvvqywcf0lFpw8Bt
	0Q2hfhPHYoATwXjewZtZUUxfLV/LNFpffWm9xOEPTsMcGBhiN0uW+e4WjHLfJFDyKkpelYGKUmy
	oIKw7oYVy/wiXaYdfkqt8DlWjeREeO8MpX2Jpj57W3KR6GiaJZTY8o4g+tuR2ePlsqD1TzKDDsL
	wqCrX2tbXa1CuAj9Ocy1qb+G5PySrnh8jUEDfudDn7wuAjgH/
X-Received: by 2002:a05:7300:8b2c:b0:38a:b5cc:97f7 with SMTP id 5a478bee46e88-38b2787bab6mr20757092eec.28.1798304603529;
        Sat, 26 Dec 2026 09:03:23 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69829899eec.4.2026.12.26.09.03.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:03:23 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-sound@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Andrei Simion <andrei.simion@microchip.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] ASoC: mchp-i2s-mcc: Don't let signals skip the wait in hw_free
Date: Sat, 26 Dec 2026 22:32:10 +0530
Message-ID: <20261226170314.3166-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

the hw_free waits for the last samples to be transferred before it turns off
the clock, but the wait is interruptible & the result is only checked when timeout, With a signal pending, the wait returns once and clock can be cut in middle of a transfer.

So, lets make the wait uninterruptible, it is limited to 500 ms.

Fixes: b87d37d0231f ("ASoC: mchp-i2s-mcc: add driver for I2SC Multi-Channel Controller")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 sound/soc/atmel/mchp-i2s-mcc.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/sound/soc/atmel/mchp-i2s-mcc.c b/sound/soc/atmel/mchp-i2s-mcc.c
index 6a54d3d67..b6a0b46a5 100644
--- a/sound/soc/atmel/mchp-i2s-mcc.c
+++ b/sound/soc/atmel/mchp-i2s-mcc.c
@@ -301,7 +301,7 @@ static irqreturn_t mchp_i2s_mcc_interrupt(int irq, void *dev_id)
 	     (idra & MCHP_I2SMCC_INT_TXRDY_MASK(dev->channels))) ||
 	    (dev->soc->has_fifo && imrb & MCHP_I2SMCC_INT_TXFFRDY)) {
 		dev->tx_rdy = 1;
-		wake_up_interruptible(&dev->wq_txrdy);
+		wake_up(&dev->wq_txrdy);
 	}
 	if ((!dev->soc->has_fifo &&
 	     (imra & MCHP_I2SMCC_INT_RXRDY_MASK(dev->channels)) &&
@@ -309,7 +309,7 @@ static irqreturn_t mchp_i2s_mcc_interrupt(int irq, void *dev_id)
 	     (idra & MCHP_I2SMCC_INT_RXRDY_MASK(dev->channels))) ||
 	    (dev->soc->has_fifo && imrb & MCHP_I2SMCC_INT_RXFFRDY)) {
 		dev->rx_rdy = 1;
-		wake_up_interruptible(&dev->wq_rxrdy);
+		wake_up(&dev->wq_rxrdy);
 	}
 	if (dev->soc->has_fifo)
 		regmap_write(dev->regmap, MCHP_I2SMCC_IDRB, idrb);
@@ -765,9 +765,8 @@ static int mchp_i2s_mcc_hw_free(struct snd_pcm_substream *substream,
 	long err;
 
 	if (is_playback) {
-		err = wait_event_interruptible_timeout(dev->wq_txrdy,
-						       dev->tx_rdy,
-						       msecs_to_jiffies(500));
+		err = wait_event_timeout(dev->wq_txrdy, dev->tx_rdy,
+					 msecs_to_jiffies(500));
 		if (err == 0) {
 			dev_warn_once(dev->dev,
 				      "Timeout waiting for Tx ready\n");
@@ -781,9 +780,8 @@ static int mchp_i2s_mcc_hw_free(struct snd_pcm_substream *substream,
 			dev->tx_rdy = 1;
 		}
 	} else {
-		err = wait_event_interruptible_timeout(dev->wq_rxrdy,
-						       dev->rx_rdy,
-						       msecs_to_jiffies(500));
+		err = wait_event_timeout(dev->wq_rxrdy, dev->rx_rdy,
+					 msecs_to_jiffies(500));
 		if (err == 0) {
 			dev_warn_once(dev->dev,
 				      "Timeout waiting for Rx ready\n");
-- 
2.46.0

