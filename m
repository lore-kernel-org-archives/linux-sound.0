Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069902;
	b=gWR+RA38lnvIO1e5anfww2k2RwTgEGTowQrymYySkpfn2bgLmAqKM6KCntqfPxOTOs5D
	 0e1IjjorQYX+ldD8/MvaMVA0JQZA4DIo2JaqFsJzJQ4pe+ikBPCzEER+wp+4nHbGWh2gX
	 cKX0Oil2DFFUT+Qba6ffXy/lL7juWjb2SlI0gY66MRWi1njdZsJo4vkg1Dmfu0WHjvzwB
	 Hl8x68r7LxUd1BHunssobJK/97EVxeeKCeMMvkDnfKhPhd7aG+wuPVJN90w5JXttrmcLG
	 D5FbXD7I7D76PzEzb3tQ6stn6+USIk9GGGZk5sfR/6ZjUf5MknDK2l0YRkRZGVy32gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	b=vXsHexJHJ18zo9Dg/snCGKG+SF8MWuW08ebOzuX6ekMpfCy5hgcBTlnQVyLf09ks7bhp
	 8FvnIjxhqwk+OHlsoywDHXYvbhrW+Kyybc4F8Wpb5vu2DRoNEeIOBSJrz5lPeXmF1xQd4
	 HuKNX+IB5KPafvWlseNZk7FKiiR/h51MWM2bQfVDr8dBRFCzV+9HRKiefq/kFvN65KGdR
	 f9/WuYMKkmpqdwjgn5S+LtMwYYOnhSYdUrAjLOwI0Rb1x5rdf5ljzKSAF5P5xPjHpe9os
	 agvjxnah2CcM2bV63hD9T8F3HP5QyP+oS/fQTpkMzzSvxBeX/G9mmG/RH2L5DG3eO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/iR4rg";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B12F606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B12F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/iR4rg
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso604560eec.1
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 02:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=bT/iR4rgJWIA+lk7n7VrqJFnyhdHDAwlFJC6BwFBcPHi7K9IeBvJKpw05M+BMGpYMW
         oSq/I48ZXmKcbvcSCJ6tkIOeokKQeZzCozObdiWifZXxmZgaDwy9RzeSQdkqsel+lhMr
         UyKKS9zq3/yXUR1jN1x3++Y7Ob7mu5QBptJ5PH81tYxN4ht2uE8gb67DNhsZqsT3WQvQ
         aiJIgoorxOQd7z6Jt23v//XhKcl8pnoow0C0m/cxW7dezos8//yjtCMI/1tmeyyharCJ
         QjWyp563p9SJDzmqkZMgSrIdJwYK96nyI5LPraWfDxFtPjomh2w6mfRtNlAfsEMBUwUO
         +1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=ZRip5OEnYFbubQlcGX70je7wj7mmXrw63mLbGSi0cxVnaLqc+Sr+1jZ2R7XXFZng8c
         3kbuxc5+GZEHyzmlN41QcpEpT+bJvZYIBPXUrGSVt1pvh3VY8ReKhCClCoceObCMXHBT
         mpdHE9fB07IbIaJtBuW7IM+FwIphX4XyfFwIbWnLpGv6f1UGu3I03ouBUFZp+13FQVPB
         w+0aPjRBf08ZGxkORoUsTR2t3VTZDCL0pf2s8O4HWPF3SHvkB6l2zg4YqWPP7claQZk/
         gaQ4jLnyDTxRxQ8B+CPZ2PC/jYfRTof6tC6jnmz9eJ66kRhMhkqz+9DwGi+rJ6AhwxDV
         D/TQ==
X-Forwarded-Encrypted: i=1; AL+hErG/evtbWLSwr31cmiDoqtBRl/aAJjjEzurt+nP/Nt1VziELFLy2SBHpmVpDvYsp3XxJYZryf2ZYkG25+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Pg9LgnvAM42Y8nEXI/WIFDTGkPGmiy4Uqu+pSToW4PIpbJty2
	xluW+k2295fV6Q1kjrd1qSwUYjm3L88Qtnm7mFrrh6B9eHK3cmOIwsT7
X-Gm-Gg: AZFdTZfEAvyTRGgqaPUshboF4dSTomSxx85tPQCaAlgcsyNOo7xP1aID35eLHEiDEzt
	4rCzb/6eA00aaZ4CbIk33F+oEDzgr0dH55WRnmZ8TE2fAsK3CzUk39OUzVXD8xI9A19YOfnHqIB
	jbf6MBTEW1FbnCtjO5OYPdzx176kRKCPqEbhNCPP6dySk2/Jg73VGHtOjbTNjWUzIVOh5ki85dc
	V6Wc3eJbuaIIwRqko743LsgUF6D3Kx+S8OGrKGdQhPovpqzTuU5F8E8vKcDMmpavw+vkUR+PRnT
	WDXxrpqI8kank3hNMo+0QRLKzcCjVC8fAVpsltj+na74UygOXuFbWN43k3iu1rgz0Lnrp3BArR/
	EiWgbzxqaVjvAo8gL4iShedrwYiQdqimuFUbqazWwTQsbkqnxY0ygNAW8uMWXrugtNyTKAUU5m0
	2rDFr0rOSYhtlPuXfIvegDvKiMShqowL5UE17QH2mau60N4s07uRBzByf566VpP4uKIknahEldO
	SVpHwxKhOtxdhBjqW4u2dXZmz3Ew8Oj8QPO2wpI87MzzKKE5Qq9Ns7eld7tIveIa9H+vBt+Ylps
	qmcDyhj/pPKQJedIyHGZ2LfAUrKY5D1R0tcjmnN1kySN0fzIl2clNFQCB4uzqZFnBNYH6c819bc
	QOs30wZFtKZso5vsuB7SJX0jPWW6GZZgwxcQ3i/6TwMPM0wBMf3nGZkNTApB3J80fTWR4BAOYhr
	h6F7ToS71PgpFfGakAZjU0
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0

