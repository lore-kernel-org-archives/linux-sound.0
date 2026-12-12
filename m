Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070018;
	b=CfR0cFRz7GTxIiKAGmsip5XOh1eEuDI3PCcNLdkDQeT1IG3yUxwEWuXyxMzcXCG4ly58
	 EpMR4ED1npn8rixmoGCk9X7KSFNPCGFlzYPwHESxwIRWqaT/lsE9Y9u/t8JILxfJCdkjw
	 yJ+aPcK3uVQgTf7zMlxOFUYa2GEChyKQe8v78mcBgs3OQ53gg3cibTQbjsLemYFq7Hi92
	 Ihaka4wg/AB1c4JPKtB3Jhm8uxCNbzBY9u92uBhag4reA1/iNx+7MhmBM/9hPkDSrn7ml
	 +s+QDje5S/T+m6aWhtOOtcw3GMnRiEoFvrxcUq67+GUHDJzJcXekphXCC5zrH1CvpEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
	b=19Iez5WDix5tnSKdL8eIjWfMicKWx4FJRHhWasidz1g2WRYKaq94X3cNPTqgozEODGB8
	 S6KgDbP25wM1eJt92iPNu53gIUd/qr4YhavSNddnAXLw7Lw6c0K9PLBXM7vMEUqBPz12E
	 Ev3f4i/LXroEilPin8es+K8sNTdj3UYhty7uimQTt3I4EYEjQi9pnuwcrl6ojEiM+rNPF
	 LVM+xXNgH+gp+YCXTUMGJdgEQsYohtlVf/YW0BGSCkN60VP45pCFghGHJvILGEGxgAf1m
	 hgoZUxibd2cA8hTAd7EhnRlI/S6P++8RaZcCh/BMetUgfBXzYgAB+usQe7MCbW+hwpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z8vwz8S/";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E110606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E110606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z8vwz8S/
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1267274eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070018; x=1797674818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=Z8vwz8S/vmRB1jp/895WaWv+NBa9uoI2yOuR6scsDgaZr9pfj+XCu4n1qoTQaBpNt6
         5SMXZ0Ak7wnKpn3cGY3GpOCVnD5kKUut+WBp9LwBXieQMNbXLbDpdZTQpAkvVtlJA3yk
         cM8uYhpxDRn6DQOQEP1NgMUOLmyTgjnggLW/kuhBhsq41uPIWiWgk+isKkmo48ya/W/x
         NPkDRT9rEO9nGjfw6eP9vGB1QQpA7LZ1akN5ysoKmgIGRmqyEoYUECtyNSYEdkIbffTq
         HQLCkyIQYi2YOKBOMUZC1df5LFMvmoaAn9cWVe1PUqDTfMxjcRYdXzmbijaoc+gkK7kj
         /N2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070018; x=1797674818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1lWEeGPqWg4YZ261v4waCjwgIPaVnlw53/uxnldCTo=;
        b=kRCDGXIc09KQ5buGhTiW6CNlRgp+r8HH8YftpBaR+W0fkB8P0bIHKC0l+c1BwPK8y8
         SdnSMu4CCnE+N/jc2VPv62qOUN9r42OpDfAr6YXSZuOF6E18mIkL7yxuwxbeqP+DCWQ4
         fdD4KXAt5ymCvpXRhF7xmBY9RcVh+/E1fpEeJEfh7uZ/5vw72OqQRAsKWOYHG95QyKDp
         zmZHz3lFWTPNuXI80XVlF5Ht/pVrgR1ZAK7XhZr8ZDKoFOaIf13+Sr1eK91SJ0izZoOM
         CV+V63ATy8fYZ8bdDE5cTct67Uou0fKP8fpSvZtwpM708YkK/u9asscm3iBFg+lsLRkt
         yCfQ==
X-Forwarded-Encrypted: i=1; AL+hErF9y6Q5fVlJT4CXfy58RFcY6Rr9tnR/Mjt4oyrjNqO1bSvAj0qBZSf+zZHz4OT0qWFNWVmRb7XuCbC78g==@vger.kernel.org
X-Gm-Message-State: APuU4Z99jwpBGoyadOq2vsbZK7uIc5OHTrBwK5s10Ijcmom2DPtjJcYv
	LC4PwS8HZEhfANeDQm16GeGpulsr2d8heN8pqxhYpwQihJii7czXICts
X-Gm-Gg: AZFdTZd5I1MC0h0W7AHK4fjEuW96nNfM2WaBtyMaPaZ4a+s8cWjMMg23EmOLRXPy1z8
	ogobdIPMbvjg6B2KeoS0RKLCAQLuQoezUw1L86m4dBEdcjt9E3ywxlo8IYj+1g1y01wuqpdpYVg
	MqtGwtGrTaxA85r+SKXJP1m4F31gUhuz3Fd9NfSGjHrbaJWTMsgZgxwSEaqTjnsjUgvXj5FdjMF
	MRDZW8xqua3Rt5PjMna9EU5Fd5JZWRIi1ZSGAuMRACCs5MSwQo1yL/tOjyiwH2He51NFDUcAQQV
	xpjeK2t0eGXm0AUkKKJZmUtoET5taKE0h6oCV2Z6a/2CDcJXyeGR6sj46yQxpXHKVpzpZu19bah
	VZxhcn6PTrsNKx6G5kc6iNSnEaLX7kBEGMvcTr6MUaDgVlW4nb/mdCT4LbpKLcMKBGn99E6Xffo
	3TMzDmhj0YxU4xeKc4Jqj79INBHktHXFFbBJn84eKQ9fou5ucRx+eexnrRgKpeWXDRAmruZQ/Gi
	7PMSTctPIcTDLzfpvCLw72yWy0k0Lq+gAjqsF0/W/BQbEaveKZ82KOgP1wULFFolU02mYnKpwt3
	SbvPQkaYEtEJZMr9aY1yuiMspwitmc1+BEiDValuQn3YcuC43mHLpDLP6WFAg2BqRu/0Z0QdSN/
	2wJRcu0hylfdPIofO9e05FL0iBKa97a7v55KMEwesTViIsXMtI2t9zTi0dV3wyGEpSiu0DV4xf9
	fAqICZJnxsv0WCoU0g+hk=
X-Received: by 2002:a05:7023:e51:20b0:193:9aa3:474c with SMTP id a92af1059eb24-1b62530fad2mr301756c88.21.1797070017668;
        Sat, 12 Dec 2026 02:06:57 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:56 -0800 (PST)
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
Subject: [PATCH 25/30] ALSA: via82xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:30 -0800
Message-ID: <20261212100235.42454-26-enelsonmoore@gmail.com>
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
it from the via82xx sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 sound/pci/via82xx.c                        | 76 ----------------------
 2 files changed, 78 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 920443d1cf2b..7ed1611b531d 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2424,8 +2424,6 @@ Module for AC'97 motherboards based on VIA 82C686A/686B, 8233, 8233A,
 mpu_port
     0x300,0x310,0x320,0x330, otherwise obtain BIOS setup
     [VIA686A/686B only]
-joystick
-    Enable joystick (default off) [VIA686A/686B only]
 ac97_clock
     AC'97 codec clock base (default 48000Hz)
 dxs_support
diff --git a/sound/pci/via82xx.c b/sound/pci/via82xx.c
index 1d711b059924..08a3d8aa23d9 100644
--- a/sound/pci/via82xx.c
+++ b/sound/pci/via82xx.c
@@ -38,7 +38,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <sound/core.h>
 #include <sound/pcm.h>
@@ -57,16 +56,9 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("VIA VT82xx audio");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index = SNDRV_DEFAULT_IDX1;	/* Index 0-MAX */
 static char *id = SNDRV_DEFAULT_STR1;	/* ID for this card */
 static long mpu_port;
-#ifdef SUPPORT_JOYSTICK
-static bool joystick;
-#endif
 static int ac97_clock = 48000;
 static char *ac97_quirk;
 static int dxs_support;
@@ -79,10 +71,6 @@ module_param(id, charp, 0444);
 MODULE_PARM_DESC(id, "ID string for VIA 82xx bridge.");
 module_param_hw(mpu_port, long, ioport, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU-401 port. (VT82C686x only)");
-#ifdef SUPPORT_JOYSTICK
-module_param(joystick, bool, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick. (VT82C686x only)");
-#endif
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 module_param(ac97_quirk, charp, 0444);
@@ -376,10 +364,6 @@ struct via82xx {
 
 	spinlock_t reg_lock;
 	struct snd_info_entry *proc_entry;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_via82xx_ids[] = {
@@ -1884,63 +1868,6 @@ static int snd_via82xx_mixer_new(struct via82xx *chip, const char *quirk_overrid
 	return 0;
 }
 
-#ifdef SUPPORT_JOYSTICK
-#define JOYSTICK_ADDR	0x200
-static int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	struct gameport *gp;
-
-	if (!joystick)
-		return -ENODEV;
-
-	if (!devm_request_region(chip->card->dev, JOYSTICK_ADDR, 8,
-				 "VIA686 gameport")) {
-		dev_warn(chip->card->dev, "cannot reserve joystick port %#x\n",
-		       JOYSTICK_ADDR);
-		return -EBUSY;
-	}
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "VIA686 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = JOYSTICK_ADDR;
-
-	/* Enable legacy joystick port */
-	*legacy |= VIA_FUNC_ENABLE_GAME;
-	pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, *legacy);
-
-	gameport_register_port(chip->gameport);
-
-	return 0;
-}
-
-static void snd_via686_free_gameport(struct via82xx *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_via686_create_gameport(struct via82xx *chip, unsigned char *legacy)
-{
-	return -ENOSYS;
-}
-static inline void snd_via686_free_gameport(struct via82xx *chip) { }
-#endif
-
-
-/*
- *
- */
-
 static int snd_via8233_init_misc(struct via82xx *chip)
 {
 	int i, err, caps;
@@ -2059,8 +1986,6 @@ static int snd_via686_init_misc(struct via82xx *chip)
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, legacy);
 	}
 
-	snd_via686_create_gameport(chip, &legacy);
-
 	chip->legacy_saved = legacy;
 	chip->legacy_cfg_saved = legacy_cfg;
 
@@ -2272,7 +2197,6 @@ static void snd_via82xx_free(struct snd_card *card)
 		snd_via82xx_channel_reset(chip, &chip->devs[i]);
 
 	if (chip->chip_type == TYPE_VIA686) {
-		snd_via686_free_gameport(chip);
 		pci_write_config_byte(chip->pci, VIA_FUNC_ENABLE, chip->old_legacy);
 		pci_write_config_byte(chip->pci, VIA_PNP_CONTROL, chip->old_legacy_cfg);
 	}
-- 
2.43.0

