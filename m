Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661340;
	b=w3H6OTet4G1LusEQGk+ogbvlEgKThr9L5GMbSB5poYe5FUUTEFCTV/zMSlVTqGQ44Rjp
	 HvoFOMMZXWZMCR79YrBHOVR8Uanxau3biWxQc9fb85V5YffJCvKIQCJoZSwSclRJn3aMk
	 Vm5XJwBcyjPirRKl8UncgCuI2THtRaxpaIfeEm0N2bmFoEJt7TuqAnrsgqRQXoZM33QGx
	 d27V5NhjFkLYb/XmGdcZ2PEPbY894463HmwrsgY37zxlvxMY0aU+yImKDBn6oe4eQsShS
	 6kE03kUrSKwXmovXjl3DkaH4oMvlXYNJ5a8obbyU2u7LZDak5WXCwb2IT2qBPTPgM1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661340;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=/5qvjMil/sYBe05Ti6+W/pQScOkpc3AfAqjeffB09PY=;
	b=CFsAkvtrHqP8rbndR71Q3K15FuN8OyXguEiKuU99zE65o3+xR2CarrXnldN5A0kDCqfq
	 zj1ybQAackjDYEzov124PM14wEVfsvsU4SBtN2V8l+ge+Pc0eMbhKdlXjWmaffMdexEPN
	 3reWiEb1IOhJ9OFowG5LFbo2lpkW1Wb+8eqUmtzF+fUW9vijMAmVT1Frc17pKtMmmctZ1
	 xZELo8QPJJoKW9fIaB3x/55wDRQeA8GO1TZXfXE++sUVoI04fdz+D6axIRpWb9/bfmPTz
	 rx5qwmAov4THUR70m6YOdLeOfRmuayKEj6PPntvtei4LIe4igMtGFJxRhy72bBtNg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RHfyyT5V;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dH8vkVNA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RHfyyT5V;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dH8vkVNA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC6B606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC6B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RHfyyT5V;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dH8vkVNA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RHfyyT5V;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=dH8vkVNA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C959E38455;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/5qvjMil/sYBe05Ti6+W/pQScOkpc3AfAqjeffB09PY=;
	b=RHfyyT5VcqvxdE70jD396uuS8FG5htQpm6Di4ooPjx4l+sTJ6A0XW66oHCctMHRiIPerLv
	HkjFWf5g7gmtVzWWComtkqIjJa1R0rHhnodmiUj5qBqAkoGrN0KEOdeKh6O1BYB8ke8xjH
	5T2FJ4sNXp7b8aKMtw/MxjUXdg+GTX0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/5qvjMil/sYBe05Ti6+W/pQScOkpc3AfAqjeffB09PY=;
	b=dH8vkVNAjov3mmO7YqWZoNYp71BAxnxAKswCyY2M4bolqnf/qVCbJU7n3GYkXsaApUXUhb
	EI5tyfgcaT2jLMCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=RHfyyT5V;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=dH8vkVNA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661337; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/5qvjMil/sYBe05Ti6+W/pQScOkpc3AfAqjeffB09PY=;
	b=RHfyyT5VcqvxdE70jD396uuS8FG5htQpm6Di4ooPjx4l+sTJ6A0XW66oHCctMHRiIPerLv
	HkjFWf5g7gmtVzWWComtkqIjJa1R0rHhnodmiUj5qBqAkoGrN0KEOdeKh6O1BYB8ke8xjH
	5T2FJ4sNXp7b8aKMtw/MxjUXdg+GTX0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661337;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/5qvjMil/sYBe05Ti6+W/pQScOkpc3AfAqjeffB09PY=;
	b=dH8vkVNAjov3mmO7YqWZoNYp71BAxnxAKswCyY2M4bolqnf/qVCbJU7n3GYkXsaApUXUhb
	EI5tyfgcaT2jLMCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5ABAE137AC;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 3/5] ALSA: emux: Fix potential UAF at unbinding
Date: Mon,  7 Dec 2026 17:35:30 +0100
Message-ID: <20261207163534.2395807-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207163534.2395807-1-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C959E38455

The emux synth driver (that is used by emu8000-synth or emu10k1-synth)
can be arbitrarily unbound, and the lack of synchronization may lead
to a UAF when the synth rawmidi, hwdep or OSS device is still opened.
Use the	new snd_device_free_sync() for assuring	that all files are
closed before the removal.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/synth/emux/emux_hwdep.c | 2 +-
 sound/synth/emux/emux_oss.c   | 2 +-
 sound/synth/emux/emux_seq.c   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/synth/emux/emux_hwdep.c b/sound/synth/emux/emux_hwdep.c
index 14b990cf3b22..739f8af549bb 100644
--- a/sound/synth/emux/emux_hwdep.c
+++ b/sound/synth/emux/emux_hwdep.c
@@ -144,7 +144,7 @@ void
 snd_emux_delete_hwdep(struct snd_emux *emu)
 {
 	if (emu->hwdep) {
-		snd_device_free(emu->card, emu->hwdep);
+		snd_device_free_sync(emu->card, emu->hwdep);
 		emu->hwdep = NULL;
 	}
 }
diff --git a/sound/synth/emux/emux_oss.c b/sound/synth/emux/emux_oss.c
index 30e353e7323d..71f8508425b6 100644
--- a/sound/synth/emux/emux_oss.c
+++ b/sound/synth/emux/emux_oss.c
@@ -80,7 +80,7 @@ void
 snd_emux_detach_seq_oss(struct snd_emux *emu)
 {
 	if (emu->oss_synth) {
-		snd_device_free(emu->card, emu->oss_synth);
+		snd_device_free_sync(emu->card, emu->oss_synth);
 		emu->oss_synth = NULL;
 	}
 }
diff --git a/sound/synth/emux/emux_seq.c b/sound/synth/emux/emux_seq.c
index 01ad5b12b680..99c66db333b1 100644
--- a/sound/synth/emux/emux_seq.c
+++ b/sound/synth/emux/emux_seq.c
@@ -381,7 +381,7 @@ int snd_emux_delete_virmidi(struct snd_emux *emu)
 
 	for (i = 0; i < emu->midi_ports; i++) {
 		if (emu->vmidi[i])
-			snd_device_free(emu->card, emu->vmidi[i]);
+			snd_device_free_sync(emu->card, emu->vmidi[i]);
 	}
 	kfree(emu->vmidi);
 	emu->vmidi = NULL;
-- 
2.53.0

