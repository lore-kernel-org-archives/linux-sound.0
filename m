Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079368;
	b=SNORhZxGa+2x9muDCs0/TxY8rPQbUz0edLGREmWx0pkfhnP7yuSemvl7PKXmpQDT/Ixy
	 GVJiFZMoi/EX/ANI7+VHi6dzfFRK+uNR156QE3g1X9qDrvmfQSbUNOckp3eNVDT/Sjq9N
	 X1mpM82JpdRHdxHMwD3NggS2/leOlgcRPsgs5m53a41b7ytieXxqxhWipTJHer/cGBkSp
	 N3ntG8fAoBNeTj3LWLCqHi92/UPXHKkiONNa5AUYRybCyL976X2Ojw9yHlg62WP1klve2
	 md/X8KP45by5lfPIat8FmGJqG5DSOalIxmDd9YH/iqJsknoT4xHtyIC5iPgd7vjLaPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNJp8LEG9yQGYS6/Hh65jB2AkFFcA9P6xWQy4aGMHbQ=;
	b=FMZXk2flKgrRpzY284cy33EeW8Up5q+JhYhSLX7Ct1xuisS0MCMdvySYBeyhecnbXp44
	 +8qREjZXXQcUDd47KHUl8PpLnhRKUHUuElKQ/CW2QfcQAHkvQpAbI5aL1S2PaDCFD5qSI
	 mjob92jsrffiyLfuEg7MpJOhbg9uGLq3o1QWp9OoQv/gwxEzi9zKH+cbyOrZbUcxiYb1q
	 6U09+UyJ7bdTpED+c9evky6IdWFKl2mL6KHjeU29llz19Vjwdy1uANDHYS3QaTcRcH2R2
	 5eoWccXnTJ+SOGb8Yeg9ZujfJSoICugx4276yaUdLyiGRzv8Vs8NV29Y9G4uYeQiLng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R21FzU4L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE31606A31A
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R21FzU4L
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079367;
	b=w/AkTlIyPS5Qn7OPnoV0TIUh2rWf0gZczFwKNBdv91U4Y0YMx2EKlX68ejYHcMD7Bage
	 BaRAqTOwnv22FL8UhyElVeu3fXJXfP1aDdvzFO5dr7XMuFEnKAsQUWqePKar1Z4Mkvt+L
	 t8CBRWyG66SEgtHYFqLXkgM4DtaZp24rxLIeG4lLNMEO5/GI0i0jvf6lQGYJk/1gLqVFW
	 05JyzbBG+EXgyZFpga55LC4VQE1Z+4zuIK9oh395y0KFGQ2vbwRvnU5y3bN/NHNBToh/z
	 Ga2f7LbOfaTdY3/fCH3bhM9URUTgnOyF+mFrB0e6CiMPOiPziV7636jIy/jXvhkSMpA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zNJp8LEG9yQGYS6/Hh65jB2AkFFcA9P6xWQy4aGMHbQ=;
	b=kE7h+//4STiFq9m0ILqTppgPEKt8UW7+2CMS/Zg+Oia85+zFFiSnKswPSoCOPBaAdfEJ
	 VLsEMyo7vifbLXXPiht3mTIXsH2yLT/621y9+OMeDFd7sYbrueJ+wx5Rp27YY2xV/ap5g
	 LyYVeLTBCte1mu3HJ2rm5KgZWf6VYv+6HwsXjey6gh/gJr6B8C3HtLjDxeKUuHJrn0955
	 ogH1S8dVusdm/ECJFFFpx8nZutvxrJmu0WidC11LrgF44sxwZvQi2jV1/16n2zD7iXKdX
	 34asvmjeyE2hp+EMusGkkxl2l0bobCXHDIoEITocKndlqclhtW99lbdZFMi8w/GkF2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD3341F000C1;
	Mon, 30 Nov 2026 22:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079367;
	bh=zNJp8LEG9yQGYS6/Hh65jB2AkFFcA9P6xWQy4aGMHbQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R21FzU4LRpAZvdLOeBpnT48HWMDEYDZIenINwBC6GRYRoI7tiZoTynutak+tLFvlU
	 VfQSRMCBmcue6JMxiuliIGcf8DBRu0OECFQ2TTLJDPs6XyL2q2Du0EyAaHG0OeZac7
	 uVEYPXH2LAr8xY88tV/HEoHwBkhVGCrIM/HLX069I8UPSd6KNnVT0mVe69qYtADYms
	 1RNEvIMQt3Pjy+0TkL6IaVa47iJbVQqEx2CArQw0jY6A+kK7iDsp12Q6hXunB8UzKl
	 8qrHrjECITEWWVHnskJ+A4SWP5/e398WoW2bcIFJcuhbpOzgKRQK64n/PdhALJydUx
	 ysNOQVdTCPWYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4AFC74EAAB;
	Mon, 30 Nov 2026 22:56:03 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:56:00 +0400
Subject: [PATCH] ASoC: rockchip: rockchip_sai: Fix hclk and runtime PM
 handling in probe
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
Message-Id: <20261201-s2p-d08-v1-1-e6905d3dc4e7@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRJgRXEQs1U8aCpoNIGndXL
 L/kfy+CUGASaLMIgU4W3tYEnWcwzsM6kWJMBlOYSmvTKDFeYVErxNJqi1XtBgup9oEcX99T1/+
 Wwy407u8c7vsB9v6yw2sAAAA=
X-Change-ID: 20261129-s2p-d08-dd5b1bd68fab
To: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Heiko Stuebner <heiko@sntech.de>, Pei Xiao <xiaopei01@kylinos.cn>, 
 Sugar Zhang <sugar.zhang@rock-chips.com>
Cc: linux-rockchip@lists.infradead.org, linux-sound@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079362; l=4720;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=t6Vmde25eOg2ylEqhrpfXPnd9MHXMCmOxF6i1Q2VwZE=;
 b=Xqt5j8SWA5WyjN5nOLH+a0Nn+MzhJ0Gymqkx1gHNMvMU3W14hUkMAIR+EucHEOhSyLflJ1RXv
 D0VcOAtIDLgBJDndAl40uGY76gzkas1si/yd7GYdU9NsLJbPlbLKj/O
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Probe powers the device up by calling rockchip_sai_runtime_resume()
directly, but runtime PM is not told about it and the status stays
suspended. The pm_runtime_put() at the end of probe then does nothing,
so the mclk and hclk enables taken by that call are never dropped: both
clocks stay on while the device is idle, and mclk stays on after unbind.

hclk is also got with devm_clk_get_enabled(), although probe drops its
own enable with clk_disable_unprepare() once the device is registered,
so devres disables it a second time at unbind. With CONFIG_PM the two
bugs cancel out for hclk; without it hclk is disabled once too often.

Get hclk with devm_clk_get() and enable it by hand, as before the
conversion, and disable it on the probe error paths. Resume the device
first, mark it active and only then enable runtime PM. Use
pm_runtime_put_sync() on the error path, so the device is suspended
before devres disables runtime PM.

The two fixes go together: either one alone leaves hclk unbalanced.

Fixes: cc78d1eaabad ("ASoC: rockchip: add Serial Audio Interface (SAI) driver")
Fixes: 03b778d19948 ("ASOC: rockchip: Use helper function devm_clk_get_enabled()")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Two fixes for the clock handling in rockchip_sai_probe().

1. hclk is got with devm_clk_get_enabled(), but probe also drops the
   enable by hand once the device is registered, so devres disables the
   clock a second time at unbind. Get it with devm_clk_get() and enable
   it by hand, as before the conversion.

2. Probe powers the device up by calling the runtime resume callback
   directly without marking it active, so the pm_runtime_put() at the
   end of probe does nothing and mclk and hclk are never released.
   Resume first, mark the device active, then enable runtime PM.

Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 sound/soc/rockchip/rockchip_sai.c | 34 +++++++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/sound/soc/rockchip/rockchip_sai.c b/sound/soc/rockchip/rockchip_sai.c
index b625d69f76c8..866b68cc706c 100644
--- a/sound/soc/rockchip/rockchip_sai.c
+++ b/sound/soc/rockchip/rockchip_sai.c
@@ -1459,20 +1459,30 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 		return dev_err_probe(&pdev->dev, PTR_ERR(sai->mclk),
 				     "Failed to get mclk\n");
 
-	sai->hclk = devm_clk_get_enabled(&pdev->dev, "hclk");
+	sai->hclk = devm_clk_get(&pdev->dev, "hclk");
 	if (IS_ERR(sai->hclk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(sai->hclk),
 				     "Failed to get hclk\n");
 
+	/*
+	 * hclk is only needed until runtime PM takes over below, so it is
+	 * enabled by hand and not with devm_clk_get_enabled().
+	 */
+	ret = clk_prepare_enable(sai->hclk);
+	if (ret)
+		return dev_err_probe(&pdev->dev, ret, "Failed to enable hclk\n");
+
 	regmap_read(sai->regmap, SAI_VERSION, &sai->version);
 
 	ret = rockchip_sai_init_dai(sai, res, &dai);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret, "Failed to initialize DAI\n");
+		goto err_disable_hclk;
+	}
 
 	ret = rockchip_sai_parse_paths(sai, node);
 	if (ret)
-		return ret;
+		goto err_disable_hclk;
 
 	/*
 	 * From here on, all register accesses need to be wrapped in
@@ -1480,11 +1490,15 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 	 *
 	 * NB: we don't rely on _resume_and_get in case of !CONFIG_PM
 	 */
-	devm_pm_runtime_enable(&pdev->dev);
-	pm_runtime_get_noresume(&pdev->dev);
 	ret = rockchip_sai_runtime_resume(&pdev->dev);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret, "Failed to resume device\n");
+		goto err_disable_hclk;
+	}
+
+	pm_runtime_set_active(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
+	devm_pm_runtime_enable(&pdev->dev);
 
 	ret = devm_snd_dmaengine_pcm_register(&pdev->dev, NULL, 0);
 	if (ret)
@@ -1505,9 +1519,11 @@ static int rockchip_sai_probe(struct platform_device *pdev)
 
 err_runtime_suspend:
 	if (IS_ENABLED(CONFIG_PM))
-		pm_runtime_put(&pdev->dev);
+		pm_runtime_put_sync(&pdev->dev);
 	else
 		rockchip_sai_runtime_suspend(&pdev->dev);
+err_disable_hclk:
+	clk_disable_unprepare(sai->hclk);
 
 	return ret;
 }

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d08-dd5b1bd68fab

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


