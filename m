Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069921;
	b=ABzXjuwH086xWLmukNKwKlCNny4TkouHs004O8sIl6ADQlD19KW2u42dI3+rBYtHrmz1
	 xbFDi6XfSI0KbcHA+d6AY84Yr/05z9BZ5GoOrqJLrkaAr845bGEx3tPQJFeYLZlkVv6mn
	 wZyqf8SMeOYMr5cBR7PvOT7dXSdZJwK3Md4GhL1lxX+T2c5rHQYaDFgGwiaM2jsrxj6nF
	 khVHV061wpChRsSiSAKUjTtKK176EuioPCijX9NliS21GlveWvY4KuSID7hyrtgHAKDsh
	 kqBd9farvFprG5DJcOYBdePxf/VcKppFYSCEpXwtg+oVa/keyLlSEOLlHcIAsSspaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
	b=dezv/dd+rezY7gb0N2sy2qpGLcpMKHz5hx4r5Owi2xonxMABl+0n08b3kTBp2cZGTIkj
	 xk0S6gWUll7pN20UXjkuL2ndGtyIYgmOSuVV0m+Pu8FeoykjQoxzJlsgG1hHOyBre34Tv
	 VISjyE90TFgPPtuFUroJI80b8VjONzvXwwxMCyo9PWheP1RwGWWQo/hbsY84rYjyjscK5
	 AlMmWQqd78umoXI14ZbR20LMZBT5GIBDzx85J5SNfkHeciAAlryaAg0yXSZHO8JxCW6cp
	 CGwwu3Mke0fg8IQp/fzuXsIV0SlH6+ftKNxQsrPPBajmB9Rsz9daZavt5N2qasgyaww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BFA606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08BFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578214eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069919; x=1797674719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=z5MvV++AWk51cg3jRWCDytOzfzT0mjjihLiUhn0IYe8MubEfBw2RYd8skINfyN4yaY
         pV36yK3bb2+zHf8lKCIqEPwCMEVPP0J6XdMOdBV02FmMFEJcoQ7ymqoxv0F7WZYidnZI
         in2i2va7DToUE+Tf3vaY1unHUJo996nLLCi6iyE2oEHyjdVslAeGq8mNjoTeK/S5p5y2
         uWdHf1N6YhzzvAKqqYS3A4KXzTVTekSyhgkcQEjHqnkqovFsBr8f3jPgOBPIfvgjMk4X
         xUHDF3b2fft+xyUl3wv7zIDs7H+1hDe2wGvawCED/M0UUBvxrHTORKG6aAn3XtH5F4bN
         rZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069919; x=1797674719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=c6vnkt1wtSJWNvlwenCbaQVVeSMq16L0UCNgijH72BjdfRIeHpoXQkr/ljde19N4n3
         WAmT4YhHCFQgbrgms5Exvm1if8RVt+GxCUtOxYkL7hnTcyAPZdJVJkVToEoyhOJMaA02
         7xWJSntKrgSg95Ded7R3ApNTTaK+DMvVl4W1TpecvSN6yG5d28Cjsaj+PazNGoRv6JJ0
         GcDbEI5ASMgGqCOBiQQQm3E5fa+ept5EKV1Ep9EaRrvKYm3+HhBugIl4FzJEfBflojmJ
         0//0oouHQl8xNV0bnDs7O7p5Yojxx/E0skOzO1APDMfdDlEYrG1XCTdYDAgDjo0fMRiI
         oYMQ==
X-Forwarded-Encrypted: i=1; AL+hErHq8mC9Q1lqmISndJ/as/lDdwQCPn9s0ZOEI9iweBV2I/7IgW8wIUCg2CQk07veZVaYCz4FPtx5OdJxqw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QUDByLFZ9L6Raag/hbxFu95zPJtaZzbKIR5jR/rLx6hcBjZDk
	JaqjTwgoGE2ufUqsIOFt/F1Sik+cjTWfD3jDi4bXoYqdoV2ByEnVZG0E
X-Gm-Gg: AZFdTZfeNwT+FW3LwqC5HWQc1WVYt2CM8jb/FdYpTgI+wlUUtxOcN1agFA8XJprUzCk
	pg8Dm7K2amKHbKan5pcwVQyFmURkhg3mYrcaROaXklx6i0dXKDaTha8HNvt7X6eZ26XQc2yLLHR
	/uxrSV1JuX/Ihq+OjaPDyH/kC6xrPqJN6K+nJVnkYrqcx6AXxzK/BmmRgyJNun0I0BSsQFjGlS5
	y3a0nDroPB9Qrzd7ZgKszIoO01mevllgv6e9e8s6sBz8j1hSU/MdLKFyUwfdNRx+2HEdwmAhW4r
	OX8mXAL4IVZK4jvsdSNJRL1dLJIN1fgpvqhka7kmEJsBxYHHsjTJyUolqwFa2nHhes7X1w0L6i4
	tpDvXfXcjJYczc/UGPK2D6r4R1ILEWnVChf6VN6W3cVu0I3+2cQSRAGMxQXj9CW8e8shcC5iFcE
	AsRt3Ynapqy3Ygbaa6CeAwR83mO1CrCfa3OdlUyYlVE81C7AMjv+up7P89LbN8DaRbNYaOFMfbM
	upsfzucupZdVK3Kls+RijXJlIG1aGXmOWZduA56kZT9BIl+BBLqeM85jdKKpSHxr5bjs3URk4iO
	9XNhpnjA8dFxdKT6xi4lP1z/DY7VEGzLItlImD+B9D3nfnJ9pAScENwGXckuBNSIoIyIxapKqsx
	rIba9LpQYM28wra2P2nt2Jb9gIjvoUldeZirzLZgrB9ozGycYOVDW179MeHoRjEEUCUS23QOoZs
	j7ktJcl/rG/JrYGu34Kic=
X-Received: by 2002:a05:7022:b15e:10b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b621b86ebcmr917565c88.17.1797069919154;
        Sat, 12 Dec 2026 02:05:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:17 -0800 (PST)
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
Subject: [PATCH 14/30] ALSA: es1938: remove gameport support
Date: Sat, 12 Dec 2026 02:02:19 -0800
Message-ID: <20261212100235.42454-15-enelsonmoore@gmail.com>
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
it from the es1938 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/es1938.c | 52 ++--------------------------------------------
 1 file changed, 2 insertions(+), 50 deletions(-)

diff --git a/sound/pci/es1938.c b/sound/pci/es1938.c
index a612368fd0b1..ec6af45102f5 100644
--- a/sound/pci/es1938.c
+++ b/sound/pci/es1938.c
@@ -36,7 +36,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -53,10 +52,6 @@ MODULE_AUTHOR("Jaromir Koutek <miri@punknet.cz>");
 MODULE_DESCRIPTION("ESS Solo-1");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -181,7 +176,6 @@ struct es1938 {
 	unsigned long sb_port;
 	unsigned long vc_port;
 	unsigned long mpu_port;
-	unsigned long game_port;
 	unsigned long ddma_port;
 
 	unsigned char irqmask;
@@ -213,9 +207,6 @@ struct es1938 {
 	spinlock_t mixer_lock;
         struct snd_info_entry *proc_entry;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 	unsigned char saved_regs[SAVED_REG_SIZE];
 };
 
@@ -1452,40 +1443,6 @@ static int es1938_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1938_pm, es1938_suspend, es1938_resume);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_es1938_create_gameport(struct es1938 *chip)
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
-	gameport_set_name(gp, "ES1938");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_port;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1938_free_gameport(struct es1938 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1938_create_gameport(struct es1938 *chip) { return -ENOSYS; }
-static inline void snd_es1938_free_gameport(struct es1938 *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static void snd_es1938_free(struct snd_card *card)
 {
 	struct es1938 *chip = card->private_data;
@@ -1495,8 +1452,6 @@ static void snd_es1938_free(struct snd_card *card)
 	if (chip->rmidi)
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0);
 
-	snd_es1938_free_gameport(chip);
-
 	if (chip->irq >= 0)
 		free_irq(chip->irq, chip);
 }
@@ -1530,7 +1485,6 @@ static int snd_es1938_create(struct snd_card *card,
 	chip->sb_port = pci_resource_start(pci, 1);
 	chip->vc_port = pci_resource_start(pci, 2);
 	chip->mpu_port = pci_resource_start(pci, 3);
-	chip->game_port = pci_resource_start(pci, 4);
 	/* still use non-managed irq handler as it's re-acquired at PM resume */
 	if (request_irq(pci->irq, snd_es1938_interrupt, IRQF_SHARED,
 			KBUILD_MODNAME, chip)) {
@@ -1541,8 +1495,8 @@ static int snd_es1938_create(struct snd_card *card,
 	card->sync_irq = chip->irq;
 	card->private_free = snd_es1938_free;
 	dev_dbg(card->dev,
-		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx, game: 0x%lx\n",
-		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port, chip->game_port);
+		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx\n",
+		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port);
 
 	chip->ddma_port = chip->vc_port + 0x00;		/* fix from Thomas Sailer */
 
@@ -1752,8 +1706,6 @@ static int snd_es1938_probe(struct pci_dev *pci,
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0x40);
 	}
 
-	snd_es1938_create_gameport(chip);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

