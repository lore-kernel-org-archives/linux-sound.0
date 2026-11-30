Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079440;
	b=kDilhpOsnW5W62zep9EA6fBc+kncf5QVGunlFgFmwnW4k3oxVC4Ci6uq5KDru3vqK74E
	 de2SI1F+90QuYOdt/8TioirbezSdE+Xk3X+xld+GWzPmZ2GWrIIcX4x3FzeobADmSBJ7M
	 /kK76q+4uzXmvIZ9hyLJPxNkFuRpVZFjJgnzQahN9fvR9X26UvgSL8GTW8uMuTRAOrGqN
	 +tUr8NQ9ScTdY9l7Ui9E2K+p9XVSudkz9S3MbSUKrJGtkj3ENl+yj715f1zT+O3wkhY+o
	 KMr5Y2/12zbshp8z3W/nQ87Of5CyEPLj+9k0BJVtbxOww7bJdlbdV73E5iKYIbLI2rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079440;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=769nrE2rDP05zY+jO3/9ERwxQpEIJhEwIT0blVD2d9E=;
	b=3zCM/Ym8APM61cp7uW4vSOEDAm/f4Sxnm7nCcNxozSnzOLIeS1GlSTp5sn3HNYhg4AhV
	 pDcmiLJjyRjy2FlxuSfXFUGPB9jffe06oM8AXG3O3AxdCGKYFBKAaf4bYYt3/ZkP9YJ2h
	 lQmS+SNyBUHBodSOu/ZKOgFML0LcvsAB2G6kqSWh9eVRyBAuP7skEgU1rBvEkjzUMOoTR
	 4UY9XxU6KclORGhLhEolVtZlKuIYRXCpHoy65wkwZy8yh5tN7EBhT0C5HhyVmXYbJam/n
	 jEFS+9b1EYaFMh3gMZQH4NGTQfAzOMyzswzl6CTu/jNqSz4vu6MlxvlG2ulJPAXP3cQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h07gJYkd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6D4606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h07gJYkd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079440;
	b=ihb+yL0QNgFZO1N1abx8ESeTfLeqq17vfkU0cv6DMGA31yU4E/b6J2p0fk0c33BaLN+/
	 qztSzkAL4FefGjYQy7VTD393kSKyqJYwf6rPO4pAHkAfBiOVPlWyVr+vN/AqPDPgSN3NX
	 hzORBt3djJ0negFynhfuasLkftmiHcBl5hELQ6p2oB71GybjKJyexfVSmmCoaKaScWKAO
	 GDCT4RpH4q1idQUYzNr2XKy7OxDqjbCeSAiqY3Yy347rEYZVNgWbQ2/IIAiSMPLRPLJAH
	 VpaYgZi+86BQn8ZCa1BvOt28/z/0PmzQw6z/EzhS7O/R1x20egfHXEbVC6omzBd5ZfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079440;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=769nrE2rDP05zY+jO3/9ERwxQpEIJhEwIT0blVD2d9E=;
	b=uLHJVffbKjSoAE2Fl0uqtOEMZCAySd9Rdwj6JLZ/6zxQta0bR7cTGXCie6UkTQK8Yedc
	 NB1/OZLUklJHZwbUlBUpWWGpqizPXYSgNlC4kLvFfyQFGNMrahtN2BMTf1cNWOuWpbmf0
	 m+MaXENufmp4ghPLMIepngqWZNdm25lTnGmn+7fOQtFxIbsxCpg2PX4E7Ap+TnA+uJmNV
	 l8om/l8ZuGPYtXpTBSavkXKLDn/3//i2viZSMmZghEPE3jUaWxn72dh+8Gj9QMbMOLDij
	 9U9iaho9wKIwm+MGuqdrzmO+aguyMYCzndp1rFEQ4/EI7aJYqCT2VBCoRnsolQxafkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC56A1F00897;
	Mon, 30 Nov 2026 22:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079440;
	bh=769nrE2rDP05zY+jO3/9ERwxQpEIJhEwIT0blVD2d9E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=h07gJYkd8hFq2ZEPCMWvhPZsi41AD4jeDmf0qWeetdueIILTbLi3S21+O37/TvBVc
	 COMvnsXoYXsHaK5GrFeSC3Rdf1xq6xwT8yNjDciQj1WWh7M6slq6zhZnFSrY/6QlTo
	 BiQvGIG6CADn7Ah/54R/pupmtSReBfAM7r+bxKeSkuHvh8KC3TW+j/T30B9k5hxhHS
	 TXnH1WCkz5UEzQcIKE/Sk5rJG56pUk91UOuoGEQq/OjtgfvN83vgFvoWAJadph8AAB
	 Rvqld+O96Rc9fztdUvKWBaxG0w/SNTk5cgErfWDaYW7/Ijf19XxCvXRWE+cl+ESeGj
	 3yuZqu4ppp8sg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79BF24EAAB;
	Mon, 30 Nov 2026 22:57:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:57:10 +0400
Subject: [PATCH] ASoC: wm8993: Fix unbalanced regulator disables on remove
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
Message-Id: <20261201-s2p-d101-v1-1-84a6b2587e74@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWtiKi71KmKhNRgLpINIxLsrl
 l/yn3OBkGcSqKILPB0svMwBGEfgxnYeSHEXDDrROaI2SvSqOkxQmby0BTlrUswg5Kunns/vqm5
 +y24nctu7h/t+AG/0dcNsAAAA
X-Change-ID: 20261129-s2p-d101-968b7ecb9315
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Mark Brown <broonie@opensource.wolfsonmicro.com>, 
 patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079431; l=2350;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=9djRIuQ6ldcSeBf6TNd4Wn37SpyuytJk1R0sKhTFfIc=;
 b=/FORCWEP+9UDo0/GmUV1/T1LVguIaHd3osRGDH6ACG21yWtj5ZJNb3DUAciaTCDql57m4qnPb
 BIWFL8Vj7GJBdUxYD406i6FAuyK4eVhsBq9gsnTXkHTz4CnlWK4LaSo
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The supplies are enabled during probe only to identify and reset the
device, and disabled again before the component is registered. After
that they are owned by wm8993_set_bias_level(), which enables them on
the OFF to STANDBY transition and disables them again in OFF.

wm8993_i2c_remove() still calls regulator_bulk_disable() on top of
this. With no card bound the supplies are already off, so the regulator
core warns about unbalanced disables on every unbind. With a card bound
and the codec in STANDBY it cuts the supplies while the component is
still registered, and the later OFF transition, run when devres
unregisters the component, then warns. The error path after a failed
component registration disables them a second time in the same way.

Drop the disable from remove() and from that error path.

Fixes: bfea3abb804f ("ASoC: Move WM8993 resource acquisition and device reset to bus probe")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 sound/soc/codecs/wm8993.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/wm8993.c b/sound/soc/codecs/wm8993.c
index fbadbb33b607..f84736bb5d26 100644
--- a/sound/soc/codecs/wm8993.c
+++ b/sound/soc/codecs/wm8993.c
@@ -1729,14 +1729,13 @@ static int wm8993_i2c_probe(struct i2c_client *i2c)
 			&soc_component_dev_wm8993, &wm8993_dai, 1);
 	if (ret != 0) {
 		dev_err(&i2c->dev, "Failed to register CODEC: %d\n", ret);
-		goto err_irq;
+		if (i2c->irq)
+			free_irq(i2c->irq, wm8993);
+		return ret;
 	}
 
 	return 0;
 
-err_irq:
-	if (i2c->irq)
-		free_irq(i2c->irq, wm8993);
 err_enable:
 	regulator_bulk_disable(ARRAY_SIZE(wm8993->supplies), wm8993->supplies);
 	return ret;
@@ -1748,7 +1747,6 @@ static void wm8993_i2c_remove(struct i2c_client *i2c)
 
 	if (i2c->irq)
 		free_irq(i2c->irq, wm8993);
-	regulator_bulk_disable(ARRAY_SIZE(wm8993->supplies), wm8993->supplies);
 }
 
 static const struct i2c_device_id wm8993_i2c_id[] = {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d101-968b7ecb9315

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


