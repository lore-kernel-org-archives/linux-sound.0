Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332005;
	b=IsrWyHWNt0t76Wb+cDYKvzEzWmhbUpZhSgLmR1R+Ph72/fFkB0dKUUgd1XkfQQJwH8si
	 fds4Ky5+C0xlrnvhJrgyz2HxJkGs8VgG2DIL3ILOXqZYa2jioN7VzFs0TKlFSrWr8RI1V
	 7/syWwvUJqhb46NYX/fCNJ/hegeGeeIaF2YR7DRn1MgWRUhQCWkGFgV4fubc/0gnr86IW
	 hYhu7tGxO2kUyWFWbiDUq3vwoXl2cezgp/FW6+LCRb6MSHLLlkuJF1iIuYGtUbpiPfgrY
	 dMyxzRFSjS44aiv/7QmMv4f6XJUgh4gq4RVHq1UnDvAO3LKKw2WTmnOqlPOaGFEn2Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332005;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=Jtxqk5gJHFb8a5DqPPiXkyqOWuX1zdp6hMNFUX+MprE=;
	b=NzWU+R6689IIRrvfUI+ZxZNLowL9G1kLkhiFIwxSiSyHRApIoZkioAJJpW5jl7J6+JKG
	 rOzYhuQHtPDBq0rUm0yfbUoyZQ/8MLY+Py8GEwgDhAhq3cuJhInumKhecgNAe6XZHm5oa
	 i7fSt0FXXqlApdq49Gzkfrx6Oi4jHU0e4aNhcv7jx/VQShJ2Aovz6eOvphw+eEXi7QhIv
	 Ira7LQf9V5/Yc0Gz1H3ZCYUIW1gdoiJ0o8NmsfXoLLYIh6Xm3yZW8eBD5wvsBK+IpQCRo
	 wYwtsVvaexgegQBGrh2hpPEBl1+IDDX8GSVeG5erTo521EEezBJdB2xtwViTeJgAfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLhd2kJv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QUg1QY6H;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLhd2kJv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QUg1QY6H;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A50606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 10:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLhd2kJv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QUg1QY6H;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLhd2kJv;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=QUg1QY6H
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9E7F222247;
	Tue, 15 Dec 2026 10:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332001; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Jtxqk5gJHFb8a5DqPPiXkyqOWuX1zdp6hMNFUX+MprE=;
	b=QLhd2kJv0eV/JA24j0gGVzOnJXZel6UjpAeAGxu1NjryHcaRgBM2BxkSaSv0sfDSr5l/M6
	jE7P1DaL34dRI+KkkzpQtSdXD8Su0GLcd+CeDpA1CHrnwxmhAaIBZlFHy+I9yd4lIGPYZp
	cxAZNt9e7xfTDENelLE/Enk6tkL1x/Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332001;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Jtxqk5gJHFb8a5DqPPiXkyqOWuX1zdp6hMNFUX+MprE=;
	b=QUg1QY6HfaZaJGXE+RwGbEGI09sagfCTsIVJO/FJH3GOhtLAUzv84z6KL2GQq9U+iindqI
	PY9vmc8O2szLhLCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797332001; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Jtxqk5gJHFb8a5DqPPiXkyqOWuX1zdp6hMNFUX+MprE=;
	b=QLhd2kJv0eV/JA24j0gGVzOnJXZel6UjpAeAGxu1NjryHcaRgBM2BxkSaSv0sfDSr5l/M6
	jE7P1DaL34dRI+KkkzpQtSdXD8Su0GLcd+CeDpA1CHrnwxmhAaIBZlFHy+I9yd4lIGPYZp
	cxAZNt9e7xfTDENelLE/Enk6tkL1x/Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797332001;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Jtxqk5gJHFb8a5DqPPiXkyqOWuX1zdp6hMNFUX+MprE=;
	b=QUg1QY6HfaZaJGXE+RwGbEGI09sagfCTsIVJO/FJH3GOhtLAUzv84z6KL2GQq9U+iindqI
	PY9vmc8O2szLhLCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5C17D1344F;
	Tue, 15 Dec 2026 10:53:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id ESVjEyEcIWtwfQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 10:53:21 +0000
Date: Tue, 15 Dec 2026 11:53:21 +0100
Message-ID: <878q1q4xy6.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	Norbert Szetei <norbert@doyensec.com>
Subject: Re: [PATCH] ALSA: seq: Close a re-opened queue timer before freeing the queues
In-Reply-To: <20261215013716.46882-1-z2ad0nam@gmail.com>
References: <20261215013716.46882-1-z2ad0nam@gmail.com>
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
X-Spam-Flag: NO
X-Spam-Score: -12.30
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
X-Spam-Level: 

On Tue, 15 Dec 2026 02:37:16 +0100,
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
> Close the timer again right after snd_use_lock_sync(). The queue is
> unlinked and all borrowers are gone at that point, so the timer cannot
> be re-opened any more, and snd_timer_close() waits for a callback that
> is still running. The close in snd_seq_timer_delete() then finds
> nothing to do.
> 
> This was found with the help of an AI coding assistant. I reproduced
> the use-after-free with KASAN on x86_64 in QEMU, with a reproducer
> that I can share privately. With this patch applied, the reproducer
> runs without any report.
> 
> Fixes: 2c4dc0ed50b0 ("ALSA: seq: close a re-opened queue timer in the destructor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
> Moving snd_seq_timer_delete() above the snd_seq_prioq_delete() calls
> would work as well, but it conflicts with the queue_list_clear() line
> in for-next, so I added a second close instead.

Hm, I don't get how it conflicts?  queue_list_clear() just clears the
queue_list[] table.

Or, you mean that the patch conflicts, then please rather create a
patch for the latest sound.git tree.

Calling snd_seq_timer_close() is safe, but it looks confusing.


thanks,

Takashi
