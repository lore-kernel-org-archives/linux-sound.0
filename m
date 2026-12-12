Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069937;
	b=qnb9zX+Z0f+IPAQWEsD3QgndtLgRrxCLF6e1SU0QEuCBjdf+Y1qX7M9nKK7dnyjDls2M
	 IBaYKokyAIED2RpTifKXYgWOcP8qewru/KSOacmqxLMeJcP7HpOoqE2yMSdTZI1gomJpC
	 +gpKTshvu0jNSqqS0HtDqHbS3CVnh6V96ZOPvKHYBkjrypWHMp2ReMUQMri26xZa9FV3c
	 DPfqBR5Yu1xTgNAxd72LbLeyxOuRlAw1+kaLaIGQj/VFx3oCbu2CcgSIsWn4npYpfTfxc
	 87NMx5e6h1w8WLMdKIHd7n6rtzy5lBAPbaE8XNfGn5orPIFUZC3Wb2MorRasZhyYh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	b=qaHgcrvXXMSArzmHZiIQgyFsZdi2B855lfLSrW9sEGV34uoTu53Z5U719pmFlloEMuKF
	 1DOhr/RISBcW+8RIHCUqo1TeMfZPAi2Vu6AW/gd2FB/wOH22rSCPv8xLzcYmtYjB68BWW
	 SLYqd+2l9vl52Ua+GEvL4GG+NJ6OiqsYI8JKiAxuYSnX9TjDxC/OhTufzoTkPn0qBby8i
	 l4g0RkABIL+4fNffXy91ubVggsUO9RBESijXIb/dyteo+R543dshAdS2vwqXsm3okyOZ0
	 soiBTAPGd4O9MVScA99ULViqUnoysh7NlvT4IB/ai8rS6qcyjDROuSWmt+SjSw7kYQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv;
	arc=none smtp.remote-ip=74.125.82.65
Received: from mail-dl1-f65.google.com (mail-dl1-f65.google.com [74.125.82.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79B5606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv
Received: by mail-dl1-f65.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1080744c88.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=yL1y9zxvhrUKHtrrnBTAyQa6Xjo1UvhP8uxIObTbH8ZqJl+s6sSjSpo015CljHNHMc
         RuI7tw9VcXTM9jy5tUsjLVaf9QlQfXGDYlmbNvi97SzfxSi66JhkFqvj9DC7rfIDt/5T
         hQj3XcIrdr7BM0u/vMSaR7EEzWh84Nib2fwlIyL6SQjiDVWsJUbSp1psH8cXqpDqY9Bl
         iRH0p6MmwgW3g5bODQ0i7oe56xbTbrn95bmHfufPOCfY4XrzkGQGUFM1FoafpmO3CO7a
         ycskFAayQUBFuMUCtEeYFO2n5MOz3Pvfl49P+3l6P7kte+bhEVv7yXOWcGPF8VDpPTNZ
         aFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=EnfpIfJaz8kjyHP+OtPJBxI4izG8f5I6rnospi/vglg+8fYk1wCfboKvK8c5s6wWzA
         QaRmuwhct06Fdj2ae5KlQgAS65AP9Bs6r+9dflaS3Y3NzXAYiEieFgQIjcci2jdUCaIW
         a1zfmXx2FHX0O3pWJmOBEa7UoRD3R4zqo21WmP54gtN/o+KZ1iOZsPn0itnskDzPn1qd
         xqPMDspB86IlS1tQ8Qr54YHJwTByLvzVG5vqMXU53PIrRoglXoXU1QVXaeE9Qzdxz2EU
         z1MhFowGJ7kr/WZ+/qdf1cjtI5vSYWhlKPb2elvIWlvRuT663a1qBl6OXQm5SNSJYbMa
         AjfQ==
X-Forwarded-Encrypted: i=1; AL+hErEOkmSkMWNwecY/hQrJF/rVmBsmW+s4ehWQhcT81TIxkjPAl1x7jkAib+23fADPaz94sEB7qjLc95Uf4A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/HIQRYn9xnsoynLxg+v0Zw3wQnZfKVHNj50VHRoRD0rLhfeCEP
	9r4bk/1sRiT0OzUr+ESlX82Q4+nVUF0Qxu96va8KQ/bjMm44kransymm
X-Gm-Gg: AZFdTZdCx4Xu+Lq4IWoDmDJWXM6C0rZzUdWjIqUTO9+2h9/mdeXPmW/dRxZexr1SzXd
	UD1CeW/YKLJvhmzq61+kkRxJ17OZqztEUcQGi0erAuuBEySdcVt2OjuQHoKDDvuuQZswGA9zJfO
	UHL3WK2Vb0FV0SA/d0kevcxqTAcTiMKil12QtdqMzjC08Q0qKJ0xniQUr4XBKKc5xxC5wpFM4oy
	Fx9lyK0CxP/by+pXZsU+bcZXG1g35LT7JQOfqI58kdltsk8Jl3JLp+SZg0yq4ipje+PiFnnV92v
	6MKhAUGCsS11lHg3KSLKR+Av02g/eawDgqaqlkdmc8aKIIsWrOoAoSEuG4J7HtC6/IiBp28PCDx
	P8Jhi2qVzzg/9Wb3HWJ9beBp0GJDzp4WZNndThRa4Rn9nJShCAoUxrcanc39d87wVmyKMAwXPsW
	KwWWsErzjCPmPTW0Zxyyzs/oJYXaSbIiD6ro0IWqjMXniM/3j0Yq3QjEWeeSE9N1yvuhK9EaPNs
	meTsrkQJfvoh4IutK5NkW/a66LcukRMn0qaOTJjjcmhXNv9wMQs/gl0d2xNfPV5TCjlJIvQ64i3
	fZbAnYfarE+788Euv9vgsoY5So0nf7BH+rfL9QxS5b2Q9s3JMoRnyakFdreyl3eCBdLdrbszLSK
	qjTDLig0CMjBO3bk4nYzJ9YE3SId+7V+Vb7oo6dsNPkPQGFSVGxSxUqAwUBDwiBhz32YLDr2NkD
	EGVtap/Zx8exivBOi4Y9U=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0

