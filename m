Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207759;
	b=drTkfRPNskOC51YvN2Spac6GfuMQ0mcLGWgykCLqwHeVtBT39sh/AZAmBz57VwnUVKTA
	 9VDQ1jrnkb5al2ETZHRJS6d/n6zrV5G9wvENi16cX3m/M/vruxIZqeuA/Q3982mFzTcAx
	 ByamyrOWYlcQlsT4NvXOdCXgUbVqCcowcJA03Dekv0j5cuEJqYB/4Z/ljJaq+1kcHxizh
	 f8ZrqU8PPVYzw3FWoAvktjMkOgTb/NK8NzOuuOJHDudM+BqrfZ3HkIgaH3wPWnAFSxSmZ
	 p9T+UqPm4ia5w58uslCTHC7JMIo0fKo7UpUO0+jP7AEvJK2E2KtbYkW4A/ru+hrB6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=;
	b=I12zZL6l9WT/MhDDBDvbfp99WXW/BjsWyLD+cRlkjqqyVoJgB7D7Yi7RRV3U35d9damo
	 hofeNvFajq52VRerU0vl7OMLsZk/J2DPglGVMUq4CMOr3VtQgeynvtErmXB77w2ghvJ6D
	 vogSFn5tq9Satz/7K0GBQORgf4FuXlTuVZQQxULae+wINHWXMKkmqLiIUoPkcoBdTOh9D
	 tjI3mvNg3y+ntkVh2J9PJHuKTZ+f0LKGlnKdp1nDSZfLSipXGmnhD2jey6AX6yG1/mTHy
	 RslToswXlOo/2C4mKid0Sv7xORHs/WD2fIRYbouY6y7orIjlxbKWennC9Q4sDK/hvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybxq6Ykl;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240A9606A329
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 10:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ybxq6Ykl
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7705033c88.1
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 02:35:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207758; x=1796812558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=;
        b=Ybxq6YklaULXJ4Ww8pqNoT9dSewAyA30wAjo/7mDRx9MCEXcTABqU3MjnRkvhsZs1u
         LBcKF7a+x8dggJMGSo5pPcddfCD08vTRnPEujblhmjKM7dThj0QCbWuC4GCJUGVthYSw
         vWkrSO4Vfut/ARLWzRzTdTilrkKoTyBKSuc6PcnJXOhtAEjogrhNmgD39AwmTu0w6RbV
         8O6avg9xomkEa9rIvOqbCx4sXbPfgXjzOnvKt8X+6Gwn1LUbrYxZBLOu0YEW6ZTEO4XT
         nCBcTdvWC/giI6FhfDLL3XGMFtXJv59SUSjRld9D7jxKgaky5ZVwha08JmpLPa8ViuEk
         v2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207758; x=1796812558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=81kQFUPemk3+aXBlvz95dlCCQrkQWpSyKEbSeKXHJcI=;
        b=hCGUAvoOeSeSikbZOJwOwizgH2XwlEuPST4dvJdzkhj2UKqLjmz9r7WYUighGdhFqG
         yxuWBmhdSZpPv8OwL3CDBK/Dk0fspN6C0zCSoJn3hroJOW7q8T/nutPzQ7YRy1bo0eGE
         rJJ7JxEE+qevG6YxxgHQDMYo1k4lTYDIQ6S0pOxjac9egMkhguoqHrykEKodhMiuRsON
         OvMMBHUeRmlmcBUoFPFVJ/kTgYGtRFdHy+wiDYTLihenxp7nMM+t5LQJBwmfntYy29U6
         8GtULIVumi911o7pq1iO8SkxbYmS4/m5uBG4gjMP4WXQiRySs49P/4++6YBs96ZwDsst
         DXYw==
X-Forwarded-Encrypted: i=1; AL+hErEZoElYQwdXLvtfelQi298buekNa/V270l9yA+ZU1xyHflCO2vdknsWJ6zUoYWNc8gcaoAq4Nvu4sn9Nw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+LCYk3r6jjR7bETm+6KvaMgpL5+aeDQlhdolMBIk/2nl02UlhC
	BNbvmoLrtB22HUcxkDn//x9zhv/sIlJqN4ArWnEGWzwbNV9kOJimvENJ
X-Gm-Gg: AZFdTZeA9Y4rZVTrg2TOXjGlk7NH2kjt91E11p2k36e9USf/iS+D4xEKZz6hs/Lk5mD
	UUKQq2lGYDUcwLD7LXlIPNQRaFaA9HuKRdvZl8kEyRlu+i8w60XCgg3tcuRYdlwal/7Oi0NBfmu
	JViGQyGcqBsSFZ2bBYm1s5V+cB7v4+qrNJLYqFcRd53fgv9twR4D4BWeMYmG8Adb4v8k9ejKMzR
	HYp+bsUhIU6w0Xyu2GsgWvyW0TCKNgiDIHStoZfYmkx4p8CwR6iC53ERNw2nmUEB0Gix3nVYy+r
	XU2/4BigqBb8V7VxsUgYsdgsjViBlX13kbpcCExQ7Qu8Cal770Zyr9MZhcNHdacwUXpGcfXegS/
	Lu821ChxWWvdhRfcGQU0HxBIWH118c1ieGIBJ/Xf6s80NTAb/aWr5PrDXDNH/NjXQSPes9KT7bV
	eY/Ih1hfROALGg89t5gJaMmExAmS6w0lGekR4Pm0UwYZAyX3wETakcVuwytYAY7jbtjsFDf2UeK
	SRaNmUKKv0TK+F78w+xzLt3eGAhvRD7mfeFAwtqMPLiVMBOac6fzPsiq+WcIIAnE2FSKONlWAFd
	Z6EO91bsIbP+BabTYRq+X+a/ABcsNS1C6f+vFNubmty5nPtmYQy1
X-Received: by 2002:a05:7022:b056:20b0:1b3:ac53:da84 with SMTP id a92af1059eb24-1b5568e371bmr42767760c88.32.1796207758214;
        Wed, 02 Dec 2026 02:35:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm150885334c88.9.2026.12.02.02.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:35:57 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v3] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 10:35:18 +0000
Message-ID: <20261202103518.4945-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
References: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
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

The driver enables runtime PM before calling
pm_runtime_resume_and_get().

If cix_ipbloq_hda_init() or cix_ipbloq_hda_probe_codec()
fails, the runtime PM usage reference must be released.

However, calling pm_runtime_put_sync() before freeing the
ALSA device can trigger runtime suspend and disable the
controller clocks. The ALSA device cleanup may then access
controller registers while the clocks are disabled.

Disable runtime PM first and keep the controller clocks
enabled while freeing the ALSA device and card. Then balance
the runtime PM reference without triggering runtime suspend
and disable the clocks explicitly.

Also disable runtime PM if pm_runtime_resume_and_get()
fails.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v3:
 - Add the missing changelog for v2.
v2:
 - Fix runtime PM cleanup ordering to avoid unclocked MMIO
   accesses during ALSA device cleanup.
 - Balance the runtime PM reference using pm_runtime_put_noidle()
   after freeing the ALSA device and card.
 - Keep controller clocks enabled during ALSA cleanup and
   disable them afterward.
 - Handle runtime PM cleanup when pm_runtime_resume_and_get()
   fails.

 sound/hda/controllers/cix-ipbloq.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..10ae8729c312 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -237,6 +237,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	struct cix_ipbloq_hda *hda;
 	struct snd_card *card;
 	struct azx *chip;
+	bool pm_ref = false;
 	int err;
 
 	hda = devm_kzalloc_obj(&pdev->dev, *hda);
@@ -284,21 +285,37 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
+	pm_ref = true;
+
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_cleanup:
+	pm_runtime_disable(hda->dev);
+	snd_device_free(card, chip);
+	snd_card_free(card);
+	if (pm_ref) {
+		pm_runtime_put_noidle(hda->dev);
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	}
+	return err;
+
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
+	goto out_free_device;
+
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0

