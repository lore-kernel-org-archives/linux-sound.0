Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796347848;
	b=t6cmYOjkAqxwY9XfDdcB5OY7/3dk7mTUTQzzNBNVoi8wYgyFtgfVezEHrHT+aX1e/26R
	 SxeX5ehGzEPDHbCKZVIbBznApspDNsPKdJlJr/6RpdT5XKNNGL95HtXXCl47FPuYER3iZ
	 QLNTfZOWZAt7MmE7Q8bklsCrM2pUR9dyPw1oEUJn3lTinBfYULqmB21Z5/0mYqArX38Cu
	 lMLzubWxVXVz/qInsf2KrWjKC7mJZpXJCJaRqXPQQCKyjDBAOhd1bKjOFx7FRNPwcJYZD
	 aFWkahw2W2CUCGIA5uX9egUeMLwF6hFcXJ4BrjdZ3uCKc2yWlv8+4/01Ylh30rOSCSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796347848;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2OqqFIEgiL69jXBGvcCiQmsI3/AAcZM3fmYx3AvuFM0=;
	b=rPTavi6OzPK6e4j5OIu57HoIB8AV6IODYDB1pYCxvXJZ7/2KnpCHAPOGTn445hW04Vjo
	 Pd8kLynkdpHAqoldYwbOzn7HIV5sSlrrIH7kTJUDoQ69j4FVCY/5o9Uc0MJ14doTjvJ6/
	 Pkl0uJq8OOaj+AMgJqCYHJxnDabUpCUKRUKAfi5kdPW04CxCr04Jtpc2437uyTavlf9wS
	 HnWXx0s/KX3ef2Zib2SQG5988Be+do9Hjm7CAjeZ/x9cgW8XPlKirB4XH362djJfECGKM
	 JIFnbWZX3VqZM9eaO27pghR7uN31/TR19ASqUN70RvatDk4I4RrJWLIuztqVKr6Qi/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkSeq1iV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA09606A322;
	Fri,  4 Dec 2026 01:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkSeq1iV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796347848;
	b=epXcL7O3lvjWqbsyuQNsQ50c/+Hhyj5sojegWNg5JwulMmiuO8snz/YO6iYVs23wU5ZO
	 RDnDoCRzsogGGZydZy/qnuSt4I+t78i+U4lf/dTj1lCw4vEkSrO1B3W965oVe0BVpOQb3
	 rP0rLxKFhHPxqXwHvqF5YOmKgh1froHm+8Gb3fIED9n6VZS/4B7DBvbed15vMQ7azcgAn
	 kS+GKwnDrL++XsfsjNHtd5GaxyYmqOQakHpiKlqYmXZEAVC/ar0LbRFqgM3YCksGS0i5J
	 +AQR1W/ZK2ns2bWz5dcQVsgmmKwIUyKpAluffnrYfWwhZCrOAjFk5ltyrE5U6MK8F5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796347848;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2OqqFIEgiL69jXBGvcCiQmsI3/AAcZM3fmYx3AvuFM0=;
	b=suWYRm3wongA5eSk5CT2eLeqQRp1ZfYxAiFkl/hnR47JwswO2YfXjvWwIA6eWkkwcrYo
	 GCaSnJEy8V827YS2x2y9066g2+WRmUfTDoTyPKCyCOISwfX1OsphthjR5o8gwxc7wVa01
	 VM3EFtY0tCa+mshqRiA0pcdoJQMLtbl2jHLaVj3V+g3JJga++5SYbR0k+X16t7zEDsZm9
	 V3uZG15vqr4jZnTR5GRAEYlmyp2ad0K/zHLbLQ1IdWTDJzE/+4jxZM1528+LHY2k7lbnI
	 bPwxDIEUinq5ej7kyGqkPJYej92XwI03mZSAajAji0JdY5+KfltAvqd1a/XKxTkZcWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEC531F000C2;
	Fri,  4 Dec 2026 01:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347848;
	bh=2OqqFIEgiL69jXBGvcCiQmsI3/AAcZM3fmYx3AvuFM0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mkSeq1iV1UtkggRMN+hyqpcYFSIKggOGN6XjoiUNE5LZeQzsTOccIeLa5+qGpqUI3
	 XZ7bOCa1d6WXLGMB2ZQChjTpriWlaPsr67B24Ws+bj2lEx/pcAEmbt8HyEuJEHYhgT
	 KFbLPu5MP+ul4PlKzH6B9EFI14GNgS+h+wRcsKQxzPi+QuIK0WsUcy0NUxmFfiIT1C
	 d3uTYkBicSgr49Bh5gFSW30uraE0dC5wvcrwfXXh8Sp2UNOXBcJ6jBHZ0wOgiDNeHh
	 2j+rqgVasHoiBH7NUJ807MO2J3YkJ3wwTVhNsFXh53Ejfk9E8GzFWEhp+QfUATfa24
	 grCr9kxWnEj0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7BB9D41DAB;
	Fri,  4 Dec 2026 01:30:47 +0000 (UTC)
From: Fabricio Akio via B4 Relay <devnull+fabricioakio.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 22:30:47 -0300
Subject: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4VcpezbQJKQFX0U8pMlot2DV3bQUS
 t/dqJeB7zD/TgphKJ2bnQQrKz/nCntqKI1xvsNwribXus661ptHzJBoBIpS971Ai8mdRfB9CqH
 3VK8vwY23X/Zy/VuXYUIq3xYdxwc//JjbeAAAAA==
X-Change-ID: 20261203-madera-reset-request-d61e537c5573
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>
Cc: Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, mfd@lists.linux.dev, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796347847; l=1970;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=MeQDgS+z0+EkwxbWWmYHjoj+a4Ff93JkDnpmPo/Yxpc=;
 b=I0+Q8XEoGx8m+lhkmlKRTCS3t98ai3F4d9uiK/2xH41sMdeCZdnbxU1hgAkCDEXbvkV4PLuqV
 e0Cc8ETJc3FBdVXiUIQTlWaGKuPVVeiShtZwSjwdByZu8J0pufUY0NU
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=
X-Endpoint-Received: by B4 Relay for fabricioakio@gmail.com/20260928 with
 auth_id=1076
X-Original-From: Fabricio Akio <fabricioakio@gmail.com>
Reply-To: fabricioakio@gmail.com
Content-Transfer-Encoding: 7bit

From: Fabricio Akio <fabricioakio@gmail.com>

The reset GPIO is set by raw value, low asserting reset, and the probe
releases it after turning on the chip's core supplies. It is requested
as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
reset released.

Request the GPIO as is, then make it an output driving the line low
whatever its polarity.

Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Madera codecs")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a CS47L35, the Motorola Moto X4, with the GPIO flagged
GPIO_ACTIVE_LOW and 0.
---
 drivers/mfd/madera-core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/madera-core.c b/drivers/mfd/madera-core.c
index 2f74a8c644a3..461136e1425a 100644
--- a/drivers/mfd/madera-core.c
+++ b/drivers/mfd/madera-core.c
@@ -389,15 +389,24 @@ EXPORT_SYMBOL_GPL(madera_of_match);
 static int madera_get_reset_gpio(struct madera *madera)
 {
 	struct gpio_desc *reset;
+	int ret;
 
 	if (madera->pdata.reset)
 		return 0;
 
-	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_OUT_LOW);
+	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(reset))
 		return dev_err_probe(madera->dev, PTR_ERR(reset),
 				"Failed to request /RESET");
 
+	/* Assert reset, driving the line low whatever its polarity */
+	if (reset) {
+		ret = gpiod_direction_output(reset, gpiod_is_active_low(reset));
+		if (ret)
+			return dev_err_probe(madera->dev, ret,
+					     "Failed to assert /RESET\n");
+	}
+
 	/*
 	 * A hard reset is needed for full reset of the chip. We allow running
 	 * without hard reset only because it can be useful for early

---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-madera-reset-request-d61e537c5573

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>


