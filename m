Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555415;
	b=Dpxya+azqg6CyAC9GEJN/oSdL3l6JYUN22X+4sK9YYsv5AOvBIXgqH/6lHF1ylf1n7bg
	 HoQzvmp/7BedTd0g/p3SgQsat3J9FX5N1Jqh2datUy4Mg3tGCoYFxxvtWXkDmkMgEsOq3
	 VIkKTzQSqo88oJAsZex8m6BSIBTW0Lswp0ukAZiYx7Xo/KUa4GDpQBafwGva8/a9DViv7
	 jM3qZeVY7bCN3O3p05SNBTXH1PvRiEfT5Bb9usDCz/8cLBMM0A0rSMn1N7iULIOG6FV5E
	 E/URyPzDjcy9OB/jI7bfZXlZhC499lfqw1AsI2KQazGfZx3C70SEcp0pOdr6VttMRww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555415;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=cWaWzLux7p4ARgGSLqsUUv5CwOFFpd/c4gU6TCdXUiU=;
	b=zdP0Py7cQUrteFt5uatq39PDw30mzPgPnIm0UxFh9zDP7Jw5KDAzf10Lt6tWoOhA9AUl
	 Z7x2x7cvGID/zKsbQlq43wjY8ekF7lEh9oFvCFEg2Hti65Ti7HEfMimw38Jn15jB2Rh3H
	 TUW1IZyVEkHBx73qBVUqdKtgN+Fg5yG9YREo3KH66Smrgni+YIGt3R2yHXIhAnmjQtRmc
	 sDDJM43+dS+170Y0xLugVy4lYIr/7DC41Us1StkEmNTtT2tCbhtH5w/sl88Hx7BRRkmiD
	 ahqrvnWQ9cFhQKfICrYDSg/DJFtxmoJizys8wsLoeUG8HMXi1CdmxeKmBOTwy47Cl8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PGvbfrYJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N1Y3v73C;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PGvbfrYJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N1Y3v73C;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E7C606A31F;
	Sun,  6 Dec 2026 11:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26E7C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PGvbfrYJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N1Y3v73C;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PGvbfrYJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=N1Y3v73C
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5B1835D48D;
	Sun,  6 Dec 2026 11:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555413; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cWaWzLux7p4ARgGSLqsUUv5CwOFFpd/c4gU6TCdXUiU=;
	b=PGvbfrYJ4hzVuJR5IkRDN+movneYenpDxeYvv3QCBM30+1JN6GNUN7aeIOkb4fvRU9f1BO
	5KkiFMiotH310BBmZK+rIyygd6G/TneG0d0qXUvubqMPvoz53O2iASGpJKAZb8r1fxeWKl
	JhsMsj9yZ82rYRGuPNHclsMvmJ+YxXw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555413;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cWaWzLux7p4ARgGSLqsUUv5CwOFFpd/c4gU6TCdXUiU=;
	b=N1Y3v73C3qJ1/Rx4BthCuQzcq6FrK9ReG7lKQrqh2INTWHPRS1bUhaFLEI6caNSjnLrysc
	5wuAyIZFLO1WtuAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=PGvbfrYJ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=N1Y3v73C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796555413; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cWaWzLux7p4ARgGSLqsUUv5CwOFFpd/c4gU6TCdXUiU=;
	b=PGvbfrYJ4hzVuJR5IkRDN+movneYenpDxeYvv3QCBM30+1JN6GNUN7aeIOkb4fvRU9f1BO
	5KkiFMiotH310BBmZK+rIyygd6G/TneG0d0qXUvubqMPvoz53O2iASGpJKAZb8r1fxeWKl
	JhsMsj9yZ82rYRGuPNHclsMvmJ+YxXw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796555413;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cWaWzLux7p4ARgGSLqsUUv5CwOFFpd/c4gU6TCdXUiU=;
	b=N1Y3v73C3qJ1/Rx4BthCuQzcq6FrK9ReG7lKQrqh2INTWHPRS1bUhaFLEI6caNSjnLrysc
	5wuAyIZFLO1WtuAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 10F531352B;
	Sun,  6 Dec 2026 11:10:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id SvzLN5RCFWvlfwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 11:10:13 +0000
Date: Sun, 06 Dec 2026 12:10:12 +0100
Message-ID: <878q22sm0b.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Cc: perex@perex.cz,
	tiwai@suse.de,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: Validate codec address before executing verb
In-Reply-To: <20261205101735.2605-1-sreekuttan2156239@gmail.com>
References: <20261205101735.2605-1-sreekuttan2156239@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Rspamd-Queue-Id: 5B1835D48D
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.51

On Sat, 05 Dec 2026 11:17:35 +0100,
Sreeraj S Kurup wrote:
> 
> snd_hdac_bus_exec_verb_unlocked() receives a codec address
> that is later passed to the response handling operation.
> 
> An invalid codec address can lead to an out-of-bounds array
> access in the response handling path.
> 
> Add a check using snd_BUG_ON() and return -EINVAL when the
> address is greater than or equal to HDA_MAX_CODECS.
> 
> This protects verb execution from invalid addresses passed
> by existing callers as well as future callers, including
> paths that use custom get_response operations.
> 
> Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
