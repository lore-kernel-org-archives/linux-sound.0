Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069850;
	b=HYcKxOPbmyp5O1HVZ2CxJ1ljVfzh1BfqmS/7QzeRRSmXpxmkej2Nn+4/u/kT443twZbq
	 RNKVKlItfNvoOiKDRUAoLg4JZnd+ErHKClv3rtmF7faGO/tSVyRuPbZ1B0cB1Ge81lK7M
	 6AljaYa3g+KIjSJLvOJmL3JN7BKQp9JtmSNwB8ToJMgg1A0gn093zrMbPmyfnWEEQaTfV
	 hTiX/c3afGQbPkaOzp1d360vn/1/pQUSHS+vIMeINqylx58VQ+OfcCspUaadPzZTdWxYR
	 41yoSaWq80Bp9hRgPWrb6cE/ZBwQs/r1MnhB/llnR40lcJXPIBRjXjJQIS7H1kw0ObQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
	b=cCM6zfp8a8LYtag9TTRRBaq0xROaytFqJZebNcK2dRCuLZOnddkqciXDI+eZH4KPRzr0
	 YO2SOsw+i/09jSSNZzmsYIjPH9C6zX6zMBojS+DnR7KPd+2FJHnnKw9bKTQdYwLvXuDjl
	 RIaG4O6qObqOheU4NYi8rmv0Lx+Bfo+ts6xHJZBaUfp4KXAh9ZvF9u8DA0hoJgztD+zx5
	 kwaW+OoZ8w37jBvzZF3yJ3KyxynhqxEK9zrghg3olNFrf6n5hVeh2Hlyu/RMNIgqhNlaR
	 ArR+Rj1Rt7cTYAsYX/dkN+MiL6+DDTRmKXf8xDAYIgKMKBr5rvTgwGdcwKSS03Mk/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM;
	arc=none smtp.remote-ip=74.125.82.68
Received: from mail-dl1-f68.google.com (mail-dl1-f68.google.com [74.125.82.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D69D606A68A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D69D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yK9WyHoM
Received: by mail-dl1-f68.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079900c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069849; x=1797674649; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=yK9WyHoMUe9cLbA+hGpt8mHMF4HQ4IUOjhIUejoUwxEoWArKIwm9ugrOK00P0p0S9S
         OHwgmviFT8M4EHxkXnlZxUvxwQQhw7OPLU5L1GwHTZn+VsVEJfcYKdqbCQZPEU7SP8jf
         Dw7HIr8J0SmwOmS7uGNCrceXbZ7KyZWF+dcwMXsvD4GysXZBGLbPWBdqpJ8uwE9SjDpp
         uAKTobyujUusm98RxWO0MSUoS0fYUWKkMHOLgKr64CfxsYGMd7bp26CxchDsaaifsBOL
         1APqtGfetlo5Q6yu9P6Wdh6fRjNm07/JAldPlWZGxgtyC6I302tmIUl+foamaDhTy4gE
         ZYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069849; x=1797674649;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1I07ZALWd1laQc63WNBKZx+U0S8ofRov9h4h6dwHvY=;
        b=UQfHRTsD8lvXktdoISeU05Szs7PBC9bfkjS0/ilb2D4IhHg3MzLJ09JwdBUbYobahT
         X7xyt2jmzrzOZK8lAdV4ZHGjxUZ5RlQoZRb0dBjmyBhM58MFXOM67pNGhBiTazMv/sxP
         OW09YtPt+NBoWXptRB0WlzrNaAuULYERWgd6Caba0Oz8TAxiPkqTSODDcIRntfREhHE+
         ziWgpCj3+Y1EQOKb/dmv/Kz55ag2CSQ6Ko9kPeK6Wlb+IvHJNNkEUNJxX0rVyKZ5fP23
         Tw/yzco8O6EeZsWBoK8CY7agA9ltLMnQnArYu6StL6Yg8AozwtbmWcNQYsVNQ1c1BL78
         TBAg==
X-Forwarded-Encrypted: i=1; AL+hErGD9HkuOvnKc9egRGKOxlPhh6xHouTDXH38DeIdR3rGpWCKRevF71E/C1Vt9qECVsMPA4dSdkMOTfv+Cg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ug8X16vTz01HnU5MP3vVMS/hk18+FSHI3o0X2XHLR3uoM17PK
	ObmndkgwK5a+wuIVQgibbbnaFzJ/tbGr4OTzAjiioWe5GqIedMbtijVD
X-Gm-Gg: AZFdTZc2eSZZNvTBs7YyBVWkdkkMMY0elEIehMWNN6+S/zMpEPXfja1J+fVOT4z4ppx
	uPp41mu7aYs9d6G6PFh9rbRZv3EfRcATBLoe3wusfQCU7DFw0kxIJuMpyGVR3CrGIQ9/G/e8qD9
	e+lh7x8t9mm/wv+QPPdSul5LdPqbrZhMPNPNCkezAStZtTInWwZCpc2jhqKFxQ19ibE/jQbL/9L
	oUkn4aqUGEnD0qrFg6Zh+uzrhbkC29zfc6gFSDrRvPdTNMW1+D+/rD4b/klEeu73aGKua6HacqS
	ZzQJkQqiWWhI09I/pORZj+PtoBI6tXA42Z5uufrwNaiJwNlfNwaJlK4X2ZQwbFai4Gh5L0BfUcX
	J68YfiVW0Ees3HvOqAsG+qLay99umNCmfja+h9sFsVRmpLJ745Xi9NSk/Z4RZC11FyVdg8aDHyK
	tOkXkmJAAiFVpDWJy2KzXaJ+9p+1sH//lbZ2fa05SAnqSXqP4WsIts0+KSuXxChpXLtZnBwLru2
	PsHxFv7dv9nkwJ/7rv3KccXPZPJGNonZhlNwVX3gQT+XrGWBTYGaxOMvRuBlsD/S3aSRGug9bqP
	u1nRbdQFQNLbyHkO0Z7WL1gufYiHBXYuruyMX3p5cl3IPo9yCEVlLtgRAfvgzDo8wPjtntArVGa
	AuBfaqk0RkU7dpOS/EfucfTovUSab9O9n/pnifp1WlCNiFULhnP/+cWrkAQ3BKTG/YG4Dr72CGF
	ZuJjp+MQwQ4Q6WJnQV3Qo=
X-Received: by 2002:a05:701b:4651:20b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b62145804fmr1061777c88.19.1797069848959;
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:08 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 09/30] ALSA: cs46xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:14 -0800
Message-ID: <20261212100235.42454-10-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the cs46xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs46xx/cs46xx.c     |   2 -
 sound/pci/cs46xx/cs46xx.h     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c | 106 ----------------------------------
 3 files changed, 111 deletions(-)

diff --git a/sound/pci/cs46xx/cs46xx.c b/sound/pci/cs46xx/cs46xx.c
index a4a0b36290d9..c22becac4c18 100644
--- a/sound/pci/cs46xx/cs46xx.c
+++ b/sound/pci/cs46xx/cs46xx.c
@@ -105,8 +105,6 @@ static int snd_card_cs46xx_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_cs46xx_gameport(chip);
-
 	strscpy(card->driver, "CS46xx");
 	strscpy(card->shortname, "Sound Fusion CS46xx");
 	sprintf(card->longname, "%s at 0x%lx/0x%lx, irq %i",
diff --git a/sound/pci/cs46xx/cs46xx.h b/sound/pci/cs46xx/cs46xx.h
index c4f0a0b94270..fafce27e1205 100644
--- a/sound/pci/cs46xx/cs46xx.h
+++ b/sound/pci/cs46xx/cs46xx.h
@@ -1690,8 +1690,6 @@ struct snd_cs46xx {
 	int accept_valid;	/* accept mmap valid (for OSS) */
 	int in_suspend;
 
-	struct gameport *gameport;
-
 #ifdef CONFIG_SND_CS46XX_NEW_DSP
 	struct mutex spos_mutex;
 
@@ -1727,6 +1725,5 @@ int snd_cs46xx_pcm_center_lfe(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_mixer(struct snd_cs46xx *chip, int spdif_device);
 int snd_cs46xx_midi(struct snd_cs46xx *chip, int device);
 int snd_cs46xx_start_dsp(struct snd_cs46xx *chip);
-int snd_cs46xx_gameport(struct snd_cs46xx *chip);
 
 #endif /* __SOUND_CS46XX_H */
diff --git a/sound/pci/cs46xx/cs46xx_lib.c b/sound/pci/cs46xx/cs46xx_lib.c
index 8f7e1716f2ea..1800050fde2d 100644
--- a/sound/pci/cs46xx/cs46xx_lib.c
+++ b/sound/pci/cs46xx/cs46xx_lib.c
@@ -37,7 +37,6 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/mutex.h>
 #include <linux/export.h>
 #include <linux/module.h>
@@ -2631,109 +2630,6 @@ int snd_cs46xx_midi(struct snd_cs46xx *chip, int device)
 	return 0;
 }
 
-
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs46xx_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs46xx_pokeBA0(chip, BA0_JSPT, 0xFF);  //outb(gameport->io, 0xFF);
-}
-
-static unsigned char snd_cs46xx_gameport_read(struct gameport *gameport)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs46xx_peekBA0(chip, BA0_JSPT); //inb(gameport->io);
-}
-
-static int snd_cs46xx_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_cs46xx *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs46xx_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs46xx_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs46xx_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for(jst=0;jst<4;++jst)
-		if(axes[jst]==0xFFFF) axes[jst] = -1;
-	return 0;
-}
-
-static int snd_cs46xx_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-int snd_cs46xx_gameport(struct snd_cs46xx *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "CS46xx Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gameport_set_port_data(gp, chip);
-
-	gp->open = snd_cs46xx_gameport_open;
-	gp->read = snd_cs46xx_gameport_read;
-	gp->trigger = snd_cs46xx_gameport_trigger;
-	gp->cooked_read = snd_cs46xx_gameport_cooked_read;
-
-	snd_cs46xx_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs46xx_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_cs46xx_gameport(struct snd_cs46xx *chip) { return -ENOSYS; }
-static inline void snd_cs46xx_remove_gameport(struct snd_cs46xx *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 #ifdef CONFIG_SND_PROC_FS
 /*
  *  proc interface
@@ -2848,8 +2744,6 @@ static void snd_cs46xx_free(struct snd_card *card)
 	if (chip->active_ctrl)
 		chip->active_ctrl(chip, 1);
 
-	snd_cs46xx_remove_gameport(chip);
-
 	if (chip->amplifier_ctrl)
 		chip->amplifier_ctrl(chip, -chip->amplifier); /* force to off */
 	
-- 
2.43.0

