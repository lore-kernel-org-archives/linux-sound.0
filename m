Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408764;
	b=XCFEpByPWE5LHOxZEJhMFtyyRFc0T2CNM75H2zbGR8sFr0i5gY5OLglbFm/vWRxYeRdm
	 F6fEuvdFcuDv/1jv+PQrBsW8DH/waHbeMyY9Q9pT2OjMphCgeVZYCieTfdt8jsZXHtQNS
	 gIjh7pCasAoKgZUwD6ACXBbpG3O6II+Zb0j5FGNLu6LnaAPGfnaoJLTc9E8KRl6Ij2UVK
	 VB6S++K9PA7L6/jk20h3rt6oUgO84EIXCfK6LOqQb/hjAwfdHdVuXBEYEcSGA9TbiFXRC
	 5/MnJuriYUCQzD4dzjBHdhuapqhJ/1iD8oVRHn+hkihYf7hfaFj+uYIRj88yaX3Eduw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408764;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=QKPJiuVtBR0rC7STzwCC8e8vG5o4fvpXyxTSgSfrB24=;
	b=bIuxJCtmtxJZabWcaOyXnmepsADylsXBrGGadrX21rZe29s79M2Bli9hErYGfz17Lu3x
	 LGiB/eMWNyX18a8Ax3vchUCAjIrBDMxPLkdDqrATjQGpkZkEaUhEe8GP4uL5ypbdC40Gv
	 YUjV3avpxZvF2BnJeJUZCiD2bSI+q96zyn78UvijmUywigQVGVsNA9b+z+PG6AnuK4/R6
	 u9mI9tu3XwDaVmYgRM/3EwsqzxE95li1tePErINX2+pezolFI5ObZqwRVDCjdIrkSNhd8
	 LVUg8CtGmUHM5MIE0X5n4jykRonpwx1eYPiz9BXlPWvxmtb1dQWyvDcmck5i5va5S7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VE+mjo9H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9KV6zfHP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VE+mjo9H;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9KV6zfHP;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7071606A336
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 08:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7071606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VE+mjo9H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9KV6zfHP;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VE+mjo9H;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9KV6zfHP
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 63CD421C26;
	Wed, 16 Dec 2026 08:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797408755; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QKPJiuVtBR0rC7STzwCC8e8vG5o4fvpXyxTSgSfrB24=;
	b=VE+mjo9H4aN9F16K7EsJULYYC3trROx+ZYkzsGhMd1LrYAC1LlZ8Cq1AgVQ/ZNueaXoNEh
	v1DyPrj91mnS90yVRWghFSkwJwiIEMjEdvizBXwA/3L59R75Ls5oYS4cl8UvdoA71juG1t
	c+4OhDzH/exIq27731DEfIMHcIk1KOM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797408755;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QKPJiuVtBR0rC7STzwCC8e8vG5o4fvpXyxTSgSfrB24=;
	b=9KV6zfHPUHh8SvRnqbI465hU13RJPi36uYY+r3eGZIgPsfZujHC6s8f/m6gHKd6NZwfI9g
	F5uNAnYRRf6QtRCw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797408755; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QKPJiuVtBR0rC7STzwCC8e8vG5o4fvpXyxTSgSfrB24=;
	b=VE+mjo9H4aN9F16K7EsJULYYC3trROx+ZYkzsGhMd1LrYAC1LlZ8Cq1AgVQ/ZNueaXoNEh
	v1DyPrj91mnS90yVRWghFSkwJwiIEMjEdvizBXwA/3L59R75Ls5oYS4cl8UvdoA71juG1t
	c+4OhDzH/exIq27731DEfIMHcIk1KOM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797408755;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QKPJiuVtBR0rC7STzwCC8e8vG5o4fvpXyxTSgSfrB24=;
	b=9KV6zfHPUHh8SvRnqbI465hU13RJPi36uYY+r3eGZIgPsfZujHC6s8f/m6gHKd6NZwfI9g
	F5uNAnYRRf6QtRCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1015213505;
	Wed, 16 Dec 2026 08:12:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id lMGXO/JHImvgHAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 08:12:35 +0000
Date: Wed, 16 Dec 2026 09:12:34 +0100
Message-ID: <8733rx3aq5.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Norbert Szetei <norbert@doyensec.com>
Subject: Re: [PATCH v2] ALSA: seq: Close a re-opened queue timer before freeing the queues
In-Reply-To: <20261215213931.65818-1-z2ad0nam@gmail.com>
References: <20261215013716.46882-1-z2ad0nam@gmail.com>
	<20261215213931.65818-1-z2ad0nam@gmail.com>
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
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Tue, 15 Dec 2026 22:39:30 +0100,
Sanghyun Park wrote:
> 
> queue_delete() closes the queue timer, waits for the borrowers of the
> queue with snd_use_lock_sync(), frees the two priority queues and only
> then calls snd_seq_timer_delete().
> 
> A borrower that took its queueptr() reference before the queue was
> unlinked can re-open the timer after the first close
> (SET_QUEUE_CLIENT), and another borrower can start it: a START event
> that is still in snd_seq_queue_process_event() when the queue is
> unlinked reaches snd_seq_timer_start() after the re-open.
> 
> Commit 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the
> destructor") made snd_seq_timer_delete() close such an instance, but
> by then the priority queues are already freed. Until that close the
> timer keeps ticking, and its callback runs snd_seq_check_queue(),
> which reads q->tickq and q->timeq and takes their locks. A callback
> that fetched one of these pointers just before snd_seq_prioq_delete()
> cleared it works on a freed struct snd_seq_prioq.
> 
> Call snd_seq_timer_delete() before freeing the priority queues. The
> queue is unlinked and all borrowers are gone after snd_use_lock_sync(),
> so the timer cannot be re-opened any more, and snd_timer_close() waits
> for a callback that is still running.
> 
> This was found with the help of an AI coding assistant. I reproduced
> the use-after-free with KASAN on x86_64 in QEMU, with a reproducer
> that I can share privately. With this patch applied, the reproducer
> runs without any report.
> 
> Fixes: 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the destructor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
