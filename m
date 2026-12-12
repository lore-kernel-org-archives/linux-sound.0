Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069910;
	b=rpouN3ocdPef0unJT6u7heG2NFukKwMZlIZgt4aVNiisPy+kmfjOFib8nhiCld43li1v
	 3WpKKT3Wt68KcFMTVIV7f4Pfq+ZnIxU5kQDF3SGa1SSKInhPFkM7r2exldUMovfyKfksf
	 KKzsvPyBpP1dnsN/QffzeP47oja2FYQgpDROgR+u6ixUzfv+sELFy0GbfeNaCjuLvg0M8
	 G6sBcIsF6HNesHplnzgA0EbPr5T9u/KPwIpj6IDmd4cese2wEzo3+70g9pP98EukvA17p
	 p4SyPeZpnfsrYpQSrEgWu5OG2WkBgNzvJRJzVCQjWmGErojvvOgDVMG6y0SVmc2fSMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
	b=fg+YFiw+eHQuFiueXQ5qYAr6Pw8ZEyjeOhcsEZeA4M8AGfTO6vuy9GCIKWZnH/e5vDBQ
	 PYWHpm9HLdzu6C9lSeGHyrkteZVr0ca91NDUMk9+HVb4FSbL7S176FrO1BBsE4hcJmeq5
	 csMq+qid2hB6c7fotDn4rZgBxMy4TtXUdZEgj6LZaRcykI+JrD1bO08ixJL4ZhapzaC9c
	 E2+dY/zUobISc6Dx+419xjLyOScuk0sF4OeG3duapA4U7YhNxmCvt9Fi2hkuICeWAuodL
	 gV+NmG88i1+d6N/VqHMVo2GO1MNqG8ZSP5albVOkPWNNAqJqf/9loE/W36EXXQnmFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E60606A325
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E60606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so604455c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069909; x=1797674709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=xZQZFQuXuw0rkl+FbtBhNxay00cRcyKMwPKj9eqwDfDP4GLGv7bR7R7xJN5xtU86GB
         bFLxa0b1PGu3oK9VdCPYgDcYkxnYbh1iYRT3teEJG8l5AwX8qkSdvjHCflG1C4Uye4du
         mZJPrTmhkSbK9WrZ7SAQgdgvuag8ngJ32sQhFwZgBTy7O4AQ39wX3Q1vuQSkHOG6XMvt
         0PiC1iibDFfsdjmp/6Aquvwy3JynRVw10hAU06C+6MTcC2G58tnK41xYWAEWUwmQRBPt
         CY9FqvgNYetBO6aCxOswcLnwxEGIDH4cakEXsLMiKuvQPHyvGpSH1d0SiVjpIlOiI8Iq
         iHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069909; x=1797674709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=nJ9eTQOfg7xUegmAGTNffpl3dffDYlS+Yp4QTGYVPkAW8eVH2rQ7K+l+xFtm6880tj
         MHnsMvxGewB24iGRgB70M/zlD5+jIdqVm4s2sU01KRmuTxQrpJkhJect885RypkIhiXZ
         G/4kDksQFCaizyLAqAJxDbGNG3UyyqGkCWWod15h/q0hIYdT5iQKS901eA852x7Ck22l
         Tk1Mdl/6qfaWj0WVf1vWeTA0OpCGlbl4FfQVe99ebyhyIL0YBrNEc0AlCKo+9GMdlw3L
         DiddohLEp8bRBJDBjZ7JUjCQFa6Vh1fMcOn4Ik10R+N5iZ+h+fbH81vHnOBRxd8p1tmp
         c09g==
X-Forwarded-Encrypted: i=1; AL+hErHUfyqjlK9Vy0ymtTGPkUb/74nQIXSBKopx6gPB0lJ0TKh+PP6SQDtpF22zLH7IV3p2VemaelHE4ji0Mw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8WtOfgkbL3RFOl23Ez6AP+g8aw7U/d9lZlnbxZOgs/sfx+CvmR
	AjOLHqGdnn/3z61Ego5dVa0BNP9yQ/GBG8LRvqoieHL5Dw4AzbG2FgoZ
X-Gm-Gg: AZFdTZclYT7MD5r9qX7ISd/cMmV6C8XSFsM8O9zNxjcqYK9p1Vd493TxUkpal+0hHtj
	Ej4QtcUu/vSHFRPNuxqR0wz6GgqKaExal1J4cdLuVTyZlz8JdCFZ41yYJpbjT9mtY+RpHAyiNzj
	ZlQPZM/oLTcdAF2fZ2FLLsNDgaCSmwpew+kuCdOJlHYbe2RqBZFQtMi1sXDl4E5K5+Z9ALvkDYo
	MLr1x74cOZyrAs4ZoZfljNhFWJ5MONyrzJvCcyAowKUKI5U9myOCcVH1UHyAwyJHN0YEuS7GNwC
	fq1uyeYsq3FH/BVOotaqh8Zp/ZTOYWQJn6l6RtN1MImBjDBKHxGjlgNXxtTvql6ziIYveTfEO5U
	nEhVuGw8oWqDtUm23ckFrP+IT3HIS9FhmVUeJjikcnwsrtNXgWYDQCwux077F/CwTPSh42Fsxlw
	GsjqQPXnHTTUAsqYvF4iPz7+zD2gOuHUqwdHr5KNAohRvuz2xfstaNIXeuTLVihKsmricUam64C
	jSMs0DnzfEauANon+2emLh/yy6U0e8cOtMon+JKuiSij/nLV2Ew1OnYEPfRLFO+V99v78sihPvw
	8l/VdkVj4vAToEoWqbCwYiJPuecOpcaUoqnk8oiVVr+1wApF7fAkLn1f0157SW+3uTRPpvuVW9p
	XGTzw1xm4EEL5Amt7N4ylViuZBvQpjxbZZnNfCuN2qwWNVNmGvaLb+GGlkxqMYurFCV+LyavV10
	zSHcycjjTpK3N4jtGshnxtgYLqDbgiY4XgaNyIIByA
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr290969c88.16.1797069908648;
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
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
Subject: [PATCH 13/30] ALSA: es18xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:18 -0800
Message-ID: <20261212100235.42454-14-enelsonmoore@gmail.com>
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
it from the es18xx sound driver. The value of the joystick bit in
register 0x40 is a guess based on the es1688 driver, but very likely to
be correct given that it is the only bit set in that driver,

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es18xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/isa/es18xx.c b/sound/isa/es18xx.c
index 3cadbf7cf238..6a891ac63ec8 100644
--- a/sound/isa/es18xx.c
+++ b/sound/isa/es18xx.c
@@ -1458,10 +1458,9 @@ static int snd_es18xx_initialize(struct snd_es18xx *chip,
 		snd_es18xx_mixer_write(chip, 0x64, 0x06);
 		if (mpu_port > 0 && mpu_port != SNDRV_AUTO_PORT) {
 			/* MPU401 share irq with audio
-			   Joystick enabled
 			   FM enabled */
 			snd_es18xx_mixer_write(chip, 0x40,
-					       0x43 | (mpu_port & 0xf0) >> 1);
+					       0x42 | (mpu_port & 0xf0) >> 1);
 		}
 		snd_es18xx_mixer_write(chip, 0x7f, ((irqmask + 1) << 1) | 0x01);
 	}
-- 
2.43.0

