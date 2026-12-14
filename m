Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243388;
	b=DqNcyLlPzqjzNHQdoEvXTPVCWaIaoVR6SjutvUL6rsQqGtkmoOapMvdu1dQEXOsn61zq
	 1pDmhxjcSXmuj0Uib2+zfLA0xUaqZ1OxAqALfnIKejM8Yc848WUQowdo81bxbirpsKbEb
	 onAZvXYbi4RyIgt6zmLOwr+YzUCPOOkPY9m35Le/3FYATG90NuR7J7Xia7cu+D7ii6GfH
	 2LtHux5G7jc1NAY4E2HlY7P2nW1Y66vl+DBfN4NTpaqFUUAdRb7aER34nmLfGqmRCGHc0
	 pp7SP4L5kIA2zgfqXxABpD6LyxcsCIP3bgnBytzw1l2zp2Az0HEZ+OVfBVkbKEYS91g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243388;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=+2MS3aKfaHUDNevNB2NkvCG7VBNpXxKAnQbHk5KkTCc=;
	b=2tvVUTKbPTVDIoPKBA0xGJ5vYvGU2KCa8sh6n5s2P7iSbvjHR/pJJj/+PWJzPvEU0LzK
	 VWJaN6PI7//JGJTTAPOFSw/lvgAywFVYiGq2n3sKxBxQ/KrVPBC7PWwwdfS5F/15v8+Eu
	 KLqRA6GMTSyAhgSGFlz6ED7lMHkOAVcmFLILwyo6dtfsNKg6dWgd3aRGfS8UVfNn8/khX
	 RjNq8DuR/BRz4zsx+MDb+xQqws+5wgsqinA+2xH0kUwOwY+IjGEspDJhH6q5D3Ivldi63
	 3S38gDnTPV+it2wvy7q74YVJUyyzgRuzPCvC/Pb9ITZGnluBWULAI7+FOeTGkz8z4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MlmV+ApK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GsitbSdv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MlmV+ApK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GsitbSdv;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C72606A327;
	Mon, 14 Dec 2026 10:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C72606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MlmV+ApK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GsitbSdv;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MlmV+ApK;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GsitbSdv
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2FB4733CAC;
	Mon, 14 Dec 2026 10:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243385; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+2MS3aKfaHUDNevNB2NkvCG7VBNpXxKAnQbHk5KkTCc=;
	b=MlmV+ApK6FAkZrxsAc0SatwVlMjcERajScFaptKhYClTddAdO6k4J6M/V3HxWYHqkyChT0
	ZXsqgs0ywQ96DxP63eHu4ZRaiXutOY8Qoy2ZLmilKxQ0hfZineP2oVi7OXizoj2Sq/b+67
	VE2UVwfD9VFr+RFYVbgjliRMwbbdvmM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243385;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+2MS3aKfaHUDNevNB2NkvCG7VBNpXxKAnQbHk5KkTCc=;
	b=GsitbSdvNnBnBjgY8nvASZ8eVpOT6HFJeO+rQ1kZycPGlL4r7RnQoSbTFpvLEaGk48opqL
	q3rcNmVFRtA/lrDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MlmV+ApK;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=GsitbSdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797243385; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+2MS3aKfaHUDNevNB2NkvCG7VBNpXxKAnQbHk5KkTCc=;
	b=MlmV+ApK6FAkZrxsAc0SatwVlMjcERajScFaptKhYClTddAdO6k4J6M/V3HxWYHqkyChT0
	ZXsqgs0ywQ96DxP63eHu4ZRaiXutOY8Qoy2ZLmilKxQ0hfZineP2oVi7OXizoj2Sq/b+67
	VE2UVwfD9VFr+RFYVbgjliRMwbbdvmM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797243385;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+2MS3aKfaHUDNevNB2NkvCG7VBNpXxKAnQbHk5KkTCc=;
	b=GsitbSdvNnBnBjgY8nvASZ8eVpOT6HFJeO+rQ1kZycPGlL4r7RnQoSbTFpvLEaGk48opqL
	q3rcNmVFRtA/lrDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AA01C1344F;
	Mon, 14 Dec 2026 10:16:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OOEYH/jBH2tDHAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 14 Dec 2026 10:16:24 +0000
Date: Mon, 14 Dec 2026 11:16:24 +0100
Message-ID: <87o6ao5frb.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Gui-Dong Han <hanguidong02@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jia-Ju Bai <baijiaju1990@gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: add missing memory barrier in snd_usb_lock_shutdown()
In-Reply-To: <20261213150022.1700396-1-hanguidong02@gmail.com>
References: <20261213150022.1700396-1-hanguidong02@gmail.com>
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
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	FREEMAIL_CC(0.00)[suse.com,perex.cz,vger.kernel.org,gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 2FB4733CAC
X-Spam-Flag: NO

On Sun, 13 Dec 2026 16:00:22 +0100,
Gui-Dong Han wrote:
> 
> In snd_usb_lock_shutdown(), snd_refcount_get(&chip->usage_count) executes
> a relaxed atomic_inc(&ref->count), which is unordered with respect to
> accesses to other memory locations. On weakly ordered architectures such as
> ARM64, RISC-V, LoongArch, and POWER, the subsequent
> atomic_read(&chip->shutdown) checks can be reordered before the increment
> of chip->usage_count becomes visible.
> 
> This allows the following store-buffering race with
> __usb_audio_disconnect():
> 
>   CPU 0 (snd_usb_lock_shutdown)      CPU 1 (__usb_audio_disconnect)
>   -----------------------------      ------------------------------
>   atomic_inc(usage_count)            atomic_inc_return(shutdown)
>   r0 = atomic_read(shutdown)         r2 = atomic_read(usage_count)
>   r1 = atomic_read(shutdown)
>   atomic_inc_return(active)
> 
>   Initially: usage_count = shutdown = 0
>   Allowed under LKMM: r0 = r1 = r2 = 0
> 
> As a result, __usb_audio_disconnect() may disconnect the card and tear down
> components while a concurrent caller of snd_usb_lock_shutdown() proceeds.
> The subsequent atomic_inc_return(&chip->active) in snd_usb_autoresume()
> does not prevent this race, because both atomic_read(&chip->shutdown)
> checks occur before it and chip->shutdown is not rechecked afterward.
> 
> Add smp_mb__after_atomic() after snd_refcount_get(&chip->usage_count) to
> order the increment before reading chip->shutdown, preventing this outcome
> under LKMM (verified with herd7: Sometimes -> Never).
> 
> Fixes: 47ab15459382 ("ALSA: usb-audio: Avoid nested autoresume calls")
> Signed-off-by: Gui-Dong Han <hanguidong02@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
