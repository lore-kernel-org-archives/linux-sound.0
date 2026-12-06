Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563518;
	b=gVkwUSyVd1KiriknWi4aJ1D1nB9So/NWbNMIVAAUVKjn5/MB9Boyl9XQy9LeG+U9XT2V
	 rW55kzQERVP43la3c/PTTqklV2DE7mJusDLA6tGZSfShqBvSCDxCPJ8ZbAS9177qzw5wC
	 z1v3wmyIzzpgoumG5c6q7y90c6hc1pxZ47NuTTLIrXjni+AX1NanmrTJUY4kvfYtMc2bE
	 27LX5VXY2sWoZclkFn929x4WSDVA+yamepuj9ty9yYWjdwbquj+5W5wk//EVGKG46SwhU
	 5HcFNZXaEiJ+JZgLoYBW0tTp1sxJckMJuhMSQdrFSt7kdS/EGK5aIc2Tcn6WM29yocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563518;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=dLbAkq8Fi0QYlohWZBLobFBvWORkvtCGybwgIhMem7I=;
	b=eKvVKLzJ+s0Ud1xDJuPii6GUQzy8AjbBYrxgexD9YeYeYl+bYECQUm3WZY3ee/mTzzPb
	 lAtkp++JvAY7mVezECaRtIY/RPK8ufKVnVVqAQH5sY//Ow1VmykGncBD6HSpMI/VSCNu1
	 WbHjG6+/Y/XIXr2LOLfkLIPEBI4brgBbLCHuPZtXGNqtY4Cz49+KtghhJvb3/aeN3EtjL
	 s9WnmLHm7+rWIVk20x0ICL9APNqdHZQcM2i6LoMlxccTTS/DYrj9zuyH2r/1b6X52yu+I
	 HI4g731zYf6u3g/1dzrsnSIfz80OpdHmopF6LOkwx/DJxsg/+hwFt8mxXgeWL4wUeEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cKXgbJeA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rgHYXkiI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cKXgbJeA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rgHYXkiI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3998606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3998606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cKXgbJeA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rgHYXkiI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cKXgbJeA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=rgHYXkiI
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 24E6C20491;
	Sun,  6 Dec 2026 13:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dLbAkq8Fi0QYlohWZBLobFBvWORkvtCGybwgIhMem7I=;
	b=cKXgbJeApryY+K5OleD8BDd+fOw8sKitSlkvCE5qsa6Ogd5hH5tLO09w65/q68y9hQcHqq
	hgY9MsddJT947rm205PvNtZt6MA69nWzyZfro2fFGCPy9Kt/pIWQVKh9nEUXKueCOxYIST
	v3LHYFQbMndyOeRXIlwDXoyc5TlJ2BQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dLbAkq8Fi0QYlohWZBLobFBvWORkvtCGybwgIhMem7I=;
	b=rgHYXkiIL+AuPbR8GLSiDz/sJQpKszy+comeuT+eJEN0bh07GJLs88N2kZ3vd+dbSl5QvM
	T2EcLoU95AJmwMDw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=cKXgbJeA;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=rgHYXkiI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796563516; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dLbAkq8Fi0QYlohWZBLobFBvWORkvtCGybwgIhMem7I=;
	b=cKXgbJeApryY+K5OleD8BDd+fOw8sKitSlkvCE5qsa6Ogd5hH5tLO09w65/q68y9hQcHqq
	hgY9MsddJT947rm205PvNtZt6MA69nWzyZfro2fFGCPy9Kt/pIWQVKh9nEUXKueCOxYIST
	v3LHYFQbMndyOeRXIlwDXoyc5TlJ2BQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796563516;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dLbAkq8Fi0QYlohWZBLobFBvWORkvtCGybwgIhMem7I=;
	b=rgHYXkiIL+AuPbR8GLSiDz/sJQpKszy+comeuT+eJEN0bh07GJLs88N2kZ3vd+dbSl5QvM
	T2EcLoU95AJmwMDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C054F136E6;
	Sun,  6 Dec 2026 13:25:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id PGhYEjtiFWuXBQAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 13:25:15 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 2/5] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Sun,  6 Dec 2026 14:25:05 +0100
Message-ID: <20261206132511.2045464-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206132511.2045464-1-tiwai@suse.de>
References: <20261206132511.2045464-1-tiwai@suse.de>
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
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 24E6C20491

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
index b8b44faeeeb6..f3c5812ef278 100644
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
@@ -2957,10 +2957,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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

