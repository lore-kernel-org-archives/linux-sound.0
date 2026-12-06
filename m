Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=LFxkNmNvGS2g6UbwAT5k6IR2L68Umtf6aRMc1JXnW6ElD52W2ICSm323y8ReaN86c6ng
	 /y4bZoNIKnVYy3t8adpPPRMGNLU08ae8Fv1dvr/6bedERK/33ne7xBi4Wed/DqFMCIcOs
	 ZnUc9ZU8JE2wpbhLRies3u1zPO8kmqhucTNbvqR2NFm9K0O7Sy/DGZtAgGuh3EaJhbjkJ
	 ViGvj1dbJ49wcvkF4d1yuczCHKzkh47JOK0JS5tu/QjCeiTMfp443GTGSnJdRkzKwzNkm
	 nj6TGqTjFvJuO7diFnbP8aw9Fx4NawuopbJtM1uxc6w8v1xpMgANssUDrZ9fcNI8+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=W2uwwWXNLKs4n04ZyAQSJsz2GwE3DHksLeW2Z9HhPDw=;
	b=DTCh96yNtohNRC2vwdt+O6/qBg7dcSHUnXL7Vbmsj3Hya9ZcNZ8KaZkgmvu0c+EMsa5r
	 pobTNXF21z5DGOypTSHYwFhWHydQur+SNkzF2MA5HtjW4Q5QFLdQxSSF5tqFWQ2sx0ZNp
	 GIRYILihctSrx3FMpVIlnMSV5C06UZFegLFTa/WPPDCgE/A7X68ZLBm4mevDkmmVH0KuN
	 yO2ztB1+rO21JLX4AuE4y6NPgtuDKruDrpwuviA/16DBAiLm03vLjHqCnehPewL7Jqcww
	 g6qRHE9dm++TorahbGpCqDL+l2y/aT1irRqRDeD/E0HErreOq1rITauJm66BZyngUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UkbmKlr4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w0orcn73;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UkbmKlr4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w0orcn73;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7F4606A32F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UkbmKlr4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w0orcn73;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UkbmKlr4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=w0orcn73
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id A6A65386A5;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W2uwwWXNLKs4n04ZyAQSJsz2GwE3DHksLeW2Z9HhPDw=;
	b=UkbmKlr4NVjSl5ihTmmzrfaw6c69Q+dB3aq/81q5177eKwq67ttF5A7WPnT/NmTKex60z/
	dHaU0rz2SEB+2hOa1/EZtjEgAjGylIYcY84/GBiuBwybJBTjtzo1uVNn9JG5CkWqQX2WIp
	7gNaJHX/AJ+o2cm8pWrTSmRVGuzB3Mc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W2uwwWXNLKs4n04ZyAQSJsz2GwE3DHksLeW2Z9HhPDw=;
	b=w0orcn73OQmyjFz6RpI0u+SgiCg6jM7Ea1iybQCyPmun2YWmrICltP0BzIcEdKLonW/kCW
	mg6YSiE7czEBywCA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=UkbmKlr4;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=w0orcn73
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W2uwwWXNLKs4n04ZyAQSJsz2GwE3DHksLeW2Z9HhPDw=;
	b=UkbmKlr4NVjSl5ihTmmzrfaw6c69Q+dB3aq/81q5177eKwq67ttF5A7WPnT/NmTKex60z/
	dHaU0rz2SEB+2hOa1/EZtjEgAjGylIYcY84/GBiuBwybJBTjtzo1uVNn9JG5CkWqQX2WIp
	7gNaJHX/AJ+o2cm8pWrTSmRVGuzB3Mc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W2uwwWXNLKs4n04ZyAQSJsz2GwE3DHksLeW2Z9HhPDw=;
	b=w0orcn73OQmyjFz6RpI0u+SgiCg6jM7Ea1iybQCyPmun2YWmrICltP0BzIcEdKLonW/kCW
	mg6YSiE7czEBywCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 66FD11352B;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 3/7] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Sun,  6 Dec 2026 18:34:05 +0100
Message-ID: <20261206173412.2111488-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173412.2111488-1-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: A6A65386A5

Move a sanity check of vm_pgoff to the earlier stage of
snd_pcm_oss_mmap() so that it can be done quickly before the locking.

Also, move VM_READ flag just before snd_pcm_mmap_data() call, as this
workaround is needed only at that point.

This is just a small code refactoring for optimizations, no functional
changes.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index a6537dc9b448..8892e23b47aa 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2904,6 +2904,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: mmap begin\n");
 #endif
+	if (area->vm_pgoff != 0)
+		return -EINVAL;
+
 	pcm_oss_file = file->private_data;
 	switch ((area->vm_flags & (VM_READ | VM_WRITE))) {
 	case VM_READ | VM_WRITE:
@@ -2920,9 +2923,6 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	default:
 		return -EINVAL;
 	}
-	/* set VM_READ access as well to fix memset() routines that do
-	   reads before writes (to improve performance) */
-	vm_flags_set(area, VM_READ);
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
@@ -2962,10 +2962,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	}
 #endif
 
-	if (area->vm_pgoff != 0) {
-		err = -EINVAL;
-		goto unlock;
-	}
+	/* set VM_READ access as well to fix memset() routines that do
+	   reads before writes (to improve performance) */
+	vm_flags_set(area, VM_READ);
 
 	err = snd_pcm_mmap_data(substream, file, area);
 	if (err < 0)
-- 
2.53.0

