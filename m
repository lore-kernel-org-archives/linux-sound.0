Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201290;
	b=riltM2AQXnrJM6SxVdp2OxJ5H3PN4rmm3ou0KgH1/i63PoACPr1Y7B7bRuaIzl+sojm6
	 wRtn3rEqU6nRTwjMi196v7LC7MXnIdpW7HSL+erWvY28YNzgShTaGi43jJKLjg5noP44k
	 22YwAEUxaWjmzIRr5mdTfTVSU6JNZRO8znMEcMv+RwPLCm/kOxFB5L/tIef+ljElv/cyM
	 ajbEeREYXLzt8UMfcIozZc/8yk09ReL2w1X1uZ2WsK8Bqhoj+w7fKALXcOE+UCh1xk7tw
	 ynEAbvHfBJRyFGhUyepQnzboO3bZjyYpGVi2pyfLL+ro8Pt1i+w/SyCBboh8fGCRfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201290;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=I38IIuiye9T8eryaMmGIDHm7HVPPX15AEc0A3i8yTUU=;
	b=KaNsqGg5G5nOiUeXGJAjAJNltz6EocnDA2jpe5PT6Q3QY0Ymi9lNnTem1BNoUJnBO3R7
	 rc+wzU3qJ5YDQYGHyWJOoG0d8eY0A/5UXKddYKyLXCM5lHgKi6npvHRlQFexGUh46LVLh
	 s/Y1Wanu2V8L0wDoppafvAyucz0WNJdJdtK5MysyPK7uHSnhjXiDvRSE3RYcRLYvxRWK0
	 wmt7j6QTnj8UNtfoPOBFDECv/tSAPhubLQfAsXtk8y2wU7cL3OfrY4OQmtL2D/Qz8ewVz
	 ZEXLYTgJ12MjorCNwlJ3TUUW6AO9tdJaTDZjiSOciHRkEfbQ+BJ+LfZdOayEqvCoW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kh5cvFnV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="FK5/cYQb";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kh5cvFnV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="FK5/cYQb";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B25E606A69A;
	Wed,  2 Dec 2026 08:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B25E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kh5cvFnV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FK5/cYQb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kh5cvFnV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=FK5/cYQb
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id F1E612227B;
	Wed,  2 Dec 2026 08:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I38IIuiye9T8eryaMmGIDHm7HVPPX15AEc0A3i8yTUU=;
	b=kh5cvFnVgmzZdoS1NEVmTTYolJkLRj/YbLKDnnLjtpHY/u0vc2EjCVE4heJkkKv6KDXNpO
	8Ytcl0SoghODgBKsfiMNDtc1zshP6zjMf80lI/yCvK52S848mSGG1NzGTODg7cWddGXSF2
	oTQyzSdAxI1DDwTZNkE4ID9hyz6wp9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I38IIuiye9T8eryaMmGIDHm7HVPPX15AEc0A3i8yTUU=;
	b=FK5/cYQbwc12SnHGcIVFc9ezU7ouEL37E78mgkVi89NLOTqwTxyZL8Hw54i9tmoU9Py0gl
	BRyC4gHgM8RwthAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kh5cvFnV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="FK5/cYQb"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796201286; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I38IIuiye9T8eryaMmGIDHm7HVPPX15AEc0A3i8yTUU=;
	b=kh5cvFnVgmzZdoS1NEVmTTYolJkLRj/YbLKDnnLjtpHY/u0vc2EjCVE4heJkkKv6KDXNpO
	8Ytcl0SoghODgBKsfiMNDtc1zshP6zjMf80lI/yCvK52S848mSGG1NzGTODg7cWddGXSF2
	oTQyzSdAxI1DDwTZNkE4ID9hyz6wp9k=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796201286;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I38IIuiye9T8eryaMmGIDHm7HVPPX15AEc0A3i8yTUU=;
	b=FK5/cYQbwc12SnHGcIVFc9ezU7ouEL37E78mgkVi89NLOTqwTxyZL8Hw54i9tmoU9Py0gl
	BRyC4gHgM8RwthAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 9E9F913505;
	Wed,  2 Dec 2026 08:48:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id hDsrHUXbD2sfAgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 08:48:05 +0000
Date: Wed, 02 Dec 2026 09:48:05 +0100
Message-ID: <87o6b4xe4a.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Hanxiang Xu <xuhx@hust.edu.cn>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ALSA: emu8000: pin the module while an emu8k PCM runtime  exists
In-Reply-To: <20261202021939.1-1-xuhx@hust.edu.cn>
References: <20261202021939.1-1-xuhx@hust.edu.cn>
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
X-Rspamd-Queue-Id: F1E612227B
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.51

On Tue, 01 Dec 2026 19:19:39 +0100,
Hanxiang Xu wrote:
> 
> snd_emu8000_pcm_new() creates a PCM device on the host sound card
> from the snd_emu8000_synth seq driver, and snd_emu8000_remove() frees
> it again with snd_device_free(dev->card, hw->pcm) unconditionally.
> An fd on /dev/snd/pcmC*D1p only pins the host card module
> (try_module_get(pcm->card->module) in snd_pcm_open), so
> `rmmod snd_emu8000_synth` runs snd_emu8000_remove() while the fd is
> open: snd_pcm_dev_disconnect() stops the streams and unregisters the
> device, snd_pcm_free() kfrees every substream and the snd_pcm itself,
> and the fd's final close() then walks the freed pcm_file->substream,
> substream->pcm and pcm->open_mutex (and calls substream->ops->close,
> which points into the unloaded module).
> 
> Pin snd-emu8000-synth with try_module_get(THIS_MODULE) in
> emu8k_pcm_open() and drop it in emu8k_pcm_close(), so `rmmod` returns
> EBUSY instead of running snd_emu8000_remove() under an open fd.
> 
> Also reproduced on 7.4.0-rc5: 12 reports (slab-use-after-free in
> snd_pcm_release, slab-out-of-bounds in snd_power_ref_and_wait) with a
> KASAN kernel; orderly teardown without an open fd is clean.
> 
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>

Although this doesn't cover fully, it's still a bit of improvement on
safety, so I applied to for-next branch now.


thanks,

Takashi
