Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070043;
	b=aLnqIugHwBYubnbyvOx+RQIC2fUNgkdi4QYJFc4Xkv2gZYeqz0MyByrCT8Xm7GGcEMB6
	 7O7b09VeqZWUTUMqe3L1So5KpVxsrxWRag56eC2VM9mb/zpoyDSJAcG1B48fYTZmV+f9Z
	 qM37WG+qzMfJbvLS/M2e5AjplG1DbXrjH4Kj2X16pFsmJKdWwFpVsLFlHkpqeSeA1b5vX
	 bER+HWZfJPkQNXJNix2oqpBNtGNJi5y+xp95iAIo2vawCgOnx5T7WOoOKx3hP7u8i/U3H
	 KJY3rLnVKph0DnMzq7BzA+o22dRYKDGAuwOaCdC2ZeF8r/m5jIqRFuRE6YJKU6+dLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	b=tXNdY8+u5n6jcncduspugdaKguPuV3LAabd59V8F9Emmzkg38wNOpsP2+eQcUSPFreiI
	 /9j5OrL96ze/NJB7q8eWGyGMIBEhTky5mKCWgQ7SA3yKAS6Db2J/N0Iw+TD1B9HlTSe3L
	 xDSpMUjibiszclwUeLl272UUTP38OVbtN/miT6fNd4wEMOU6j5ABMIYp+vhki9f+CI/LU
	 /vagpfWXpAhFhsftDGxkKzx/iuZ4aCeqad2dnXOMcSYo3/JfP74nvoM/E0lFRsXHI3/4f
	 sUOqm924l6qeELfDEXFgs4sNkOBB/RLgKMEsvh2hpA5h+SUZFpMhPvkWpo3fTo+70ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A919C606A336
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A919C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2125201eec.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=B7cBdYTq/AQjMGgjt+g2L4lhm7Y3Ji+NS0Qg9+hszz3YpnHvsoZNsaPGOG9B4rgrIv
         DDDyMjxBZZsP6eeEKLPpA8RGweT+CkBz9b8RGaqkRT9kcLZT6mPj+DkHb7HiHXqEz7jy
         COtOCIXa/UGjam711aC7rz+t0pog/iiRd7FPSOCLOgWmJ4xexbUzJNccro4b8Dt2qAis
         E21ZPdSmi97dBlL4iJgU9v45ZcOkPRIMznJ3q1EFB6MVA96cQoT5TGCLdHpf1zF9AImb
         qCZdOWNjuRpCsUb/YvcIn73J+cvbjAxKz3ZUyGr5ChonoNE+DSWu+G1aHqSwgHEnvEdb
         vyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=bnEdxBcDxjS1abwDdYHhBX5/jB5Si8VwZPzTP7eT63LLB5oANJKGcDMfMbeED26iD6
         e0W4lPLjf6X0GC1nQFO0ArZR57wk5+Z/c9WkZ8aMkEHa8CX1urH0q+bc7aFkpFTB7Wg3
         Z4yP1/Kn9J2ytQONQlFbRTfls7uPI/vAfaLUME1lfNHj681wPak3XXjbhbJhUPUKilBU
         FX59G0MTlibbGbhMWKunLlJQ3rNmJ5XFfAyznLlpJ/jHGrYmpufcVsLZeju8zpL9Qylk
         Az445btRBmFdYQxubrVSbbbhKe+KRNsip86my1pfUhxy6ChwqqddMmbKVcvMZq+wCPb+
         xvtA==
X-Forwarded-Encrypted: i=1; AL+hErGKx6YiPy/yn9cSmTON9Wd33O9UDhsZwipUOEGRz1lmzzcEY6M6Ayho7wvNgDaRkp8nSL+zxTms6GtkzQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z93Z2dss24jp1pZI6V4rBSnAAYTYDWLP7XZIJ1oTvFvcF749vye
	1vYlMXthoxbCPXmvJ5q75dOMpbIFds2EkkRuxv030ImyYdGXIoxoT45o
X-Gm-Gg: AZFdTZelBLPAkhp2v3WFQ77pwZdWj3xkyhZAT8ceoJCtJ2M4dG6599Gx8IvS3jQuI13
	8z5Leu8YhtuDEcRVriImxjdrXTmzEuW7tNe9lk9rwunbvq7MCRNi7dF0OdoRiylIcbFOO4I0DE4
	Q8XBHY2PDa1LA4EtBgrV88GTo0TYeBUL5L5jWEdNR55JlC6vXArtWI6784prYCsyMAknte11xYj
	hZrwjGgDcoS2Jo4jy2XRlcC0z65N13v6yx2lFACOJ6oQDGgJbO+jZFx69RQqk61FQ1c73KhS965
	I0bDd4YKGxpQJcS9WcRKbSIVWgXyPLyhjh64dtO5XD5oukEEgfw80v3pBHCjk4K1hCkSk8awfeD
	zLTsdyuf91IT/QV+Tf75/O87MGYnqcHQNCsjHF8a/+7Ij/IvRHRQezD8eLw/zXuVAkWnEQwqPCI
	ro+UkfBgNntKnt9NI5HxuUNqU7sXHvKIJNt3ey8kMC6q7HmO88cSi4A5Vu+aARqA/ycczDz+pf+
	VbZg0VyLx4E8m1OdS04A3fZL0iXj2z2T63IFlXxBYerowJ1Q/cYhTwDrSHWi67G4b1zzgBts+w+
	NZiJnMuB/su1q2lTaLjdJBn5Lu7mD+Hwp6XUAbSa9udF9+V6Q5AcXnhwfjn6rTAekjgt3yU7M8z
	UtMM8VeJlh6X2j7rxVxwCRvdRcnbSTW8Pn9mkwP+F1ZdYi1mzZ7R4zMgysUnxCqy9RpU6uj2GA2
	5XCmcZTv3WZ3mubkhNntk=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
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
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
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

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0

