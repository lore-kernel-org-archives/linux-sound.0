Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069786;
	b=T0MMwNGjcn7AmiTRKro618KijPrbOEaT53YzDj5XSqf3MrYgc7Xgqj0cI2fz+vCPBO9E
	 0UgbRxIPId0cNmbBmBhOBTtASci+e7lQ1MEI2yjOz7Y0T/iNoAXedeqkPBp58nDL6Y6m2
	 FMgjpGKH8jZW7ZaNNVxYYD6mI4GBiecaxi+mnIhSjpO9PrkFMqQrA92vgpPyczB4En6nB
	 u7zlypfbDmehmIposiM+PNI1gBesWTUtesFn6HCax2AoDxuZcfG63/z1q5ZZsvsNSHRzR
	 tdTWt1WS9dtqGxVAf8hr9CTvWvjI8Jl0s6qTGCzVkkRwe3AxbP4J+6xi6kZf1d+1NaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
	b=H+OCWQ2+kSRfDzwPx4Ik4Ty45rzfp94UAjjqua20/FMc7Um4QzVK74kcolz8CT7o/qr6
	 +BlEEa7G9FAxlJ2ib7z7n0L79oVSKmrIDgqyvMj0UKe2zmtCqVJNJmhMpfN6etuwGdNA1
	 qHV1+iT1w1VL+ZwFmPVR+0yamaw1vspixnwVxAo3CtmkfpgaO9RjGd3Kugyc7/P+6lQN1
	 roa+OVjlUIZTbkcG19LK6gJ0iJzi/CZKZRbvdqlnULP7oH8mFik57RdAw80fu14rUtyWC
	 JH6ETBhG/PDsPSEhWMJVWvu8yvJ2AL1wPlEg5o86E/uRfCWEuP+ZIhJfwUlIHANtb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAfbM92u;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC09606A329
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC09606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PAfbM92u
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so577745eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069785; x=1797674585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
        b=PAfbM92uU2qOXUSpokPZnq61AH6S7vFHqlt2k1X7KhNrnw0eiN0XjO5uI38UXSgJTy
         qBp02eMdqzc8VDNSQyACl2oeRauZybs6F3zBztAO9sLOTMJ2D1WpK0EMZiUoV6cZqfe1
         qE0h1VXZX59+loxlK2ni6RH3mzDaGbD3joYFhXS8gh2heo16I8CcJzYc9lSAYLeus9qd
         q09S1fddYR9E/zFbcV2awAakW6/+eLfmf9YYozgDIt+iaU8T60ppaiRRD/gq1XlzgPsM
         otURUN6ULqFAs8A89OZAEXpL+UcrXTKrXl9ZHMo8uzn2LkxGqpXMOcgS/NtZ3Nhe9gl4
         +/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069785; x=1797674585;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0B8kbbc7MMYFVKTKn9sI44LSbvptHjglgC4bd6Rdt0=;
        b=fcrxy52Ws/8A0fSVsWIgs4vAqalHMuFt+CQYuZh3H69hDGNzMRZ1JZuLYg6NymfOba
         etWM3q2tcOxK4RGH7noqlr9pCKFPmBTivDUriG8/ZaPeIGcV7p1RZyd1xTXyN5maJp4c
         FeCJbkDy5FEphHfec5W+x+nep+Q0FckOtUaMnAOu5C+SCQH0rlJNiqcgrj2MEDGp3OmK
         y5vhfNfbQ9Ei2Z7+mZA6vr/vjThHyc/zQTi5cCzdbT0pTbqyryFjZWEayMnDPcN1sznB
         fNiLOvg4dCZr2UMMAUCUFqAaTBQBLxxRJz/b+EaY7PEgL/ExSpcMy9oW6bC9bEbiVix6
         D6RA==
X-Forwarded-Encrypted: i=1; AL+hErGVVlUbmJxE0uZN6DDpx3jfKX/95R+0D/00f4ccGJodmkeQCkdQgnKmeh8eM0MhGcC2xcpeXA9cxdQUGw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VSjiPn1POzYGDOllHLQvlZrxDE+m11/ro+UfYT/EAv5KE6JqH
	K9H52gtzXTw9p6BF2Kzodqm98KmsRVWDYsB4qtRJiCskcfqQQXPx0fVt
X-Gm-Gg: AZFdTZf6T2WTeROmaBK4zMlCnJs61Vavx5YZHl/v21rX3a9opz8fQTBNO0y4XQWhzCO
	uPnsb3f3iNDv18is1aIG5lg/dtDnpZaLreQ2mGMHec+9tmRn4DfAigpr4fs71cJgsW3Un7hvDqR
	e3mJcrY1t4nBV2xgrtfRzA6twdmf9KbU7jNkTH5XIjIxFxNG4amoAemE5ymUJvFmsYRDvNY1N/n
	QPXkcnIdCMiP0HZuqW0CBRuG48Npkadniif9/c/S57owKoVEmHPBus8JYmYlTedI1GtL9/FhypN
	EPuEYSf41aifwrqF9ZnXc6haN1g8RRQzzgcLv8DGSDkRU2aEmOs/yNpFPxLrZKLO0emcfWyIokv
	302n/MQq5LqdBaM5fpY2/7yuhO+slqopqIioLn2ns93X55aikeJ/mzNBeE+YuyNTh1deg5MieuH
	hCM4VNCBdQICM2ieI0vpNLheVzouV4zJBZD/KTqj26R1PmqLBkb92Ri2QLrqR/QSJhkgSlUKdCP
	di5N2KmvQOdS/UuIW4rN/wCp+Uu8T8Taty1iVCo7ZGZCYl7nsphmpVcNSMHXaiNDFby38qVoPQd
	Rnbj06H4PmAEy+0uNmh+v8UJTeKdk5BWCNwGdQTb+/LmH2GM3C/a4UVNJSQFXNSkO4wd/h9jj26
	W5yDRH+9cB6aSE1W3wPAVpYsca9zyKmPJDJDk3eEwJlNMDDBhsKB2pVKoZ0gJx/aSKFWUKkcuAf
	iie8VzQVwy5hxsZw1WkqE=
X-Received: by 2002:a05:7022:7f0f:b0:185:fd0c:4585 with SMTP id a92af1059eb24-1b621bc9950mr918557c88.33.1797069784851;
        Sat, 12 Dec 2026 02:03:04 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:04 -0800 (PST)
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
Subject: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
Date: Sat, 12 Dec 2026 02:02:05 -0800
Message-ID: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

Numerous sound drivers contain gameport support code, and the kernel
also contains input drivers for many gameport joysticks. There are also
a few standalone gameport drivers that are not coupled to a sound
driver. This adds up to almost 10,000 lines of code that likely sees
almost no use in the real world.

Reduce future maintenance workload and eliminate this dead weight by
removing all gameport drivers, documentation, and support code from the
kernel.

Ethan Nelson-Moore (30):
  ALSA: ad1889: remove gameport reference in to-do list
  ALSA: als300: remove gameport reference in to-do list
  ALSA: als4000: remove gameport support
  ALSA: au88x0: remove gameport support
  ALSA: azt3328: remove gameport support
  ALSA: cmi8328: remove gameport support
  ALSA: cmipci: remove gameport support
  ALSA: cs4281: remove gameport support
  ALSA: cs46xx: remove gameport support
  ALSA: emu10k1: remove gameport support
  ALSA: ens1370: remove gameport support
  ALSA: es1688: remove gameport support
  ALSA: es18xx: remove gameport support
  ALSA: es1938: remove gameport support
  ALSA: es1968: remove gameport support
  ALSA: galaxy: explain retained gameport-related code
  ALSA: gus: remove gameport support
  ALSA: intel8x0: remove gameport reference from documentation
  ALSA: msnd-classic: remove gameport support
  ALSA: riptide: remove gameport support
  ALSA: sc6000: remove gameport support
  ALSA: sonicvibes: remove gameport support
  ALSA: sscape: remove gameport support
  ALSA: trident: remove gameport support
  ALSA: via82xx: remove gameport support
  ALSA: ymfpci: remove gameport support
  ALSA: remove gameport-related code from <sound/core.h>
  Input: remove all drivers for gameport joysticks
  Input: remove all standalone gameport drivers
  Input: remove gameport framework

 .../admin-guide/kernel-parameters.txt         |   8 -
 Documentation/input/gameport-programming.rst  | 233 -----
 Documentation/input/input_kapi.rst            |   1 -
 Documentation/input/joydev/joystick.rst       | 291 +-----
 Documentation/sound/alsa-configuration.rst    |  48 +-
 Documentation/sound/cards/cmipci.rst          |   8 +-
 Documentation/sound/cards/index.rst           |   1 -
 Documentation/sound/cards/joystick.rst        |  91 --
 Documentation/sound/cards/multisound.sh       |  28 +-
 MAINTAINERS                                   |   1 -
 arch/mips/configs/mtx1_defconfig              |   5 -
 arch/powerpc/configs/ppc6xx_defconfig         |   4 -
 drivers/Makefile                              |   1 -
 drivers/input/Kconfig                         |   2 -
 drivers/input/gameport/Kconfig                |  67 --
 drivers/input/gameport/Makefile               |  12 -
 drivers/input/gameport/emu10k1-gp.c           | 108 ---
 drivers/input/gameport/fm801-gp.c             | 144 ---
 drivers/input/gameport/gameport.c             | 887 ------------------
 drivers/input/gameport/lightning.c            | 322 -------
 drivers/input/gameport/ns558.c                | 267 ------
 drivers/input/joystick/Kconfig                | 128 ---
 drivers/input/joystick/Makefile               |  12 -
 drivers/input/joystick/a3d.c                  | 396 --------
 drivers/input/joystick/adi.c                  | 548 -----------
 drivers/input/joystick/analog.c               | 705 --------------
 drivers/input/joystick/cobra.c                | 244 -----
 drivers/input/joystick/gf2k.c                 | 358 -------
 drivers/input/joystick/grip.c                 | 408 --------
 drivers/input/joystick/grip_mp.c              | 691 --------------
 drivers/input/joystick/guillemot.c            | 264 ------
 drivers/input/joystick/interact.c             | 294 ------
 drivers/input/joystick/joydump.c              | 142 ---
 drivers/input/joystick/sidewinder.c           | 810 ----------------
 drivers/input/joystick/tmdc.c                 | 420 ---------
 include/linux/gameport.h                      | 209 -----
 include/sound/core.h                          |   7 -
 include/sound/gus.h                           |   1 -
 .../tests/unsigned_lesser_than_zero.cocci     |   2 +-
 sound/isa/cmi8328.c                           |  48 +-
 sound/isa/es1688/es1688_lib.c                 |   8 +-
 sound/isa/es18xx.c                            |   3 +-
 sound/isa/galaxy/galaxy.c                     |   6 +
 sound/isa/gus/gus_main.c                      |  50 -
 sound/isa/gus/gus_reset.c                     |  10 +-
 sound/isa/gus/gusclassic.c                    |   6 -
 sound/isa/gus/gusextreme.c                    |   6 -
 sound/isa/gus/gusmax.c                        |   5 -
 sound/isa/gus/interwave.c                     |   5 -
 sound/isa/msnd/msnd_pinnacle.c                |  16 -
 sound/isa/sc6000.c                            |  10 +-
 sound/isa/sscape.c                            |  10 +-
 sound/pci/Kconfig                             |   4 +-
 sound/pci/ad1889.c                            |   1 -
 sound/pci/als300.c                            |   1 -
 sound/pci/als4000.c                           |  93 +-
 sound/pci/au88x0/au8810.c                     |   1 -
 sound/pci/au88x0/au8820.c                     |   1 -
 sound/pci/au88x0/au8830.c                     |   1 -
 sound/pci/au88x0/au88x0.c                     |   3 -
 sound/pci/au88x0/au88x0.h                     |   5 -
 sound/pci/au88x0/au88x0_game.c                | 121 ---
 sound/pci/azt3328.c                           | 277 +-----
 sound/pci/cmipci.c                            |  84 +-
 sound/pci/cs4281.c                            | 114 ---
 sound/pci/cs46xx/cs46xx.c                     |   2 -
 sound/pci/cs46xx/cs46xx.h                     |   3 -
 sound/pci/cs46xx/cs46xx_lib.c                 | 106 ---
 sound/pci/emu10k1/emu10k1_main.c              |  14 +-
 sound/pci/ens1370.c                           | 133 ---
 sound/pci/es1938.c                            |  52 +-
 sound/pci/es1968.c                            |  68 --
 sound/pci/riptide/riptide.c                   | 136 +--
 sound/pci/sonicvibes.c                        |  58 --
 sound/pci/trident/trident.c                   |   2 -
 sound/pci/trident/trident.h                   |   3 -
 sound/pci/trident/trident_main.c              | 103 --
 sound/pci/via82xx.c                           |  76 --
 sound/pci/ymfpci/ymfpci.c                     | 104 --
 sound/pci/ymfpci/ymfpci.h                     |  13 -
 sound/pci/ymfpci/ymfpci_main.c                |   2 -
 81 files changed, 56 insertions(+), 9876 deletions(-)
 delete mode 100644 Documentation/input/gameport-programming.rst
 delete mode 100644 Documentation/sound/cards/joystick.rst
 delete mode 100644 drivers/input/gameport/Kconfig
 delete mode 100644 drivers/input/gameport/Makefile
 delete mode 100644 drivers/input/gameport/emu10k1-gp.c
 delete mode 100644 drivers/input/gameport/fm801-gp.c
 delete mode 100644 drivers/input/gameport/gameport.c
 delete mode 100644 drivers/input/gameport/lightning.c
 delete mode 100644 drivers/input/gameport/ns558.c
 delete mode 100644 drivers/input/joystick/a3d.c
 delete mode 100644 drivers/input/joystick/adi.c
 delete mode 100644 drivers/input/joystick/analog.c
 delete mode 100644 drivers/input/joystick/cobra.c
 delete mode 100644 drivers/input/joystick/gf2k.c
 delete mode 100644 drivers/input/joystick/grip.c
 delete mode 100644 drivers/input/joystick/grip_mp.c
 delete mode 100644 drivers/input/joystick/guillemot.c
 delete mode 100644 drivers/input/joystick/interact.c
 delete mode 100644 drivers/input/joystick/joydump.c
 delete mode 100644 drivers/input/joystick/sidewinder.c
 delete mode 100644 drivers/input/joystick/tmdc.c
 delete mode 100644 include/linux/gameport.h
 delete mode 100644 sound/pci/au88x0/au88x0_game.c

-- 
2.43.0

