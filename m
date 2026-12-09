Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794372;
	b=N3sjkSlSWan+RZeDKdPNcH3YH5TJUytvZZH6H6gQbmtN9m2mKimsVdWsiul9TH8f7RUD
	 +16mMpERdN4+wizgAolva1Aq9W0aOPYdpt5YIh8FNQCkWEcIJ4yq4vJ02+e/4U1c6eUi0
	 0Sa4gAjhVLGakMLVU48nW5bbI5S9E3gokYKxiAc8lRRjT1KmMdeWuxnzHmjMtajIlLhJV
	 nX7QWhXt0wOnudV6wyg1ewhOhIuGVTw9BhbRjl+Usu50ftf8ox4rJXGUriclhdG9OrvSd
	 mw9ua44cO519/p62uNljmPbzhGaqVDxDE/hyKUpUMi7gWF8E6f3goT9jNh3SqoGJH6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
	b=34aSCdoDKDa6g60+8UFKm1xgNb+78gCsuVkGLrgpOFpN5C1Mj5yFsqNus4gC5vJPPkbK
	 2N2p+qE6+HVL3PwL377/lM+AzOdEjTsmVMVWJy2biD85+3fcuBlrPP/RY5FDf0G6OZpub
	 vH+hpxNnACnFk5FGNpVmugC/Eas7VEaD5JiR+6tPVPs3eAF7n2unLUT3/WNa254jGA+jZ
	 n7k0P788R00k4N4p5frGJxBAwkrLeZE7zR48HDRn+wEoUOt+6FdvaUWYm1/E7efHik2fJ
	 9MDQ9QMBYatJ5oIY7GSRZTpmMn3PtgOnTBsGI+iRyBJFinxk7V7vprdSxpxUCO+HGPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTA0VqFU;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2178A606A32D
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 05:32:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2178A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTA0VqFU
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-384caecc2a3so35099eec.1
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 21:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796794371; x=1797399171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
        b=eTA0VqFU4ktzMNwbzNtUQ/0ItGip4yhy4KkG4fz9QI/gKPIOAuT5lld/Bn7LII+Fqw
         JuL5VseuDV+gPrrBqIkz76AaT4sOcrOQFdonm1nPx1fG0tnrWFq3lV3HayHi5z9MU6/G
         KByjqULSEt3IbaDLRJBmZc2nlJarukFJWYjlzB1lk43pZeiBre5bSziKbSoeHMY0IDGX
         BJsKD3OvPIjXI1znDblHdTtcJbKa4JRKVWRzrR7FgpuP6aBnX+dhS+6NnAVj/bCT6zo3
         dSGis/kM0TS4C8S1pPa7x1K/AepQQnMXFUjwpTZiKZ5OLqEOi9PZRZ6rr8GbAd2P8+yH
         7kuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794371; x=1797399171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqqEOlWIAfXNo/X3HxqmUdBdYs6uHqeGgOjtwN2enRg=;
        b=L9M/P9VSnqVtFUasc1blxbOBHq+yLIukECQ13qI+4v+l/6NVY/Gl8/Py94Odevu1LO
         TYXnC0Wy5wAgP61mCLxaCi1HgXZZ7E2luOo36444gE1J89GnyvD6WDuIu2iFoEp0ejw5
         2fFPzuECZayFLU9dS5CmW0jYw5Kzim7tjS685mKPbghgT83i653MLpcGjYCAAbiy+MYC
         1TEP2/xEqB2Aj78sHjrBGjKMCSpJYPV0KL4GIDB700qVffZ92Vlo9qPKRVdNOYn0IBVN
         gQKGBoMTwgHrPZIST7/uQ7S3v2V3gd45SWvH5unIJUQEDm7Y5qEGTLORQAYqQvzxm+oe
         wQ8Q==
X-Forwarded-Encrypted: i=1; AL+hErE6Re1DDYPaxShNYp9FKVf/CVtnZxFKuPVN+swy7aVE0Ub1abTlww6YdqOTO4DKRUNMO3t0NFr7sFCGLA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9o5hhG1okBn9mEwuCMxZ2DCGwhPX33HB3OFfRGFfn4XXJG5DYU
	v9gj/2BWoWuz/ntH+1xQt1p+D/P0LOxyiKcV9anKSDvOSVtmcWDG+xL8
X-Gm-Gg: AZFdTZczB4YVTUJUVrwgK/fWvZ+bTy01cLDBng0zDnIFwRrfYunapQ5IGM9trALDOOO
	TBtRgp0Mxek+AdbPZxj+OkREog2qflNzAoSvz3Gs574OKxqWpHflqc7/Y+RKyPeeI2RqFonQ9n4
	xVB9H3D21OGi7LiQYobkI7eCbz/8xYAdRCtGBZFFSIJZXb1liNMHpky3IcrZuiIncK4OPrwjwUy
	q9KadfaBbhBZqhFdQokL9nGibhxWBsZqER1lhlQ2VZYJgebyKbC1VgM08ac1EZe9J9DK69eg1vS
	zJgUU3zmIo94Zmeq2vW25cay+6gcwuVQUoSMdymm5LIeP+LbJElMzEVSKyIP9zBtxK213GJmSwz
	PcgJa1mGKYSNpGWV0kebjEpaSU7c4+PQDA6cL/CbwVaQgGusttHGXYjhOSNm89FQJVcBr40Tbwk
	KBGFFyY/gV8zy38+rddDHrqdbv45h5hv3Y4KiZkaLmjTov8HJ5NMK7e+dvThs4eJmEUs5ZDzU7K
	v20wZyK7wxKFyuGwXA7xdb5sBO9eG+UoPxCsbYMKdgaaFwkUyUC4ev5BTiikRBhxgbO4qT56GBj
	UW/SEuwKvCVTEliVRqszgNBXWULWCGJ+yjvh7dBBcoEuI2DOCJEoev4soms7mnUD7mzVlTgRrbj
	uwUVmk4IfRG62vg0+smEUn47Z5y1ZuWmZX+gurAPQpXS+gbtfytwYhtCxnbF9QYxp+uaCWNYVyi
	jkU8PaAZWzRv9RpGwFi2o=
X-Received: by 2002:a05:701a:ca08:b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b5fe89b341mr1336595c88.20.1796794371109;
        Tue, 08 Dec 2026 21:32:51 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm5539266c88.10.2026.12.08.21.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:32:50 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Evgenii Burenchev <evg28bur@yandex.ru>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>
Subject: [PATCH] ALSA: remove dummy module parameters for compatibility with ancient drivers
Date: Tue,  8 Dec 2026 21:32:05 -0800
Message-ID: <20261209053230.41867-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Several ALSA drivers have module parameters "enable" and/or "joystick"
which have no effect. They appear to be intended for backward
compatibility with other ancient sound drivers that provide these
parameters. Such a use case has not been relevant for decades, and
having the parameters present but nonfunctional is confusing. Remove
them. (They were commented out in opti92x-ad1848; remove them there
anyway.)

Also adjust a related section in
Documentation/sound/alsa-configuration.rst and fix its grammar.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 6 +++---
 sound/isa/opti9xx/opti92x-ad1848.c         | 3 ---
 sound/pci/ali5451/ali5451.c                | 5 -----
 sound/pci/atiixp.c                         | 8 --------
 sound/pci/atiixp_modem.c                   | 8 --------
 sound/pci/intel8x0.c                       | 6 ------
 sound/pci/intel8x0m.c                      | 4 ----
 sound/pci/nm256/nm256.c                    | 6 ------
 sound/pci/via82xx.c                        | 5 -----
 sound/pci/via82xx_modem.c                  | 5 -----
 10 files changed, 3 insertions(+), 53 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 689eccf6a592..6a0af5423e40 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -109,10 +109,10 @@ It takes the following options which have global effects.
 prealloc_buffer_size_kbytes
     Specify prealloc buffer size in kbytes (default: 512).
 
-Common parameters for top sound card modules
---------------------------------------------
+Common parameters for top-level sound card modules
+--------------------------------------------------
 
-Each of top level sound card module takes the following options.
+Some of the top-level sound card modules take the following options.
 
 index
     index (slot #) of sound card;
diff --git a/sound/isa/opti9xx/opti92x-ad1848.c b/sound/isa/opti9xx/opti92x-ad1848.c
index 8a6db40ff893..ef0cf4b95303 100644
--- a/sound/isa/opti9xx/opti92x-ad1848.c
+++ b/sound/isa/opti9xx/opti92x-ad1848.c
@@ -46,7 +46,6 @@ MODULE_DESCRIPTION("OPTi92X - AD1848");
 
 static int index = SNDRV_DEFAULT_IDX1;	/* Index 0-MAX */
 static char *id = SNDRV_DEFAULT_STR1;		/* ID for this card */
-//static bool enable = SNDRV_DEFAULT_ENABLE1;	/* Enable this card */
 #ifdef CONFIG_PNP
 static bool isapnp = true;			/* Enable ISA PnP detection */
 #endif
@@ -64,8 +63,6 @@ module_param(index, int, 0444);
 MODULE_PARM_DESC(index, "Index value for opti9xx based soundcard.");
 module_param(id, charp, 0444);
 MODULE_PARM_DESC(id, "ID string for opti9xx based soundcard.");
-//module_param(enable, bool, 0444);
-//MODULE_PARM_DESC(enable, "Enable opti9xx soundcard.");
 #ifdef CONFIG_PNP
 module_param(isapnp, bool, 0444);
 MODULE_PARM_DESC(isapnp, "Enable ISA PnP detection for specified soundcard.");
diff --git a/sound/pci/ali5451/ali5451.c b/sound/pci/ali5451/ali5451.c
index 8295eee9b977..5f45244e659e 100644
--- a/sound/pci/ali5451/ali5451.c
+++ b/sound/pci/ali5451/ali5451.c
@@ -44,11 +44,6 @@ MODULE_PARM_DESC(pcm_channels, "PCM Channels");
 module_param(spdif, bool, 0444);
 MODULE_PARM_DESC(spdif, "Support SPDIF I/O");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /*
  *  Constants definition
  */
diff --git a/sound/pci/atiixp.c b/sound/pci/atiixp.c
index e1d36cd7945b..79a0da374a22 100644
--- a/sound/pci/atiixp.c
+++ b/sound/pci/atiixp.c
@@ -44,14 +44,6 @@ MODULE_PARM_DESC(ac97_codec, "Specify codec instead of probing.");
 module_param(spdif_aclink, bool, 0444);
 MODULE_PARM_DESC(spdif_aclink, "S/PDIF over AC-link.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-/*
- */
-
 #define ATI_REG_ISR			0x00	/* interrupt source */
 #define  ATI_REG_ISR_IN_XRUN		(1U<<0)
 #define  ATI_REG_ISR_IN_STATUS		(1U<<1)
diff --git a/sound/pci/atiixp_modem.c b/sound/pci/atiixp_modem.c
index 4984a345b4b2..eefaea6d0d5d 100644
--- a/sound/pci/atiixp_modem.c
+++ b/sound/pci/atiixp_modem.c
@@ -35,14 +35,6 @@ MODULE_PARM_DESC(id, "ID string for ATI IXP controller.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-/*
- */
-
 #define ATI_REG_ISR			0x00	/* interrupt source */
 #define  ATI_REG_ISR_MODEM_IN_XRUN	(1U<<0)
 #define  ATI_REG_ISR_MODEM_IN_STATUS	(1U<<1)
diff --git a/sound/pci/intel8x0.c b/sound/pci/intel8x0.c
index 339024182a26..d82f003ee9fb 100644
--- a/sound/pci/intel8x0.c
+++ b/sound/pci/intel8x0.c
@@ -57,12 +57,6 @@ MODULE_PARM_DESC(spdif_aclink, "S/PDIF over AC-link.");
 module_param(inside_vm, bint, 0444);
 MODULE_PARM_DESC(inside_vm, "KVM/Parallels optimization.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-static int joystick;
-module_param(joystick, int, 0444);
-
 /*
  *  Direct registers
  */
diff --git a/sound/pci/intel8x0m.c b/sound/pci/intel8x0m.c
index 38a15ebf94b2..0a4b21ac4b86 100644
--- a/sound/pci/intel8x0m.c
+++ b/sound/pci/intel8x0m.c
@@ -37,10 +37,6 @@ MODULE_PARM_DESC(id, "ID string for Intel i8x0 modemcard.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (0 = auto-detect).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
 /*
  *  Direct registers
  */
diff --git a/sound/pci/nm256/nm256.c b/sound/pci/nm256/nm256.c
index a7da55d9c025..9addd5f483c6 100644
--- a/sound/pci/nm256/nm256.c
+++ b/sound/pci/nm256/nm256.c
@@ -69,12 +69,6 @@ MODULE_PARM_DESC(reset_workaround, "Enable AC97 RESET workaround for some laptop
 module_param(reset_workaround_2, bool, 0444);
 MODULE_PARM_DESC(reset_workaround_2, "Enable extended AC97 RESET workaround for some other laptops.");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
-
 /*
  * hw definitions
  */
diff --git a/sound/pci/via82xx.c b/sound/pci/via82xx.c
index c13fc554c0c8..1d711b059924 100644
--- a/sound/pci/via82xx.c
+++ b/sound/pci/via82xx.c
@@ -94,11 +94,6 @@ MODULE_PARM_DESC(dxs_init_volume, "initial DXS volume (0-31)");
 module_param(nodelay, int, 0444);
 MODULE_PARM_DESC(nodelay, "Disable 500ms init delay");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /* revision numbers for via686 */
 #define VIA_REV_686_A		0x10
 #define VIA_REV_686_B		0x11
diff --git a/sound/pci/via82xx_modem.c b/sound/pci/via82xx_modem.c
index 7934bc5d6463..44013e4b472b 100644
--- a/sound/pci/via82xx_modem.c
+++ b/sound/pci/via82xx_modem.c
@@ -50,11 +50,6 @@ MODULE_PARM_DESC(id, "ID string for VIA 82xx bridge.");
 module_param(ac97_clock, int, 0444);
 MODULE_PARM_DESC(ac97_clock, "AC'97 codec clock (default 48000Hz).");
 
-/* just for backward compatibility */
-static bool enable;
-module_param(enable, bool, 0444);
-
-
 /*
  *  Direct registers
  */
-- 
2.43.0

