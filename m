Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657638;
	b=XYO65cVRZFBSQb8tywVcY77M+Y1pWMlMI4+vs+N0gyButyJxVPYTxwm6W+0u1FH8M1in
	 BjWeVYAFOsYy+LAWWJeN9XCHDRww9ZTm71JHyrN/swNjxzx1vBylVcHx38IUVo4em6BmS
	 5CTZtaonPLvqm4XyiUF6KznkqncI/z3JZ5ki3cu6fF13PNULHl2V5ZCowr45lbqHyVV+t
	 jDRgfuBqzRxM/yk7FQB8NmJFzOTtdfiBm8iL1EGVSx0vJYRQXvVl6e0i7Dkf9OeFUHSZ9
	 udP4WwfJxBOlbYbhDe0nRa1hdHT+FrZxrvIKnNFKBdx+C8PsEhooHf2v6GXLdIstAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657638;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=WZB2E/+x3/8LviLWWHmv+12F3bYyf7HiXuiW54PaxZ0=;
	b=OFCW96fspOPlnFJ3Un9epy9YWh2BJ/4xhNAQYK00KeVN9tzzvwxKpK0+k5MNYkf2cVaa
	 5TwVzNWLnsczJEY+hklGz6LTt2ZFRp0tIJZQZ3z9nFkbL/66p7PrSPY5lbs6YZvb9QM58
	 /iSdn8REVgb7hN2bu2igQ94KaHvSMmQujznhhte3awcGmvARm/7/njKHpqPwoWj+zKnn3
	 AdIxATtVe+rwVd0s7JmcUlsbGjdzEL8TF/nwl0iVMdpRngATu7h76vwiqtWv1cMyl6F+s
	 Ez+Gcj+3jWlVIAc6XQHIL49xtsE3U7FsfJrSFXQK65pOMHI5iocw1NbVhNuZFsIXgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GKh5FZGr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vqom6K6d;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GKh5FZGr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vqom6K6d;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C69F606A339
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:33:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C69F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GKh5FZGr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vqom6K6d;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=GKh5FZGr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Vqom6K6d
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DDB5E1FE72;
	Mon,  7 Dec 2026 15:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZB2E/+x3/8LviLWWHmv+12F3bYyf7HiXuiW54PaxZ0=;
	b=GKh5FZGrkhSoNcSs1GmwxloBhxv2JPoZyFpYdDtEgGnweZ7P9tzxrYx0ekHy0MrxXT2im9
	FDPXr1TNggZbHvHukhEyT7cAIObv4nOr3G0eae6FCjq72VCZimMNf0pYxJRkVaKU66ceDi
	e5ZdMH5ssDtRn56Gk6Ll9o5je3jhWvA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZB2E/+x3/8LviLWWHmv+12F3bYyf7HiXuiW54PaxZ0=;
	b=Vqom6K6dLyglRItcPNKnTExcH0qms5Z4PmhXDWbv/5RbQK3Ob/ZO4QvE/UU0VWEKJcrVDT
	gbu6+Y9TQJU6esDg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZB2E/+x3/8LviLWWHmv+12F3bYyf7HiXuiW54PaxZ0=;
	b=GKh5FZGrkhSoNcSs1GmwxloBhxv2JPoZyFpYdDtEgGnweZ7P9tzxrYx0ekHy0MrxXT2im9
	FDPXr1TNggZbHvHukhEyT7cAIObv4nOr3G0eae6FCjq72VCZimMNf0pYxJRkVaKU66ceDi
	e5ZdMH5ssDtRn56Gk6Ll9o5je3jhWvA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WZB2E/+x3/8LviLWWHmv+12F3bYyf7HiXuiW54PaxZ0=;
	b=Vqom6K6dLyglRItcPNKnTExcH0qms5Z4PmhXDWbv/5RbQK3Ob/ZO4QvE/UU0VWEKJcrVDT
	gbu6+Y9TQJU6esDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 76EE0137AC;
	Mon,  7 Dec 2026 15:33:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AwepFePRFmtYLAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:33:55 +0000
Date: Mon, 07 Dec 2026 16:33:55 +0100
Message-ID: <875wx5qf4s.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: "Takashi Iwai" <tiwai@suse.de>,
	"Jaroslav Kysela" <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: ALSA: pcm: should post_reset call .ack?
In-Reply-To: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
References: <99dc8fc1-8912-4d6e-9e74-0b9276055da9@app.fastmail.com>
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
X-Spam-Level: 
X-Spamd-Result: default: False [-11.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUBJECT_ENDS_QUESTION(1.00)[];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-0.999];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.30

On Mon, 07 Dec 2026 15:14:43 +0100,
Imre Kaloz wrote:
> 
> Hi Takashi and Jaroslav,
> 
> While working on an indirect-PCM driver (the RAD1 v3 patch,
> https://lore.kernel.org/r/20261207120642.13104-1-kaloz@kernel.org)
> I noticed that snd_pcm_post_reset() sets appl_ptr = hw_ptr directly,
> whereas every other writer of appl_ptr goes through
> pcm_lib_apply_appl_ptr() and so calls ops->ack.
> 
> For a driver that keeps its own copy of appl_ptr this leaves a hole.
> The driver resyncs from its RESET ioctl, the core drops the stream
> lock, and then post_reset moves appl_ptr. A SYNC_PTR or a period
> interrupt in between runs .ack against the old appl_ptr, so frames the
> reset was meant to drop can play once, or frames written afterwards are
> skipped. SNDRV_PCM_INFO_SYNC_APPLPTR drivers get there easily,
> since alsa-lib then uses SYNC_PTR for every update.
> 
> The change I have in mind is one call: invoke ops->ack at the end of
> snd_pcm_post_reset(), under the stream lock it already takes. I looked
> through the in-tree .ack users and found none that mind being called
> with appl_ptr == hw_ptr. The indirect helpers do return -EPIPE for a
> backwards appl_ptr, so the return value would have to be ignored there.
> snd_pcm_post_prepare() has the same shape.
> 
> I also saw Joonho Lee's virtio series adding an ops->reset hook that
> runs under the stream lock, which closes the same window from the
> driver side. If that is the direction you prefer, I will drop this.
> Otherwise I can send the patch.

Through a quick glance, calling ack should work.

OTOH, I wonder whether you can handle the special case in ops->ioctl()
with SNDRV_PCM_IOCTL1_RESET, instead?  Then the driver can follow the
reset procedure.


thanks,

Takashi
