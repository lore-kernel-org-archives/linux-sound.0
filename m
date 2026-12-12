Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069970;
	b=j3e5WBmPn3kIAO85VS2nSjBbMbYGMFtOShDw+d18P6ITH7Z739ekwws1Ml7czjHXEF9t
	 mgDh5b6ylAj64lkiANpg7BERa1gv1+icMhCkpwI4IYlVMFCaQbSPiGb0TYG5UN88DSEWm
	 fiN5RBUN7HwHXYq9GYszjU/HJwHJ5B+FObZ2XAegZGRz9gNbVpRICJ2eMToRkunHtgleZ
	 zE6wLD2uxcLbkExCkeZfNvk4oR0+Vf89HoFhPiVjg8POhcMmeM9V+Ae5Qv/y0RtQSQlWu
	 YJg6px4AvRcIrFRonPU/IPVjjBXaZbuXLFnp0g97wQTkmcy0t/jWvAd6RhmynOLMyTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
	b=shIIoIBjTP8G2zk/helfbiSyYDmzLEo+3ug9O0Rc7lpoze00dXTSZghYk0roraEKaYU0
	 dHClpU40bJokS3mgJq6upYdYwsQUiUp6aNXPENDvRmcjhejMwTjDctDOg+xLAa/lR9Idf
	 NDl8qmACFmotm/WZ5dk9y17SM5SThw8wnnyi85RTqbFF9fGxArnELXH9Bnq1xTdhLxbyc
	 3T2wY2aBCtRrOfYVFnkqQnBh9Bh5IcrSZ4nGCjsbLldEZdHLG/B8VUNmx5edja+64YJU7
	 4NZheRrA1/cZ8k3TQPkEJCq0aYVIxHfRAf6xuU+HILmkG38qm/xCFSuSaIhzWU41aaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF+FE+0o;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9851B606A329
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9851B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fF+FE+0o
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so526103eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069969; x=1797674769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
        b=fF+FE+0oqKkpVbW8VgjIJckU/HWYsfPb+e/EPQ2hG2mkkkBz+GjQ01DuPID8SCkgTo
         2nwnnhad6GLWgwHh8qbmKc9WItZN+JszToo6l+B1P/5WmfXgSW2G5YXS0CXqSv1CVTHf
         aIzMGZmPF/wuoDC0nzqvnUvb1iLB2BJsLg2A3ZRwn1veOi0MsNaUzhfNbCueorEE5Djo
         VgB9TgnjJwffxmIyMLciZriyJIKAGrNzBBJbJVQXyfKnOxfhscfw1QprLvQsy1jH6wGN
         9DZsW7tysd0lgcywIWFVoJ8uYhqLcyCrN0FSwiypvfUet1f2qH6sO0IamENhjMUhmKaW
         1yOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069969; x=1797674769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Q1Qbse84knp1i4nOxmvuJU3vaYePugO9ZKK/OSaZcU=;
        b=orBQA0YRSIZerxzCgNRtbayh2NvbMvkdWBxvF3shUq9XkmG20PANJ8vjMIW2NN3osT
         bi1hq+O93BrnVACHkdmjWaWctL03Yuy1816yYsULjPsytLsJZ4yXAAcZbpAX/U9vDBjk
         ThE4PqLUAWifrnYAqx6yo4hhDeUuwgt5xlXEGdQ6V88jsSrUliav9SQOrDKyD4IotQBo
         tbOhJUvBJp4XcUgr/G0WjdQ2QxgBL2LwQJpiuX8gQh28bXcRnrge017T806/z9LAxsum
         LZ+gLRZJ9PLCu1ZcWHMh2Ls4BrK1KcWUoYJbvM1Xg6RBMEwnpKBibnNnGjGYciM4kmpV
         d/cQ==
X-Forwarded-Encrypted: i=1; AL+hErH8nXti46Xm8u6YqRmdttXaD/t6dSkzaHVeUJvSnnE6Do+3wJxf2nqklmgntzeMn5DvQxPhxlGWYgz3WA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/mu5Wn4JH2ZrnxIlDsyVLiGOJiMOx7YAR+aHsqD8XFecc8pWx
	Y+tU4s8vE7Fd15F8pM36ejsstJ3gTOjUcGUCSgQD7DP3tWHY/FJrCAZ3
X-Gm-Gg: AZFdTZdUeSYanWjwkvMR7jXOL+3+/AgaSV7OKPbslu0OoSxxVfWbEEm+wbi7aC/E/7a
	S7nWx2g2hgSy173NI/muBxb6MnKHSWDpJGqmHiZkExOTDMcTw8m7diTVSA1r7RGN6uEd6uhNYx2
	ZjEFyKTfEFXlgHdgDxxKgI9qDsZ/A8RaQevJtEp+5dLDk4Z25Qy4UEkb0K5OUDLZzkrflmtSkKT
	AEzuHGc1I8VUdnVMJG8osBYMyXHjyFFNG2qPG8Mwb2DxThGPvBS6hvQ4FGgfch7C4QC4GOQGFkW
	9kl8TD5r+r5eKqYcdevj+9cDTL8C65AltRIIvbn95hd8bf1KFs1/WimCJeIxKPg4AJBUozrxELT
	42gwjR5pJ7U8w6AYC+8yXbEQYMEwCatJHC7Q7mhsC0wmGFB8gBj3g0I5jZYsApzPqR+ldf9KAWE
	TYKr+kkGrQQhY0anoqp3+ZA6HBkTUW9aTYt02aG+aGjzwxWD6I/mPDjrb9Lzav8iBf3jfRROn5f
	eTDIaRE1tXYzMr8+0qk9I3j94CFsalw3CVwvnSfDJ20nZ0mbery0rpG8mNeFptiGbK4GNmRLuzn
	/a3qXYLRDIDAj27J5TtrrkBKC5+EFfEBn2g3PELbEhYEu2HDUe3FyqxMqb0mZV0YP9jDsO4SJTF
	+z8VWhOeCNg6MpkaMKl3lpeSwhHOWZp4NfSCp2bmDm8PmhEmT06QevlQj365STlzRJhNWLR3fRa
	1wc7hKCPfHi0+V3v84X/A=
X-Received: by 2002:a05:7301:6787:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-389fc806b71mr473867eec.4.1797069968640;
        Sat, 12 Dec 2026 02:06:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:08 -0800 (PST)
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
Subject: [PATCH 20/30] ALSA: riptide: remove gameport support
Date: Sat, 12 Dec 2026 02:02:25 -0800
Message-ID: <20261212100235.42454-21-enelsonmoore@gmail.com>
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
it from the riptide sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   2 -
 sound/pci/riptide/riptide.c                | 136 +--------------------
 2 files changed, 2 insertions(+), 136 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 44f98d1abd72..9290b8c451fc 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1874,8 +1874,6 @@ Module snd-riptide
 
 Module for Conexant Riptide chip
 
-joystick_port
-    Joystick port # (default: 0x200)
 mpu_port
     MPU401 port # (default: 0x330)
 opl3_port
diff --git a/sound/pci/riptide/riptide.c b/sound/pci/riptide/riptide.c
index 0d9110558ce4..eaebb7e52ea7 100644
--- a/sound/pci/riptide/riptide.c
+++ b/sound/pci/riptide/riptide.c
@@ -81,7 +81,6 @@
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/wait.h>
-#include <linux/gameport.h>
 #include <linux/device.h>
 #include <linux/firmware.h>
 #include <linux/kernel.h>
@@ -97,10 +96,6 @@
 #include <sound/opl3.h>
 #include <sound/initval.h>
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 MODULE_AUTHOR("Peter Gruber <nokos@gmx.net>");
 MODULE_DESCRIPTION("riptide");
 MODULE_LICENSE("GPL");
@@ -110,9 +105,6 @@ static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE;
 
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x200 };
-#endif
 static int mpu_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x330 };
 static int opl3_port[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS - 1)] = 0x388 };
 
@@ -122,10 +114,6 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for Riptide soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable Riptide soundcard.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port # for Riptide soundcard.");
-#endif
 module_param_hw_array(mpu_port, int, ioport, NULL, 0444);
 MODULE_PARM_DESC(mpu_port, "MPU401 port # for Riptide driver.");
 module_param_hw_array(opl3_port, int, ioport, NULL, 0444);
@@ -436,9 +424,6 @@ struct snd_riptide {
 	unsigned long port;
 	unsigned short mpuaddr;
 	unsigned short opladdr;
-#ifdef SUPPORT_JOYSTICK
-	unsigned short gameaddr;
-#endif
 	struct resource *res_port;
 
 	unsigned short device_id;
@@ -500,16 +485,6 @@ static const struct pci_device_id snd_riptide_ids[] = {
 	{0,},
 };
 
-#ifdef SUPPORT_JOYSTICK
-static const struct pci_device_id snd_riptide_joystick_ids[] = {
-	{ PCI_DEVICE(0x127a, 0x4312) },
-	{ PCI_DEVICE(0x127a, 0x4322) },
-	{ PCI_DEVICE(0x127a, 0x4332) },
-	{ PCI_DEVICE(0x127a, 0x4342) },
-	{0,},
-};
-#endif
-
 MODULE_DEVICE_TABLE(pci, snd_riptide_ids);
 
 /*
@@ -1963,62 +1938,6 @@ static int snd_riptide_mixer(struct snd_riptide *chip)
 	return err;
 }
 
-#ifdef SUPPORT_JOYSTICK
-
-static int
-snd_riptide_joystick_probe(struct pci_dev *pci, const struct pci_device_id *id)
-{
-	static int dev;
-	struct gameport *gameport;
-	int ret;
-
-	if (dev >= SNDRV_CARDS)
-		return -ENODEV;
-
-	if (!enable[dev]) {
-		ret = -ENOENT;
-		goto inc_dev;
-	}
-
-	if (!joystick_port[dev]) {
-		ret = 0;
-		goto inc_dev;
-	}
-
-	gameport = gameport_allocate_port();
-	if (!gameport) {
-		ret = -ENOMEM;
-		goto inc_dev;
-	}
-	if (!request_region(joystick_port[dev], 8, "Riptide gameport")) {
-		dev_err(&pci->dev,
-			"Riptide: cannot grab gameport 0x%x\n",
-			joystick_port[dev]);
-		gameport_free_port(gameport);
-		ret = -EBUSY;
-		goto inc_dev;
-	}
-
-	gameport->io = joystick_port[dev];
-	gameport_register_port(gameport);
-	pci_set_drvdata(pci, gameport);
-
-	ret = 0;
-inc_dev:
-	dev++;
-	return ret;
-}
-
-static void snd_riptide_joystick_remove(struct pci_dev *pci)
-{
-	struct gameport *gameport = pci_get_drvdata(pci);
-	if (gameport) {
-		release_region(gameport->io, 8);
-		gameport_unregister_port(gameport);
-	}
-}
-#endif
-
 static int
 snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 {
@@ -2053,10 +1972,6 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	val = LEGACY_ENABLE_ALL;
 	if (opl3_port[dev])
 		val |= LEGACY_ENABLE_FM;
-#ifdef SUPPORT_JOYSTICK
-	if (joystick_port[dev])
-		val |= LEGACY_ENABLE_GAMEPORT;
-#endif
 	if (mpu_port[dev])
 		val |= LEGACY_ENABLE_MPU_INT | LEGACY_ENABLE_MPU;
 	val |= (chip->irq << 4) & 0xf0;
@@ -2091,27 +2006,13 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 					 "Riptide: Can't Allocate OPL3-HWDEP\n");
 		}
 	}
-#ifdef SUPPORT_JOYSTICK
-	if (joystick_port[dev]) {
-		val = joystick_port[dev];
-		pci_write_config_word(chip->pci, PCI_EXT_Game_Base, val);
-		chip->gameaddr = val;
-	}
-#endif
 
 	strscpy(card->driver, "RIPTIDE");
 	strscpy(card->shortname, "Riptide");
-#ifdef SUPPORT_JOYSTICK
-	scnprintf(card->longname, sizeof(card->longname),
-		  "%s at 0x%lx, irq %i mpu 0x%x opl3 0x%x gameport 0x%x",
-		  card->shortname, chip->port, chip->irq, chip->mpuaddr,
-		  chip->opladdr, chip->gameaddr);
-#else
 	scnprintf(card->longname, sizeof(card->longname),
 		  "%s at 0x%lx, irq %i mpu 0x%x opl3 0x%x",
 		  card->shortname, chip->port, chip->irq, chip->mpuaddr,
 		  chip->opladdr);
-#endif
 	snd_riptide_proc_init(chip);
 	err = snd_card_register(card);
 	if (err < 0)
@@ -2122,7 +2023,7 @@ snd_card_riptide_probe(struct pci_dev *pci, const struct pci_device_id *pci_id)
 	return 0;
 }
 
-static struct pci_driver driver = {
+static struct pci_driver riptide_driver = {
 	.name = KBUILD_MODNAME,
 	.id_table = snd_riptide_ids,
 	.probe = snd_card_riptide_probe,
@@ -2131,37 +2032,4 @@ static struct pci_driver driver = {
 	},
 };
 
-#ifdef SUPPORT_JOYSTICK
-static struct pci_driver joystick_driver = {
-	.name = KBUILD_MODNAME "-joystick",
-	.id_table = snd_riptide_joystick_ids,
-	.probe = snd_riptide_joystick_probe,
-	.remove = snd_riptide_joystick_remove,
-};
-#endif
-
-static int __init alsa_card_riptide_init(void)
-{
-	int err;
-	err = pci_register_driver(&driver);
-	if (err < 0)
-		return err;
-#if defined(SUPPORT_JOYSTICK)
-	err = pci_register_driver(&joystick_driver);
-	/* On failure unregister formerly registered audio driver */
-	if (err < 0)
-		pci_unregister_driver(&driver);
-#endif
-	return err;
-}
-
-static void __exit alsa_card_riptide_exit(void)
-{
-	pci_unregister_driver(&driver);
-#if defined(SUPPORT_JOYSTICK)
-	pci_unregister_driver(&joystick_driver);
-#endif
-}
-
-module_init(alsa_card_riptide_init);
-module_exit(alsa_card_riptide_exit);
+module_pci_driver(riptide_driver);
-- 
2.43.0

