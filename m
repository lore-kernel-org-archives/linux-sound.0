Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152217;
	b=MsvDdvTXRY0yz4z7ZmFvtb97+Vwk5J7IJegmpkK8C4CcfpvPfEmu93mY1l/mXYRj/0m2
	 71mUpbTuJe6A60ry6+PWRVUB0VQ+j5y1GTydMUbMGUQ6rFr4ufe5EVjAZaPr9s4zaOS03
	 7akd5RLmHcI1rWXUo7LIR2yE9pubgL94foZcldIyOWMHKFglfmivkVg6tymEx+es47GxL
	 UvnYW0oJpdoO88noLk4tyh4WZ9Ojo0lgDi3qaQ4nZbx+CDhQ++OgXDEeHao0Wwx4p8wYE
	 ZkjuA5jswlEwRXBgM5WR/Mt4KRFzV02cG38Y8ryYyNCgsUtbfkp/X9jakBq6yVnYaeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152217;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G91KkJQWNrOAlcxoZh5y7RHt5ClpaXMT1IGDuHAmNDY=;
	b=0NAsr8Ky5Usrf7m4MvVM1K/oJKQ/Flwql1LeWi3MSUNrMe+n4U1Rp8rrjsPI5qgjpPxj
	 MNyIJ5A/XYh2dv43oE7imtrRBeozTuqZ4X/3R8wT8rm9VMehKxupDgtY8G9WzYk7V8yGt
	 RKjb8JoaLI7RmzUSG1OaaNjkBZtM5nVjap0OjwoJS6KsCdefwNJC1pgCBt/0+XSjM5yuP
	 uJb1sAv93wl3SJ87VfnwXRU7QVoO/A/XJRWbE3HDa6l+QL5lfZJbj/K4uWlSCHE63b0D9
	 fPLMKuyZ7LFgYebxpInxbaGjj2dRGRHtxaV4tuQd/LuZzBo3n7yBTdDobTNHyrSHl8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWrKTuHb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30754606A320;
	Tue,  1 Dec 2026 19:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWrKTuHb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152216;
	b=b8oV+4fIJI/YbptwcNOz6N5LSGqzxatf3suXZ/H84TvnZQwSUSgcj4rXubrbMudArmUz
	 0k7uhz4MxUdFMmZdMeMEQWdLXZAEjpM8ccLJ+LL7Zuf8Ls8BQW7ti9HfVYeM5+Y5QKLug
	 uvbdF41Gs1G/vnapfpds7jPsxbGZPvJpcKYVbH8B2OBjTM/qNa9uxCSDU+nHiqbmrtkK0
	 d7p7zMBruKR6pBWEr4+iaJh0MeS6yty2T7fatndgwl1Np7UIVYXt89jDiMdqq6goBSRPR
	 ylPQGb4jCkKh5qpBG2d/v08Vzgo69qTqUrWQPYFB7GEQgizqy1D1tlGLOi4tki1L71A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152216;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G91KkJQWNrOAlcxoZh5y7RHt5ClpaXMT1IGDuHAmNDY=;
	b=xwcoKzcxwlzvXTUMfMJTTOY2kBzZKj2wYtrYQd+YOh7NDdo2CrCQEFXIYzc96cpcksr6
	 CRrNUl1ijClCGPvy0YZBQuq8Z0YAGdu8ufWhsv46MMfrC2lX67k73zhaMKCjoOBMSxWpO
	 ZXr2L0tti7+quwBtxYTJJywpq4tdxa8jvXDSLcFY08y6moepCpXs3+cIEZjx5ncsPfKur
	 KXP3hiug6MRi/QETlInOiXa9pKI4s4xpkmfBygUsGqCkQzjH2CDsXk415GrAzNYmb+wDV
	 TEvoMDvwbjMeQAl6H+tljFNSYdlKBeaCVzdwJ2YuXa6rAKTylabRMlMbjgMFqde92rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B1F3B1F000C1;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152216;
	bh=G91KkJQWNrOAlcxoZh5y7RHt5ClpaXMT1IGDuHAmNDY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LWrKTuHb7PkgMKRruIyyWh2XLtkFHVbKlINxHSHJH9dE0DIrGWdmpY8dSAMb9NeFi
	 tIpIVY3GbR6itATQUzUEIcPoBN1PpqeVhj+XuFIscGYygHpyYUs/FsdqmdaSXWGLqY
	 RMAu4P06xC/jZmUrT5+Bku4arBQaXqpWi53cbFMXePq6JE12D75cjFUFgmXiR3MMPw
	 5U+sHqj3n8OG0BsMjfW7YnFnyTeY1+79KpF/h8SJkO4JhyDRToPJ/1F/dxaSpfs4Vf
	 rn5SAzDs7zQppcyUIpFOExiyWR4SBO0ZY16DjosPsoS0+ex4Ay0F8KuIKsBV+mCe5V
	 KkRCJtcUmG97A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E1084EF64;
	Tue,  1 Dec 2026 19:10:12 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:07:02 +0400
Subject: [PATCH 3/6] ASoC: cs47l24: Disable runtime PM on probe failure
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
Message-Id: <20261201-s2p-asoc-rpm-v1-3-477189293ad4@mbzuai.ac.ae>
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
To: David Rhodes <david.rhodes@cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Zhang Yi <zhangyi@everest-semi.com>, Oder Chiou <oder_chiou@realtek.com>, 
 ChiYuan Huang <cy_huang@richtek.com>, 
 Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-arm-msm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152210; l=1453;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=YFPO8uCWl2z/KAhH+hb3RgKzDFsQ+BV/3ip3VZpHOSo=;
 b=2yURfKq+pAd9MD341mq/vNQ6qr44qciNRdqLK0Z/79+h05wmsDprViLY1XM5SR6nzrNZEb+vW
 vb87sDwbeQ/BvrS7TL0hgdOyB1V/aPCd1EDRHm9pMrVhYV+xk6MkxYD
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

cs47l24_probe() enables runtime PM and then requests the DSP IRQ and
registers the component. If arizona_request_irq() or
devm_snd_soc_register_component() fails, probe returns the error
without disabling runtime PM. The remove callback is not called after
a failed probe, so runtime PM stays enabled and a later probe of the
device gets the "Unbalanced pm_runtime_enable!" warning.

Disable runtime PM on the probe error paths, as wm5110_probe() does.

Fixes: 6610550c4c26 ("ASoC: cs47l24: Add driver for Cirrus Logic CS47L24 and WM1831 codecs")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/cs47l24.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/cs47l24.c b/sound/soc/codecs/cs47l24.c
index 744a610cd1af..95636e2df08d 100644
--- a/sound/soc/codecs/cs47l24.c
+++ b/sound/soc/codecs/cs47l24.c
@@ -1278,7 +1278,7 @@ static int cs47l24_probe(struct platform_device *pdev)
 				  cs47l24);
 	if (ret != 0) {
 		dev_err(&pdev->dev, "Failed to request DSP IRQ: %d\n", ret);
-		return ret;
+		goto err_pm_disable;
 	}
 
 	ret = arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 1);
@@ -1312,6 +1312,8 @@ err_spk_irqs:
 err_dsp_irq:
 	arizona_set_irq_wake(arizona, ARIZONA_IRQ_DSP_IRQ1, 0);
 	arizona_free_irq(arizona, ARIZONA_IRQ_DSP_IRQ1, cs47l24);
+err_pm_disable:
+	pm_runtime_disable(&pdev->dev);
 
 	return ret;
 }

-- 
Git-157)


