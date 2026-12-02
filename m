Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202081;
	b=fHlDgvQgedB7GxRYjr8Vl2Z14RNHvznqCXW73g4Il+FMwJVqim3MInOgc1Aid1uT8pCi
	 Lz37/UNhj+uKRnv87N9exHbIuiDxl3QfuI0luICjon3DXsqKbbHnYptImA6etdjBQ5/Sj
	 mb/yL5TlmBR99fv1QHKgY62i6hBi/j7vtZ0zqNtl8TCCADnWQ6LeFObtuNhreFPwyl7Nx
	 xGpefPVkY2RbavcYJsGjGrZSzJPxhR2YFLvvA96qn51XZcECmKEq3KjY3YjHj17xRzmuK
	 DtsYS8Reim2Ap7K/EAXoKFVHTv5iGJguTQaiQOzGyx9QUW8tq/2rP7SARpjyjk1ytIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202081;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=lKIp6oOt1/lKVED3wkLTS+73qGI5pa6+Oeh11RZ7qaM=;
	b=AE2dUDIs7IwcwBDs7wW7eCbGnVOhzIZCYW1l6rbaiHh0UREFtE4uJJ9wUjTv7tppvs9m
	 /qFTAeXbDMoFBJGlOKP7nI+wtWl2e00srKmdcPsGYdPOu/w3ugIfxfjlUqVd3IxPHz3DG
	 fqJ6gP0Y9TPkyG+0Z1TsWjTVbwo75Kr7nXgs0lt1ydM45IE2vTWNA7cK5PvV4QKIab7pH
	 ukduDxT4WKdbUUHDS1icuiJTqIrlWYvAo+jc8sTyg0ShIoNX1u0pLo0im+xY8UmxRtDrg
	 v+n0+3q8PQJJ1CiLhyelsRNzPJTIJIgcDcGs1nQ8I4FhGEyW4sfocphfQVJdGPZz0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dtpXjECZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TOghsKUF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dtpXjECZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TOghsKUF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B536606A327;
	Wed,  2 Dec 2026 09:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B536606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dtpXjECZ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TOghsKUF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=dtpXjECZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=TOghsKUF
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2E94B22337;
	Wed,  2 Dec 2026 09:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796202079; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lKIp6oOt1/lKVED3wkLTS+73qGI5pa6+Oeh11RZ7qaM=;
	b=dtpXjECZnSPdAHvYrqQuHOEQ6lu1nqJLPXbwTiAJ2yudxQPcIqhhGuNslGDij4ugLo0K9A
	kj6ZlNy91BRauKNJ6rE8JR8M7f+0FaRwGVm1cB0HZU3yHwZ0k6HZEdK3G3XmBvvK5212Ed
	iZBZCuzd5K5hgwD57sM6OSasXGPaUnU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796202079;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lKIp6oOt1/lKVED3wkLTS+73qGI5pa6+Oeh11RZ7qaM=;
	b=TOghsKUFn26lcnjRr+tOAewcMaVDzKpNyrO8aEMzhtHLEAri5PWcBB1twN8HzTdUaIwDQN
	7DzPEBTuoxjOJ9BQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=dtpXjECZ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=TOghsKUF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796202079; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lKIp6oOt1/lKVED3wkLTS+73qGI5pa6+Oeh11RZ7qaM=;
	b=dtpXjECZnSPdAHvYrqQuHOEQ6lu1nqJLPXbwTiAJ2yudxQPcIqhhGuNslGDij4ugLo0K9A
	kj6ZlNy91BRauKNJ6rE8JR8M7f+0FaRwGVm1cB0HZU3yHwZ0k6HZEdK3G3XmBvvK5212Ed
	iZBZCuzd5K5hgwD57sM6OSasXGPaUnU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796202079;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lKIp6oOt1/lKVED3wkLTS+73qGI5pa6+Oeh11RZ7qaM=;
	b=TOghsKUFn26lcnjRr+tOAewcMaVDzKpNyrO8aEMzhtHLEAri5PWcBB1twN8HzTdUaIwDQN
	7DzPEBTuoxjOJ9BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CF32E13505;
	Wed,  2 Dec 2026 09:01:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 96M/J17eD2vfDwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 09:01:18 +0000
Date: Wed, 02 Dec 2026 10:01:18 +0100
Message-ID: <87fqwgxdi9.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: emux: expose the hwdep device only after ports are initialized
In-Reply-To: <20261202101302.1-1-xuhx@hust.edu.cn>
References: <20261202101302.1-1-xuhx@hust.edu.cn>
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
X-Rspamd-Queue-Id: 2E94B22337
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[hust.edu.cn:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Wed, 02 Dec 2026 03:13:02 +0100,
Hanxiang Xu wrote:
> 
> snd_emux_register() creates and registers the hwdep device
> (snd_emux_init_hwdep() -> snd_card_register()) before
> snd_emux_init_seq() fills emu->portptrs[], and ignores the init_seq()
> return value.  A SNDRV_EMUX_IOCTL_MISC_MODE ioctl arriving inside that
> window walks emu->portptrs[i]->ctrls[] with portptrs[i] == NULL and
> causes a near-NULL kernel write (dynamically confirmed on v7.4-rc5);
> a failed sequencer setup additionally leaves the already-registered
> hwdep behind for the probe error path to free with possibly-open fds.
> 
> Initialize the ports (and OSS/virmidi) first and create the hwdep
> device last, so the device only becomes visible to userspace after
> everything its ioctls touch is initialized, and propagate the
> snd_emux_init_seq() error.
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

Applied to for-next branch.  Thanks.


Takashi
