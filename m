Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496723;
	b=SP3tFOHOla5FhA5OwKK+xa8xBQBGGztpOVEI3GoeqI5Rfs1NaTEJ25chG/YSpo+xl3JX
	 JTUXJkKDJAtvSLSYVwCQEg+Vo8L3wJNPePi9pUDBpyGqj28G+ld3zap9HExI0v/XHVcOE
	 GujdaYu1eSLSqrQpuRBxPatk5WZOFux52hh7zCRVXJaCELLPcb7CNLBCtPR5aZM126Ote
	 XwHw/2hAlYxsXArCGtEQu1fj7LB3qze9FstGNH08nqkjtaZj6nyKlcFR4R6pXTUpG50nR
	 uk8f8kTWHFoXJJ8SYftHpeAb2u2tlrpANBju4CCJt5rP/C5P086IazhLVz4LozNT84g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=9fxmTXb6KOXYGNquOJzRRkAwmP7ui03OKk9xpLmkMR4=;
	b=PnWq5fXzhHr/Wc7HN86Fkszjlm4VQRu8ioAMdezTp8Ge6VBbqaM7lhM9Ff8+PrQQFXz6
	 i+4zL5k0yEoKDgzVq+xOYQWfomM6YbOJRW6pJyrJP1pBKF7Is6qejHB+09A46UFGbpWdD
	 Ql+3g2ytkisBrJ+M+CYM1TEb2XKvzl9xhS+aII0CtcbLNQbmPxPEUrHMKKTikAyocU1EB
	 ntLRGzeusDieOoKdYgjeuvQNBiPJxI8Y1Xsq+9Lrh0WYQke1kRH1LQD19KDmxTV+CU3A4
	 SpdH9SM7rBEolCY+3ZNGEpWmF+/zRZLi1DhndEvmP+TJx9uHcwGifaxi6v2N0qtxEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qx8FSaSc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=czUd8HGn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qx8FSaSc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=czUd8HGn;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7F9606A68D;
	Thu, 17 Dec 2026 08:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7F9606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qx8FSaSc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=czUd8HGn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qx8FSaSc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=czUd8HGn
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 61BA22203D;
	Thu, 17 Dec 2026 08:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496711; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9fxmTXb6KOXYGNquOJzRRkAwmP7ui03OKk9xpLmkMR4=;
	b=qx8FSaScLyRgSs6Erde9RPzvsDt/yNU7+2nLctEAUuAGbZ4lWYK7KmXA06gNdaaueJ2goK
	KKQr++qLsN9RU9lqf3tHQG/AXPvhbggKqeFasyIOG42MDojDdQAQFH2ccrH/BXnvGYBwGl
	5KqehRbfWL0KvVK6c52e4Sp1vDmWjyI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496711;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9fxmTXb6KOXYGNquOJzRRkAwmP7ui03OKk9xpLmkMR4=;
	b=czUd8HGnY/8jP7AfX1aBX5QcQwueu7ocaQ3F0wRIjV13EdMTjGCsFlXUqFy9nlPfRwWXtK
	heFlM4CZMpqiXGBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=qx8FSaSc;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=czUd8HGn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496711; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9fxmTXb6KOXYGNquOJzRRkAwmP7ui03OKk9xpLmkMR4=;
	b=qx8FSaScLyRgSs6Erde9RPzvsDt/yNU7+2nLctEAUuAGbZ4lWYK7KmXA06gNdaaueJ2goK
	KKQr++qLsN9RU9lqf3tHQG/AXPvhbggKqeFasyIOG42MDojDdQAQFH2ccrH/BXnvGYBwGl
	5KqehRbfWL0KvVK6c52e4Sp1vDmWjyI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496711;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9fxmTXb6KOXYGNquOJzRRkAwmP7ui03OKk9xpLmkMR4=;
	b=czUd8HGnY/8jP7AfX1aBX5QcQwueu7ocaQ3F0wRIjV13EdMTjGCsFlXUqFy9nlPfRwWXtK
	heFlM4CZMpqiXGBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EDB7C13408;
	Thu, 17 Dec 2026 08:38:30 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TyYlNoafI2tOKAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 17 Dec 2026 08:38:30 +0000
Date: Thu, 17 Dec 2026 09:38:30 +0100
Message-ID: <87sdzwz4hl.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Yifei Gao <gyf161023@gmail.com>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda: beep: Cancel beep work at disconnect when beep is  disabled
In-Reply-To: <20261216235127.69506-1-gyf161023@gmail.com>
References: <20261216235127.69506-1-gyf161023@gmail.com>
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
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_TO(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 61BA22203D
X-Spam-Flag: NO

On Thu, 17 Dec 2026 00:51:20 +0100,
Yifei Gao wrote:
> 
> snd_hda_beep_event() queues beep->beep_work for every SND_BELL and
> SND_TONE event, whether or not the beep is enabled. The work is
> cancelled only in turn_off_beep(), and beep_dev_disconnect() calls that
> only when beep->enabled is set. beep_dev_free() then frees the hda_beep
> object.
> 
> An event that arrives while the beep is disabled, shortly before the
> codec is removed, can therefore leave the work pending. It then runs
> after the kfree() and reads beep->enabled from freed memory.
> 
> Cancel the work in beep_dev_disconnect() regardless of the enabled
> state. The input device is already gone at that point, so the work
> cannot be queued again.
> 
> Fixes: 4c8d695cb9bc ("ALSA: hda: beep: Simplify keep-power-at-enable behavior")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yifei Gao <gyf161023@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
