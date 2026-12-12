Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069990;
	b=bCtz8oEL14qOSP22rvoYxDaNveNjhR832C6YejLZtM8NFYAq0nFiLH0r3ouSeeggdPAZ
	 EF6b5PLLCCHQh0sZX610U94Chg/nA4RResyJDKU323/cA9Y4iQ72NHVCZEnv0Er4JZv1L
	 UIOP+3BcrLlwdf5YAJkKOHQZqIHVJkujt1IaTTduQaSMSdHGDWUsti4Q3sWIY7UckfX/k
	 WuuZpBfLpy/OzGDd2GEnlfVPAhtS9psQzfA5rppEPDd54MkoW2p8eHqbzV1N2rh9gyMwr
	 7jQpuxXGTcptL78emhbQ6Dq7cYIzrSLpS4cVeh/8RQZQdADZS8FFlH5DATPz2vszyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
	b=abn/qWnw+p9KuJTzQ0ieXxQfkUsmFGLoTcZ+MfSUr2p9jvvFlfnMuYatQ0agAa5+nZyL
	 eLLwnDJ/Y9nSREmlqqSJHHqR7XOAxfp4zAlI/C2Qtd/dVUXH5xWyo+Kl2jrTOpRy7feut
	 HSLEuWQkn5nXgeUUtSc+hQ+J6/L1/Iae5PHf9N++wvqA+kqTzxwZ6tTcvgc7fZq6xVqTR
	 M8Qu4mhfhg4uaFfDgyqZv/34HeID8CWEOX5qMP8X+wP59ggWhvLqR6bUyOSX2vEtN01Fs
	 MhDdyWeaefkzcTeYaDdO6W7OBTH5koMNOO8XzZrtR8zy/KbX5QA1G1C3YV06Ib2tD3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2A9606A329
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2A9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b56ef9fef7so149807c88.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069988; x=1797674788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=hAcVvYOoSEx70QVHNCcywzFYuteFmR4nhACNYwHMUtFp+OqlFV2ClFRYuSK+kkLOh/
         axJuKrVU+Y7yP9VO48Y1zTCPM0rUEhfTeuxQ3z42sLoQi8a6Jecpe6tFBykFZz/9AahN
         WyARad0kA2QnNmVwvBt/uS2a5uVg2NJ9o1aNrtZz7kQtz08SkzSJB8N8nPByiRshHmAG
         GZYFmAVjZVEdRKOzwblf9XmEVQ9TNtFpbN5B7twVEX4u18O1hR7PMYJ/hTHg39r4MEa1
         Fe4ju6m9xvO6zZs89NQHHGwMJkU5LSZs7oezyuN9RKAldciwNMW6R36Jbm7yTR9GGqCD
         PXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069988; x=1797674788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=EiyF2Zqv+8yzTOt5jABm1Yo22VQdvt8rJachhD/5cziy0y5Cm0vBr6+oUwKcVO1cKH
         Ge7bVIpJ0wWmfI++T8r2san2ccqECKpkDS8LbBLQTaJMfeptDKOgpuXXW3iJNa423kkY
         J4KH+Wsi7AhEAE3CWoXe8Oh0KYBVXLIuLILH+ajzy2YTfsK+sMl+OKhv3WU1NznWQFCN
         +y31zLDyIIHxMnwB7C8N7AvwF2ootGbcQ24zlLzOwp16c1qlYXTMdT8WGyulLZnzgWZX
         cneKCl+/iAkAX2V5reij9AL0ted8182Md2I0PfwOPXnUYvHDiaj+X6PMIPb8b2JNNA7t
         lpUw==
X-Forwarded-Encrypted: i=1; AL+hErEs0eo7u88IQA7JXIFe3TmX57XtEUQVjENfehvGr0gaOrYfCyra9gkPIBnqwQiHL/n7YS7tUqCBfIFJXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2CnDT98gGiO9kANYVrkwXrqNOOqyX7bqeiYuaDdcIEO1U9H4i
	4x5FdBAExbVM5oHDPd2731DRpoLlVctq/8efBiHETpph4VtS5q0fe6uO
X-Gm-Gg: AZFdTZcXpzV7z6GUsJ+ocsesY4dDG+B3BD9WhPv0z6do3DIjULw0A+SV1LsUmgKiTlF
	tOFgF40sXJa788wz4UvQZriKCial15AvTMMKKBzwU+BB6Zafvb2imwtfifyQWUrI/nTLbkWemfF
	HJ2EQQwnPvEtWixPqZ3u3fi4AjnsdCNTIjZ9PdysO0PPiHoqh7NFNzSkvfAsgph2dvPlGXdRA2T
	UnG0c4MxufBwvxlPk0tVM6gNzcOxKe1sPBr2iB9JLyg7siP40xHCrRPhLDJwcdWlgirwoC1Yq7E
	da0haAA+awRNKh0yfB9shUMbxjRdBKOvuKZxMV54fhhy+5s0WFvL1PPqXNmerb6D+BNSsAP7Ys+
	McBzwZP4E+wol+xMB4s6zYY16twbmNG8v7OElv53ssQtYfSdGK3IaOM+QXKU/UBEyauDfCt+bjN
	DeWOVnNdB6zhHCrrtjdyrLJe+9hxkIwCY9Q0U3tpaIV7s9tVXEGi4Hr67uTmzR0GUrhE/wYI91J
	sOWrNIOrU+kwXrfYMiCnotiC1bIXHeYsEC+6V842PupiupZ0CLZvuBDvv9yWujleIyJFiOLQV2R
	+soAyUu7jBifXxCoT2MuvdABsOy/1u1QoLOyEpMWYK8NDP+O0x2MHB89ANlmGDgcs96q/XdsDtO
	V45hy/6b0Bo9Q/vfZ3D4qD5xzmLIX6UA9vJko4RZ6R6jEZqv028A7IiVEc+iFdqc0jc7UhspOhA
	EcC6s7WMf3ywGWMQ/caVAezksIkhqPnqzCA71KOrUX
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1175344c88.11.1797069988210;
        Sat, 12 Dec 2026 02:06:28 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:27 -0800 (PST)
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
Subject: [PATCH 22/30] ALSA: sonicvibes: remove gameport support
Date: Sat, 12 Dec 2026 02:02:27 -0800
Message-ID: <20261212100235.42454-23-enelsonmoore@gmail.com>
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
it from the sonicvibes sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/sonicvibes.c | 58 ------------------------------------------
 1 file changed, 58 deletions(-)

diff --git a/sound/pci/sonicvibes.c b/sound/pci/sonicvibes.c
index b5bb20440c6e..0af96dd242ea 100644
--- a/sound/pci/sonicvibes.c
+++ b/sound/pci/sonicvibes.c
@@ -13,7 +13,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
@@ -30,10 +29,6 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("S3 SonicVibes PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -188,7 +183,6 @@ struct sonicvibes {
 	unsigned long enh_port;
 	unsigned long synth_port;
 	unsigned long midi_port;
-	unsigned long game_port;
 	unsigned int dmaa_port;
 	struct resource *res_dmaa;
 	unsigned int dmac_port;
@@ -220,10 +214,6 @@ struct sonicvibes {
 
 	struct snd_kcontrol *master_mute;
 	struct snd_kcontrol *master_volume;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_sonic_ids[] = {
@@ -1125,54 +1115,11 @@ static void snd_sonicvibes_proc_init(struct sonicvibes *sonic)
 
  */
 
-#ifdef SUPPORT_JOYSTICK
-static const struct snd_kcontrol_new snd_sonicvibes_game_control =
-SONICVIBES_SINGLE("Joystick Speed", 0, SV_IREG_GAME_PORT, 1, 15, 0);
-
-static int snd_sonicvibes_create_gameport(struct sonicvibes *sonic)
-{
-	struct gameport *gp;
-	int err;
-
-	sonic->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(sonic->card->dev,
-			"sonicvibes: cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "SonicVibes Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(sonic->pci));
-	gameport_set_dev_parent(gp, &sonic->pci->dev);
-	gp->io = sonic->game_port;
-
-	gameport_register_port(gp);
-
-	err = snd_ctl_add(sonic->card,
-		snd_ctl_new1(&snd_sonicvibes_game_control, sonic));
-	if (err < 0)
-		return err;
-
-	return 0;
-}
-
-static void snd_sonicvibes_free_gameport(struct sonicvibes *sonic)
-{
-	if (sonic->gameport) {
-		gameport_unregister_port(sonic->gameport);
-		sonic->gameport = NULL;
-	}
-}
-#else
-static inline int snd_sonicvibes_create_gameport(struct sonicvibes *sonic) { return -ENOSYS; }
-static inline void snd_sonicvibes_free_gameport(struct sonicvibes *sonic) { }
-#endif
 
 static void snd_sonicvibes_free(struct snd_card *card)
 {
 	struct sonicvibes *sonic = card->private_data;
 
-	snd_sonicvibes_free_gameport(sonic);
 	pci_write_config_dword(sonic->pci, 0x40, sonic->dmaa_port);
 	pci_write_config_dword(sonic->pci, 0x48, sonic->dmac_port);
 }
@@ -1210,7 +1157,6 @@ static int snd_sonicvibes_create(struct snd_card *card,
 	sonic->enh_port = pci_resource_start(pci, 1);
 	sonic->synth_port = pci_resource_start(pci, 2);
 	sonic->midi_port = pci_resource_start(pci, 3);
-	sonic->game_port = pci_resource_start(pci, 4);
 
 	if (devm_request_irq(&pci->dev, pci->irq, snd_sonicvibes_interrupt,
 			     IRQF_SHARED, KBUILD_MODNAME, sonic)) {
@@ -1421,10 +1367,6 @@ static int snd_sonic_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	err = snd_sonicvibes_create_gameport(sonic);
-	if (err < 0)
-		return err;
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

