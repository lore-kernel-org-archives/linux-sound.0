Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512645;
	b=0IPFrcMMebk5DXVTvKBaCdK2YJm0gKVmjUKwxqnblpRBA6VUNlqbrCl6wlEKmg+D2PKt
	 Ei5UxhKR1aRHr38Rff5HuggSKicmHlEbmN9Qq5GNX3y824G9/VYz1p/lzliQIp/4XyVur
	 95aC7C0Glak/YikYHeSxZHIqgsg5LTZfPLt6lIh9Y+u83XI75bCMDYVJuKMMTgqX0N8oA
	 IH+hA+muT4/SKIymcSGzGHCWPn0Fv6DUI/3Q2JIfx6ev98V0KW7niQmH1LA856XBPNhD7
	 fq47BS/SOq3L6bfK1UqxUsnJitxEOoaRHWJkcFyHVf8W0+9egyNrgoPgqhMdsl5jUaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1A12LPbo5gdt06RThqeufSB16mZaIljxiQjRjwlGEKk=;
	b=KLYRFHUPm7XKiYIkxqMHgeZIXkpmOKvYaoEnToaXR/TXSNGDoPA3LU811JDbp7gxMxAs
	 vWNfD1XTlNo9yUEV6QB11lnMzRmFGNnjvXEuqpS6MmNSDkrvYnkyZFQBQEigydN/B4Uw0
	 9pWdLVOLa31i/+8TTImBAb15ajlIjm6GlGakhH5RlSnTGdlW7Y3LfIgN3CIFLu911mh/H
	 VbNVn4im8wOHgJfqD+9vo6EnzFCoAimw0La9uqfn3bP9l9ezbhInMvuPwHgki+0OMJPCY
	 R9UWqyw6DCD4Y4CExFnSji/tNN9YV+66eGvn0KCGTAZH/n4kKP02Lyg6K2l3IJ29Ffg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCPxr0jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BA5606A683
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 13:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCPxr0jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE5B1F01568;
	Thu, 17 Dec 2026 13:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512645;
	bh=1A12LPbo5gdt06RThqeufSB16mZaIljxiQjRjwlGEKk=;
	h=From:To:Cc:Subject:Date;
	b=KCPxr0jmsmlmRsLCGpPSjzPFVu1F9TtyWV9Wm9IFqg9Re6MoSCKG+LI+CenMA9Xmv
	 qZPe39puNjoiuB5S9CEbAncyiL+sHwUbfJ92BybW3w26pfUws/acq8PJ6OPjPPon9G
	 npJbes3FvK4qdfhDKt4GjUgYZQe2OAiTUAoZfXO/D6/+o0oO4qsNUaEs2CdUsaNlH0
	 Od40nHql0/YmsiPGX27QGy/ab8aeg8+Vf4ECJ2FJqPMpUrDULgL3Y8ViMpcfiqYyhR
	 ZDywNgqVVU7LLzBir+4ugwR8EDwmJAldSc9iemqAWRYxC7SSkuud4HGYdrw0Z9FQj0
	 Kx1S9cAla8l4Q==
From: Sasha Levin <sashal@kernel.org>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: ice1724: Fix sleep-in-atomic in Quartet external clock selection
Date: Thu, 17 Dec 2026 08:04:04 -0500
Message-ID: <20261217130404.2741064-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

On an Infrasonic Quartet card, selecting an external clock source in the
"Multi Track Internal Clock" control can sleep in atomic context.
snd_vt1724_pro_internal_clock_put() calls ice->set_spdif_clock() with
ice->reg_lock held and interrupts disabled. On Quartet this is
qtet_set_spdif_clock(), which writes the CPLD register through
set_cpld() -> reg_write(). reg_write() takes ice->gpio_mutex and spins
in udelay() for 400us. Whenever the selected external clock differs from
the current one, mutex_lock() is called under the spinlock, and a
concurrent gpio_mutex holder, such as hw_params on a PCM stream setting
the rate through qtet_set_rate(), can make the task schedule while
atomic. Any user who can write to the card's control device can trigger
it.

Call ice->set_spdif_clock() after reg_lock is dropped, as
snd_vt1724_set_pro_rate() already does for ice->set_rate() and
ice->set_mclk(). The resume path already calls set_spdif_clock() without
reg_lock.

Found with slockdep.

Fixes: 6ef80706184b ("ALSA: ice1724 - Infrasonic Quartet support")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/ice1712/ice1724.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/pci/ice1712/ice1724.c b/sound/pci/ice1712/ice1724.c
index 651d926635675..b58c33b59faab 100644
--- a/sound/pci/ice1712/ice1724.c
+++ b/sound/pci/ice1712/ice1724.c
@@ -1892,7 +1892,6 @@ static int snd_vt1724_pro_internal_clock_put(struct snd_kcontrol *kcontrol,
 			old_rate = ice->get_rate(ice);
 		if (item >= first_ext_clock) {
 			/* switching to external clock */
-			ice->set_spdif_clock(ice, item - first_ext_clock);
 			new_rate = 0;
 		} else {
 			/* internal on-card clock */
@@ -1904,6 +1903,8 @@ static int snd_vt1724_pro_internal_clock_put(struct snd_kcontrol *kcontrol,
 
 	if (set_pro_rate)
 		snd_vt1724_set_pro_rate(ice, ice->pro_rate_default, 1);
+	else
+		ice->set_spdif_clock(ice, item - first_ext_clock);
 
 	/* the first switch to the ext. clock mode? */
 	if (old_rate != new_rate && !new_rate) {
-- 
2.53.0

