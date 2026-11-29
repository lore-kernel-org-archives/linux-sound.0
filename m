Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937358;
	b=NMz6Y287uRCae+FBPFbbxg5cs3Gc+lZjQjSNpkZPR81dEiR08zEc0Mmn93in6zvVTAVp
	 s4hP7mhHCuQVvZNWsBEYOUSMtI3W1GRY6bwDsyoywD3y8aNYCHEhiFJZ8gqOsDOxFQrUC
	 rcQzc08/MbGo3PmtUZAq+ywts6zpEDZ2/C5YH2vN0+6Txkd2RlIaibjssQ3p3MmaDjby8
	 bAO3RNAVOzuCFTaJcIJKamA4/rgJFaJpVkB3jYfNC4IoxkPkbX04B78VvOtqKL3QSwe2n
	 g2U/n4jUR2Y2h8kcEprHKVLNWjOcEXqdSfhc3jJIQAlEtBIMxn3GLrbf7E65CUz3Z3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=emxu9VHJ8Unq2oP7+flqmYk8TNAmW86VcSY5zj/mEOk=;
	b=KkWj0XeMTt/kbdm1ESnxygSxoQWA7xyTy+HSmAalBhfyN05VqWQPqIFND2u038KZPOgD
	 iFPzwq34omLRsECfdFwExV42Qa3lPoEJz12Ug0KdsTjvxTQJoCNRJzfUlZU7aJ+p3zQ+U
	 uMVc6KHuH1XQynRfrg1riuB+OXd9WBHUY8jUFNEx1V0pihI6MPtFBvTw572MipNzgTeOI
	 7V+pY8KCmLzheUi2DibKV6SXhWXGJjEjPojs6l7wdUp5kJGN9x20dtQZSOM7wkv8c96Y/
	 3E5tvUuOJaoBWSwoai7b6cZJ7EAvdGTAHQK4tkLHix4/P5KCq9bVDenAiCZIAo27bOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJsQV1j8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCD4606A323
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 07:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJsQV1j8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937358;
	b=q/gBl5hGOMtm1SOuIb8XZaNHMSYCntad9/cUTO3lKzRA5W+ECNS6ssCpVDHcrcNJvfxB
	 jZewXVSQc6+1dd8UfvJVYqyBGHXQAZ6VrawZfyo0DLKsW30wh3+au55wmy+smTX9Dxp2m
	 +urvBhnHjfrwl4k9FB2V5GUsq4YpGF6i+PmZb0hpX+s1SQJfHHhRzkbMONW7zuZtCtAIY
	 Ae/vh2UvQm15zDg3vciDGa1qwejxRBvxpqwkZaV/NPSdWOHIRdCCbr+4TuXDzPUnnz3VD
	 h5Ksmnpx9FlosY/lvzvaZqb0e9oGonZsagcsqALzDuNoKGlc+/v4h5OVONeZApzpLLQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937358;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=emxu9VHJ8Unq2oP7+flqmYk8TNAmW86VcSY5zj/mEOk=;
	b=eWwaRBJzi4YgZft8BNCjdhVH/Y/WcgDwFpcEwcwjqayk1req2WCXo0Wb0lpUWZvvO14h
	 0WRnti+WmXuOv5c0CGfvpOeDZ9xsOdhh5sj4HxeGRHhrbgy2/lgzCR/Y0tr7Y4rGEG87L
	 VCwurq5nT3DT/RjkEo1J98A4Eorg87Iuz/5GLE5uR7DfzJJCUVewWEsFVz5h2ULvkigTJ
	 sQ5Ti0oZjxrLtVfOqyT7g8IO6b/hEVAIViTi6tN21+1/QeSLeI8/6Wh1IOVveNylOhOet
	 /7H+UGFj3ONkoxQXRbqTmQJMGPX9d1m0bO1NyioyP6sBOu7gSyqNhxk0w63H4D5B4sQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA74B1F0089F;
	Sun, 29 Nov 2026 07:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937358;
	bh=emxu9VHJ8Unq2oP7+flqmYk8TNAmW86VcSY5zj/mEOk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nJsQV1j86Xyqt1CdpGbAuHjQFfZROQi1K3cQo+PCjq1MLcKQwEz96jLmpJCq8PwMx
	 VEbTmfIQXNQNgJwkW+qpBEJS1OhvrzX+TAAL2aU596mGe1g1CjQcxjO7OZMvhyaQlP
	 AmOjxeH05f4bQ+9jLUiclHpy1gtGhy2pfTSfix1lYPT1LMtbn0JPc3OdV5zIffS3Ue
	 pnAi+ecZnx/ul+S6QySw2/1PT4R0PS4ZYQ5PJJxBrm1XH5Fu4G1F5w0GcRZizjTvpl
	 Kj9KCpbTbjE8YtkQr1CSvmGH+1CZQgrhPYd/c6uBnzKiyx3shH+WsZytwmIYY+Unbj
	 6G3vn+fCyxgZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 47C634E390;
	Sun, 29 Nov 2026 07:29:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:29:10 +0400
Subject: [PATCH] ASoC: codecs: tlv320adc3xxx: Add the GPIO chip with devres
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
Message-Id: <20261129-s2p-v05-v1-1-9a3802a163ee@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpp9HgKmJBDcYC6SAScXfF8
 kv+9y4QCkwCZXJBoIOFlznCpAn4sZkHUtxFA2p0xmChBFd16ExRa5wttEWb5xDrNVDP5/dU1b9
 lbyfy2zuH+34AZLs4OmsAAAA=
X-Change-ID: 20261129-s2p-v05-eb1639032388
To: Shenghao Ding <shenghao-ding@ti.com>, Kevin Lu <kevin-lu@ti.com>, 
 Baojun Xu <baojun.xu@ti.com>, Sen Wang <sen@ti.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Ricard Wanderlof <ricardw@axis.com>
Cc: linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937351; l=2252;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=oj5oIk/HFm4vllc5gDlY7YHdpmoWUW6GnI4nRAUSPbI=;
 b=OQlxb17P4ZZGfH+iXKqwNRs5UAl1yC2bXHKATFLY8SMo7KubagOd0yHDB9suEJf6eAH4pqkO8
 SGe8GN6ANB7ApdKmPPo8bbx54c+8Qh51E1c5NiDo20gWhoSTD815Rc/
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

adc3xxx_init_gpio() adds the GPIO chip with gpiochip_add_data() and
only logs a failure, and the probe error path after a failed
snd_soc_register_component() does not remove the chip. In the first
case remove calls gpiochip_remove() on a chip that was never added; in
the second the chip stays registered with its data in the devres
allocated struct adc3xxx, which is freed when probe fails.

Add the chip with devm_gpiochip_add_data() so that it is removed on
probe failure and on unbind, and drop adc3xxx_free_gpio().

Fixes: e9a3b57efd28 ("ASoC: codec: tlv320adc3xxx: New codec driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 sound/soc/codecs/tlv320adc3xxx.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/sound/soc/codecs/tlv320adc3xxx.c b/sound/soc/codecs/tlv320adc3xxx.c
index 74051795dbe5..286c5f4caf9f 100644
--- a/sound/soc/codecs/tlv320adc3xxx.c
+++ b/sound/soc/codecs/tlv320adc3xxx.c
@@ -1057,13 +1057,6 @@ static const struct gpio_chip adc3xxx_gpio_chip = {
 	.can_sleep		= 1,
 };
 
-static void adc3xxx_free_gpio(struct adc3xxx *adc3xxx)
-{
-#ifdef CONFIG_GPIOLIB
-	gpiochip_remove(&adc3xxx->gpio_chip);
-#endif
-}
-
 static void adc3xxx_init_gpio(struct adc3xxx *adc3xxx)
 {
 	int gpio, micbias;
@@ -1074,7 +1067,7 @@ static void adc3xxx_init_gpio(struct adc3xxx *adc3xxx)
 	adc3xxx->gpio_chip.parent = adc3xxx->dev;
 	adc3xxx->gpio_chip.base = -1;
 
-	ret = gpiochip_add_data(&adc3xxx->gpio_chip, adc3xxx);
+	ret = devm_gpiochip_add_data(adc3xxx->dev, &adc3xxx->gpio_chip, adc3xxx);
 	if (ret)
 		dev_err(adc3xxx->dev, "Failed to add gpios: %d\n", ret);
 
@@ -1508,7 +1501,6 @@ static void adc3xxx_i2c_remove(struct i2c_client *client)
 	struct adc3xxx *adc3xxx = i2c_get_clientdata(client);
 
 	clk_disable_unprepare(adc3xxx->mclk);
-	adc3xxx_free_gpio(adc3xxx);
 	snd_soc_unregister_component(&client->dev);
 }
 

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v05-eb1639032388

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


