Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287246;
	b=v4wT9+jFZQj7AVcrGMiuuNMCjksP0faZ4ixMLTsEwOSdCQtF+Pr/3Pr8//O8/483qe64
	 yfJKXHVAmw6X+yQM2nnguXMuZyWzcU5PGNWJfmOrfVP4eT3n+LXDsiZeH9RGOjeAQT8Vb
	 ZCgCSPCsGjA/iV8hC9dIk6pA2QPbCpCwVbOOhRv83KnREZZlsy+UtQw8gMBkcIu2fhVzY
	 mI38fDJTkerVJTd3zOUwOaAHEeo8Mmh37xpC+JWpSff+V6mGalZUa8YTDkz/ku0KMo8Kr
	 F7BfT891HFdRojhaPA9s9etqzTwO4+GYBUEWqtUurxMtZg+l1HIULydSyLPok+Nmm3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287246;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=MnSTGxjwGnB4tLAYC40C6k1foU56VXEROS1mgWBdVzM=;
	b=VyW5vbcDiCK1uB0CVCK1UCW5uYS/QfZ05qyWlmsLhSI1YqEHpdtgEMNdTbhzCut7V7XS
	 QeNcybBpkYZ3S2R1INbBUQKEH16SU71vuv6/Ir3q1dcd/FzSFfbJometpfQbR/jK5gpxZ
	 0I424SUmFcqzXc7TIcrHUcYtQZL5gcKIiXbqW0l5LhVSVC6CFRxBbJM5621obf2khFC5d
	 1PDTkxlwqwYXIRicYwPy0rN+R5aQH7pdxmARQOGxXWSyE7u/KYmE+p42QqNzNTif9q9Fm
	 FygexZH+ASy59Ml2kdA5c2fFEZggM/HX0sDX9rLHqIXOta2vh+aiiI2vpYM5D6sijLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YgMt7ILN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vAHv/Hdu";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YgMt7ILN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vAHv/Hdu";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CA1606A32C
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CA1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YgMt7ILN;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vAHv/Hdu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YgMt7ILN;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vAHv/Hdu
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D14CE5C8A1;
	Thu,  3 Dec 2026 08:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnSTGxjwGnB4tLAYC40C6k1foU56VXEROS1mgWBdVzM=;
	b=YgMt7ILNL2kfLrKb5k98v3fdzDxduLCXiwGijzUE6nttsGqdaZ5ylqOGQPX7gOiZYx93r+
	Z4li46GaEYLWk/WVdrQIVwrZt80eOIXklJB+0/YzxCPzJKTRvfyRIt6FV0NJtWfw7PQnIP
	DoTUQAUEZm4qbbXQkrvqxPBH8+8tADU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnSTGxjwGnB4tLAYC40C6k1foU56VXEROS1mgWBdVzM=;
	b=vAHv/HduFWx1/uD65r+dXAO8U/qjQsW5r7UewUqDUXZaVXvCZTB0+0ajEqpcSwjSd6cVBS
	Xg5UDqWA7XhExSDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=YgMt7ILN;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="vAHv/Hdu"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnSTGxjwGnB4tLAYC40C6k1foU56VXEROS1mgWBdVzM=;
	b=YgMt7ILNL2kfLrKb5k98v3fdzDxduLCXiwGijzUE6nttsGqdaZ5ylqOGQPX7gOiZYx93r+
	Z4li46GaEYLWk/WVdrQIVwrZt80eOIXklJB+0/YzxCPzJKTRvfyRIt6FV0NJtWfw7PQnIP
	DoTUQAUEZm4qbbXQkrvqxPBH8+8tADU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MnSTGxjwGnB4tLAYC40C6k1foU56VXEROS1mgWBdVzM=;
	b=vAHv/HduFWx1/uD65r+dXAO8U/qjQsW5r7UewUqDUXZaVXvCZTB0+0ajEqpcSwjSd6cVBS
	Xg5UDqWA7XhExSDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 22E081378A;
	Thu,  3 Dec 2026 08:40:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2Q7qCwsrEWv0LgAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 08:40:44 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v2 4/4] ALSA: pcm: Don't reallocate for the same sized buffers
Date: Thu,  3 Dec 2026 09:40:39 +0100
Message-ID: <20261203084041.914026-5-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203084041.914026-1-tiwai@suse.de>
References: <20261203084041.914026-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: D14CE5C8A1
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	URIBL_BLOCKED(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01

When snd_pcm_lib_malloc_pages() is called with the same buffer size as
the current one, we don't have to reallocate.  Go for a short cut.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/core/pcm_memory.c b/sound/core/pcm_memory.c
index 7aaa45f3bac1..2c610dc83044 100644
--- a/sound/core/pcm_memory.c
+++ b/sound/core/pcm_memory.c
@@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_pcm_substream *substream, size_t size)
 	runtime = substream->runtime;
 	card = substream->pcm->card;
 
+	if (runtime->dma_area && runtime->dma_bytes == size)
+		return 0; /* no need to change */
+
 	if (atomic_read(&substream->mmap_count))
 		return -EBADFD;
 
-- 
2.53.0

