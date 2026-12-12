Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069799;
	b=g3JcPIs1TE8zwplUrUpUpeYyJDyU5SZ2t7qkqu9IBVSeiLP9nV6ZUtFKInRRgNqcpXz2
	 oX0rOv30fRPS7mUR2iv8HHjJIKyimaQMwXuGxf7l+yicHT/yz+UhCfSsISFTaaj2rUd8C
	 kpF4XpOzwhmw1uuyztXJ/Ki+O5artaGWcAmgQCxoVWcMr8GBrGpUlQUFpYR/bVYSq7Gvf
	 ergkDlDPasqsrJ0raUdd44LUiGYJ7fUb6Lp0Ops+WfTRhdTRJdFgySYtEa0bRAG4QF7rd
	 Gj9lVWynohgvGUFLQFeZDpsDIDfkIgdsAaglQ3OV3w/26e08PMIlKaKcDgMlVWqctTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	b=FMelBtFCSZSkWhRY4pOPy97H7xpuxOJCcRtHAssJuKhfT/4asSHJUO8eGGWA0Dwa5fSe
	 SU4qcz0V4uZ6EZyXOc2DFJC5pPaI6pMWkI7FSfVTBLjze2v+XMqOtcmFo4H+f7HAQwM6y
	 N88cBOBgNhsDkqtMzt5dZ6mbzqLtVaiG+EfngXWl6K/EAdhlQEmZ93ldn3zQtFYPyZuNE
	 hpr8IxEl0m83Leru8EcyYzOyL2t/t8dnIgaZfX9vBEb53QefVmstyfLxd3crICtjxDfZ6
	 zGsePUWqIGSEhwh2xVWChGpmHaO0JXiPwK+diF6hVqvIlbdHWUZi1MuW3IpTZ1uT2Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA51C606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA51C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so525264eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=wO3dUYfUTBDrmti44shvnGdfoE91i9oNGU1hqKYAwAQ2iXLYtfznJ0i/bH1rGx5oVh
         zpKit5RuZBnfJBY3mpbx0Y0yV5fFiqw7D22teE0YrwgIrl/ZUlxRz/hTmmLxGmX/mVTS
         vRXjiYFvdHWyli+FwG+hrDpnLKLVocnwaAs7Tq2F6chJZefnL5mG/zjeNQLi2Okfwxpd
         uudTwmIsPz1Ys0yqXCWdAdDc1r9gJR9Y+CgRZrkHijt84dN7C4lVgVzMGWfpEeDYWjyD
         ncM/KrWA3iQqIrgzDwna9tiqcsm+1LHCLxpR3yjG3vdYEHopeBVGkCgxHaUG5DL6Jlv1
         xUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=ibOjXr3yyOhUtyeN5Pm7vpkR0DmlAOZYPOEI0oTJ1gQPhvo7fL63MnMVqV3IeZaoBS
         h71G2UIkt3bCplaPAVnDNTdfZ/sNBpRRQpIZ64rTEgNkaYFA0A2L7A7biBEyt8yGg8NF
         kHsrLr0rg9EpDrNHN4M7bBcqZxV5iTHjM2iWKR3Nzqdq0oxsRKdoMykYEIIFYF3BE8Vu
         qM5+brhMlXLNgsHv1wTdbh3SrFauuQ23GKIayTvzW9XOoLb0DpgSYrtUIGAd95fz5DOI
         AgXF4hrKshAgYwLeP0Gs5XhULaLoKB2F0E/foCa6hfYjgZBkV67imLI7c5fzAvDs5ZxH
         BO1Q==
X-Forwarded-Encrypted: i=1; AL+hErGksYnEquog5sUjLbFcBwJvBRWrXOlrdhH2AsUQeGvT/5HmlkvPZAG145j2npesYib18pC+Xcyr9M2Tnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHa47X8DZAY5W/lZg4IQXZz06W57JbriPEvO/iKdBQ101N+Xbpe
	AFI/NFBBlztLefK1bQnoU2BLfURj27NjX1Z142ko5sFhTTzaSgR0g8vf
X-Gm-Gg: AZFdTZfe1hYQzsuY74aK+WkdxQab85ybuZ1lZfr/fdzDpqPFD9aOuMY6PKsN7hjxU/v
	zKtWGPGanCcVKi4YomNck7KbKx0P8U3i6ZTPvkjXduSbfFyzEA2ffEeiY/tOpDmDCQxDMrG46Xf
	HHUy3Pr8DFohqErbfSS73cKAL8texDkcpQ2FJUklI9FqidOKAEa+/IvXb5NycOYmNxoPQDFxf+s
	+rmuHgfIMMLVqmwtaIkfOtyJPjdreMLJm/wx+45gvG+7Ic++y44E+W1mFU8LwVPPf9jhoYBmMrx
	ykcmwjmHlbGvv3uifOd4TcFarbPP6AVmKNUJRucFU2BjSM7SAAN/nsSWfnn6bbyi7MF1G1xR0gH
	EZyP36R/y+9w7DuunerF5b3rwTD5xzIOyHe0x1CeQErUQvUsHo/GYA+s2J5Bucm53XkinBhR7qS
	ezJBdmAQuKuRxuseETjKfjzdV5IuljENlaqLnFw6yEgXe3SfR11dZfzivaHQCuvGSOomBGhTtz0
	YHVzKql05jei8m0xY3/vt14zjUXZugeDY5EmMtMjo4QO6rHh0xAOwMQxxerYYpe5k4JH/X1jFge
	GSu2Ggp2PpS5mcxg60HabYaXDCtUTi10hhySWqOqRArM6iKfE72ob77lozBJH7CSISF7s/Vu2T0
	G26wUkB7T2dYzTHDy+Vp1w8GY+IfpRMjVpYKbd4PD59SzuzQS+c3cCoGus3lS6VP3RP7Fr6DNRL
	LSO+WSIm7kFaP17vf2UjM=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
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
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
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
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0

