Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717390;
	b=yebLnl01FRhd7eT4X8qCHzS1ytfRjncYr2xKJUteJoJarwOl59XM8X5wkUbfuDy21VLl
	 NmAeS0Xk5Jslp6TZUes25b7AgCW6iWxJ1wHQzkRCMcIeGg6a69QYxa807pLz+ANFEEDEP
	 9Pdqg38pE5KZTqyYCFNdCAhou0tLR1KaAizooWwrivLDsMUfUkPHkDba7zwsZYN+oPmBg
	 ed6uO4aKbpG32R9rMW7Zqhnmfpi2LgNWDhjdPQ0YMcN9lItujWcllxDap0FQUfAxKtr0N
	 fekaj0vn7WLwtmRVZUfXmfW2uWA2uZg1NNh8FuZPJejw1nd1s+1LOrmwE6RMUVULNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717390;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=OMgU29Vl0czlVgFCUsQ/01SaWfDnA4VoclspbDE5SBA=;
	b=lStXoAg1tWeMPfZTyCcLzEvVYXZqOgMLTMu3+8/2jkT1iK+kelm+xnSrgFCRMF7uO88L
	 ai5SX03V/KLhkPlmSLDubz++dBvkwELNC6LuZR4UjNVXPhWtiuG3nxVuBakEWMthTE6kc
	 Yhsr2PVVgdgNQhpxXC1/gonA9qv7Q2Ed4k+X39GJ6SeULu21gixYBAWVbrI2PxA/gjxjK
	 8TO21KIrqFoAOZdvQkkfIU+Fzx49b3qPfSKY3C2hDHzcah3RMLWMrQ6ad/tXA23ValIPf
	 +Tbk4zA2Lxy2QcSqr09r/KgecopV1Qa3bMUOTRdFz21kkf94jFicF4RHlASYBUeSqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BszbUkXU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oV+4oRBM;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BszbUkXU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oV+4oRBM;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41A8606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41A8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BszbUkXU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oV+4oRBM;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BszbUkXU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oV+4oRBM
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 62FDF202C5;
	Tue,  8 Dec 2026 08:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OMgU29Vl0czlVgFCUsQ/01SaWfDnA4VoclspbDE5SBA=;
	b=BszbUkXUsdoVWAA0mAI7hlJPZxw7WGvxBTaklO6nuipWJXCs7KgQgqOqSrljpf9FWhWzqI
	yoDnuCrk/w8sTaS0PEEagXjiIT097UQlAEzvwHw7IaN9bgj8f+erFlnGuG5EKcd/7ENwhR
	ffFSLNepLsBzU58YiUPUZQbm5z3iIbk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OMgU29Vl0czlVgFCUsQ/01SaWfDnA4VoclspbDE5SBA=;
	b=oV+4oRBM/OAssQV5gAVfdDDF90uC1pGLeb6+9Y2ZnXvA5/zWoJu+ZzlvFFcV3olos9U8qD
	Kim6euEOJQedo6Ag==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796717387; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OMgU29Vl0czlVgFCUsQ/01SaWfDnA4VoclspbDE5SBA=;
	b=BszbUkXUsdoVWAA0mAI7hlJPZxw7WGvxBTaklO6nuipWJXCs7KgQgqOqSrljpf9FWhWzqI
	yoDnuCrk/w8sTaS0PEEagXjiIT097UQlAEzvwHw7IaN9bgj8f+erFlnGuG5EKcd/7ENwhR
	ffFSLNepLsBzU58YiUPUZQbm5z3iIbk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796717387;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OMgU29Vl0czlVgFCUsQ/01SaWfDnA4VoclspbDE5SBA=;
	b=oV+4oRBM/OAssQV5gAVfdDDF90uC1pGLeb6+9Y2ZnXvA5/zWoJu+ZzlvFFcV3olos9U8qD
	Kim6euEOJQedo6Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8F4FF13A01;
	Tue,  8 Dec 2026 08:09:46 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Moa0Lkm7F2szEgAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 08:09:46 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v4 05/10] ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
Date: Tue,  8 Dec 2026 09:09:32 +0100
Message-ID: <20261208080939.2483722-6-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208080939.2483722-1-tiwai@suse.de>
References: <20261208080939.2483722-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

PCM OSS layer sets DSP_CAP_MMAP bit unconditionally for now, but this
should have been advertised only when the mmap is supported by the
hardware driver.  Clear the flag if runtime->info doesn't tell the
capabilities.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index d52b45d63434..ced08ad9d862 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2037,6 +2037,11 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_substream *substream, int res)
 			res &= ~DSP_CAP_REALTIME;
 	}
 #endif
+
+	if (!(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP_VALID) ||
+	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_INTERLEAVED))
+		res &= ~DSP_CAP_MMAP;
+
 	return res;
 }
 
-- 
2.53.0

