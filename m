Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005894;
	b=S5OiSzwwBCmXHoZtSVFZSwv2Az8YIwRnJJZubWjbLPKkIHmjtKGCWIroqM/2gbW37aou
	 2MKr16UIwp/Ddgf4iFNA113xN9SiSG6fuo1xlndtmhvh80ZNzGlIuTKTKFoJDcmpgMTzE
	 eesazXwgGARspQ3rLjafARSSlCKWqp2pa2f4VxHwOpQm5t+bTMdccshmC0weSQbzfetqM
	 4G4J4z0n7tRQU6MeQ5P8oq+1AKw+7UpMM0FV6i0RoyF/SSLao40MoPkMVq3kEv+AhMlzA
	 m/3clKqi70i/IcHH/iAJwz36cA/yryrgoYiAkEZcSAQLKNldk8vs/o4o1D9XZV9PjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
	b=ie363ROUjLEBpVP9A6M/TFvHDtlzXH6tIsqwkcQLRcpK9dbqaoKHaLFT6ji8XlaWEMjc
	 xXQQkg1PqjJfSNXEB0YT9Pzs0ReUjAC/aJ3VcKYv5w0+hZhMdd1Nn6j0V5xXUqrMXlxUn
	 bbCiJdXp2XBqnNwwEfIJsLiTTEtCpwQtzPsF/WsqWDKPD9Ux+9iTsRKAJOt5hoQKrHWOG
	 rE2tTm3S1UGoBGjYNfirIDoS2nTpKc/C/5oe5BCLWZxOvC985wohB00W8NRKBePbbZpCj
	 3tNORVNFaTdXlSiuYNYuWVsYVjGxUXnIDdwlQlk3WmCz4twJMzL063M/7ij2r/oVpMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJw2+mL+;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FDF606A33E
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 06:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FDF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJw2+mL+
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-586bb7835deso666460b6e.3
        for <linux-sound@vger.kernel.org>; Tue, 22 Dec 2026 22:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005893; x=1798610693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=LJw2+mL+a3VOfTEKRqSvWTICrKIwtYyO0VtXjc/LaclfSEZrpi71C84tsDixVkd4MA
         nskphXDnco9XUwqVyJYyW8kE3o5xOuiqcOIHB87Q+nf2lshMjGvQf7BX2S6L9nbbcfgK
         XWdRQIcCK9BFq8UmFV2NtqSsfLHS6ZJxK2MKCN1tJfbQ+h7I9QGoe4p7VkgC9iTyF/yq
         8Ni4ShvOrdyzQ3k27j5uqd2RpavRMemmCj7xk6Urgl4O96sIN7gjVZfkUVeaOz6NfQSH
         41KjbxCdPHtTgLsFqKvZ75fztVjj5YYt42bE/5O+wzQGbfPI0ULR4nvsfDYDc2PLjLf8
         J6bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005893; x=1798610693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRdX4cXjc6JcNdgkMP/S79ShZCp/DysiYeZpN3BcD+U=;
        b=eJSWru5GF2OYISUIRz/mc0I0nsXt2YH7SRd21LYsMRdmnwszAUBfNLwqONJBY/kjvK
         zPNNuwzCA6qcoxPfiJ7hknisN3c3ygFkTDAx8XyEyTPF9Rl3lRPuNzawmSZKJqI9tNuc
         g8hLRnFNMw9YkpxnQoK/9J4AdZeDdmirB5Cts1sDMVxA18V+tGTZoeN2UEcrVfx7xDmH
         a5VEl20e5bVZWGVydie1SJ4DMa8R9ka5rrTeWN3wuETKkQmWJW1r0UJZ0GYO8OiPadrM
         a46QbLhJ9lr1wZJlUjoysVXCiNwkbtOUzJsKAC28dTQHIxQbh50VoBwghoi6JoD0Iuv0
         Jqrw==
X-Forwarded-Encrypted: i=1; AL+hErGTr0gnZAAxzXpZQvxmDLsru+7dz/aCmnoNS/5RXOIkqeaVSffGz+urkq07xqbfEspjWON78ntkJ2jDWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4Hq29rOh/XztcFLZl7x9Gdvh/zymNUkIOQkK8oIHx1HxjRfsZ
	zXuYRaCl/PQ2S6MSbkQ3IObZPI+IZO/pHtXzWYi4MUhPIRXZowiem75ezx0yOA==
X-Gm-Gg: AZFdTZdEU/cqG1030P84rNXqCzpmh81URLNhNAfaPLbiABVqON9heR81WmQBpSQZOXL
	8A6LmhjO398A8uf2sH53UFuPYPaHuf+Ow7Bwzh2HNQ3drHAE5SmYNb610PdzCUjz7670mX+MydO
	lmS0el4zaXVFsa07R9+bSfFUYd1gcDT+1g7QWLBKCNEpoprpWsjqocsX+GUpRyOE0MjHjNdNmdv
	c3ZVh4gYXpALNpcoxFtTYTDca6bvViV7FdFIfAVa9lDHyFZ5hwW/xqe0pqiV/aebOKoqkopXH4T
	/nPifyDV3u5KPoIpsI+yBxG/5Zc035qSyk9mQLlMLnPQ4VJ1S1Xt7UVspAYcMN/OJaR9grDFiQ4
	t/jVLDy1rK3TojqWNKoB9GBNTGZAubJ3hcYj+0LUMAbzQwGNBZVkr7Mr8gZQ6Sr3JrmMnqtUxDa
	rXX8hOlBzNKq9g9hYpJwuniE+1XY2JyYlGrVg1mgoV8GgDdCxREOvZGgSQtuN1X05pYlH4bSng3
	9VldoICVWTohtje0P/ApenFZfGpTSzf+ed8x7zhLDtePa2iCrElHHp2t9fxTrzYDhm3d0Gk3VMq
	QIb6iwZDmnnkKE61+/1LL0do62alWL3RyWrcuOhGTBLXXdVyPx4Jm/5rMLe9BkJ0tZLmhCXKETz
	8eFZHSvERRSTlnaMbZE3JeJkxGBG+WIaEcy082uMh3b+wcoyoRyajh8N5gebUcjkX6/EMR0DcY4
	rznOZhwg/6yx1hsOq+KsJdXrkKPCDT4nUWFA==
X-Received: by 2002:a05:6808:4f2c:b0:587:5941:b38e with SMTP id 5614622812f47-5899ddc5b87mr4006738b6e.28.1798005893461;
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5855fce4002sm8851113b6e.0.2026.12.22.22.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:04:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Gary Yang <gary.yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	CIX Linux Kernel Upstream Group <cix-kernel-upstream@cixtech.com>,
	Joakim Zhang <joakim.zhang@cixtech.com>,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/3] ALSA: hda: cix-ipbloq: Balance runtime PM on teardown
Date: Wed, 23 Dec 2026 06:04:21 +0000
Message-ID: <20261223060443.2802765-8-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223060443.2802765-5-oss.patchbox@gmail.com>
References: <20261223060443.2802765-5-oss.patchbox@gmail.com>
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

Failed probe leaves runtime PM enabled and can leak a usage reference
and the controller clocks. On remove, freeing the card before
disabling PM leaves callbacks able to access it after teardown, or
leaves the clocks on when a pending suspend is cancelled.

Hold a PM reference and disable callbacks before freeing the card.
Stop codec and IRQ register accesses if resume failed, and release
the IRQ before the controller buffers. Drop the PM reference and
the clocks after ALSA cleanup, releasing clocks only when the
device was powered by runtime PM.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 52 ++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index a57d80e03b5c..f9eeb0fa1416 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -46,15 +46,19 @@ static int cix_ipbloq_hda_dev_disconnect(struct snd_device *device)
 static int cix_ipbloq_hda_dev_free(struct snd_device *device)
 {
 	struct azx *chip = device->device_data;
+	struct hdac_bus *bus = azx_bus(chip);
 
-	if (azx_bus(chip)->chip_init) {
+	if (bus->chip_init) {
 		azx_stop_all_streams(chip);
 		azx_stop_chip(chip);
 	}
 
+	if (bus->irq >= 0)
+		devm_free_irq(chip->card->dev, bus->irq, chip);
+
 	azx_free_stream_pages(chip);
 	azx_free_streams(chip);
-	snd_hdac_bus_exit(azx_bus(chip));
+	snd_hdac_bus_exit(bus);
 
 	return 0;
 }
@@ -231,6 +235,22 @@ static int cix_ipbloq_hda_create(struct cix_ipbloq_hda *hda,
 	return 0;
 }
 
+/* The caller holds a runtime PM usage reference. */
+static void cix_ipbloq_hda_free_card(struct cix_ipbloq_hda *hda)
+{
+	struct device *dev = hda->dev;
+
+	pm_runtime_disable(dev);
+	snd_card_free(hda->chip.card);
+
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(dev)) {
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+		pm_runtime_set_suspended(dev);
+	}
+
+	pm_runtime_put_noidle(dev);
+}
+
 static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 {
 	const unsigned int driver_flags = AZX_DCAPS_PM_RUNTIME;
@@ -281,24 +301,28 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	if (!azx_has_pm_runtime(chip))
 		pm_runtime_forbid(hda->dev);
 
-	err = pm_runtime_resume_and_get(hda->dev);
+	err = pm_runtime_get_sync(hda->dev);
 	if (err < 0) {
-		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_card;
+		dev_err(hda->dev, "runtime resume failed, err = %d\n", err);
+		goto out_disable_pm;
 	}
 
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_card;
+		goto out_disable_pm;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_disable_pm:
+	cix_ipbloq_hda_free_card(hda);
+	return err;
+
 out_free_card:
 	snd_card_free(card);
 
@@ -308,10 +332,20 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 static void cix_ipbloq_hda_remove(struct platform_device *pdev)
 {
 	struct snd_card *card = dev_get_drvdata(&pdev->dev);
+	struct azx *chip = card->private_data;
+	struct cix_ipbloq_hda *hda;
 
-	snd_card_free(card);
+	hda = container_of(chip, struct cix_ipbloq_hda, chip);
+	if (pm_runtime_get_sync(hda->dev) < 0) {
+		struct hdac_bus *bus = azx_bus(chip);
+
+		/* Leave the registers alone if the controller could not resume. */
+		guard(mutex)(&bus->cmd_mutex);
+		guard(spinlock_irq)(&bus->reg_lock);
+		chip->disabled = 1;
+	}
 
-	pm_runtime_disable(&pdev->dev);
+	cix_ipbloq_hda_free_card(hda);
 }
 
 static void cix_ipbloq_hda_shutdown(struct platform_device *pdev)
-- 
2.56.1

