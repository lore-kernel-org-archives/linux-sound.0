Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070005;
	b=RDn6ZP/bgDBG3dC/cCmRoUZXxWX4qsSEIKnwjO3/TyPkcERFI+9SMBpWTuXDGMbRlmBW
	 IqMl0Qn2qnFPDW2So+dYpXhrkE3LmhfyQ7hdPx6uVAQUjdaUUccly4qikNzMMd6QenGVQ
	 MlaybBbxgCqIET2KdC9yPnFo8dcGa//lHWP8tW67oTPGn66I/Jdjuy9TvJfFCerOGTxGr
	 YrVrP1KoWprmI5sT33VAqEIt1HK2qN5hgiMEYZTYRcfpTbWXv48psvwV6eyl56BcAHPo3
	 HVVwJdXHxMyPuVIAUuYEdS6qiwwx9MCk548Jnb/yHtBwcrtNSJl8E7qRUyeHRADJrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
	b=wCY2GgsipVBq89yazdWb4EFzG4Q19aYBMZDR5eevMlj/l4JG8TEnqL2wqeNOkhF3Awx6
	 D3Aedv/tvpSLiiBP73yP2ue+nRis7vv+yhFL1cPU+7EjNDW1TxI1NF7hoQLvMxzrkrK+O
	 BdbriEIF+qQP9MVfb6K/5PO9BHHd9L0IGj8ajVLlTelWf1at2ZtsrlnDwyhGamPR6kHeE
	 DqXn4Q7C0IrnWZ6vV54nKhPNsIRTn0PvhLMCw6Ek/0h5siv/qRLIzr/9PXeGGpMaYeru2
	 K08jD/hp15dZMckojJKWy4sbhU+kJPeHh947qLK/ny6f0zx+aE/p+vaCe+IHMvqk4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16EE5606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16EE5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfqbEv4O
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so616081eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070003; x=1797674803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=yfqbEv4OJP/qJA+wmxbx9JQIagtg5DCsHckTqrfu/yela5rqyIFtwA3y9iINJTHLOV
         yl4toSWV3ogUppO3ulFTkZPXjJjSR7Pcwt2fRHpAuJpVRVSNM6MPyNQGbb80t6W0xVkD
         MYR9UaNGBFlYFgD+apkcWDR/C53WJyZGnbXJwRaB1nJ2pXFFXqS3euPTV3D3XLGEqE4k
         3shWzzl/A0MkB/v78vII6EvBepVsgqyWN6q1b6Qn7iVmbfyEaqGa6Sc/erQSisHyxbBA
         Diqh9GD2BOAeLY+DddfZXdztxz6aT27/Wrz32HRfWYLjtY0+zBu8j3a/wtFeT5e9zQIi
         KQPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070003; x=1797674803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rk6HWqrvrrUhV7gDXwkxEHROQon5Ol+wBFNHSS5m07Q=;
        b=z1Tq4wTMb+TVlFLZpPHr0HRLv7xOhHHqovOnBTzfK7FKXW2BJRk2GW7pRZSRrj9w1q
         2PccOV7fUNVhMpT9SeblXAcu8zae0QMuDPMLBPjZwM7DUrukpnJHU7VAviPGl+QxJtq+
         ME6DQz/oinZPVQZoMuA4P8Orm2q5O0XG3VULkPVTU+gFht4BVK6k1CIZ29tp0Xbwx0zE
         LTv4wC4UAPCLlTrHC6784ZuEojYbX0XlSk8HAXbgEMY8IPsFU8B1pPAAgAiOLrV6HWAq
         ZXc0TtMlKM6o74THYf0dyYMfXsJeihrA3aF3SnkmsI4+Mhpejqehi8LCzbGFHarT/D3U
         mwYg==
X-Forwarded-Encrypted: i=1; AL+hErFg2UM0dWH7eNoTQPwutl407r+U7VTLxFPUclfrE/JeTvsk+SOUpdi0YB4Nkd0Ca0ciuf11ofwbb1hy0A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/MjwJ5DFuYL+nZcGi7Cg/9TbhejN6pZ1TKU0XenFzfJmCQLvPH
	drG4ef9cNGi7vR/oZiUFQJyyTAY1y6pcX50woziz6c8wHRYlXG3qeIPF
X-Gm-Gg: AZFdTZcB5WSYerRUd+HQ0E5Q+PudHXM6+MrvZ+9i8nEWfPHbTGlXuc7Usa7fwZIRlv5
	RfmO2YH02wc9whIYlWT43HLyT63yZqnBd8+ZDMpiaHw0JMJIt6ZNDGzzckRtbuLjldhwbcJUkBh
	R+Hoy4n9lqg7tzb6Jf67ch8KqpViBX6LD8LXk07O89dQl4j2uZzlAxM5syeE+mMJn/T0tbF0GqQ
	mhQWJiuLRdhu22HRe/ap0fIL9/eo+mqWvR3aCa02FP8lPdfUY4Y/x1oxCggZ4FtaWQC8kEDeuHT
	XrHN6MSQyZSUxad/BcRXuL+4G01o+aw3HMB0G7QzFs2m/TgI+fey+32xm3WCPqemFhCwCCpW/j+
	55pcSJoeOfzRMc2Eds7LXhMQyTVZ94Jde3ffQOnNt1K7StWBK1/QuDoUtLEcawM8/qgOpFk9Bx7
	34zhRH/3qyYkzmgissJspKZ7v9fchaK8j8x71H+4ohj8mGdWsv8V2eIlgFza/5vhE8N/cgPpi3t
	xjSlVOZddIgyjpYQTj693HvsoKV5yHt9dxytLCzK2iaZzESOkLbcCwivKKkld5sZUBecv+8tQ/k
	WTpL3Eu9d3osguZsi6AYVqNZ7f7YuL/8RKR/L83F+am/WUCs8LR8w647IghzvuIwLym8tEciUQB
	rGpGV2zHZ54tf+yFtCT1qDzWf0tlIKxwYFPKq1hLuU9alalmCCdyqKrdf6RVr0UakEn0CKa0MFv
	mUltU2dvARse/eAoDl3FE=
X-Received: by 2002:a05:701a:6985:10b0:188:e51:e86a with SMTP id a92af1059eb24-1b6251617a1mr289187c88.2.1797070003036;
        Sat, 12 Dec 2026 02:06:43 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:42 -0800 (PST)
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
Subject: [PATCH 24/30] ALSA: trident: remove gameport support
Date: Sat, 12 Dec 2026 02:02:29 -0800
Message-ID: <20261212100235.42454-25-enelsonmoore@gmail.com>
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
it from the trident sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/trident/trident.c      |   2 -
 sound/pci/trident/trident.h      |   3 -
 sound/pci/trident/trident_main.c | 103 -------------------------------
 3 files changed, 108 deletions(-)

diff --git a/sound/pci/trident/trident.c b/sound/pci/trident/trident.c
index 8dcbd022ca1f..e6611eeb06ff 100644
--- a/sound/pci/trident/trident.c
+++ b/sound/pci/trident/trident.c
@@ -128,8 +128,6 @@ static int snd_trident_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_trident_create_gameport(trident);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
diff --git a/sound/pci/trident/trident.h b/sound/pci/trident/trident.h
index ed2d4eecc704..da91f8e2a6d0 100644
--- a/sound/pci/trident/trident.h
+++ b/sound/pci/trident/trident.h
@@ -392,8 +392,6 @@ struct snd_trident {
 	struct snd_kcontrol *ctl_cvol;	/* center volume */
 
 	spinlock_t reg_lock;
-
-	struct gameport *gameport;
 };
 
 int snd_trident_create(struct snd_card *card,
@@ -401,7 +399,6 @@ int snd_trident_create(struct snd_card *card,
 		       int pcm_streams,
 		       int pcm_spdif_device,
 		       int max_wavetable_size);
-int snd_trident_create_gameport(struct snd_trident *trident);
 
 int snd_trident_pcm(struct snd_trident *trident, int device);
 int snd_trident_foldback_pcm(struct snd_trident *trident, int device);
diff --git a/sound/pci/trident/trident_main.c b/sound/pci/trident/trident_main.c
index fa8d7f271eaf..eaf2d5427dd5 100644
--- a/sound/pci/trident/trident_main.c
+++ b/sound/pci/trident/trident_main.c
@@ -19,7 +19,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
-#include <linux/gameport.h>
 #include <linux/dma-mapping.h>
 #include <linux/export.h>
 #include <linux/io.h>
@@ -3056,107 +3055,6 @@ static int snd_trident_mixer(struct snd_trident *trident, int pcm_spdif_device)
 	return err;
 }
 
-/*
- * gameport interface
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static unsigned char snd_trident_gameport_read(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return inb(TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static void snd_trident_gameport_trigger(struct gameport *gameport)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	outb(0xff, TRID_REG(chip, GAMEPORT_LEGACY));
-}
-
-static int snd_trident_gameport_cooked_read(struct gameport *gameport, int *axes, int *buttons)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-	int i;
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	*buttons = (~inb(TRID_REG(chip, GAMEPORT_LEGACY)) >> 4) & 0xf;
-
-	for (i = 0; i < 4; i++) {
-		axes[i] = inw(TRID_REG(chip, GAMEPORT_AXES + i * 2));
-		if (axes[i] == 0xffff) axes[i] = -1;
-	}
-        
-        return 0;
-}
-
-static int snd_trident_gameport_open(struct gameport *gameport, int mode)
-{
-	struct snd_trident *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	switch (mode) {
-		case GAMEPORT_MODE_COOKED:
-			outb(GAMEPORT_MODE_ADC, TRID_REG(chip, GAMEPORT_GCR));
-			msleep(20);
-			return 0;
-		case GAMEPORT_MODE_RAW:
-			outb(0, TRID_REG(chip, GAMEPORT_GCR));
-			return 0;
-		default:
-			return -1;
-	}
-}
-
-int snd_trident_create_gameport(struct snd_trident *chip)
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
-	gameport_set_name(gp, "Trident 4DWave");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-
-	gameport_set_port_data(gp, chip);
-	gp->fuzz = 64;
-	gp->read = snd_trident_gameport_read;
-	gp->trigger = snd_trident_gameport_trigger;
-	gp->cooked_read = snd_trident_gameport_cooked_read;
-	gp->open = snd_trident_gameport_open;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static inline void snd_trident_free_gameport(struct snd_trident *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-int snd_trident_create_gameport(struct snd_trident *chip) { return -ENOSYS; }
-static inline void snd_trident_free_gameport(struct snd_trident *chip) { }
-#endif /* CONFIG_GAMEPORT */
-
 /*
  * delay for 1 tick
  */
@@ -3583,7 +3481,6 @@ static void snd_trident_free(struct snd_card *card)
 {
 	struct snd_trident *trident = card->private_data;
 
-	snd_trident_free_gameport(trident);
 	snd_trident_disable_eso(trident);
 	// Disable S/PDIF out
 	if (trident->device == TRIDENT_DEVICE_ID_NX)
-- 
2.43.0

