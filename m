Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069958;
	b=w48zdtUcoxLs2G6DIeYQjEgTTWJuCD2H4CjKnidZKWPZAGhLlhwqIi1JzgGc6QXQctLg
	 WZQdkZ4Fx194hwBnAgeP2/r9cLshHX0epQo4IkUxpWTiREi//WABc5ELSIUUtq0BcCmVe
	 4clzrRSrYGHRq0/GZuWlIFhTZaGVyv6rUAPieOV7nb+tdKpPBczoDtYjy4hWKzJOMb3bY
	 lMnAi4mEowRr/wFe0TdftktVpdIR6SFvX8AYH5iNJ0YTH9mjQNEbo06v3sXeDfxeFF5Pz
	 0UvpD6ybSzyY8wDKO4KBzi3PCSclmcIsKH40/gM8oYxLwwHBST+bnYtshQwvM6BEZSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	b=wYwiFm3JAH3z5FT1NGyV48wKRb69OaB9cQrz0wMTuZImWw1fYNhaETXCBxoHAQRqOuEC
	 c32ZNt8/QJ1idA7aYnVrdn2ta1wlNJxF9MX8T3ueNIP39Z5n62bjxHBeXHwmw1gIWybgP
	 lucHwwzCPPt1Z7uBYHrHRlNqfuYyZyBFOv63AGl46mXXCmN076vJwZM/6EgzephMtqKKd
	 BP4+N22ERVXzo6xzFFhpDEb7QZhVerDG+Lm8lz4mXCjgtuKwW+axR6WW1+KLTBQAZQP2b
	 Hp6HfYkrnTlTs9exD1GySGPoO0af8oVSyyG+c/bBDOQfOTNIqPPdKdVgCZ1ssmt5wXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DF6606A327
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DF6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso818841c88.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=bVAH0SppFhamwpwob5UTcD52zi6C9+5ZI8+w/giQdo8zH9RxeMurApquUcxbb3iXcO
         BNtzAp33hJ/biZ6XGF6celAR/k/+2xOSvdzJqbzVrl1W6vZO68gITDhL8rpOeDo5gAYp
         L0Q6Qj4adIHRoeqawoFyuPb5eD0SKkkg2fQTknToysUOEFtfz5pVlCT2j2d65bM/rxcY
         jSkQfjNgkunrcaj4Df3QMygx+b8s8B34r/Mk0Jfc48fOa1dMCimXWOsabhHkQdYFszak
         nKkuYUVZud2kWGl1YIf1S3fsO8EujoPYYmgjbBUkJZzcHdzd6JmyZUwKkM47gpMHVQUN
         Uhcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=E5qU/Mn/ShOmCc/1d3Fph07WU/YiYfaQZ5xjtUOMMNAkaMJDviJJ+4uuTjKrC6Gift
         KOgbnL+VMoznUHyKCDWpKnqCAeLKYgievSs8n0sH81s6rZb1sbTvFsee90fEpIAWlEeW
         KW42uhE/SKAQrnXC+A4OmDXc8bXO825zd8z9DilAB7BPYM1DSqtRSjHrZXxPhnOdR2ne
         HtBvFAkT36mrgKzCtgka7gQIm1YxT7IyN6IIQ9exD3FFc00Gtou0hbYchUe9595wgS3h
         zv7axYawCt42kLtrg7UKt3T2neazORjeHuIyPTvskU5hdYo3AwI9Fb7IMa7kTvFjyK0K
         bSuw==
X-Forwarded-Encrypted: i=1; AL+hErG54MuB9z8oexmAI9tznSpzKq1CGAH7vC4AXoofo8Kh+308cdUSfN+0sNAdCPp25dJCfTYnz36591bbUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pkO7DMdmCnohBRui6Z0MhAfonKN7ndQRgkP+WOo5xaAdqA3E8
	4lEWMMLVZNgWX9DeLt426l8v6dnmvcxQUXS0cKf7dLKo5scYEzRCg6F0
X-Gm-Gg: AZFdTZf8IzIEHHRxFymtxwmHTZ3EnkyxqFVLe/MrJXQWQm+muzlw8Qk6I+Lq5S0VUb7
	Se5yp7JeEZv/CL7BBMQkLOJqtighW/AGDpZ/OCdqbmPwx4DnHGx95pck5xkPD0YeWZaz5d1oi0n
	cCKV5XG+lUAR92C7Q427o7bS9r2flnCLMvWhM2WNJwvC75RqRMDQHDMutclf6egyEGYEyNeDjOf
	fOE1aqyAn4Iiw3KJTxX9QtqBQHlBf8ZITmQ22JaJ/3UuslipwcsMtjH87lDB7ZIAWKP4Uj7SEVw
	rsbKgPBF0O3aBASVY+Dcpu9PctA/dWHJkxDWzPWIiOVxxWPxaqPQ2v2orGVDYu/2DhmIXTyu1G4
	folymirHuWkzAsF8/sLDZAjiC75walZfK8SM1dGnCr0A4axy/ShPiC71Q0WvIgxqqo4VUezUgIf
	a6+9viUppy+d5M6rG10QSJJUwfIUxO80Kz4UdwP1ZTlx2oOqn3Y9VdeHrnmey6fuGZ1d9osTs8S
	pcTr8hBWIKHr36FnPv+OFMXdeNnC6l9BLciC4mV0yysqutPILD6f/+Z0lYDBt5bpScpgEdl513D
	x+RiCYxFVuYS/U1zP2B4ORf6p+JWdox/1QTKVBp57iB87RRXbIvnqjeRJl3qHhc0sf2Gzg9Rs0p
	UEZYWtD5K4Xj2Bkv34SeoM6/Fp3CIKetbpt9vgGhrmIMXKErcaGnzJfB/pdSmirw+bLoM3W8h/D
	L7ds/JqE8JOTh9TT/fKhn6/aUaAQjY+vlI7EwIfkrJ6A==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0

