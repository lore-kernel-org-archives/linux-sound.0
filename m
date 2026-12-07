Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657156;
	b=pXP9Q6qRheWjY8eM9IeCquYO+CnV9vBIejFk1CkSb5IAmd3BA7nmsaAOuusvufJl0FlA
	 SvpVCNauE8kGeq5aTqtXYqoh7/KQECVfXuSR/nstaGRQeTTxiOVyHM6GSTwrDMq7lcCL4
	 yUgd1KeJgFW+2C4vvSqZlBfT7lbtw6zL2VrJ3z+fLQzsCF+nbgZNen9YKRBC0kGzy3lc6
	 1yxHUjb3jD/8iTf8PCtM2B+uEqUlj5RIM0IYhbVgKMTg+qTLjfqUqKYMxxZkAQCrNQCcw
	 W6v5LiofIpiuergAGoyaamUkXLw6A3AiXH+OnAcNAVxNUwg1RkYGmE5bYvejVf3tINA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657156;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=+0AXB7dMLAFZdSN1XwNRzaz/jhrW0zJUADIr6Jc2gNc=;
	b=LafkansUkgl0/Tc21t6RO7ATRKhgUnJNBVVwpkoi96Bhc5qKCseAesDkjuUHIeSlwX6Z
	 3ljoc3vHGUffdNLw/ikDfR6tyw3IpKNEERYg0/PHweh05koRLU/2C1ornl3QopNvxHWR/
	 xvX0gEom/VZoeuZetEIUIhW480+bQqmtWLhbxbb81GPj9sCMrsTBWGHrVILdV4nY73dKG
	 XnLWN3sgxaS5XWrbImRPpaNbbG6zI067msnNBge56toZc5LUOXqDCf0Zt8kN5exHUd5/Y
	 5Nr6ZALj0qeeNVROqyn7knDXT7GYjskd9g/58y3/rnTnGyUyVeNs7VuJnNoLwQKnO1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vNwVtUur;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wVx9271b;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pUPubiIW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T3gGUuO6;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48ACB606A683
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48ACB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vNwVtUur;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wVx9271b;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=pUPubiIW;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T3gGUuO6
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6D9111FE6E;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657149; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+0AXB7dMLAFZdSN1XwNRzaz/jhrW0zJUADIr6Jc2gNc=;
	b=vNwVtUuryy/JCDleTNNTYAOAV7m8TCZHK+usXPQJyIIKnhCsZx9jNCTBlHf76rx5ARbnrD
	cQCPlHLcEG8zzyC7ZH3TgmE7MD5pUqGD+BUyoYoO/sEJQhGsK03esebVT/LXcykY3P+7r5
	vEa/FNTNTjHsBz2dJH2+S5peuhkF8Bg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657149;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+0AXB7dMLAFZdSN1XwNRzaz/jhrW0zJUADIr6Jc2gNc=;
	b=wVx9271bgaaRaZbWXK5nMWSJdI5I5xtoYV/eas8Le0izs6Nce4vNEKNz5ViivhbzAKB9+W
	OUUOVSvADn64ZLCA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=pUPubiIW;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=T3gGUuO6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657148; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+0AXB7dMLAFZdSN1XwNRzaz/jhrW0zJUADIr6Jc2gNc=;
	b=pUPubiIW8tsyovzuLjzCGJvx1G17qhk2ibFxRnA+GC4Nu5MPILbwgVOG2fLX8PTNtYg7nU
	u69wnWUlfKNm9TlPgzL3ZtYf2BQ4uyC3cd1PveYJbNNPhuN/UZLr3YVyc3HEFw7qIPhBXc
	Hncbzx2cPslWAWiKZERXp88nUhDCE9Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657148;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+0AXB7dMLAFZdSN1XwNRzaz/jhrW0zJUADIr6Jc2gNc=;
	b=T3gGUuO6+nOMXR7LXlBMBIqY/sNKp3RAszTPnFQ4aXwjzpQyvtYFzmdiPt46qAn/rmBb4G
	hVv7U5Cl1RWbelAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 30203137EB;
	Mon,  7 Dec 2026 15:25:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:48 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 01/12] ALSA: pcm: oss: Fix potential race between mmap and read/write
Date: Mon,  7 Dec 2026 16:25:29 +0100
Message-ID: <20261207152546.2367344-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207152546.2367344-1-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	URIBL_BLOCKED(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 6D9111FE6E

There is a very slight race window between oss.rw_ref increment and
mmap_count check.  Cover with the refcount properly to close the gap.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 35a5fa67d6f9..21c6a7dbccc6 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1409,10 +1409,12 @@ static ssize_t snd_pcm_oss_write1(struct snd_pcm_substream *substream, const cha
 	ssize_t tmp = 0;
 	struct snd_pcm_runtime *runtime = substream->runtime;
 
-	if (atomic_read(&substream->mmap_count))
-		return -ENXIO;
-
 	atomic_inc(&runtime->oss.rw_ref);
+	if (atomic_read(&substream->mmap_count)) {
+		atomic_dec(&runtime->oss.rw_ref);
+		return -ENXIO;
+	}
+
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
@@ -1519,10 +1521,12 @@ static ssize_t snd_pcm_oss_read1(struct snd_pcm_substream *substream, char __use
 	ssize_t tmp = 0;
 	struct snd_pcm_runtime *runtime = substream->runtime;
 
-	if (atomic_read(&substream->mmap_count))
-		return -ENXIO;
-
 	atomic_inc(&runtime->oss.rw_ref);
+	if (atomic_read(&substream->mmap_count)) {
+		atomic_dec(&runtime->oss.rw_ref);
+		return -ENXIO;
+	}
+
 	while (bytes > 0) {
 		if (mutex_lock_interruptible(&runtime->oss.params_lock)) {
 			tmp = -ERESTARTSYS;
-- 
2.53.0

