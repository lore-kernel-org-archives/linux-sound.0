Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.82.102.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134513;
	b=T94dgirkALEBvX9EV5WLh75xXCSXdDjKe7DULZz2d4bQnw/olYysYTx5A+XgUJYonWhz
	 1BZORpdXrsHt0b8GbKMVoV715HHfOHM65aJh9AiEfq7MDmDza/XL0fYx9KOyVEkCHyJim
	 od43rJQ873P0RhyhzxGxICasOyS+TBvwpevKRqEiVQqnEArw9MVXS1A8XiSKvibgJbdJB
	 efzD/1W6QZuy3p1w03fY5QCmMCs7aLHfPVcR0ECMcHB/rEvDHuXxhzpUv8b4hWtGwwOBN
	 I/NcvCxicGo+9zvcWTpjaauL8rW6ywZfl6Dl8X7atv5dNkkqtPQ/GYb+SD/6/BxaIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134513;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RRDkUAhx60zje4ScN4R1aTWpzM6PRvH7+10lMUcIiNQ=;
	b=nmF3ZG3OOlYVOWOCNGTdQs6gIfu2piDA/u8GU4zBSP5E/6O66IdS9pFsUF8v3tXE5S1b
	 zEppLk+M6+U4n1x47OkQfw1J2UDQPCin+n1d4HoQOiwmG2WLbjOQA6U6dLPdRDG1pEDLp
	 Ev2dEMXGuF2Fw51iDCXd04iuMFYPR89gOAuyhSfYQtcrVhQVkxo2WfoQzm83KG9Ly6/Da
	 XOyvPMFBcIN6VhOYOQLz24LW+bYVU9Deyov9Wd3wp+mEqIU1WaszQCoHN+OYiNqSNRedF
	 7QWDeeJodhqyUyX9F4lTNuhqidZIhad1YEWt/cW+RtSXiSDwXc7i3gEwYwBfU0SrB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=parsaj.dev;
	spf=pass smtp.mailfrom=parsaj.dev;
	dkim=pass header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b=DM23CfZl;
	arc=none smtp.remote-ip=35.82.102.206
Received: from hognose1.porkbun.com (hognose1.porkbun.com [35.82.102.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444D5606A31D;
	Sun, 13 Dec 2026 04:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=parsaj.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=parsaj.dev header.i=@parsaj.dev header.a=rsa-sha256 header.s=default header.b=DM23CfZl
Received: from parsaj.dev (unknown [194.36.27.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	(Authenticated sender: hi@parsaj.dev)
	by hognose1.porkbun.com (Postfix) with ESMTPSA id BF1AD475C45;
	Sun, 13 Dec 2026 04:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=parsaj.dev;
	s=default; t=1797134507;
	bh=RRDkUAhx60zje4ScN4R1aTWpzM6PRvH7+10lMUcIiNQ=;
	h=From:To:Cc:Subject:Date;
	b=DM23CfZlvPp5XXUWYzUkwfHbNiGanT4luM9dpZqPtr5JSf1UPY23LP1Lma/ggiEIv
	 j7AtFup1PRSpKFF3ZGizc/H35mCZQvt8C2xp+rT/k8p3E4YcA34k0jxwvfxghgbKn2
	 3nUKOhnJeft5sx/S8hw43WKofkhxqGQPAXtXMHyM=
From: Parsa Jafari <hi@parsaj.dev>
To: srini@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	prasad.kumpatla@oss.qualcomm.com,
	mohammad.rafi.shaik@oss.qualcomm.com
Subject: [PATCH] ASoC: codecs: wcd937x: Use gpiod_set_value_cansleep() for the reset GPIO
Date: Sat, 12 Dec 2026 22:01:25 -0600
Message-ID: <20261213040125.1816733-1-hi@parsaj.dev>
X-Mailer: git-send-email 2.56.1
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

wcd937x_reset() toggles the reset line with gpiod_set_value(). On boards
that wire the codec reset to an LPASS LPI pin, both calls trip the
WARN_ON() in gpiod_set_value() when probe reaches wcd937x_reset(),
because the LPI GPIO chip can sleep. It is marked as such since
commit ebc18e9854e5 ("pinctrl: qcom: lpass-lpi: mark the GPIO controller
as sleeping").

  WARNING: drivers/gpio/gpiolib.c:4002 at gpiod_set_value+0xcc/0xd8, CPU#0: kworker/u32:5/72
  Workqueue: events_unbound deferred_probe_work_func
  Call trace:
   gpiod_set_value+0xcc/0xd8 (P)
   wcd937x_reset+0x28/0x68 [snd_soc_wcd937x]
   wcd937x_probe+0x268/0x2f4 [snd_soc_wcd937x]
   platform_probe+0x7c/0xc0

wcd937x_reset() is only called from wcd937x_probe() and already sleeps
in usleep_range(), so use gpiod_set_value_cansleep().

The in-tree qcm6490-idp has the reset on TLMM and is not affected. The
warning was reproduced on a Xiaomi Redmi Note 10 Pro (SM7150, WCD9375,
reset on LPI GPIO 6) with a downstream v7.1-rc3 based kernel and device
tree, in which wcd937x_reset() is identical. The baseline boot logged
the two warnings. The patched boot logged none, and the codec bound and
the sound card registered. On this tree the change is compile-tested
only, as mainline has no device tree for this phone.

An AI coding assistant (Claude) was used for this patch: it flagged the
accessor while the codec was being brought up on this phone, drafted the
change and this message, and ran the two test boots on my device.

Fixes: 9be3ec196da4 ("ASoC: codecs: wcd937x: add wcd937x codec driver")
Signed-off-by: Parsa Jafari <hi@parsaj.dev>
---

Notes:
    wcd938x.c and wcd939x.c toggle their reset line with gpiod_set_value() in
    the same way, also only from probe. I have no hardware with those codecs,
    so this patch leaves them alone. I can send the same change for them,
    compile-tested only, if that is wanted.

 sound/soc/codecs/wcd937x.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/wcd937x.c b/sound/soc/codecs/wcd937x.c
index 2e8abbf7dc5..2ae226fbc5d 100644
--- a/sound/soc/codecs/wcd937x.c
+++ b/sound/soc/codecs/wcd937x.c
@@ -250,9 +250,9 @@ static const struct regmap_irq_chip wcd937x_regmap_irq_chip = {
 
 static void wcd937x_reset(struct wcd937x_priv *wcd937x)
 {
-	gpiod_set_value(wcd937x->reset_gpio, 1);
+	gpiod_set_value_cansleep(wcd937x->reset_gpio, 1);
 	usleep_range(20, 30);
-	gpiod_set_value(wcd937x->reset_gpio, 0);
+	gpiod_set_value_cansleep(wcd937x->reset_gpio, 0);
 	usleep_range(20, 30);
 }
 

base-commit: 3a35055cac29d053ada801c143acba816d07791d
-- 
2.56.1

